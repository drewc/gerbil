(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define Exception::t
    (let ((__tmp205555 (list)))
      (##fast-call
       make-class-type
       'Exception::t
       'Exception
       __tmp205555
       '()
       '()
       '#f)))
  (define Exception?
    (let () (##fast-call __make-class-predicate Exception::t)))
  (define make-Exception
    (lambda _%$args205481%_
      (##apply make-instance Exception::t _%$args205481%_)))
  (define StackTrace::t
    (let ((__tmp205556 (list)))
      (##fast-call
       make-class-type
       'StackTrace::t
       'StackTrace
       __tmp205556
       '(continuation)
       '((transparent: . #t))
       '#f)))
  (define StackTrace?
    (let () (##fast-call __make-class-predicate StackTrace::t)))
  (define make-StackTrace
    (lambda _%$args205478%_
      (##apply make-instance StackTrace::t _%$args205478%_)))
  (define StackTrace-continuation
    (let ()
      (##fast-call __make-class-slot-accessor StackTrace::t 'continuation)))
  (define StackTrace-continuation-set!
    (let ()
      (##fast-call __make-class-slot-mutator StackTrace::t 'continuation)))
  (define &StackTrace-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       StackTrace::t
       'continuation)))
  (define &StackTrace-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       StackTrace::t
       'continuation)))
  (define Error::t
    (let ((__tmp205557 (list StackTrace::t Exception::t)))
      (##fast-call
       make-class-type
       'Error::t
       'Error
       __tmp205557
       '(message irritants where)
       '((transparent: . #t))
       ':init!)))
  (define Error? (let () (##fast-call __make-class-predicate Error::t)))
  (define make-Error
    (lambda _%$args205475%_ (##apply make-instance Error::t _%$args205475%_)))
  (define Error-message
    (let () (##fast-call __make-class-slot-accessor Error::t 'message)))
  (define Error-irritants
    (let () (##fast-call __make-class-slot-accessor Error::t 'irritants)))
  (define Error-where
    (let () (##fast-call __make-class-slot-accessor Error::t 'where)))
  (define Error-continuation
    (let () (##fast-call __make-class-slot-accessor Error::t 'continuation)))
  (define Error-message-set!
    (let () (##fast-call __make-class-slot-mutator Error::t 'message)))
  (define Error-irritants-set!
    (let () (##fast-call __make-class-slot-mutator Error::t 'irritants)))
  (define Error-where-set!
    (let () (##fast-call __make-class-slot-mutator Error::t 'where)))
  (define Error-continuation-set!
    (let () (##fast-call __make-class-slot-mutator Error::t 'continuation)))
  (define &Error-message
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor Error::t 'message)))
  (define &Error-irritants
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor Error::t 'irritants)))
  (define &Error-where
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor Error::t 'where)))
  (define &Error-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       Error::t
       'continuation)))
  (define &Error-message-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator Error::t 'message)))
  (define &Error-irritants-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator Error::t 'irritants)))
  (define &Error-where-set!
    (let () (##fast-call __make-class-slot-unchecked-mutator Error::t 'where)))
  (define &Error-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       Error::t
       'continuation)))
  (define ContractViolation::t
    (let ((__tmp205558 (list Error::t)))
      (##fast-call
       make-class-type
       'ContractViolation::t
       'ContractViolation
       __tmp205558
       '()
       '()
       ':init!)))
  (define ContractViolation?
    (let () (##fast-call __make-class-predicate ContractViolation::t)))
  (define make-ContractViolation
    (lambda _%$args205472%_
      (##apply make-instance ContractViolation::t _%$args205472%_)))
  (define ContractViolation-continuation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       ContractViolation::t
       'continuation)))
  (define ContractViolation-message
    (let ()
      (##fast-call __make-class-slot-accessor ContractViolation::t 'message)))
  (define ContractViolation-irritants
    (let ()
      (##fast-call
       __make-class-slot-accessor
       ContractViolation::t
       'irritants)))
  (define ContractViolation-where
    (let ()
      (##fast-call __make-class-slot-accessor ContractViolation::t 'where)))
  (define ContractViolation-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       ContractViolation::t
       'continuation)))
  (define ContractViolation-message-set!
    (let ()
      (##fast-call __make-class-slot-mutator ContractViolation::t 'message)))
  (define ContractViolation-irritants-set!
    (let ()
      (##fast-call __make-class-slot-mutator ContractViolation::t 'irritants)))
  (define ContractViolation-where-set!
    (let ()
      (##fast-call __make-class-slot-mutator ContractViolation::t 'where)))
  (define &ContractViolation-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       ContractViolation::t
       'continuation)))
  (define &ContractViolation-message
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       ContractViolation::t
       'message)))
  (define &ContractViolation-irritants
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       ContractViolation::t
       'irritants)))
  (define &ContractViolation-where
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       ContractViolation::t
       'where)))
  (define &ContractViolation-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       ContractViolation::t
       'continuation)))
  (define &ContractViolation-message-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       ContractViolation::t
       'message)))
  (define &ContractViolation-irritants-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       ContractViolation::t
       'irritants)))
  (define &ContractViolation-where-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       ContractViolation::t
       'where)))
  (define RuntimeException::t
    (let ((__tmp205559 (list StackTrace::t Exception::t)))
      (##fast-call
       make-class-type
       'RuntimeException::t
       'RuntimeException
       __tmp205559
       '(exception)
       '((transparent: . #t))
       '#f)))
  (define RuntimeException?
    (let () (##fast-call __make-class-predicate RuntimeException::t)))
  (define make-RuntimeException
    (lambda _%$args205469%_
      (##apply make-instance RuntimeException::t _%$args205469%_)))
  (define RuntimeException-exception
    (let ()
      (##fast-call __make-class-slot-accessor RuntimeException::t 'exception)))
  (define RuntimeException-continuation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       RuntimeException::t
       'continuation)))
  (define RuntimeException-exception-set!
    (let ()
      (##fast-call __make-class-slot-mutator RuntimeException::t 'exception)))
  (define RuntimeException-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       RuntimeException::t
       'continuation)))
  (define &RuntimeException-exception
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       RuntimeException::t
       'exception)))
  (define &RuntimeException-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       RuntimeException::t
       'continuation)))
  (define &RuntimeException-exception-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       RuntimeException::t
       'exception)))
  (define &RuntimeException-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       RuntimeException::t
       'continuation)))
  (define gerbil-exception-handler-hook
    (lambda (_%exn205464%_ _%continue205465%_)
      (let ((_%exn205467%_ (wrap-runtime-exception _%exn205464%_)))
        (##repl-exception-handler-hook _%exn205467%_ _%continue205465%_))))
  (##primordial-exception-handler-hook-set! gerbil-exception-handler-hook)
  (define raise
    (lambda (_%exn205460%_)
      (if (let () (##fast-call class-instance? StackTrace::t _%exn205460%_))
          (if (let ()
                (##fast-call unchecked-slot-ref _%exn205460%_ 'continuation))
              '#!void
              (##continuation-capture
               (lambda (_%cont205462%_)
                 (let ()
                   (##fast-call
                    unchecked-slot-set!
                    _%exn205460%_
                    'continuation
                    _%cont205462%_)))))
          '#!void)
      (##raise _%exn205460%_)
      (##thread-end-with-uncaught-exception! _%exn205460%_)
      '#!void))
  (define raise-continuable
    (lambda (_%exn205456%_)
      (if (let () (##fast-call class-instance? StackTrace::t _%exn205456%_))
          (if (let ()
                (##fast-call unchecked-slot-ref _%exn205456%_ 'continuation))
              '#!void
              (##continuation-capture
               (lambda (_%cont205458%_)
                 (let ()
                   (##fast-call
                    unchecked-slot-set!
                    _%exn205456%_
                    'continuation
                    _%cont205458%_)))))
          '#!void)
      (##raise _%exn205456%_)))
  (define error
    (lambda (_%message205453%_ . _%irritants205454%_)
      (raise (let ((__obj205542 (##structure Error::t '#f '#f '#f '#f)))
               (Error:::init!
                __obj205542
                _%message205453%_
                'irritants:
                _%irritants205454%_)
               __obj205542))))
  (define __raise-contract-violation-error__%
    (lambda (_%@@keywords205428%_
             _%$%ctx205423205429%_
             _%$%contract-expr205424205430%_
             _%$%value205425205431%_
             _%message205432%_)
      (let* ((_%ctx205434%_
              (if (eq? _%$%ctx205423205429%_ absent-value)
                  '#f
                  _%$%ctx205423205429%_))
             (_%contract-expr205436%_
              (if (eq? _%$%contract-expr205424205430%_ absent-value)
                  '#f
                  _%$%contract-expr205424205430%_))
             (_%value205438%_
              (if (eq? _%$%value205425205431%_ absent-value)
                  '#f
                  _%$%value205425205431%_)))
        (raise (let ((__obj205543
                      (##structure ContractViolation::t '#f '#f '#f '#f)))
                 (ContractViolation:::init!
                  __obj205543
                  _%message205432%_
                  'where:
                  _%ctx205434%_
                  'irritants:
                  (cons 'contract:
                        (cons _%contract-expr205436%_
                              (cons 'value: (cons _%value205438%_ '())))))
                 __obj205543)))))
  (define __raise-contract-violation-error__@
    (letrec ((_g205563_
              (lambda (_g205564_
                       #!optional
                       (_g205566_ '#!missing-argument)
                       #!rest
                       _g205565_)
                (if (##vector? _g205564_)
                    (let _g205567_ ((_g205569_ _g205566_) (_g205570_ #f))
                      (cond ((##not (##pair? _g205569_))
                             (##apply __raise-contract-violation-error__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g205566_))
                            ((##keyword? (##car _g205569_))
                             (let _g205568_ ((_g205569_ _g205569_)
                                             (_g205560_ absent-value)
                                             (_g205561_ absent-value)
                                             (_g205562_ absent-value))
                               (if (##pair? _g205569_)
                                   (let ((_g205571_ (##car _g205569_))
                                         (_g205572_ (##cdr _g205569_)))
                                     (cond ((##not (##pair? _g205572_))
                                            (##apply keyword-dispatch
                                                     _g205564_
                                                     _g205563_
                                                     _g205566_))
                                           ((and (##eq? _g205571_ 'context:)
                                                 (##eq? _g205560_
                                                        absent-value))
                                            (_g205568_
                                             (##cdr _g205572_)
                                             (##car _g205572_)
                                             _g205561_
                                             _g205562_))
                                           ((and (##eq? _g205571_ 'contract:)
                                                 (##eq? _g205561_
                                                        absent-value))
                                            (_g205568_
                                             (##cdr _g205572_)
                                             _g205560_
                                             (##car _g205572_)
                                             _g205562_))
                                           ((and (##eq? _g205571_ 'value:)
                                                 (##eq? _g205562_
                                                        absent-value))
                                            (_g205568_
                                             (##cdr _g205572_)
                                             _g205560_
                                             _g205561_
                                             (##car _g205572_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g205564_
                                                     _g205563_
                                                     _g205566_))))
                                   (if _g205570_
                                       (begin
                                         (##set-cdr! _g205570_ '())
                                         (##apply __raise-contract-violation-error__%
                                                  #f
                                                  _g205560_
                                                  _g205561_
                                                  _g205562_
                                                  _g205566_))
                                       (__raise-contract-violation-error__%
                                        #f
                                        _g205560_
                                        _g205561_
                                        _g205562_)))))
                            ((or (##eq? (##car _g205569_) '#!key)
                                 (##eq? (##car _g205569_) '#!rest))
                             (##apply keyword-dispatch
                                      _g205564_
                                      _g205563_
                                      _g205566_))
                            (else (_g205567_ (##cdr _g205569_) _g205569_))))
                    (##apply __raise-contract-violation-error__%
                             _g205564_
                             (symbolic-table-ref
                              _g205564_
                              'context:
                              absent-value)
                             (symbolic-table-ref
                              _g205564_
                              'contract:
                              absent-value)
                             (symbolic-table-ref
                              _g205564_
                              'value:
                              absent-value)
                             (if (##eq? _g205566_ '#!missing-argument)
                                 _g205565_
                                 (##cons _g205566_ _g205565_)))))))
      _g205563_))
  (define __raise-contract-violation-error
    (lambda _%$%args205426205450%_
      (__raise-contract-violation-error__@
       '#(context: #f value: contract:)
       _%$%args205426205450%_)))
  (set! raise-contract-violation-error
        (let ((_%val205419%_ __raise-contract-violation-error)) _%val205419%_))
  (define contract-violation-error? ContractViolation?)
  (define __with-exception-handler
    (lambda (_%handler205389%_ _%thunk205390%_)
      (let* ((_%handler205400%_ _%handler205389%_)
             (_%thunk205405%_ _%thunk205390%_))
        (##with-exception-handler
         (lambda (_%exn205416%_)
           (let ((__tmp205573 (wrap-runtime-exception _%exn205416%_)))
             (declare (not safe))
             (_%handler205400%_ __tmp205573)))
         _%thunk205405%_))))
  (define with-exception-handler
    (lambda (_%handler205356%_ _%thunk205357%_)
      (if (procedure? _%handler205356%_)
          (let ((_%handler205368%_ _%handler205356%_))
            (if (procedure? _%thunk205357%_)
                (let ((_%thunk205375%_ _%thunk205357%_))
                  (declare (not safe))
                  (__with-exception-handler _%handler205368%_ _%thunk205375%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/error.ss\"@72.37-72.42"
                     'contract:
                     'procedure?
                     'value:
                     _%thunk205357%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/error.ss\"@71.37-71.44"
               'contract:
               'procedure?
               'value:
               _%handler205356%_))
            '#!void))))
  (define __with-catch
    (lambda (_%handler205300%_ _%thunk205301%_)
      (let* ((_%handler205311%_ _%handler205300%_)
             (_%thunk205316%_ _%thunk205301%_))
        (##continuation-capture
         (lambda (_%cont205327%_)
           (let* ((_%handler205343%_
                   (lambda (_%exn205337%_)
                     (##continuation-graft
                      _%cont205327%_
                      _%handler205311%_
                      _%exn205337%_)))
                  (_%thunk205346%_ _%thunk205316%_))
             (declare (not safe))
             (__with-exception-handler _%handler205343%_ _%thunk205346%_)))))))
  (define with-catch
    (lambda (_%handler205267%_ _%thunk205268%_)
      (if (procedure? _%handler205267%_)
          (let ((_%handler205279%_ _%handler205267%_))
            (if (procedure? _%thunk205268%_)
                (let ((_%thunk205286%_ _%thunk205268%_))
                  (declare (not safe))
                  (__with-catch _%handler205279%_ _%thunk205286%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/error.ss\"@79.25-79.30"
                     'contract:
                     'procedure?
                     'value:
                     _%thunk205268%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/error.ss\"@78.25-78.32"
               'contract:
               'procedure?
               'value:
               _%handler205267%_))
            '#!void))))
  (define with-exception-catcher with-catch)
  (define wrap-runtime-exception
    (lambda (_%exn205248%_)
      (if (or (heap-overflow-exception? _%exn205248%_)
              (stack-overflow-exception? _%exn205248%_))
          _%exn205248%_
          (if (let () (##fast-call class-instance? Exception::t _%exn205248%_))
              _%exn205248%_
              (if (macro-exception? _%exn205248%_)
                  (let ((_%rte205256%_
                         (let ((__obj205544
                                (##structure RuntimeException::t '#f '#f)))
                           (##unchecked-structure-set!
                            __obj205544
                            _%exn205248%_
                            '2
                            '#f
                            '#f)
                           __obj205544)))
                    (##continuation-capture
                     (lambda (_%cont205261%_)
                       (let ((__tmp205574
                              (##continuation-next _%cont205261%_)))
                         (##fast-call
                          unchecked-slot-set!
                          _%rte205256%_
                          'continuation
                          __tmp205574))))
                    _%rte205256%_)
                  _%exn205248%_)))))
  (define exception? Exception?)
  (define error? Error?)
  (define error-object?
    (lambda (_%obj205243%_)
      (let ((_%$e205245%_
             (let () (##fast-call class-instance? Error::t _%obj205243%_))))
        (if _%$e205245%_ _%$e205245%_ (error-exception? _%obj205243%_)))))
  (define error-message
    (lambda (_%obj205208%_)
      (let ((_%$e205238%_
             (let* ((_%obj205210%_ _%obj205208%_)
                    (_%slot205213%_ 'message)
                    (_%E205216%_ false)
                    (_%slot205223%_
                     (let ((_%val205220%_ _%slot205213%_)) _%val205220%_))
                    (_%E205234%_
                     (let ((_%val205231%_ _%E205216%_)) _%val205231%_)))
               (##fast-call
                __slot-ref__%
                _%obj205210%_
                _%slot205223%_
                _%E205234%_))))
        (if _%$e205238%_
            _%$e205238%_
            (if (error-exception? _%obj205208%_)
                (error-exception-message _%obj205208%_)
                '#f)))))
  (define error-irritants
    (lambda (_%obj205203%_)
      (if (let () (##fast-call class-instance? Error::t _%obj205203%_))
          (let () (##fast-call unchecked-slot-ref _%obj205203%_ 'irritants))
          (if (error-exception? _%obj205203%_)
              (error-exception-parameters _%obj205203%_)
              '#f))))
  (define error-trace
    (lambda (_%obj205201%_)
      (if (let () (##fast-call class-instance? Error::t _%obj205201%_))
          (let () (##fast-call unchecked-slot-ref _%obj205201%_ 'where))
          '#f)))
  (define display-exception__%
    (lambda (_%e205164%_ _%port205165%_)
      (let ((_%$e205185%_
             (let* ((_%obj205167%_ _%e205164%_)
                    (_%id205170%_ 'display-exception)
                    (_%id205177%_
                     (let ((_%val205174%_ _%id205170%_)) _%val205174%_)))
               (##fast-call __method-ref _%obj205167%_ _%id205177%_))))
        (if _%$e205185%_
            (let ((_%f205188%_ _%$e205185%_))
              (declare (not safe))
              (_%f205188%_ _%e205164%_ _%port205165%_))
            (##default-display-exception _%e205164%_ _%port205165%_)))))
  (define display-exception__0
    (lambda (_%e205194%_)
      (let ((_%port205196%_ (current-error-port)))
        (display-exception__% _%e205194%_ _%port205196%_))))
  (define display-exception
    (lambda (_g205575_ #!optional (_g205576_ '#!missing-argument))
      (cond ((##eq? _g205576_ '#!missing-argument)
             (display-exception__0 _g205575_))
            (else (display-exception__% _g205575_ _g205576_)))))
  (##display-exception-hook-set! display-exception)
  (define Error:::init!
    (lambda (_%self205133%_ _%message205134%_ . _%rest205135%_)
      (let* ((_%self205145%_ _%self205133%_)
             (_%message205161%_
              (if (string? _%message205134%_)
                  _%message205134%_
                  (call-with-output-string
                   '""
                   (lambda (_%$%g205156205158%_)
                     (display _%message205134%_ _%$%g205156205158%_))))))
        (let ()
          (##fast-call
           unchecked-slot-set!
           _%self205145%_
           'message
           _%message205161%_))
        (##apply class-instance-init! _%self205145%_ _%rest205135%_))))
  (define Error:::init!::specialize
    (lambda (__klass205491 __method-table205492)
      (let ((__message205493
             (let ((__slot205494
                    (let ()
                      (##fast-call class-slot-offset __klass205491 'message))))
               (if __slot205494
                   __slot205494
                   (error '"Unknown slot" 'message)))))
        (lambda (_%self205133%_ _%message205134%_ . _%rest205135%_)
          (let* ((_%self205145%_ _%self205133%_)
                 (_%message205161%_
                  (if (string? _%message205134%_)
                      _%message205134%_
                      (call-with-output-string
                       '""
                       (lambda (_%$%g205156205158%_)
                         (display _%message205134%_ _%$%g205156205158%_))))))
            (##unchecked-structure-set!
             _%self205145%_
             _%message205161%_
             __message205493
             '#f
             '#f)
            (##apply class-instance-init! _%self205145%_ _%rest205135%_))))))
  (let ()
    (##fast-call bind-specializer! Error:::init! Error:::init!::specialize))
  (let () (##fast-call bind-method!__% Error::t ':init! Error:::init! '#f))
  (define ContractViolation:::init! Error:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     ContractViolation::t
     ':init!
     ContractViolation:::init!
     '#f))
  (define dump-stack-trace? (make-parameter '#f))
  (define Error::display-exception
    (lambda (_%self204833%_ _%port204834%_)
      (let ((_%self204844%_ _%self204833%_))
        (let ((_%tmp-port204856%_ (open-output-string))
              (_%display-error-newline204857%_
               (> (output-port-column _%port204834%_) '0)))
          (fix-port-width! _%tmp-port204856%_)
          (let ((__tmp205577
                 (lambda ()
                   (if _%display-error-newline204857%_ (newline) '#!void)
                   (display '"*** ERROR IN ")
                   (let ((_%$e204860%_
                          (let ()
                            (##fast-call
                             unchecked-slot-ref
                             _%self204844%_
                             'where))))
                     (if _%$e204860%_ (display _%$e204860%_) (display '"?")))
                   (let ((__tmp205578
                          (##type-name
                           (let* ((_%obj204864%_ _%self204844%_)
                                  (_%obj204871%_
                                   (let ((_%val204868%_ _%obj204864%_))
                                     (if (let ()
                                           (##fast-call object? _%val204868%_))
                                         _%val204868%_
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (raise-contract-violation-error
                                              '"contract violation"
                                              'context:
                                              'gerbil/runtime/error
                                              'contract:
                                              '(object? val)
                                              'value:
                                              _%val204868%_))
                                           '#!void)))))
                             (##fast-call __object-class _%obj204871%_)))))
                     (declare (not safe))
                     (display* '" [" __tmp205578 '"]: "))
                   (let ((__tmp205579
                          (let ()
                            (##fast-call
                             unchecked-slot-ref
                             _%self204844%_
                             'message))))
                     (declare (not safe))
                     (displayln __tmp205579))
                   (let ((_%irritants204880%_
                          (let ()
                            (##fast-call
                             unchecked-slot-ref
                             _%self204844%_
                             'irritants))))
                     (if (null? _%irritants204880%_)
                         '#!void
                         (begin
                           (display '"--- irritants: ")
                           (for-each
                            (lambda (_%obj204882%_)
                              (if (u8vector? _%obj204882%_)
                                  (##write (cons '<u8vector>
                                                 (cons (##u8vector-length
                                                        _%obj204882%_)
                                                       '())))
                                  (##write _%obj204882%_))
                              (##write-char '#\space))
                            _%irritants204880%_)
                           (newline))))
                   (if (let () (declare (not safe)) (dump-stack-trace?))
                       (let ((_%$%cont204883204885%_
                              (let ()
                                (##fast-call
                                 unchecked-slot-ref
                                 _%self204844%_
                                 'continuation))))
                         (if _%$%cont204883204885%_
                             (let ((_%cont204887%_ _%$%cont204883204885%_))
                               (let ()
                                 (declare (not safe))
                                 (displayln '"--- continuation backtrace:"))
                               (display-continuation-backtrace _%cont204887%_))
                             '#f))
                       '#!void))))
            (##fast-call
             call-with-parameters__1
             __tmp205577
             current-output-port
             _%tmp-port204856%_))
          (##write-string
           (get-output-string _%tmp-port204856%_)
           _%port204834%_)))))
  (define Error::display-exception::specialize
    (lambda (__klass205495 __method-table205496)
      (let ((__irritants205497
             (let ((__slot205501
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass205495
                       'irritants))))
               (if __slot205501
                   __slot205501
                   (error '"Unknown slot" 'irritants))))
            (__message205498
             (let ((__slot205502
                    (let ()
                      (##fast-call class-slot-offset __klass205495 'message))))
               (if __slot205502
                   __slot205502
                   (error '"Unknown slot" 'message))))
            (__continuation205499
             (let ((__slot205503
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass205495
                       'continuation))))
               (if __slot205503
                   __slot205503
                   (error '"Unknown slot" 'continuation))))
            (__where205500
             (let ((__slot205504
                    (let ()
                      (##fast-call class-slot-offset __klass205495 'where))))
               (if __slot205504 __slot205504 (error '"Unknown slot" 'where)))))
        (lambda (_%self204833%_ _%port204834%_)
          (let ((_%self204844%_ _%self204833%_))
            (let ((_%tmp-port204856%_ (open-output-string))
                  (_%display-error-newline204857%_
                   (> (output-port-column _%port204834%_) '0)))
              (fix-port-width! _%tmp-port204856%_)
              (let ((__tmp205580
                     (lambda ()
                       (if _%display-error-newline204857%_ (newline) '#!void)
                       (display '"*** ERROR IN ")
                       (let ((_%$e204860%_
                              (##unchecked-structure-ref
                               _%self204844%_
                               __where205500
                               '#f
                               '#f)))
                         (if _%$e204860%_
                             (display _%$e204860%_)
                             (display '"?")))
                       (let ((__tmp205581
                              (##type-name
                               (let* ((_%obj204864%_ _%self204844%_)
                                      (_%obj204871%_
                                       (let ((_%val204868%_ _%obj204864%_))
                                         (if (let ()
                                               (##fast-call
                                                object?
                                                _%val204868%_))
                                             _%val204868%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (raise-contract-violation-error
                                                  '"contract violation"
                                                  'context:
                                                  'gerbil/runtime/error
                                                  'contract:
                                                  '(object? val)
                                                  'value:
                                                  _%val204868%_))
                                               '#!void)))))
                                 (##fast-call __object-class _%obj204871%_)))))
                         (declare (not safe))
                         (display* '" [" __tmp205581 '"]: "))
                       (let ((__tmp205582
                              (##unchecked-structure-ref
                               _%self204844%_
                               __message205498
                               '#f
                               '#f)))
                         (declare (not safe))
                         (displayln __tmp205582))
                       (let ((_%irritants204880%_
                              (##unchecked-structure-ref
                               _%self204844%_
                               __irritants205497
                               '#f
                               '#f)))
                         (if (null? _%irritants204880%_)
                             '#!void
                             (begin
                               (display '"--- irritants: ")
                               (for-each
                                (lambda (_%obj204882%_)
                                  (if (u8vector? _%obj204882%_)
                                      (##write (cons '<u8vector>
                                                     (cons (##u8vector-length
                                                            _%obj204882%_)
                                                           '())))
                                      (##write _%obj204882%_))
                                  (##write-char '#\space))
                                _%irritants204880%_)
                               (newline))))
                       (if (let () (declare (not safe)) (dump-stack-trace?))
                           (let ((_%$%cont204883204885%_
                                  (##unchecked-structure-ref
                                   _%self204844%_
                                   __continuation205499
                                   '#f
                                   '#f)))
                             (if _%$%cont204883204885%_
                                 (let ((_%cont204887%_ _%$%cont204883204885%_))
                                   (let ()
                                     (declare (not safe))
                                     (displayln
                                      '"--- continuation backtrace:"))
                                   (display-continuation-backtrace
                                    _%cont204887%_))
                                 '#f))
                           '#!void))))
                (##fast-call
                 call-with-parameters__1
                 __tmp205580
                 current-output-port
                 _%tmp-port204856%_))
              (##write-string
               (get-output-string _%tmp-port204856%_)
               _%port204834%_)))))))
  (let ()
    (##fast-call
     bind-specializer!
     Error::display-exception
     Error::display-exception::specialize))
  (let ()
    (##fast-call
     bind-method!__%
     Error::t
     'display-exception
     Error::display-exception
     '#t))
  (define RuntimeException::display-exception
    (lambda (_%self204681%_ _%port204682%_)
      (let* ((_%self204692%_ _%self204681%_)
             (_%tmp-port204704%_ (open-output-string)))
        (fix-port-width! _%tmp-port204704%_)
        (##default-display-exception
         (let () (##fast-call unchecked-slot-ref _%self204692%_ 'exception))
         _%tmp-port204704%_)
        (if (let () (declare (not safe)) (dump-stack-trace?))
            (let ((_%$%cont204705204707%_
                   (let ()
                     (##fast-call
                      unchecked-slot-ref
                      _%self204692%_
                      'continuation))))
              (if _%$%cont204705204707%_
                  (let ((_%cont204709%_ _%$%cont204705204707%_))
                    (display '"--- continuation backtrace:" _%tmp-port204704%_)
                    (newline _%tmp-port204704%_)
                    (display-continuation-backtrace
                     _%cont204709%_
                     _%tmp-port204704%_))
                  '#f))
            '#!void)
        (##write-string
         (get-output-string _%tmp-port204704%_)
         _%port204682%_))))
  (define RuntimeException::display-exception::specialize
    (lambda (__klass205505 __method-table205506)
      (let ((__exception205507
             (let ((__slot205509
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass205505
                       'exception))))
               (if __slot205509
                   __slot205509
                   (error '"Unknown slot" 'exception))))
            (__continuation205508
             (let ((__slot205510
                    (let ()
                      (##fast-call
                       class-slot-offset
                       __klass205505
                       'continuation))))
               (if __slot205510
                   __slot205510
                   (error '"Unknown slot" 'continuation)))))
        (lambda (_%self204681%_ _%port204682%_)
          (let* ((_%self204692%_ _%self204681%_)
                 (_%tmp-port204704%_ (open-output-string)))
            (fix-port-width! _%tmp-port204704%_)
            (##default-display-exception
             (##unchecked-structure-ref
              _%self204692%_
              __exception205507
              '#f
              '#f)
             _%tmp-port204704%_)
            (if (let () (declare (not safe)) (dump-stack-trace?))
                (let ((_%$%cont204705204707%_
                       (##unchecked-structure-ref
                        _%self204692%_
                        __continuation205508
                        '#f
                        '#f)))
                  (if _%$%cont204705204707%_
                      (let ((_%cont204709%_ _%$%cont204705204707%_))
                        (display '"--- continuation backtrace:"
                                 _%tmp-port204704%_)
                        (newline _%tmp-port204704%_)
                        (display-continuation-backtrace
                         _%cont204709%_
                         _%tmp-port204704%_))
                      '#f))
                '#!void)
            (##write-string
             (get-output-string _%tmp-port204704%_)
             _%port204682%_))))))
  (let ()
    (##fast-call
     bind-specializer!
     RuntimeException::display-exception
     RuntimeException::display-exception::specialize))
  (let ()
    (##fast-call
     bind-method!__%
     RuntimeException::t
     'display-exception
     RuntimeException::display-exception
     '#f))
  (define fix-port-width!
    (lambda (_%port204553%_)
      (if (macro-character-port? _%port204553%_)
          (let ((_%old-width204555%_
                 (macro-character-port-output-width _%port204553%_)))
            (macro-character-port-output-width-set!
             _%port204553%_
             (lambda (_%port204557%_) '512))
            _%old-width204555%_)
          '#!void)))
  (define reset-port-width!
    (lambda (_%port204550%_ _%old-width204551%_)
      (if (macro-character-port? _%port204550%_)
          (macro-character-port-output-width-set!
           _%port204550%_
           _%old-width204551%_)
          '#!void)))
  (define datum-parsing-exception-filepos
    (lambda (_%e204548%_)
      (macro-readenv-filepos (datum-parsing-exception-readenv _%e204548%_))))
  (define abandoned-mutex-exception?
    (lambda (_%exn204542%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204542%_))
          (let ((_%e204545%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204542%_ 'exception))))
            (macro-abandoned-mutex-exception? _%e204545%_))
          (macro-abandoned-mutex-exception? _%exn204542%_))))
  (define cfun-conversion-exception?
    (lambda (_%exn204538%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204538%_))
          (let ((_%e204540%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204538%_ 'exception))))
            (macro-cfun-conversion-exception? _%e204540%_))
          (macro-cfun-conversion-exception? _%exn204538%_))))
  (define cfun-conversion-exception-arguments
    (lambda (_%exn204534%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204534%_))
          (let ((_%e204536%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204534%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e204536%_)
                (macro-cfun-conversion-exception-arguments _%e204536%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-arguments
                             (cons _%e204536%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn204534%_)
              (macro-cfun-conversion-exception-arguments _%exn204534%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-arguments
                           (cons _%exn204534%_ '())))))))
  (define cfun-conversion-exception-code
    (lambda (_%exn204530%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204530%_))
          (let ((_%e204532%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204530%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e204532%_)
                (macro-cfun-conversion-exception-code _%e204532%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-code
                             (cons _%e204532%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn204530%_)
              (macro-cfun-conversion-exception-code _%exn204530%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-code
                           (cons _%exn204530%_ '())))))))
  (define cfun-conversion-exception-message
    (lambda (_%exn204526%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204526%_))
          (let ((_%e204528%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204526%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e204528%_)
                (macro-cfun-conversion-exception-message _%e204528%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-message
                             (cons _%e204528%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn204526%_)
              (macro-cfun-conversion-exception-message _%exn204526%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-message
                           (cons _%exn204526%_ '())))))))
  (define cfun-conversion-exception-procedure
    (lambda (_%exn204520%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204520%_))
          (let ((_%e204523%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204520%_ 'exception))))
            (if (macro-cfun-conversion-exception? _%e204523%_)
                (macro-cfun-conversion-exception-procedure _%e204523%_)
                (error '"not an instance"
                       'cfun-conversion-exception?
                       (cons 'cfun-conversion-exception-procedure
                             (cons _%e204523%_ '())))))
          (if (macro-cfun-conversion-exception? _%exn204520%_)
              (macro-cfun-conversion-exception-procedure _%exn204520%_)
              (error '"not an instance"
                     'cfun-conversion-exception?
                     (cons 'cfun-conversion-exception-procedure
                           (cons _%exn204520%_ '())))))))
  (define datum-parsing-exception?
    (lambda (_%exn204516%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204516%_))
          (let ((_%e204518%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204516%_ 'exception))))
            (macro-datum-parsing-exception? _%e204518%_))
          (macro-datum-parsing-exception? _%exn204516%_))))
  (define datum-parsing-exception-kind
    (lambda (_%exn204512%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204512%_))
          (let ((_%e204514%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204512%_ 'exception))))
            (if (macro-datum-parsing-exception? _%e204514%_)
                (macro-datum-parsing-exception-kind _%e204514%_)
                (error '"not an instance"
                       'datum-parsing-exception?
                       (cons 'datum-parsing-exception-kind
                             (cons _%e204514%_ '())))))
          (if (macro-datum-parsing-exception? _%exn204512%_)
              (macro-datum-parsing-exception-kind _%exn204512%_)
              (error '"not an instance"
                     'datum-parsing-exception?
                     (cons 'datum-parsing-exception-kind
                           (cons _%exn204512%_ '())))))))
  (define datum-parsing-exception-parameters
    (lambda (_%exn204508%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204508%_))
          (let ((_%e204510%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204508%_ 'exception))))
            (if (macro-datum-parsing-exception? _%e204510%_)
                (macro-datum-parsing-exception-parameters _%e204510%_)
                (error '"not an instance"
                       'datum-parsing-exception?
                       (cons 'datum-parsing-exception-parameters
                             (cons _%e204510%_ '())))))
          (if (macro-datum-parsing-exception? _%exn204508%_)
              (macro-datum-parsing-exception-parameters _%exn204508%_)
              (error '"not an instance"
                     'datum-parsing-exception?
                     (cons 'datum-parsing-exception-parameters
                           (cons _%exn204508%_ '())))))))
  (define datum-parsing-exception-readenv
    (lambda (_%exn204502%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204502%_))
          (let ((_%e204505%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204502%_ 'exception))))
            (if (macro-datum-parsing-exception? _%e204505%_)
                (macro-datum-parsing-exception-readenv _%e204505%_)
                (error '"not an instance"
                       'datum-parsing-exception?
                       (cons 'datum-parsing-exception-readenv
                             (cons _%e204505%_ '())))))
          (if (macro-datum-parsing-exception? _%exn204502%_)
              (macro-datum-parsing-exception-readenv _%exn204502%_)
              (error '"not an instance"
                     'datum-parsing-exception?
                     (cons 'datum-parsing-exception-readenv
                           (cons _%exn204502%_ '())))))))
  (define deadlock-exception?
    (lambda (_%exn204496%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204496%_))
          (let ((_%e204499%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204496%_ 'exception))))
            (macro-deadlock-exception? _%e204499%_))
          (macro-deadlock-exception? _%exn204496%_))))
  (define divide-by-zero-exception?
    (lambda (_%exn204492%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204492%_))
          (let ((_%e204494%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204492%_ 'exception))))
            (macro-divide-by-zero-exception? _%e204494%_))
          (macro-divide-by-zero-exception? _%exn204492%_))))
  (define divide-by-zero-exception-arguments
    (lambda (_%exn204488%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204488%_))
          (let ((_%e204490%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204488%_ 'exception))))
            (if (macro-divide-by-zero-exception? _%e204490%_)
                (macro-divide-by-zero-exception-arguments _%e204490%_)
                (error '"not an instance"
                       'divide-by-zero-exception?
                       (cons 'divide-by-zero-exception-arguments
                             (cons _%e204490%_ '())))))
          (if (macro-divide-by-zero-exception? _%exn204488%_)
              (macro-divide-by-zero-exception-arguments _%exn204488%_)
              (error '"not an instance"
                     'divide-by-zero-exception?
                     (cons 'divide-by-zero-exception-arguments
                           (cons _%exn204488%_ '())))))))
  (define divide-by-zero-exception-procedure
    (lambda (_%exn204482%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204482%_))
          (let ((_%e204485%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204482%_ 'exception))))
            (if (macro-divide-by-zero-exception? _%e204485%_)
                (macro-divide-by-zero-exception-procedure _%e204485%_)
                (error '"not an instance"
                       'divide-by-zero-exception?
                       (cons 'divide-by-zero-exception-procedure
                             (cons _%e204485%_ '())))))
          (if (macro-divide-by-zero-exception? _%exn204482%_)
              (macro-divide-by-zero-exception-procedure _%exn204482%_)
              (error '"not an instance"
                     'divide-by-zero-exception?
                     (cons 'divide-by-zero-exception-procedure
                           (cons _%exn204482%_ '())))))))
  (define error-exception?
    (lambda (_%exn204478%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204478%_))
          (let ((_%e204480%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204478%_ 'exception))))
            (macro-error-exception? _%e204480%_))
          (macro-error-exception? _%exn204478%_))))
  (define error-exception-message
    (lambda (_%exn204474%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204474%_))
          (let ((_%e204476%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204474%_ 'exception))))
            (if (macro-error-exception? _%e204476%_)
                (macro-error-exception-message _%e204476%_)
                (error '"not an instance"
                       'error-exception?
                       (cons 'error-exception-message
                             (cons _%e204476%_ '())))))
          (if (macro-error-exception? _%exn204474%_)
              (macro-error-exception-message _%exn204474%_)
              (error '"not an instance"
                     'error-exception?
                     (cons 'error-exception-message
                           (cons _%exn204474%_ '())))))))
  (define error-exception-parameters
    (lambda (_%exn204468%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204468%_))
          (let ((_%e204471%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204468%_ 'exception))))
            (if (macro-error-exception? _%e204471%_)
                (macro-error-exception-parameters _%e204471%_)
                (error '"not an instance"
                       'error-exception?
                       (cons 'error-exception-parameters
                             (cons _%e204471%_ '())))))
          (if (macro-error-exception? _%exn204468%_)
              (macro-error-exception-parameters _%exn204468%_)
              (error '"not an instance"
                     'error-exception?
                     (cons 'error-exception-parameters
                           (cons _%exn204468%_ '())))))))
  (define expression-parsing-exception?
    (lambda (_%exn204464%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204464%_))
          (let ((_%e204466%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204464%_ 'exception))))
            (macro-expression-parsing-exception? _%e204466%_))
          (macro-expression-parsing-exception? _%exn204464%_))))
  (define expression-parsing-exception-kind
    (lambda (_%exn204460%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204460%_))
          (let ((_%e204462%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204460%_ 'exception))))
            (if (macro-expression-parsing-exception? _%e204462%_)
                (macro-expression-parsing-exception-kind _%e204462%_)
                (error '"not an instance"
                       'expression-parsing-exception?
                       (cons 'expression-parsing-exception-kind
                             (cons _%e204462%_ '())))))
          (if (macro-expression-parsing-exception? _%exn204460%_)
              (macro-expression-parsing-exception-kind _%exn204460%_)
              (error '"not an instance"
                     'expression-parsing-exception?
                     (cons 'expression-parsing-exception-kind
                           (cons _%exn204460%_ '())))))))
  (define expression-parsing-exception-parameters
    (lambda (_%exn204456%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204456%_))
          (let ((_%e204458%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204456%_ 'exception))))
            (if (macro-expression-parsing-exception? _%e204458%_)
                (macro-expression-parsing-exception-parameters _%e204458%_)
                (error '"not an instance"
                       'expression-parsing-exception?
                       (cons 'expression-parsing-exception-parameters
                             (cons _%e204458%_ '())))))
          (if (macro-expression-parsing-exception? _%exn204456%_)
              (macro-expression-parsing-exception-parameters _%exn204456%_)
              (error '"not an instance"
                     'expression-parsing-exception?
                     (cons 'expression-parsing-exception-parameters
                           (cons _%exn204456%_ '())))))))
  (define expression-parsing-exception-source
    (lambda (_%exn204450%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204450%_))
          (let ((_%e204453%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204450%_ 'exception))))
            (if (macro-expression-parsing-exception? _%e204453%_)
                (macro-expression-parsing-exception-source _%e204453%_)
                (error '"not an instance"
                       'expression-parsing-exception?
                       (cons 'expression-parsing-exception-source
                             (cons _%e204453%_ '())))))
          (if (macro-expression-parsing-exception? _%exn204450%_)
              (macro-expression-parsing-exception-source _%exn204450%_)
              (error '"not an instance"
                     'expression-parsing-exception?
                     (cons 'expression-parsing-exception-source
                           (cons _%exn204450%_ '())))))))
  (define file-exists-exception?
    (lambda (_%exn204446%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204446%_))
          (let ((_%e204448%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204446%_ 'exception))))
            (macro-file-exists-exception? _%e204448%_))
          (macro-file-exists-exception? _%exn204446%_))))
  (define file-exists-exception-arguments
    (lambda (_%exn204442%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204442%_))
          (let ((_%e204444%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204442%_ 'exception))))
            (if (macro-file-exists-exception? _%e204444%_)
                (macro-file-exists-exception-arguments _%e204444%_)
                (error '"not an instance"
                       'file-exists-exception?
                       (cons 'file-exists-exception-arguments
                             (cons _%e204444%_ '())))))
          (if (macro-file-exists-exception? _%exn204442%_)
              (macro-file-exists-exception-arguments _%exn204442%_)
              (error '"not an instance"
                     'file-exists-exception?
                     (cons 'file-exists-exception-arguments
                           (cons _%exn204442%_ '())))))))
  (define file-exists-exception-procedure
    (lambda (_%exn204436%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204436%_))
          (let ((_%e204439%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204436%_ 'exception))))
            (if (macro-file-exists-exception? _%e204439%_)
                (macro-file-exists-exception-procedure _%e204439%_)
                (error '"not an instance"
                       'file-exists-exception?
                       (cons 'file-exists-exception-procedure
                             (cons _%e204439%_ '())))))
          (if (macro-file-exists-exception? _%exn204436%_)
              (macro-file-exists-exception-procedure _%exn204436%_)
              (error '"not an instance"
                     'file-exists-exception?
                     (cons 'file-exists-exception-procedure
                           (cons _%exn204436%_ '())))))))
  (define fixnum-overflow-exception?
    (lambda (_%exn204432%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204432%_))
          (let ((_%e204434%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204432%_ 'exception))))
            (macro-fixnum-overflow-exception? _%e204434%_))
          (macro-fixnum-overflow-exception? _%exn204432%_))))
  (define fixnum-overflow-exception-arguments
    (lambda (_%exn204428%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204428%_))
          (let ((_%e204430%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204428%_ 'exception))))
            (if (macro-fixnum-overflow-exception? _%e204430%_)
                (macro-fixnum-overflow-exception-arguments _%e204430%_)
                (error '"not an instance"
                       'fixnum-overflow-exception?
                       (cons 'fixnum-overflow-exception-arguments
                             (cons _%e204430%_ '())))))
          (if (macro-fixnum-overflow-exception? _%exn204428%_)
              (macro-fixnum-overflow-exception-arguments _%exn204428%_)
              (error '"not an instance"
                     'fixnum-overflow-exception?
                     (cons 'fixnum-overflow-exception-arguments
                           (cons _%exn204428%_ '())))))))
  (define fixnum-overflow-exception-procedure
    (lambda (_%exn204422%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204422%_))
          (let ((_%e204425%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204422%_ 'exception))))
            (if (macro-fixnum-overflow-exception? _%e204425%_)
                (macro-fixnum-overflow-exception-procedure _%e204425%_)
                (error '"not an instance"
                       'fixnum-overflow-exception?
                       (cons 'fixnum-overflow-exception-procedure
                             (cons _%e204425%_ '())))))
          (if (macro-fixnum-overflow-exception? _%exn204422%_)
              (macro-fixnum-overflow-exception-procedure _%exn204422%_)
              (error '"not an instance"
                     'fixnum-overflow-exception?
                     (cons 'fixnum-overflow-exception-procedure
                           (cons _%exn204422%_ '())))))))
  (define heap-overflow-exception?
    (lambda (_%exn204416%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204416%_))
          (let ((_%e204419%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204416%_ 'exception))))
            (macro-heap-overflow-exception? _%e204419%_))
          (macro-heap-overflow-exception? _%exn204416%_))))
  (define inactive-thread-exception?
    (lambda (_%exn204412%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204412%_))
          (let ((_%e204414%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204412%_ 'exception))))
            (macro-inactive-thread-exception? _%e204414%_))
          (macro-inactive-thread-exception? _%exn204412%_))))
  (define inactive-thread-exception-arguments
    (lambda (_%exn204408%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204408%_))
          (let ((_%e204410%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204408%_ 'exception))))
            (if (macro-inactive-thread-exception? _%e204410%_)
                (macro-inactive-thread-exception-arguments _%e204410%_)
                (error '"not an instance"
                       'inactive-thread-exception?
                       (cons 'inactive-thread-exception-arguments
                             (cons _%e204410%_ '())))))
          (if (macro-inactive-thread-exception? _%exn204408%_)
              (macro-inactive-thread-exception-arguments _%exn204408%_)
              (error '"not an instance"
                     'inactive-thread-exception?
                     (cons 'inactive-thread-exception-arguments
                           (cons _%exn204408%_ '())))))))
  (define inactive-thread-exception-procedure
    (lambda (_%exn204402%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204402%_))
          (let ((_%e204405%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204402%_ 'exception))))
            (if (macro-inactive-thread-exception? _%e204405%_)
                (macro-inactive-thread-exception-procedure _%e204405%_)
                (error '"not an instance"
                       'inactive-thread-exception?
                       (cons 'inactive-thread-exception-procedure
                             (cons _%e204405%_ '())))))
          (if (macro-inactive-thread-exception? _%exn204402%_)
              (macro-inactive-thread-exception-procedure _%exn204402%_)
              (error '"not an instance"
                     'inactive-thread-exception?
                     (cons 'inactive-thread-exception-procedure
                           (cons _%exn204402%_ '())))))))
  (define initialized-thread-exception?
    (lambda (_%exn204398%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204398%_))
          (let ((_%e204400%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204398%_ 'exception))))
            (macro-initialized-thread-exception? _%e204400%_))
          (macro-initialized-thread-exception? _%exn204398%_))))
  (define initialized-thread-exception-arguments
    (lambda (_%exn204394%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204394%_))
          (let ((_%e204396%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204394%_ 'exception))))
            (if (macro-initialized-thread-exception? _%e204396%_)
                (macro-initialized-thread-exception-arguments _%e204396%_)
                (error '"not an instance"
                       'initialized-thread-exception?
                       (cons 'initialized-thread-exception-arguments
                             (cons _%e204396%_ '())))))
          (if (macro-initialized-thread-exception? _%exn204394%_)
              (macro-initialized-thread-exception-arguments _%exn204394%_)
              (error '"not an instance"
                     'initialized-thread-exception?
                     (cons 'initialized-thread-exception-arguments
                           (cons _%exn204394%_ '())))))))
  (define initialized-thread-exception-procedure
    (lambda (_%exn204388%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204388%_))
          (let ((_%e204391%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204388%_ 'exception))))
            (if (macro-initialized-thread-exception? _%e204391%_)
                (macro-initialized-thread-exception-procedure _%e204391%_)
                (error '"not an instance"
                       'initialized-thread-exception?
                       (cons 'initialized-thread-exception-procedure
                             (cons _%e204391%_ '())))))
          (if (macro-initialized-thread-exception? _%exn204388%_)
              (macro-initialized-thread-exception-procedure _%exn204388%_)
              (error '"not an instance"
                     'initialized-thread-exception?
                     (cons 'initialized-thread-exception-procedure
                           (cons _%exn204388%_ '())))))))
  (define invalid-hash-number-exception?
    (lambda (_%exn204384%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204384%_))
          (let ((_%e204386%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204384%_ 'exception))))
            (macro-invalid-hash-number-exception? _%e204386%_))
          (macro-invalid-hash-number-exception? _%exn204384%_))))
  (define invalid-hash-number-exception-arguments
    (lambda (_%exn204380%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204380%_))
          (let ((_%e204382%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204380%_ 'exception))))
            (if (macro-invalid-hash-number-exception? _%e204382%_)
                (macro-invalid-hash-number-exception-arguments _%e204382%_)
                (error '"not an instance"
                       'invalid-hash-number-exception?
                       (cons 'invalid-hash-number-exception-arguments
                             (cons _%e204382%_ '())))))
          (if (macro-invalid-hash-number-exception? _%exn204380%_)
              (macro-invalid-hash-number-exception-arguments _%exn204380%_)
              (error '"not an instance"
                     'invalid-hash-number-exception?
                     (cons 'invalid-hash-number-exception-arguments
                           (cons _%exn204380%_ '())))))))
  (define invalid-hash-number-exception-procedure
    (lambda (_%exn204374%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204374%_))
          (let ((_%e204377%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204374%_ 'exception))))
            (if (macro-invalid-hash-number-exception? _%e204377%_)
                (macro-invalid-hash-number-exception-procedure _%e204377%_)
                (error '"not an instance"
                       'invalid-hash-number-exception?
                       (cons 'invalid-hash-number-exception-procedure
                             (cons _%e204377%_ '())))))
          (if (macro-invalid-hash-number-exception? _%exn204374%_)
              (macro-invalid-hash-number-exception-procedure _%exn204374%_)
              (error '"not an instance"
                     'invalid-hash-number-exception?
                     (cons 'invalid-hash-number-exception-procedure
                           (cons _%exn204374%_ '())))))))
  (define invalid-utf8-encoding-exception?
    (lambda (_%exn204370%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204370%_))
          (let ((_%e204372%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204370%_ 'exception))))
            (macro-invalid-utf8-encoding-exception? _%e204372%_))
          (macro-invalid-utf8-encoding-exception? _%exn204370%_))))
  (define invalid-utf8-encoding-exception-arguments
    (lambda (_%exn204366%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204366%_))
          (let ((_%e204368%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204366%_ 'exception))))
            (if (macro-invalid-utf8-encoding-exception? _%e204368%_)
                (macro-invalid-utf8-encoding-exception-arguments _%e204368%_)
                (error '"not an instance"
                       'invalid-utf8-encoding-exception?
                       (cons 'invalid-utf8-encoding-exception-arguments
                             (cons _%e204368%_ '())))))
          (if (macro-invalid-utf8-encoding-exception? _%exn204366%_)
              (macro-invalid-utf8-encoding-exception-arguments _%exn204366%_)
              (error '"not an instance"
                     'invalid-utf8-encoding-exception?
                     (cons 'invalid-utf8-encoding-exception-arguments
                           (cons _%exn204366%_ '())))))))
  (define invalid-utf8-encoding-exception-procedure
    (lambda (_%exn204360%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204360%_))
          (let ((_%e204363%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204360%_ 'exception))))
            (if (macro-invalid-utf8-encoding-exception? _%e204363%_)
                (macro-invalid-utf8-encoding-exception-procedure _%e204363%_)
                (error '"not an instance"
                       'invalid-utf8-encoding-exception?
                       (cons 'invalid-utf8-encoding-exception-procedure
                             (cons _%e204363%_ '())))))
          (if (macro-invalid-utf8-encoding-exception? _%exn204360%_)
              (macro-invalid-utf8-encoding-exception-procedure _%exn204360%_)
              (error '"not an instance"
                     'invalid-utf8-encoding-exception?
                     (cons 'invalid-utf8-encoding-exception-procedure
                           (cons _%exn204360%_ '())))))))
  (define join-timeout-exception?
    (lambda (_%exn204356%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204356%_))
          (let ((_%e204358%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204356%_ 'exception))))
            (macro-join-timeout-exception? _%e204358%_))
          (macro-join-timeout-exception? _%exn204356%_))))
  (define join-timeout-exception-arguments
    (lambda (_%exn204352%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204352%_))
          (let ((_%e204354%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204352%_ 'exception))))
            (if (macro-join-timeout-exception? _%e204354%_)
                (macro-join-timeout-exception-arguments _%e204354%_)
                (error '"not an instance"
                       'join-timeout-exception?
                       (cons 'join-timeout-exception-arguments
                             (cons _%e204354%_ '())))))
          (if (macro-join-timeout-exception? _%exn204352%_)
              (macro-join-timeout-exception-arguments _%exn204352%_)
              (error '"not an instance"
                     'join-timeout-exception?
                     (cons 'join-timeout-exception-arguments
                           (cons _%exn204352%_ '())))))))
  (define join-timeout-exception-procedure
    (lambda (_%exn204346%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204346%_))
          (let ((_%e204349%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204346%_ 'exception))))
            (if (macro-join-timeout-exception? _%e204349%_)
                (macro-join-timeout-exception-procedure _%e204349%_)
                (error '"not an instance"
                       'join-timeout-exception?
                       (cons 'join-timeout-exception-procedure
                             (cons _%e204349%_ '())))))
          (if (macro-join-timeout-exception? _%exn204346%_)
              (macro-join-timeout-exception-procedure _%exn204346%_)
              (error '"not an instance"
                     'join-timeout-exception?
                     (cons 'join-timeout-exception-procedure
                           (cons _%exn204346%_ '())))))))
  (define keyword-expected-exception?
    (lambda (_%exn204342%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204342%_))
          (let ((_%e204344%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204342%_ 'exception))))
            (macro-keyword-expected-exception? _%e204344%_))
          (macro-keyword-expected-exception? _%exn204342%_))))
  (define keyword-expected-exception-arguments
    (lambda (_%exn204338%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204338%_))
          (let ((_%e204340%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204338%_ 'exception))))
            (if (macro-keyword-expected-exception? _%e204340%_)
                (macro-keyword-expected-exception-arguments _%e204340%_)
                (error '"not an instance"
                       'keyword-expected-exception?
                       (cons 'keyword-expected-exception-arguments
                             (cons _%e204340%_ '())))))
          (if (macro-keyword-expected-exception? _%exn204338%_)
              (macro-keyword-expected-exception-arguments _%exn204338%_)
              (error '"not an instance"
                     'keyword-expected-exception?
                     (cons 'keyword-expected-exception-arguments
                           (cons _%exn204338%_ '())))))))
  (define keyword-expected-exception-procedure
    (lambda (_%exn204332%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204332%_))
          (let ((_%e204335%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204332%_ 'exception))))
            (if (macro-keyword-expected-exception? _%e204335%_)
                (macro-keyword-expected-exception-procedure _%e204335%_)
                (error '"not an instance"
                       'keyword-expected-exception?
                       (cons 'keyword-expected-exception-procedure
                             (cons _%e204335%_ '())))))
          (if (macro-keyword-expected-exception? _%exn204332%_)
              (macro-keyword-expected-exception-procedure _%exn204332%_)
              (error '"not an instance"
                     'keyword-expected-exception?
                     (cons 'keyword-expected-exception-procedure
                           (cons _%exn204332%_ '())))))))
  (define length-mismatch-exception?
    (lambda (_%exn204328%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204328%_))
          (let ((_%e204330%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204328%_ 'exception))))
            (macro-length-mismatch-exception? _%e204330%_))
          (macro-length-mismatch-exception? _%exn204328%_))))
  (define length-mismatch-exception-arg-id
    (lambda (_%exn204324%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204324%_))
          (let ((_%e204326%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204324%_ 'exception))))
            (if (macro-length-mismatch-exception? _%e204326%_)
                (macro-length-mismatch-exception-arg-id _%e204326%_)
                (error '"not an instance"
                       'length-mismatch-exception?
                       (cons 'length-mismatch-exception-arg-id
                             (cons _%e204326%_ '())))))
          (if (macro-length-mismatch-exception? _%exn204324%_)
              (macro-length-mismatch-exception-arg-id _%exn204324%_)
              (error '"not an instance"
                     'length-mismatch-exception?
                     (cons 'length-mismatch-exception-arg-id
                           (cons _%exn204324%_ '())))))))
  (define length-mismatch-exception-arguments
    (lambda (_%exn204320%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204320%_))
          (let ((_%e204322%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204320%_ 'exception))))
            (if (macro-length-mismatch-exception? _%e204322%_)
                (macro-length-mismatch-exception-arguments _%e204322%_)
                (error '"not an instance"
                       'length-mismatch-exception?
                       (cons 'length-mismatch-exception-arguments
                             (cons _%e204322%_ '())))))
          (if (macro-length-mismatch-exception? _%exn204320%_)
              (macro-length-mismatch-exception-arguments _%exn204320%_)
              (error '"not an instance"
                     'length-mismatch-exception?
                     (cons 'length-mismatch-exception-arguments
                           (cons _%exn204320%_ '())))))))
  (define length-mismatch-exception-procedure
    (lambda (_%exn204314%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204314%_))
          (let ((_%e204317%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204314%_ 'exception))))
            (if (macro-length-mismatch-exception? _%e204317%_)
                (macro-length-mismatch-exception-procedure _%e204317%_)
                (error '"not an instance"
                       'length-mismatch-exception?
                       (cons 'length-mismatch-exception-procedure
                             (cons _%e204317%_ '())))))
          (if (macro-length-mismatch-exception? _%exn204314%_)
              (macro-length-mismatch-exception-procedure _%exn204314%_)
              (error '"not an instance"
                     'length-mismatch-exception?
                     (cons 'length-mismatch-exception-procedure
                           (cons _%exn204314%_ '())))))))
  (define mailbox-receive-timeout-exception?
    (lambda (_%exn204310%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204310%_))
          (let ((_%e204312%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204310%_ 'exception))))
            (macro-mailbox-receive-timeout-exception? _%e204312%_))
          (macro-mailbox-receive-timeout-exception? _%exn204310%_))))
  (define mailbox-receive-timeout-exception-arguments
    (lambda (_%exn204306%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204306%_))
          (let ((_%e204308%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204306%_ 'exception))))
            (if (macro-mailbox-receive-timeout-exception? _%e204308%_)
                (macro-mailbox-receive-timeout-exception-arguments _%e204308%_)
                (error '"not an instance"
                       'mailbox-receive-timeout-exception?
                       (cons 'mailbox-receive-timeout-exception-arguments
                             (cons _%e204308%_ '())))))
          (if (macro-mailbox-receive-timeout-exception? _%exn204306%_)
              (macro-mailbox-receive-timeout-exception-arguments _%exn204306%_)
              (error '"not an instance"
                     'mailbox-receive-timeout-exception?
                     (cons 'mailbox-receive-timeout-exception-arguments
                           (cons _%exn204306%_ '())))))))
  (define mailbox-receive-timeout-exception-procedure
    (lambda (_%exn204300%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204300%_))
          (let ((_%e204303%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204300%_ 'exception))))
            (if (macro-mailbox-receive-timeout-exception? _%e204303%_)
                (macro-mailbox-receive-timeout-exception-procedure _%e204303%_)
                (error '"not an instance"
                       'mailbox-receive-timeout-exception?
                       (cons 'mailbox-receive-timeout-exception-procedure
                             (cons _%e204303%_ '())))))
          (if (macro-mailbox-receive-timeout-exception? _%exn204300%_)
              (macro-mailbox-receive-timeout-exception-procedure _%exn204300%_)
              (error '"not an instance"
                     'mailbox-receive-timeout-exception?
                     (cons 'mailbox-receive-timeout-exception-procedure
                           (cons _%exn204300%_ '())))))))
  (define module-not-found-exception?
    (lambda (_%exn204296%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204296%_))
          (let ((_%e204298%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204296%_ 'exception))))
            (macro-module-not-found-exception? _%e204298%_))
          (macro-module-not-found-exception? _%exn204296%_))))
  (define module-not-found-exception-arguments
    (lambda (_%exn204292%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204292%_))
          (let ((_%e204294%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204292%_ 'exception))))
            (if (macro-module-not-found-exception? _%e204294%_)
                (macro-module-not-found-exception-arguments _%e204294%_)
                (error '"not an instance"
                       'module-not-found-exception?
                       (cons 'module-not-found-exception-arguments
                             (cons _%e204294%_ '())))))
          (if (macro-module-not-found-exception? _%exn204292%_)
              (macro-module-not-found-exception-arguments _%exn204292%_)
              (error '"not an instance"
                     'module-not-found-exception?
                     (cons 'module-not-found-exception-arguments
                           (cons _%exn204292%_ '())))))))
  (define module-not-found-exception-procedure
    (lambda (_%exn204286%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204286%_))
          (let ((_%e204289%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204286%_ 'exception))))
            (if (macro-module-not-found-exception? _%e204289%_)
                (macro-module-not-found-exception-procedure _%e204289%_)
                (error '"not an instance"
                       'module-not-found-exception?
                       (cons 'module-not-found-exception-procedure
                             (cons _%e204289%_ '())))))
          (if (macro-module-not-found-exception? _%exn204286%_)
              (macro-module-not-found-exception-procedure _%exn204286%_)
              (error '"not an instance"
                     'module-not-found-exception?
                     (cons 'module-not-found-exception-procedure
                           (cons _%exn204286%_ '())))))))
  (define multiple-c-return-exception?
    (lambda (_%exn204280%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204280%_))
          (let ((_%e204283%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204280%_ 'exception))))
            (macro-multiple-c-return-exception? _%e204283%_))
          (macro-multiple-c-return-exception? _%exn204280%_))))
  (define no-such-file-or-directory-exception?
    (lambda (_%exn204276%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204276%_))
          (let ((_%e204278%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204276%_ 'exception))))
            (macro-no-such-file-or-directory-exception? _%e204278%_))
          (macro-no-such-file-or-directory-exception? _%exn204276%_))))
  (define no-such-file-or-directory-exception-arguments
    (lambda (_%exn204272%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204272%_))
          (let ((_%e204274%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204272%_ 'exception))))
            (if (macro-no-such-file-or-directory-exception? _%e204274%_)
                (macro-no-such-file-or-directory-exception-arguments
                 _%e204274%_)
                (error '"not an instance"
                       'no-such-file-or-directory-exception?
                       (cons 'no-such-file-or-directory-exception-arguments
                             (cons _%e204274%_ '())))))
          (if (macro-no-such-file-or-directory-exception? _%exn204272%_)
              (macro-no-such-file-or-directory-exception-arguments
               _%exn204272%_)
              (error '"not an instance"
                     'no-such-file-or-directory-exception?
                     (cons 'no-such-file-or-directory-exception-arguments
                           (cons _%exn204272%_ '())))))))
  (define no-such-file-or-directory-exception-procedure
    (lambda (_%exn204266%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204266%_))
          (let ((_%e204269%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204266%_ 'exception))))
            (if (macro-no-such-file-or-directory-exception? _%e204269%_)
                (macro-no-such-file-or-directory-exception-procedure
                 _%e204269%_)
                (error '"not an instance"
                       'no-such-file-or-directory-exception?
                       (cons 'no-such-file-or-directory-exception-procedure
                             (cons _%e204269%_ '())))))
          (if (macro-no-such-file-or-directory-exception? _%exn204266%_)
              (macro-no-such-file-or-directory-exception-procedure
               _%exn204266%_)
              (error '"not an instance"
                     'no-such-file-or-directory-exception?
                     (cons 'no-such-file-or-directory-exception-procedure
                           (cons _%exn204266%_ '())))))))
  (define noncontinuable-exception?
    (lambda (_%exn204262%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204262%_))
          (let ((_%e204264%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204262%_ 'exception))))
            (macro-noncontinuable-exception? _%e204264%_))
          (macro-noncontinuable-exception? _%exn204262%_))))
  (define noncontinuable-exception-reason
    (lambda (_%exn204256%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204256%_))
          (let ((_%e204259%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204256%_ 'exception))))
            (if (macro-noncontinuable-exception? _%e204259%_)
                (macro-noncontinuable-exception-reason _%e204259%_)
                (error '"not an instance"
                       'noncontinuable-exception?
                       (cons 'noncontinuable-exception-reason
                             (cons _%e204259%_ '())))))
          (if (macro-noncontinuable-exception? _%exn204256%_)
              (macro-noncontinuable-exception-reason _%exn204256%_)
              (error '"not an instance"
                     'noncontinuable-exception?
                     (cons 'noncontinuable-exception-reason
                           (cons _%exn204256%_ '())))))))
  (define nonempty-input-port-character-buffer-exception?
    (lambda (_%exn204252%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204252%_))
          (let ((_%e204254%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204252%_ 'exception))))
            (macro-nonempty-input-port-character-buffer-exception?
             _%e204254%_))
          (macro-nonempty-input-port-character-buffer-exception?
           _%exn204252%_))))
  (define nonempty-input-port-character-buffer-exception-arguments
    (lambda (_%exn204248%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204248%_))
          (let ((_%e204250%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204248%_ 'exception))))
            (if (macro-nonempty-input-port-character-buffer-exception?
                 _%e204250%_)
                (macro-nonempty-input-port-character-buffer-exception-arguments
                 _%e204250%_)
                (error '"not an instance"
                       'nonempty-input-port-character-buffer-exception?
                       (cons 'nonempty-input-port-character-buffer-exception-arguments
                             (cons _%e204250%_ '())))))
          (if (macro-nonempty-input-port-character-buffer-exception?
               _%exn204248%_)
              (macro-nonempty-input-port-character-buffer-exception-arguments
               _%exn204248%_)
              (error '"not an instance"
                     'nonempty-input-port-character-buffer-exception?
                     (cons 'nonempty-input-port-character-buffer-exception-arguments
                           (cons _%exn204248%_ '())))))))
  (define nonempty-input-port-character-buffer-exception-procedure
    (lambda (_%exn204242%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204242%_))
          (let ((_%e204245%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204242%_ 'exception))))
            (if (macro-nonempty-input-port-character-buffer-exception?
                 _%e204245%_)
                (macro-nonempty-input-port-character-buffer-exception-procedure
                 _%e204245%_)
                (error '"not an instance"
                       'nonempty-input-port-character-buffer-exception?
                       (cons 'nonempty-input-port-character-buffer-exception-procedure
                             (cons _%e204245%_ '())))))
          (if (macro-nonempty-input-port-character-buffer-exception?
               _%exn204242%_)
              (macro-nonempty-input-port-character-buffer-exception-procedure
               _%exn204242%_)
              (error '"not an instance"
                     'nonempty-input-port-character-buffer-exception?
                     (cons 'nonempty-input-port-character-buffer-exception-procedure
                           (cons _%exn204242%_ '())))))))
  (define nonprocedure-operator-exception?
    (lambda (_%exn204238%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204238%_))
          (let ((_%e204240%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204238%_ 'exception))))
            (macro-nonprocedure-operator-exception? _%e204240%_))
          (macro-nonprocedure-operator-exception? _%exn204238%_))))
  (define nonprocedure-operator-exception-arguments
    (lambda (_%exn204234%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204234%_))
          (let ((_%e204236%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204234%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e204236%_)
                (macro-nonprocedure-operator-exception-arguments _%e204236%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-arguments
                             (cons _%e204236%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn204234%_)
              (macro-nonprocedure-operator-exception-arguments _%exn204234%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-arguments
                           (cons _%exn204234%_ '())))))))
  (define nonprocedure-operator-exception-code
    (lambda (_%exn204230%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204230%_))
          (let ((_%e204232%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204230%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e204232%_)
                (macro-nonprocedure-operator-exception-code _%e204232%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-code
                             (cons _%e204232%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn204230%_)
              (macro-nonprocedure-operator-exception-code _%exn204230%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-code
                           (cons _%exn204230%_ '())))))))
  (define nonprocedure-operator-exception-operator
    (lambda (_%exn204226%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204226%_))
          (let ((_%e204228%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204226%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e204228%_)
                (macro-nonprocedure-operator-exception-operator _%e204228%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-operator
                             (cons _%e204228%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn204226%_)
              (macro-nonprocedure-operator-exception-operator _%exn204226%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-operator
                           (cons _%exn204226%_ '())))))))
  (define nonprocedure-operator-exception-rte
    (lambda (_%exn204220%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204220%_))
          (let ((_%e204223%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204220%_ 'exception))))
            (if (macro-nonprocedure-operator-exception? _%e204223%_)
                (macro-nonprocedure-operator-exception-rte _%e204223%_)
                (error '"not an instance"
                       'nonprocedure-operator-exception?
                       (cons 'nonprocedure-operator-exception-rte
                             (cons _%e204223%_ '())))))
          (if (macro-nonprocedure-operator-exception? _%exn204220%_)
              (macro-nonprocedure-operator-exception-rte _%exn204220%_)
              (error '"not an instance"
                     'nonprocedure-operator-exception?
                     (cons 'nonprocedure-operator-exception-rte
                           (cons _%exn204220%_ '())))))))
  (define not-in-compilation-context-exception?
    (lambda (_%exn204216%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204216%_))
          (let ((_%e204218%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204216%_ 'exception))))
            (macro-not-in-compilation-context-exception? _%e204218%_))
          (macro-not-in-compilation-context-exception? _%exn204216%_))))
  (define not-in-compilation-context-exception-arguments
    (lambda (_%exn204212%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204212%_))
          (let ((_%e204214%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204212%_ 'exception))))
            (if (macro-not-in-compilation-context-exception? _%e204214%_)
                (macro-not-in-compilation-context-exception-arguments
                 _%e204214%_)
                (error '"not an instance"
                       'not-in-compilation-context-exception?
                       (cons 'not-in-compilation-context-exception-arguments
                             (cons _%e204214%_ '())))))
          (if (macro-not-in-compilation-context-exception? _%exn204212%_)
              (macro-not-in-compilation-context-exception-arguments
               _%exn204212%_)
              (error '"not an instance"
                     'not-in-compilation-context-exception?
                     (cons 'not-in-compilation-context-exception-arguments
                           (cons _%exn204212%_ '())))))))
  (define not-in-compilation-context-exception-procedure
    (lambda (_%exn204206%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204206%_))
          (let ((_%e204209%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204206%_ 'exception))))
            (if (macro-not-in-compilation-context-exception? _%e204209%_)
                (macro-not-in-compilation-context-exception-procedure
                 _%e204209%_)
                (error '"not an instance"
                       'not-in-compilation-context-exception?
                       (cons 'not-in-compilation-context-exception-procedure
                             (cons _%e204209%_ '())))))
          (if (macro-not-in-compilation-context-exception? _%exn204206%_)
              (macro-not-in-compilation-context-exception-procedure
               _%exn204206%_)
              (error '"not an instance"
                     'not-in-compilation-context-exception?
                     (cons 'not-in-compilation-context-exception-procedure
                           (cons _%exn204206%_ '())))))))
  (define number-of-arguments-limit-exception?
    (lambda (_%exn204202%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204202%_))
          (let ((_%e204204%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204202%_ 'exception))))
            (macro-number-of-arguments-limit-exception? _%e204204%_))
          (macro-number-of-arguments-limit-exception? _%exn204202%_))))
  (define number-of-arguments-limit-exception-arguments
    (lambda (_%exn204198%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204198%_))
          (let ((_%e204200%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204198%_ 'exception))))
            (if (macro-number-of-arguments-limit-exception? _%e204200%_)
                (macro-number-of-arguments-limit-exception-arguments
                 _%e204200%_)
                (error '"not an instance"
                       'number-of-arguments-limit-exception?
                       (cons 'number-of-arguments-limit-exception-arguments
                             (cons _%e204200%_ '())))))
          (if (macro-number-of-arguments-limit-exception? _%exn204198%_)
              (macro-number-of-arguments-limit-exception-arguments
               _%exn204198%_)
              (error '"not an instance"
                     'number-of-arguments-limit-exception?
                     (cons 'number-of-arguments-limit-exception-arguments
                           (cons _%exn204198%_ '())))))))
  (define number-of-arguments-limit-exception-procedure
    (lambda (_%exn204192%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204192%_))
          (let ((_%e204195%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204192%_ 'exception))))
            (if (macro-number-of-arguments-limit-exception? _%e204195%_)
                (macro-number-of-arguments-limit-exception-procedure
                 _%e204195%_)
                (error '"not an instance"
                       'number-of-arguments-limit-exception?
                       (cons 'number-of-arguments-limit-exception-procedure
                             (cons _%e204195%_ '())))))
          (if (macro-number-of-arguments-limit-exception? _%exn204192%_)
              (macro-number-of-arguments-limit-exception-procedure
               _%exn204192%_)
              (error '"not an instance"
                     'number-of-arguments-limit-exception?
                     (cons 'number-of-arguments-limit-exception-procedure
                           (cons _%exn204192%_ '())))))))
  (define os-exception?
    (lambda (_%exn204188%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204188%_))
          (let ((_%e204190%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204188%_ 'exception))))
            (macro-os-exception? _%e204190%_))
          (macro-os-exception? _%exn204188%_))))
  (define os-exception-arguments
    (lambda (_%exn204184%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204184%_))
          (let ((_%e204186%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204184%_ 'exception))))
            (if (macro-os-exception? _%e204186%_)
                (macro-os-exception-arguments _%e204186%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-arguments (cons _%e204186%_ '())))))
          (if (macro-os-exception? _%exn204184%_)
              (macro-os-exception-arguments _%exn204184%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-arguments
                           (cons _%exn204184%_ '())))))))
  (define os-exception-code
    (lambda (_%exn204180%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204180%_))
          (let ((_%e204182%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204180%_ 'exception))))
            (if (macro-os-exception? _%e204182%_)
                (macro-os-exception-code _%e204182%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-code (cons _%e204182%_ '())))))
          (if (macro-os-exception? _%exn204180%_)
              (macro-os-exception-code _%exn204180%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-code (cons _%exn204180%_ '())))))))
  (define os-exception-message
    (lambda (_%exn204176%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204176%_))
          (let ((_%e204178%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204176%_ 'exception))))
            (if (macro-os-exception? _%e204178%_)
                (macro-os-exception-message _%e204178%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-message (cons _%e204178%_ '())))))
          (if (macro-os-exception? _%exn204176%_)
              (macro-os-exception-message _%exn204176%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-message (cons _%exn204176%_ '())))))))
  (define os-exception-procedure
    (lambda (_%exn204170%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204170%_))
          (let ((_%e204173%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204170%_ 'exception))))
            (if (macro-os-exception? _%e204173%_)
                (macro-os-exception-procedure _%e204173%_)
                (error '"not an instance"
                       'os-exception?
                       (cons 'os-exception-procedure (cons _%e204173%_ '())))))
          (if (macro-os-exception? _%exn204170%_)
              (macro-os-exception-procedure _%exn204170%_)
              (error '"not an instance"
                     'os-exception?
                     (cons 'os-exception-procedure
                           (cons _%exn204170%_ '())))))))
  (define permission-denied-exception?
    (lambda (_%exn204166%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204166%_))
          (let ((_%e204168%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204166%_ 'exception))))
            (macro-permission-denied-exception? _%e204168%_))
          (macro-permission-denied-exception? _%exn204166%_))))
  (define permission-denied-exception-arguments
    (lambda (_%exn204162%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204162%_))
          (let ((_%e204164%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204162%_ 'exception))))
            (if (macro-permission-denied-exception? _%e204164%_)
                (macro-permission-denied-exception-arguments _%e204164%_)
                (error '"not an instance"
                       'permission-denied-exception?
                       (cons 'permission-denied-exception-arguments
                             (cons _%e204164%_ '())))))
          (if (macro-permission-denied-exception? _%exn204162%_)
              (macro-permission-denied-exception-arguments _%exn204162%_)
              (error '"not an instance"
                     'permission-denied-exception?
                     (cons 'permission-denied-exception-arguments
                           (cons _%exn204162%_ '())))))))
  (define permission-denied-exception-procedure
    (lambda (_%exn204156%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204156%_))
          (let ((_%e204159%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204156%_ 'exception))))
            (if (macro-permission-denied-exception? _%e204159%_)
                (macro-permission-denied-exception-procedure _%e204159%_)
                (error '"not an instance"
                       'permission-denied-exception?
                       (cons 'permission-denied-exception-procedure
                             (cons _%e204159%_ '())))))
          (if (macro-permission-denied-exception? _%exn204156%_)
              (macro-permission-denied-exception-procedure _%exn204156%_)
              (error '"not an instance"
                     'permission-denied-exception?
                     (cons 'permission-denied-exception-procedure
                           (cons _%exn204156%_ '())))))))
  (define range-exception?
    (lambda (_%exn204152%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204152%_))
          (let ((_%e204154%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204152%_ 'exception))))
            (macro-range-exception? _%e204154%_))
          (macro-range-exception? _%exn204152%_))))
  (define range-exception-arg-id
    (lambda (_%exn204148%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204148%_))
          (let ((_%e204150%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204148%_ 'exception))))
            (if (macro-range-exception? _%e204150%_)
                (macro-range-exception-arg-id _%e204150%_)
                (error '"not an instance"
                       'range-exception?
                       (cons 'range-exception-arg-id (cons _%e204150%_ '())))))
          (if (macro-range-exception? _%exn204148%_)
              (macro-range-exception-arg-id _%exn204148%_)
              (error '"not an instance"
                     'range-exception?
                     (cons 'range-exception-arg-id
                           (cons _%exn204148%_ '())))))))
  (define range-exception-arguments
    (lambda (_%exn204144%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204144%_))
          (let ((_%e204146%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204144%_ 'exception))))
            (if (macro-range-exception? _%e204146%_)
                (macro-range-exception-arguments _%e204146%_)
                (error '"not an instance"
                       'range-exception?
                       (cons 'range-exception-arguments
                             (cons _%e204146%_ '())))))
          (if (macro-range-exception? _%exn204144%_)
              (macro-range-exception-arguments _%exn204144%_)
              (error '"not an instance"
                     'range-exception?
                     (cons 'range-exception-arguments
                           (cons _%exn204144%_ '())))))))
  (define range-exception-procedure
    (lambda (_%exn204138%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204138%_))
          (let ((_%e204141%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204138%_ 'exception))))
            (if (macro-range-exception? _%e204141%_)
                (macro-range-exception-procedure _%e204141%_)
                (error '"not an instance"
                       'range-exception?
                       (cons 'range-exception-procedure
                             (cons _%e204141%_ '())))))
          (if (macro-range-exception? _%exn204138%_)
              (macro-range-exception-procedure _%exn204138%_)
              (error '"not an instance"
                     'range-exception?
                     (cons 'range-exception-procedure
                           (cons _%exn204138%_ '())))))))
  (define rpc-remote-error-exception?
    (lambda (_%exn204134%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204134%_))
          (let ((_%e204136%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204134%_ 'exception))))
            (macro-rpc-remote-error-exception? _%e204136%_))
          (macro-rpc-remote-error-exception? _%exn204134%_))))
  (define rpc-remote-error-exception-arguments
    (lambda (_%exn204130%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204130%_))
          (let ((_%e204132%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204130%_ 'exception))))
            (if (macro-rpc-remote-error-exception? _%e204132%_)
                (macro-rpc-remote-error-exception-arguments _%e204132%_)
                (error '"not an instance"
                       'rpc-remote-error-exception?
                       (cons 'rpc-remote-error-exception-arguments
                             (cons _%e204132%_ '())))))
          (if (macro-rpc-remote-error-exception? _%exn204130%_)
              (macro-rpc-remote-error-exception-arguments _%exn204130%_)
              (error '"not an instance"
                     'rpc-remote-error-exception?
                     (cons 'rpc-remote-error-exception-arguments
                           (cons _%exn204130%_ '())))))))
  (define rpc-remote-error-exception-message
    (lambda (_%exn204126%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204126%_))
          (let ((_%e204128%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204126%_ 'exception))))
            (if (macro-rpc-remote-error-exception? _%e204128%_)
                (macro-rpc-remote-error-exception-message _%e204128%_)
                (error '"not an instance"
                       'rpc-remote-error-exception?
                       (cons 'rpc-remote-error-exception-message
                             (cons _%e204128%_ '())))))
          (if (macro-rpc-remote-error-exception? _%exn204126%_)
              (macro-rpc-remote-error-exception-message _%exn204126%_)
              (error '"not an instance"
                     'rpc-remote-error-exception?
                     (cons 'rpc-remote-error-exception-message
                           (cons _%exn204126%_ '())))))))
  (define rpc-remote-error-exception-procedure
    (lambda (_%exn204120%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204120%_))
          (let ((_%e204123%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204120%_ 'exception))))
            (if (macro-rpc-remote-error-exception? _%e204123%_)
                (macro-rpc-remote-error-exception-procedure _%e204123%_)
                (error '"not an instance"
                       'rpc-remote-error-exception?
                       (cons 'rpc-remote-error-exception-procedure
                             (cons _%e204123%_ '())))))
          (if (macro-rpc-remote-error-exception? _%exn204120%_)
              (macro-rpc-remote-error-exception-procedure _%exn204120%_)
              (error '"not an instance"
                     'rpc-remote-error-exception?
                     (cons 'rpc-remote-error-exception-procedure
                           (cons _%exn204120%_ '())))))))
  (define scheduler-exception?
    (lambda (_%exn204116%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204116%_))
          (let ((_%e204118%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204116%_ 'exception))))
            (macro-scheduler-exception? _%e204118%_))
          (macro-scheduler-exception? _%exn204116%_))))
  (define scheduler-exception-reason
    (lambda (_%exn204110%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204110%_))
          (let ((_%e204113%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204110%_ 'exception))))
            (if (macro-scheduler-exception? _%e204113%_)
                (macro-scheduler-exception-reason _%e204113%_)
                (error '"not an instance"
                       'scheduler-exception?
                       (cons 'scheduler-exception-reason
                             (cons _%e204113%_ '())))))
          (if (macro-scheduler-exception? _%exn204110%_)
              (macro-scheduler-exception-reason _%exn204110%_)
              (error '"not an instance"
                     'scheduler-exception?
                     (cons 'scheduler-exception-reason
                           (cons _%exn204110%_ '())))))))
  (define sfun-conversion-exception?
    (lambda (_%exn204106%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204106%_))
          (let ((_%e204108%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204106%_ 'exception))))
            (macro-sfun-conversion-exception? _%e204108%_))
          (macro-sfun-conversion-exception? _%exn204106%_))))
  (define sfun-conversion-exception-arguments
    (lambda (_%exn204102%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204102%_))
          (let ((_%e204104%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204102%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e204104%_)
                (macro-sfun-conversion-exception-arguments _%e204104%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-arguments
                             (cons _%e204104%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn204102%_)
              (macro-sfun-conversion-exception-arguments _%exn204102%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-arguments
                           (cons _%exn204102%_ '())))))))
  (define sfun-conversion-exception-code
    (lambda (_%exn204098%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204098%_))
          (let ((_%e204100%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204098%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e204100%_)
                (macro-sfun-conversion-exception-code _%e204100%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-code
                             (cons _%e204100%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn204098%_)
              (macro-sfun-conversion-exception-code _%exn204098%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-code
                           (cons _%exn204098%_ '())))))))
  (define sfun-conversion-exception-message
    (lambda (_%exn204094%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204094%_))
          (let ((_%e204096%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204094%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e204096%_)
                (macro-sfun-conversion-exception-message _%e204096%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-message
                             (cons _%e204096%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn204094%_)
              (macro-sfun-conversion-exception-message _%exn204094%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-message
                           (cons _%exn204094%_ '())))))))
  (define sfun-conversion-exception-procedure
    (lambda (_%exn204088%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204088%_))
          (let ((_%e204091%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204088%_ 'exception))))
            (if (macro-sfun-conversion-exception? _%e204091%_)
                (macro-sfun-conversion-exception-procedure _%e204091%_)
                (error '"not an instance"
                       'sfun-conversion-exception?
                       (cons 'sfun-conversion-exception-procedure
                             (cons _%e204091%_ '())))))
          (if (macro-sfun-conversion-exception? _%exn204088%_)
              (macro-sfun-conversion-exception-procedure _%exn204088%_)
              (error '"not an instance"
                     'sfun-conversion-exception?
                     (cons 'sfun-conversion-exception-procedure
                           (cons _%exn204088%_ '())))))))
  (define stack-overflow-exception?
    (lambda (_%exn204082%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204082%_))
          (let ((_%e204085%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204082%_ 'exception))))
            (macro-stack-overflow-exception? _%e204085%_))
          (macro-stack-overflow-exception? _%exn204082%_))))
  (define started-thread-exception?
    (lambda (_%exn204078%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204078%_))
          (let ((_%e204080%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204078%_ 'exception))))
            (macro-started-thread-exception? _%e204080%_))
          (macro-started-thread-exception? _%exn204078%_))))
  (define started-thread-exception-arguments
    (lambda (_%exn204074%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204074%_))
          (let ((_%e204076%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204074%_ 'exception))))
            (if (macro-started-thread-exception? _%e204076%_)
                (macro-started-thread-exception-arguments _%e204076%_)
                (error '"not an instance"
                       'started-thread-exception?
                       (cons 'started-thread-exception-arguments
                             (cons _%e204076%_ '())))))
          (if (macro-started-thread-exception? _%exn204074%_)
              (macro-started-thread-exception-arguments _%exn204074%_)
              (error '"not an instance"
                     'started-thread-exception?
                     (cons 'started-thread-exception-arguments
                           (cons _%exn204074%_ '())))))))
  (define started-thread-exception-procedure
    (lambda (_%exn204068%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204068%_))
          (let ((_%e204071%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204068%_ 'exception))))
            (if (macro-started-thread-exception? _%e204071%_)
                (macro-started-thread-exception-procedure _%e204071%_)
                (error '"not an instance"
                       'started-thread-exception?
                       (cons 'started-thread-exception-procedure
                             (cons _%e204071%_ '())))))
          (if (macro-started-thread-exception? _%exn204068%_)
              (macro-started-thread-exception-procedure _%exn204068%_)
              (error '"not an instance"
                     'started-thread-exception?
                     (cons 'started-thread-exception-procedure
                           (cons _%exn204068%_ '())))))))
  (define terminated-thread-exception?
    (lambda (_%exn204064%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204064%_))
          (let ((_%e204066%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204064%_ 'exception))))
            (macro-terminated-thread-exception? _%e204066%_))
          (macro-terminated-thread-exception? _%exn204064%_))))
  (define terminated-thread-exception-arguments
    (lambda (_%exn204060%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204060%_))
          (let ((_%e204062%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204060%_ 'exception))))
            (if (macro-terminated-thread-exception? _%e204062%_)
                (macro-terminated-thread-exception-arguments _%e204062%_)
                (error '"not an instance"
                       'terminated-thread-exception?
                       (cons 'terminated-thread-exception-arguments
                             (cons _%e204062%_ '())))))
          (if (macro-terminated-thread-exception? _%exn204060%_)
              (macro-terminated-thread-exception-arguments _%exn204060%_)
              (error '"not an instance"
                     'terminated-thread-exception?
                     (cons 'terminated-thread-exception-arguments
                           (cons _%exn204060%_ '())))))))
  (define terminated-thread-exception-procedure
    (lambda (_%exn204054%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204054%_))
          (let ((_%e204057%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204054%_ 'exception))))
            (if (macro-terminated-thread-exception? _%e204057%_)
                (macro-terminated-thread-exception-procedure _%e204057%_)
                (error '"not an instance"
                       'terminated-thread-exception?
                       (cons 'terminated-thread-exception-procedure
                             (cons _%e204057%_ '())))))
          (if (macro-terminated-thread-exception? _%exn204054%_)
              (macro-terminated-thread-exception-procedure _%exn204054%_)
              (error '"not an instance"
                     'terminated-thread-exception?
                     (cons 'terminated-thread-exception-procedure
                           (cons _%exn204054%_ '())))))))
  (define type-exception?
    (lambda (_%exn204050%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204050%_))
          (let ((_%e204052%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204050%_ 'exception))))
            (macro-type-exception? _%e204052%_))
          (macro-type-exception? _%exn204050%_))))
  (define type-exception-arg-id
    (lambda (_%exn204046%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204046%_))
          (let ((_%e204048%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204046%_ 'exception))))
            (if (macro-type-exception? _%e204048%_)
                (macro-type-exception-arg-id _%e204048%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-arg-id (cons _%e204048%_ '())))))
          (if (macro-type-exception? _%exn204046%_)
              (macro-type-exception-arg-id _%exn204046%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-arg-id
                           (cons _%exn204046%_ '())))))))
  (define type-exception-arguments
    (lambda (_%exn204042%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204042%_))
          (let ((_%e204044%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204042%_ 'exception))))
            (if (macro-type-exception? _%e204044%_)
                (macro-type-exception-arguments _%e204044%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-arguments
                             (cons _%e204044%_ '())))))
          (if (macro-type-exception? _%exn204042%_)
              (macro-type-exception-arguments _%exn204042%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-arguments
                           (cons _%exn204042%_ '())))))))
  (define type-exception-procedure
    (lambda (_%exn204038%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204038%_))
          (let ((_%e204040%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204038%_ 'exception))))
            (if (macro-type-exception? _%e204040%_)
                (macro-type-exception-procedure _%e204040%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-procedure
                             (cons _%e204040%_ '())))))
          (if (macro-type-exception? _%exn204038%_)
              (macro-type-exception-procedure _%exn204038%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-procedure
                           (cons _%exn204038%_ '())))))))
  (define type-exception-type-id
    (lambda (_%exn204032%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204032%_))
          (let ((_%e204035%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204032%_ 'exception))))
            (if (macro-type-exception? _%e204035%_)
                (macro-type-exception-type-id _%e204035%_)
                (error '"not an instance"
                       'type-exception?
                       (cons 'type-exception-type-id (cons _%e204035%_ '())))))
          (if (macro-type-exception? _%exn204032%_)
              (macro-type-exception-type-id _%exn204032%_)
              (error '"not an instance"
                     'type-exception?
                     (cons 'type-exception-type-id
                           (cons _%exn204032%_ '())))))))
  (define unbound-global-exception?
    (lambda (_%exn204028%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204028%_))
          (let ((_%e204030%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204028%_ 'exception))))
            (macro-unbound-global-exception? _%e204030%_))
          (macro-unbound-global-exception? _%exn204028%_))))
  (define unbound-global-exception-code
    (lambda (_%exn204024%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204024%_))
          (let ((_%e204026%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204024%_ 'exception))))
            (if (macro-unbound-global-exception? _%e204026%_)
                (macro-unbound-global-exception-code _%e204026%_)
                (error '"not an instance"
                       'unbound-global-exception?
                       (cons 'unbound-global-exception-code
                             (cons _%e204026%_ '())))))
          (if (macro-unbound-global-exception? _%exn204024%_)
              (macro-unbound-global-exception-code _%exn204024%_)
              (error '"not an instance"
                     'unbound-global-exception?
                     (cons 'unbound-global-exception-code
                           (cons _%exn204024%_ '())))))))
  (define unbound-global-exception-rte
    (lambda (_%exn204020%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204020%_))
          (let ((_%e204022%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204020%_ 'exception))))
            (if (macro-unbound-global-exception? _%e204022%_)
                (macro-unbound-global-exception-rte _%e204022%_)
                (error '"not an instance"
                       'unbound-global-exception?
                       (cons 'unbound-global-exception-rte
                             (cons _%e204022%_ '())))))
          (if (macro-unbound-global-exception? _%exn204020%_)
              (macro-unbound-global-exception-rte _%exn204020%_)
              (error '"not an instance"
                     'unbound-global-exception?
                     (cons 'unbound-global-exception-rte
                           (cons _%exn204020%_ '())))))))
  (define unbound-global-exception-variable
    (lambda (_%exn204014%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204014%_))
          (let ((_%e204017%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204014%_ 'exception))))
            (if (macro-unbound-global-exception? _%e204017%_)
                (macro-unbound-global-exception-variable _%e204017%_)
                (error '"not an instance"
                       'unbound-global-exception?
                       (cons 'unbound-global-exception-variable
                             (cons _%e204017%_ '())))))
          (if (macro-unbound-global-exception? _%exn204014%_)
              (macro-unbound-global-exception-variable _%exn204014%_)
              (error '"not an instance"
                     'unbound-global-exception?
                     (cons 'unbound-global-exception-variable
                           (cons _%exn204014%_ '())))))))
  (define unbound-key-exception?
    (lambda (_%exn204010%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204010%_))
          (let ((_%e204012%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204010%_ 'exception))))
            (macro-unbound-key-exception? _%e204012%_))
          (macro-unbound-key-exception? _%exn204010%_))))
  (define unbound-key-exception-arguments
    (lambda (_%exn204006%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204006%_))
          (let ((_%e204008%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204006%_ 'exception))))
            (if (macro-unbound-key-exception? _%e204008%_)
                (macro-unbound-key-exception-arguments _%e204008%_)
                (error '"not an instance"
                       'unbound-key-exception?
                       (cons 'unbound-key-exception-arguments
                             (cons _%e204008%_ '())))))
          (if (macro-unbound-key-exception? _%exn204006%_)
              (macro-unbound-key-exception-arguments _%exn204006%_)
              (error '"not an instance"
                     'unbound-key-exception?
                     (cons 'unbound-key-exception-arguments
                           (cons _%exn204006%_ '())))))))
  (define unbound-key-exception-procedure
    (lambda (_%exn204000%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn204000%_))
          (let ((_%e204003%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn204000%_ 'exception))))
            (if (macro-unbound-key-exception? _%e204003%_)
                (macro-unbound-key-exception-procedure _%e204003%_)
                (error '"not an instance"
                       'unbound-key-exception?
                       (cons 'unbound-key-exception-procedure
                             (cons _%e204003%_ '())))))
          (if (macro-unbound-key-exception? _%exn204000%_)
              (macro-unbound-key-exception-procedure _%exn204000%_)
              (error '"not an instance"
                     'unbound-key-exception?
                     (cons 'unbound-key-exception-procedure
                           (cons _%exn204000%_ '())))))))
  (define unbound-os-environment-variable-exception?
    (lambda (_%exn203996%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203996%_))
          (let ((_%e203998%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203996%_ 'exception))))
            (macro-unbound-os-environment-variable-exception? _%e203998%_))
          (macro-unbound-os-environment-variable-exception? _%exn203996%_))))
  (define unbound-os-environment-variable-exception-arguments
    (lambda (_%exn203992%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203992%_))
          (let ((_%e203994%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203992%_ 'exception))))
            (if (macro-unbound-os-environment-variable-exception? _%e203994%_)
                (macro-unbound-os-environment-variable-exception-arguments
                 _%e203994%_)
                (error '"not an instance"
                       'unbound-os-environment-variable-exception?
                       (cons 'unbound-os-environment-variable-exception-arguments
                             (cons _%e203994%_ '())))))
          (if (macro-unbound-os-environment-variable-exception? _%exn203992%_)
              (macro-unbound-os-environment-variable-exception-arguments
               _%exn203992%_)
              (error '"not an instance"
                     'unbound-os-environment-variable-exception?
                     (cons 'unbound-os-environment-variable-exception-arguments
                           (cons _%exn203992%_ '())))))))
  (define unbound-os-environment-variable-exception-procedure
    (lambda (_%exn203986%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203986%_))
          (let ((_%e203989%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203986%_ 'exception))))
            (if (macro-unbound-os-environment-variable-exception? _%e203989%_)
                (macro-unbound-os-environment-variable-exception-procedure
                 _%e203989%_)
                (error '"not an instance"
                       'unbound-os-environment-variable-exception?
                       (cons 'unbound-os-environment-variable-exception-procedure
                             (cons _%e203989%_ '())))))
          (if (macro-unbound-os-environment-variable-exception? _%exn203986%_)
              (macro-unbound-os-environment-variable-exception-procedure
               _%exn203986%_)
              (error '"not an instance"
                     'unbound-os-environment-variable-exception?
                     (cons 'unbound-os-environment-variable-exception-procedure
                           (cons _%exn203986%_ '())))))))
  (define unbound-serial-number-exception?
    (lambda (_%exn203982%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203982%_))
          (let ((_%e203984%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203982%_ 'exception))))
            (macro-unbound-serial-number-exception? _%e203984%_))
          (macro-unbound-serial-number-exception? _%exn203982%_))))
  (define unbound-serial-number-exception-arguments
    (lambda (_%exn203978%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203978%_))
          (let ((_%e203980%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203978%_ 'exception))))
            (if (macro-unbound-serial-number-exception? _%e203980%_)
                (macro-unbound-serial-number-exception-arguments _%e203980%_)
                (error '"not an instance"
                       'unbound-serial-number-exception?
                       (cons 'unbound-serial-number-exception-arguments
                             (cons _%e203980%_ '())))))
          (if (macro-unbound-serial-number-exception? _%exn203978%_)
              (macro-unbound-serial-number-exception-arguments _%exn203978%_)
              (error '"not an instance"
                     'unbound-serial-number-exception?
                     (cons 'unbound-serial-number-exception-arguments
                           (cons _%exn203978%_ '())))))))
  (define unbound-serial-number-exception-procedure
    (lambda (_%exn203972%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203972%_))
          (let ((_%e203975%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203972%_ 'exception))))
            (if (macro-unbound-serial-number-exception? _%e203975%_)
                (macro-unbound-serial-number-exception-procedure _%e203975%_)
                (error '"not an instance"
                       'unbound-serial-number-exception?
                       (cons 'unbound-serial-number-exception-procedure
                             (cons _%e203975%_ '())))))
          (if (macro-unbound-serial-number-exception? _%exn203972%_)
              (macro-unbound-serial-number-exception-procedure _%exn203972%_)
              (error '"not an instance"
                     'unbound-serial-number-exception?
                     (cons 'unbound-serial-number-exception-procedure
                           (cons _%exn203972%_ '())))))))
  (define uncaught-exception?
    (lambda (_%exn203968%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203968%_))
          (let ((_%e203970%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203968%_ 'exception))))
            (macro-uncaught-exception? _%e203970%_))
          (macro-uncaught-exception? _%exn203968%_))))
  (define uncaught-exception-arguments
    (lambda (_%exn203964%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203964%_))
          (let ((_%e203966%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203964%_ 'exception))))
            (if (macro-uncaught-exception? _%e203966%_)
                (macro-uncaught-exception-arguments _%e203966%_)
                (error '"not an instance"
                       'uncaught-exception?
                       (cons 'uncaught-exception-arguments
                             (cons _%e203966%_ '())))))
          (if (macro-uncaught-exception? _%exn203964%_)
              (macro-uncaught-exception-arguments _%exn203964%_)
              (error '"not an instance"
                     'uncaught-exception?
                     (cons 'uncaught-exception-arguments
                           (cons _%exn203964%_ '())))))))
  (define uncaught-exception-procedure
    (lambda (_%exn203960%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203960%_))
          (let ((_%e203962%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203960%_ 'exception))))
            (if (macro-uncaught-exception? _%e203962%_)
                (macro-uncaught-exception-procedure _%e203962%_)
                (error '"not an instance"
                       'uncaught-exception?
                       (cons 'uncaught-exception-procedure
                             (cons _%e203962%_ '())))))
          (if (macro-uncaught-exception? _%exn203960%_)
              (macro-uncaught-exception-procedure _%exn203960%_)
              (error '"not an instance"
                     'uncaught-exception?
                     (cons 'uncaught-exception-procedure
                           (cons _%exn203960%_ '())))))))
  (define uncaught-exception-reason
    (lambda (_%exn203954%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203954%_))
          (let ((_%e203957%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203954%_ 'exception))))
            (if (macro-uncaught-exception? _%e203957%_)
                (macro-uncaught-exception-reason _%e203957%_)
                (error '"not an instance"
                       'uncaught-exception?
                       (cons 'uncaught-exception-reason
                             (cons _%e203957%_ '())))))
          (if (macro-uncaught-exception? _%exn203954%_)
              (macro-uncaught-exception-reason _%exn203954%_)
              (error '"not an instance"
                     'uncaught-exception?
                     (cons 'uncaught-exception-reason
                           (cons _%exn203954%_ '())))))))
  (define uninitialized-thread-exception?
    (lambda (_%exn203950%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203950%_))
          (let ((_%e203952%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203950%_ 'exception))))
            (macro-uninitialized-thread-exception? _%e203952%_))
          (macro-uninitialized-thread-exception? _%exn203950%_))))
  (define uninitialized-thread-exception-arguments
    (lambda (_%exn203946%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203946%_))
          (let ((_%e203948%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203946%_ 'exception))))
            (if (macro-uninitialized-thread-exception? _%e203948%_)
                (macro-uninitialized-thread-exception-arguments _%e203948%_)
                (error '"not an instance"
                       'uninitialized-thread-exception?
                       (cons 'uninitialized-thread-exception-arguments
                             (cons _%e203948%_ '())))))
          (if (macro-uninitialized-thread-exception? _%exn203946%_)
              (macro-uninitialized-thread-exception-arguments _%exn203946%_)
              (error '"not an instance"
                     'uninitialized-thread-exception?
                     (cons 'uninitialized-thread-exception-arguments
                           (cons _%exn203946%_ '())))))))
  (define uninitialized-thread-exception-procedure
    (lambda (_%exn203940%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203940%_))
          (let ((_%e203943%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203940%_ 'exception))))
            (if (macro-uninitialized-thread-exception? _%e203943%_)
                (macro-uninitialized-thread-exception-procedure _%e203943%_)
                (error '"not an instance"
                       'uninitialized-thread-exception?
                       (cons 'uninitialized-thread-exception-procedure
                             (cons _%e203943%_ '())))))
          (if (macro-uninitialized-thread-exception? _%exn203940%_)
              (macro-uninitialized-thread-exception-procedure _%exn203940%_)
              (error '"not an instance"
                     'uninitialized-thread-exception?
                     (cons 'uninitialized-thread-exception-procedure
                           (cons _%exn203940%_ '())))))))
  (define unknown-keyword-argument-exception?
    (lambda (_%exn203936%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203936%_))
          (let ((_%e203938%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203936%_ 'exception))))
            (macro-unknown-keyword-argument-exception? _%e203938%_))
          (macro-unknown-keyword-argument-exception? _%exn203936%_))))
  (define unknown-keyword-argument-exception-arguments
    (lambda (_%exn203932%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203932%_))
          (let ((_%e203934%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203932%_ 'exception))))
            (if (macro-unknown-keyword-argument-exception? _%e203934%_)
                (macro-unknown-keyword-argument-exception-arguments
                 _%e203934%_)
                (error '"not an instance"
                       'unknown-keyword-argument-exception?
                       (cons 'unknown-keyword-argument-exception-arguments
                             (cons _%e203934%_ '())))))
          (if (macro-unknown-keyword-argument-exception? _%exn203932%_)
              (macro-unknown-keyword-argument-exception-arguments
               _%exn203932%_)
              (error '"not an instance"
                     'unknown-keyword-argument-exception?
                     (cons 'unknown-keyword-argument-exception-arguments
                           (cons _%exn203932%_ '())))))))
  (define unknown-keyword-argument-exception-procedure
    (lambda (_%exn203926%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203926%_))
          (let ((_%e203929%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203926%_ 'exception))))
            (if (macro-unknown-keyword-argument-exception? _%e203929%_)
                (macro-unknown-keyword-argument-exception-procedure
                 _%e203929%_)
                (error '"not an instance"
                       'unknown-keyword-argument-exception?
                       (cons 'unknown-keyword-argument-exception-procedure
                             (cons _%e203929%_ '())))))
          (if (macro-unknown-keyword-argument-exception? _%exn203926%_)
              (macro-unknown-keyword-argument-exception-procedure
               _%exn203926%_)
              (error '"not an instance"
                     'unknown-keyword-argument-exception?
                     (cons 'unknown-keyword-argument-exception-procedure
                           (cons _%exn203926%_ '())))))))
  (define unterminated-process-exception?
    (lambda (_%exn203922%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203922%_))
          (let ((_%e203924%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203922%_ 'exception))))
            (macro-unterminated-process-exception? _%e203924%_))
          (macro-unterminated-process-exception? _%exn203922%_))))
  (define unterminated-process-exception-arguments
    (lambda (_%exn203918%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203918%_))
          (let ((_%e203920%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203918%_ 'exception))))
            (if (macro-unterminated-process-exception? _%e203920%_)
                (macro-unterminated-process-exception-arguments _%e203920%_)
                (error '"not an instance"
                       'unterminated-process-exception?
                       (cons 'unterminated-process-exception-arguments
                             (cons _%e203920%_ '())))))
          (if (macro-unterminated-process-exception? _%exn203918%_)
              (macro-unterminated-process-exception-arguments _%exn203918%_)
              (error '"not an instance"
                     'unterminated-process-exception?
                     (cons 'unterminated-process-exception-arguments
                           (cons _%exn203918%_ '())))))))
  (define unterminated-process-exception-procedure
    (lambda (_%exn203912%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203912%_))
          (let ((_%e203915%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203912%_ 'exception))))
            (if (macro-unterminated-process-exception? _%e203915%_)
                (macro-unterminated-process-exception-procedure _%e203915%_)
                (error '"not an instance"
                       'unterminated-process-exception?
                       (cons 'unterminated-process-exception-procedure
                             (cons _%e203915%_ '())))))
          (if (macro-unterminated-process-exception? _%exn203912%_)
              (macro-unterminated-process-exception-procedure _%exn203912%_)
              (error '"not an instance"
                     'unterminated-process-exception?
                     (cons 'unterminated-process-exception-procedure
                           (cons _%exn203912%_ '())))))))
  (define wrong-number-of-arguments-exception?
    (lambda (_%exn203908%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203908%_))
          (let ((_%e203910%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203908%_ 'exception))))
            (macro-wrong-number-of-arguments-exception? _%e203910%_))
          (macro-wrong-number-of-arguments-exception? _%exn203908%_))))
  (define wrong-number-of-arguments-exception-arguments
    (lambda (_%exn203904%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203904%_))
          (let ((_%e203906%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203904%_ 'exception))))
            (if (macro-wrong-number-of-arguments-exception? _%e203906%_)
                (macro-wrong-number-of-arguments-exception-arguments
                 _%e203906%_)
                (error '"not an instance"
                       'wrong-number-of-arguments-exception?
                       (cons 'wrong-number-of-arguments-exception-arguments
                             (cons _%e203906%_ '())))))
          (if (macro-wrong-number-of-arguments-exception? _%exn203904%_)
              (macro-wrong-number-of-arguments-exception-arguments
               _%exn203904%_)
              (error '"not an instance"
                     'wrong-number-of-arguments-exception?
                     (cons 'wrong-number-of-arguments-exception-arguments
                           (cons _%exn203904%_ '())))))))
  (define wrong-number-of-arguments-exception-procedure
    (lambda (_%exn203898%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203898%_))
          (let ((_%e203901%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203898%_ 'exception))))
            (if (macro-wrong-number-of-arguments-exception? _%e203901%_)
                (macro-wrong-number-of-arguments-exception-procedure
                 _%e203901%_)
                (error '"not an instance"
                       'wrong-number-of-arguments-exception?
                       (cons 'wrong-number-of-arguments-exception-procedure
                             (cons _%e203901%_ '())))))
          (if (macro-wrong-number-of-arguments-exception? _%exn203898%_)
              (macro-wrong-number-of-arguments-exception-procedure
               _%exn203898%_)
              (error '"not an instance"
                     'wrong-number-of-arguments-exception?
                     (cons 'wrong-number-of-arguments-exception-procedure
                           (cons _%exn203898%_ '())))))))
  (define wrong-number-of-values-exception?
    (lambda (_%exn203894%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203894%_))
          (let ((_%e203896%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203894%_ 'exception))))
            (macro-wrong-number-of-values-exception? _%e203896%_))
          (macro-wrong-number-of-values-exception? _%exn203894%_))))
  (define wrong-number-of-values-exception-vals
    (lambda (_%exn203888%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203888%_))
          (let ((_%e203891%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203888%_ 'exception))))
            (if (macro-wrong-number-of-values-exception? _%e203891%_)
                (macro-wrong-number-of-values-exception-vals _%e203891%_)
                (error '"not an instance"
                       'wrong-number-of-values-exception?
                       (cons 'wrong-number-of-values-exception-vals
                             (cons _%e203891%_ '())))))
          (if (macro-wrong-number-of-values-exception? _%exn203888%_)
              (macro-wrong-number-of-values-exception-vals _%exn203888%_)
              (error '"not an instance"
                     'wrong-number-of-values-exception?
                     (cons 'wrong-number-of-values-exception-vals
                           (cons _%exn203888%_ '())))))))
  (define wrong-processor-c-return-exception?
    (lambda (_%exn203882%_)
      (if (let ()
            (##fast-call class-instance? RuntimeException::t _%exn203882%_))
          (let ((_%e203885%_
                 (let ()
                   (##fast-call unchecked-slot-ref _%exn203882%_ 'exception))))
            (macro-wrong-processor-c-return-exception? _%e203885%_))
          (macro-wrong-processor-c-return-exception? _%exn203882%_)))))
