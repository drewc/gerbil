(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#inference-proof::t
    (let ((__tmp286701 (list))
          (__tmp286700
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#inference-proof::t
       'inference-proof
       __tmp286701
       '(goal source premises)
       __tmp286700
       '#f)))
  (define gxc#inference-proof?
    (let () (##fast-call __make-class-predicate gxc#inference-proof::t)))
  (define gxc#make-inference-proof
    (lambda _%$args286670%_
      (##apply make-instance gxc#inference-proof::t _%$args286670%_)))
  (define gxc#inference-proof-goal
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-proof::t 'goal)))
  (define gxc#inference-proof-source
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-proof::t 'source)))
  (define gxc#inference-proof-premises
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#inference-proof::t
       'premises)))
  (define gxc#inference-proof-goal-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-proof::t 'goal)))
  (define gxc#inference-proof-source-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-proof::t 'source)))
  (define gxc#inference-proof-premises-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#inference-proof::t
       'premises)))
  (define gxc#&inference-proof-goal
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-proof::t
       'goal)))
  (define gxc#&inference-proof-source
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-proof::t
       'source)))
  (define gxc#&inference-proof-premises
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-proof::t
       'premises)))
  (define gxc#&inference-proof-goal-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-proof::t
       'goal)))
  (define gxc#&inference-proof-source-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-proof::t
       'source)))
  (define gxc#&inference-proof-premises-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-proof::t
       'premises)))
  (define gxc#inference-answer::t
    (let ((__tmp286703 (list))
          (__tmp286702
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#inference-answer::t
       'inference-answer
       __tmp286703
       '(status proof)
       __tmp286702
       '#f)))
  (define gxc#inference-answer?
    (let () (##fast-call __make-class-predicate gxc#inference-answer::t)))
  (define gxc#inference-answer-status
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#inference-answer::t
       'status)))
  (define gxc#inference-answer-proof
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-answer::t 'proof)))
  (define gxc#inference-answer-unchecked-status-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-answer::t 'status)))
  (define gxc#inference-answer-unchecked-proof-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-answer::t 'proof)))
  (define gxc#&inference-answer-status
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-answer::t
       'status)))
  (define gxc#&inference-answer-proof
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-answer::t
       'proof)))
  (define gxc#&inference-answer-unchecked-status-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-answer::t
       'status)))
  (define gxc#&inference-answer-unchecked-proof-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-answer::t
       'proof)))
  (define gxc#__make-inference-answer
    (lambda (_%status286645%_ _%proof286646%_)
      (let* ((_%status286655%_ _%status286645%_)
             (_%proof286660%_ _%proof286646%_))
        (##structure
         gxc#inference-answer::t
         _%status286655%_
         _%proof286660%_))))
  (define gxc#make-inference-answer
    (lambda (_%status286609%_ _%proof286610%_)
      (let* ((_%status286622%_
              (let ((_%val286619%_ _%status286609%_))
                (if (symbol? _%val286619%_)
                    _%val286619%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val286619%_))
                      '#!void))))
             (_%proof286635%_
              (let ((_%val286627%_ _%proof286610%_))
                (if (or (not _%val286627%_)
                        (##structure-direct-instance-of?
                         _%val286627%_
                         'gxc#inference-proof::t))
                    _%val286627%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '((lambda (val) (or (not val) (inference-proof? val)))
                           val)
                         'value:
                         _%val286627%_))
                      '#!void)))))
        (gxc#__make-inference-answer _%status286622%_ _%proof286635%_))))
  (define gxc#__inference-answer-status-set!
    (lambda (_%$obj286584%_ _%status286585%_)
      (let* ((_%$obj286594%_ _%$obj286584%_)
             (_%status286599%_ _%status286585%_))
        (##unchecked-structure-set!
         _%$obj286594%_
         _%status286599%_
         '1
         '#f
         '#f))))
  (define gxc#inference-answer-status-set!
    (lambda (_%$obj286552%_ _%status286553%_)
      (let* ((_%$obj286566%_
              (let ((_%val286563%_ _%$obj286552%_))
                (if (##structure-direct-instance-of?
                     _%val286563%_
                     'gxc#inference-answer::t)
                    _%val286563%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(inference-answer? val)
                         'value:
                         _%val286563%_))
                      '#!void))))
             (_%status286574%_
              (let ((_%val286571%_ _%status286553%_))
                (if (symbol? _%val286571%_)
                    _%val286571%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val286571%_))
                      '#!void)))))
        (gxc#__inference-answer-status-set! _%$obj286566%_ _%status286574%_))))
  (define gxc#__inference-answer-proof-set!
    (lambda (_%$obj286527%_ _%proof286528%_)
      (let* ((_%$obj286537%_ _%$obj286527%_) (_%proof286542%_ _%proof286528%_))
        (##unchecked-structure-set!
         _%$obj286537%_
         _%proof286542%_
         '2
         '#f
         '#f))))
  (define gxc#inference-answer-proof-set!
    (lambda (_%$obj286489%_ _%proof286491%_)
      (let* ((_%$obj286504%_
              (let ((_%val286501%_ _%$obj286489%_))
                (if (##structure-direct-instance-of?
                     _%val286501%_
                     'gxc#inference-answer::t)
                    _%val286501%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(inference-answer? val)
                         'value:
                         _%val286501%_))
                      '#!void))))
             (_%proof286517%_
              (let ((_%val286509%_ _%proof286491%_))
                (if (or (not _%val286509%_)
                        (##structure-direct-instance-of?
                         _%val286509%_
                         'gxc#inference-proof::t))
                    _%val286509%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '((lambda (val) (or (not val) (inference-proof? val)))
                           val)
                         'value:
                         _%val286509%_))
                      '#!void)))))
        (gxc#__inference-answer-proof-set! _%$obj286504%_ _%proof286517%_))))
  (define gxc#inference-guard::t
    (let ((__tmp286705 (list))
          (__tmp286704
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#inference-guard::t
       'inference-guard
       __tmp286705
       '(arity test)
       __tmp286704
       '#f)))
  (define gxc#inference-guard?
    (let () (##fast-call __make-class-predicate gxc#inference-guard::t)))
  (define gxc#inference-guard-arity
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-guard::t 'arity)))
  (define gxc#inference-guard-test
    (let ()
      (##fast-call __make-class-slot-accessor gxc#inference-guard::t 'test)))
  (define gxc#inference-guard-unchecked-arity-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-guard::t 'arity)))
  (define gxc#inference-guard-unchecked-test-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#inference-guard::t 'test)))
  (define gxc#&inference-guard-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-guard::t
       'arity)))
  (define gxc#&inference-guard-test
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#inference-guard::t
       'test)))
  (define gxc#&inference-guard-unchecked-arity-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-guard::t
       'arity)))
  (define gxc#&inference-guard-unchecked-test-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#inference-guard::t
       'test)))
  (define gxc#__make-inference-guard
    (lambda (_%arity286464%_ _%test286465%_)
      (let* ((_%arity286474%_ _%arity286464%_) (_%test286479%_ _%test286465%_))
        (##structure gxc#inference-guard::t _%arity286474%_ _%test286479%_))))
  (define gxc#make-inference-guard
    (lambda (_%arity286433%_ _%test286434%_)
      (let* ((_%arity286446%_
              (let ((_%val286443%_ _%arity286433%_))
                (if (fixnum? _%val286443%_)
                    _%val286443%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val286443%_))
                      '#!void))))
             (_%test286454%_
              (let ((_%val286451%_ _%test286434%_))
                (if (procedure? _%val286451%_)
                    _%val286451%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val286451%_))
                      '#!void)))))
        (gxc#__make-inference-guard _%arity286446%_ _%test286454%_))))
  (define gxc#__inference-guard-arity-set!
    (lambda (_%$obj286408%_ _%arity286409%_)
      (let* ((_%$obj286418%_ _%$obj286408%_) (_%arity286423%_ _%arity286409%_))
        (##unchecked-structure-set!
         _%$obj286418%_
         _%arity286423%_
         '1
         '#f
         '#f))))
  (define gxc#inference-guard-arity-set!
    (lambda (_%$obj286376%_ _%arity286377%_)
      (let* ((_%$obj286390%_
              (let ((_%val286387%_ _%$obj286376%_))
                (if (##structure-direct-instance-of?
                     _%val286387%_
                     'gxc#inference-guard::t)
                    _%val286387%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(inference-guard? val)
                         'value:
                         _%val286387%_))
                      '#!void))))
             (_%arity286398%_
              (let ((_%val286395%_ _%arity286377%_))
                (if (fixnum? _%val286395%_)
                    _%val286395%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val286395%_))
                      '#!void)))))
        (gxc#__inference-guard-arity-set! _%$obj286390%_ _%arity286398%_))))
  (define gxc#__inference-guard-test-set!
    (lambda (_%$obj286351%_ _%test286352%_)
      (let* ((_%$obj286361%_ _%$obj286351%_) (_%test286366%_ _%test286352%_))
        (##unchecked-structure-set!
         _%$obj286361%_
         _%test286366%_
         '2
         '#f
         '#f))))
  (define gxc#inference-guard-test-set!
    (lambda (_%$obj286318%_ _%test286320%_)
      (let* ((_%$obj286333%_
              (let ((_%val286330%_ _%$obj286318%_))
                (if (##structure-direct-instance-of?
                     _%val286330%_
                     'gxc#inference-guard::t)
                    _%val286330%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(inference-guard? val)
                         'value:
                         _%val286330%_))
                      '#!void))))
             (_%test286341%_
              (let ((_%val286338%_ _%test286320%_))
                (if (procedure? _%val286338%_)
                    _%val286338%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/inference
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val286338%_))
                      '#!void)))))
        (gxc#__inference-guard-test-set! _%$obj286333%_ _%test286341%_))))
  (define gxc#integer-comparison
    (lambda (_%compare286284%_)
      (let* ((_%arity286286%_ '2)
             (_%test286299%_
              (lambda (_%operands286289%_)
                (let ((_%a286296%_ (car _%operands286289%_))
                      (_%b286297%_ (cadr _%operands286289%_)))
                  (if (exact-integer? _%a286296%_)
                      (if (exact-integer? _%b286297%_)
                          (_%compare286284%_ _%a286296%_ _%b286297%_)
                          '#f)
                      '#f))))
             (_%arity286306%_
              (let ((_%val286303%_ _%arity286286%_)) _%val286303%_))
             (_%test286314%_
              (let ((_%val286311%_ _%test286299%_)) _%val286311%_)))
        (gxc#__make-inference-guard _%arity286306%_ _%test286314%_))))
  (define gxc#integer-operations
    (let ((_%ht286278%_
           (let () (declare (not safe)) (make-hash-table-eq 'size: '4))))
      (let () (##fast-call hash-put! _%ht286278%_ '+ +))
      (let () (##fast-call hash-put! _%ht286278%_ '- -))
      (let () (##fast-call hash-put! _%ht286278%_ '* *))
      (let ((__tmp286706
             (lambda (_%x286281%_ _%y286282%_)
               (if (zero? _%y286282%_) '#f (/ _%x286281%_ _%y286282%_)))))
        (##fast-call hash-put! _%ht286278%_ '/ __tmp286706))
      _%ht286278%_))
  (define gxc#inference-integer-result
    (lambda (_%op286231%_ _%x286232%_ _%y286233%_)
      (if (exact-integer? _%x286232%_)
          (if (exact-integer? _%y286233%_)
              (let ((_%$%proc286234286268%_
                     (let* ((_%h286242%_ gxc#integer-operations)
                            (_%key286245%_ _%op286231%_)
                            (_%key286266%_
                             (let ((_%owner286258%_ _%h286242%_)
                                   (_%candidate286260%_ _%key286245%_))
                               _%candidate286260%_)))
                       (##fast-call __hash-get _%h286242%_ _%key286266%_))))
                (if _%$%proc286234286268%_
                    (let* ((_%proc286270%_ _%$%proc286234286268%_)
                           (_%$%n286271286273%_
                            (_%proc286270%_ _%x286232%_ _%y286233%_)))
                      (if _%$%n286271286273%_
                          (let ((_%n286275%_ _%$%n286271286273%_))
                            (if (exact-integer? _%n286275%_) _%n286275%_ '#f))
                          '#f))
                    '#f))
              '#f)
          '#f)))
  (define gxc#inference-guards
    (let ((_%ht285981%_
           (let () (declare (not safe)) (make-hash-table-eq 'size: '5))))
      (let ((__tmp286707 (gxc#integer-comparison <)))
        (##fast-call hash-put! _%ht285981%_ 'integer< __tmp286707))
      (let ((__tmp286708 (gxc#integer-comparison <=)))
        (##fast-call hash-put! _%ht285981%_ 'integer<= __tmp286708))
      (let ((__tmp286709
             (let* ((_%arity285984%_ '3)
                    (_%test286040%_
                     (lambda (_%args285987%_)
                       (let* ((_%$%args285993286004%_ _%args285987%_)
                              (_%$%E285995286007%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%args285993286004%_
                                          '([lower upper greatest])))
                                 '#!void))
                              (_%$%K285996286016%_
                               (lambda (_%greatest286010%_
                                        _%upper286011%_
                                        _%lower286012%_)
                                 (if (let ()
                                       (##fast-call
                                        andmap__0
                                        exact-integer?
                                        _%args285987%_))
                                     (let ((_%digits286014%_
                                            (integer-length
                                             _%greatest286010%_)))
                                       (<= (- _%digits286014%_)
                                           _%lower286012%_
                                           _%upper286011%_
                                           _%digits286014%_))
                                     '#f))))
                         (if (pair? _%$%args285993286004%_)
                             (let ((_%$%hd285997286019%_
                                    (##car _%$%args285993286004%_))
                                   (_%$%tl285998286021%_
                                    (##cdr _%$%args285993286004%_)))
                               (let ((_%lower286024%_ _%$%hd285997286019%_))
                                 (if (pair? _%$%tl285998286021%_)
                                     (let ((_%$%hd285999286026%_
                                            (##car _%$%tl285998286021%_))
                                           (_%$%tl286000286028%_
                                            (##cdr _%$%tl285998286021%_)))
                                       (let ((_%upper286031%_
                                              _%$%hd285999286026%_))
                                         (if (pair? _%$%tl286000286028%_)
                                             (let ((_%$%hd286001286033%_
                                                    (##car _%$%tl286000286028%_))
                                                   (_%$%tl286002286035%_
                                                    (##cdr _%$%tl286000286028%_)))
                                               (let ((_%greatest286038%_
                                                      _%$%hd286001286033%_))
                                                 (if (null? _%$%tl286002286035%_)
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%K285996286016%_
                                                        _%greatest286038%_
                                                        _%upper286031%_
                                                        _%lower286024%_))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E285995286007%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E285995286007%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E285995286007%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E285995286007%_))))))
                    (_%arity286047%_
                     (let ((_%val286044%_ _%arity285984%_)) _%val286044%_))
                    (_%test286055%_
                     (let ((_%val286052%_ _%test286040%_)) _%val286052%_)))
               (gxc#__make-inference-guard _%arity286047%_ _%test286055%_))))
        (##fast-call hash-put! _%ht285981%_ 'shift-count-range __tmp286709))
      (let ((__tmp286710
             (let* ((_%arity286059%_ '3)
                    (_%test286115%_
                     (lambda (_%args286062%_)
                       (let* ((_%$%args286067286078%_ _%args286062%_)
                              (_%$%E286069286081%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%args286067286078%_
                                          '([value count greatest])))
                                 '#!void))
                              (_%$%K286070286091%_
                               (lambda (_%greatest286084%_
                                        _%count286085%_
                                        _%value286086%_)
                                 (if (let ()
                                       (##fast-call
                                        andmap__0
                                        exact-integer?
                                        _%args286062%_))
                                     (if (>= _%count286085%_ '0)
                                         (let ((_%$e286088%_
                                                (zero? _%value286086%_)))
                                           (if _%$e286088%_
                                               _%$e286088%_
                                               (<= (+ (integer-length
                                                       _%value286086%_)
                                                      _%count286085%_)
                                                   (integer-length
                                                    _%greatest286084%_))))
                                         '#f)
                                     '#f))))
                         (if (pair? _%$%args286067286078%_)
                             (let ((_%$%hd286071286094%_
                                    (##car _%$%args286067286078%_))
                                   (_%$%tl286072286096%_
                                    (##cdr _%$%args286067286078%_)))
                               (let ((_%value286099%_ _%$%hd286071286094%_))
                                 (if (pair? _%$%tl286072286096%_)
                                     (let ((_%$%hd286073286101%_
                                            (##car _%$%tl286072286096%_))
                                           (_%$%tl286074286103%_
                                            (##cdr _%$%tl286072286096%_)))
                                       (let ((_%count286106%_
                                              _%$%hd286073286101%_))
                                         (if (pair? _%$%tl286074286103%_)
                                             (let ((_%$%hd286075286108%_
                                                    (##car _%$%tl286074286103%_))
                                                   (_%$%tl286076286110%_
                                                    (##cdr _%$%tl286074286103%_)))
                                               (let ((_%greatest286113%_
                                                      _%$%hd286075286108%_))
                                                 (if (null? _%$%tl286076286110%_)
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%K286070286091%_
                                                        _%greatest286113%_
                                                        _%count286106%_
                                                        _%value286099%_))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E286069286081%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E286069286081%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E286069286081%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E286069286081%_))))))
                    (_%arity286122%_
                     (let ((_%val286119%_ _%arity286059%_)) _%val286119%_))
                    (_%test286130%_
                     (let ((_%val286127%_ _%test286115%_)) _%val286127%_)))
               (gxc#__make-inference-guard _%arity286122%_ _%test286130%_))))
        (##fast-call hash-put! _%ht285981%_ 'left-shift-fits __tmp286710))
      (let ((__tmp286711
             (let* ((_%arity286134%_ '5)
                    (_%test286212%_
                     (lambda (_%args286137%_)
                       (let* ((_%$%args286142286157%_ _%args286137%_)
                              (_%$%E286144286160%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%args286142286157%_
                                          '([op lo a b hi])))
                                 '#!void))
                              (_%$%K286145286174%_
                               (lambda (_%hi286163%_
                                        _%b286164%_
                                        _%a286165%_
                                        _%lo286166%_
                                        _%op286167%_)
                                 (if (exact-integer? _%lo286166%_)
                                     (if (exact-integer? _%hi286163%_)
                                         (let ((_%$%n286168286170%_
                                                (gxc#inference-integer-result
                                                 _%op286167%_
                                                 _%a286165%_
                                                 _%b286164%_)))
                                           (if _%$%n286168286170%_
                                               (let ((_%n286172%_
                                                      _%$%n286168286170%_))
                                                 (<= _%lo286166%_
                                                     _%n286172%_
                                                     _%hi286163%_))
                                               '#f))
                                         '#f)
                                     '#f))))
                         (if (pair? _%$%args286142286157%_)
                             (let ((_%$%hd286146286177%_
                                    (##car _%$%args286142286157%_))
                                   (_%$%tl286147286179%_
                                    (##cdr _%$%args286142286157%_)))
                               (let ((_%op286182%_ _%$%hd286146286177%_))
                                 (if (pair? _%$%tl286147286179%_)
                                     (let ((_%$%hd286148286184%_
                                            (##car _%$%tl286147286179%_))
                                           (_%$%tl286149286186%_
                                            (##cdr _%$%tl286147286179%_)))
                                       (let ((_%lo286189%_
                                              _%$%hd286148286184%_))
                                         (if (pair? _%$%tl286149286186%_)
                                             (let ((_%$%hd286150286191%_
                                                    (##car _%$%tl286149286186%_))
                                                   (_%$%tl286151286193%_
                                                    (##cdr _%$%tl286149286186%_)))
                                               (let ((_%a286196%_
                                                      _%$%hd286150286191%_))
                                                 (if (pair? _%$%tl286151286193%_)
                                                     (let ((_%$%hd286152286198%_
                                                            (##car _%$%tl286151286193%_))
                                                           (_%$%tl286153286200%_
                                                            (##cdr _%$%tl286151286193%_)))
                                                       (let ((_%b286203%_
                                                              _%$%hd286152286198%_))
                                                         (if (pair? _%$%tl286153286200%_)
                                                             (let ((_%$%hd286154286205%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl286153286200%_))
                           (_%$%tl286155286207%_ (##cdr _%$%tl286153286200%_)))
                       (let ((_%hi286210%_ _%$%hd286154286205%_))
                         (if (null? _%$%tl286155286207%_)
                             (let ()
                               (declare (not safe))
                               (_%$%K286145286174%_
                                _%hi286210%_
                                _%b286203%_
                                _%a286196%_
                                _%lo286189%_
                                _%op286182%_))
                             (let ()
                               (declare (not safe))
                               (_%$%E286144286160%_)))))
                     (let () (declare (not safe)) (_%$%E286144286160%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E286144286160%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E286144286160%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E286144286160%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E286144286160%_))))))
                    (_%arity286219%_
                     (let ((_%val286216%_ _%arity286134%_)) _%val286216%_))
                    (_%test286227%_
                     (let ((_%val286224%_ _%test286212%_)) _%val286224%_)))
               (gxc#__make-inference-guard _%arity286219%_ _%test286227%_))))
        (##fast-call
         hash-put!
         _%ht285981%_
         'integer-result-in-range
         __tmp286711))
      _%ht285981%_))
  (define gxc#make-inference-rules
    (lambda ()
      (let ()
        (##fast-call
         make-hash-table__%
         '#f
         absent-value
         '0
         eq?
         symbolic-hash
         absent-value
         absent-value
         absent-value))))
  (define gxc#inference-variable?
    (lambda (_%x285976%_)
      (if (symbol? _%x285976%_)
          (let ((_%s285978%_ (##symbol->string _%x285976%_)))
            (if (##fxpositive? (##string-length _%s285978%_))
                (##char=? (##string-ref _%s285978%_ '0) '#\?)
                '#f))
          '#f)))
  (define gxc#__inference-add-rule!
    (lambda (_%rules285760%_ _%name285761%_ _%head285762%_ _%premises285763%_)
      (let ((_%rules285772%_ _%rules285760%_))
        (letrec ((_%atom?285784%_
                  (lambda (_%x285972%_)
                    (if (list? _%x285972%_)
                        (if (pair? _%x285972%_)
                            (if (symbol? (##car _%x285972%_))
                                (if (gxc#inference-variable?
                                     (##car _%x285972%_))
                                    '#f
                                    (let ((__tmp286713
                                           (lambda (_%term285974%_)
                                             (not (pair? _%term285974%_))))
                                          (__tmp286712 (##cdr _%x285972%_)))
                                      (##fast-call
                                       andmap__0
                                       __tmp286713
                                       __tmp286712)))
                                '#f)
                            '#f)
                        '#f)))
                 (_%grounded?285785%_
                  (lambda (_%terms285964%_ _%bound285965%_)
                    (let ((__tmp286714
                           (lambda (_%v285967%_)
                             (let ((_%$e285969%_
                                    (not (gxc#inference-variable?
                                          _%v285967%_))))
                               (if _%$e285969%_
                                   _%$e285969%_
                                   (memq _%v285967%_ _%bound285965%_))))))
                      (##fast-call andmap__0 __tmp286714 _%terms285964%_))))
                 (_%bindings-valid?285786%_
                  (lambda (_%rest285884%_ _%bound285885%_)
                    (let* ((_%$%rest285886285895%_ _%rest285884%_)
                           (_%$%E285889285899%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%rest285886285895%_
                                       '([])
                                       '([premise . tail])))
                              '#!void)))
                      (let ((_%$%K285893285961%_
                             (lambda ()
                               (let ((__tmp286715 (cdr _%head285762%_)))
                                 (declare (not safe))
                                 (_%grounded?285785%_
                                  __tmp286715
                                  _%bound285885%_))))
                            (_%$%K285890285945%_
                             (lambda (_%tail285903%_ _%premise285904%_)
                               (let ((_%guard285942%_
                                      (let* ((_%h285916%_ gxc#inference-guards)
                                             (_%key285919%_
                                              (car _%premise285904%_))
                                             (_%key285940%_
                                              (let ((_%owner285932%_
                                                     _%h285916%_)
                                                    (_%candidate285934%_
                                                     _%key285919%_))
                                                _%candidate285934%_)))
                                        (##fast-call
                                         __hash-get
                                         _%h285916%_
                                         _%key285940%_)))
                                     (_%args285943%_ (cdr _%premise285904%_)))
                                 (if _%guard285942%_
                                     (if (##fx= (length _%args285943%_)
                                                (##direct-structure-ref
                                                 _%guard285942%_
                                                 '1
                                                 gxc#inference-guard::t
                                                 '#f))
                                         (if (let ()
                                               (declare (not safe))
                                               (_%grounded?285785%_
                                                _%args285943%_
                                                _%bound285885%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%bindings-valid?285786%_
                                                _%tail285903%_
                                                _%bound285885%_))
                                             '#f)
                                         '#f)
                                     (let ((__tmp286716
                                            (append _%args285943%_
                                                    _%bound285885%_)))
                                       (declare (not safe))
                                       (_%bindings-valid?285786%_
                                        _%tail285903%_
                                        __tmp286716)))))))
                        (let ((_%$%try-match285888285957%_
                               (lambda ()
                                 (if (pair? _%$%rest285886285895%_)
                                     (let ((_%$%tl285892285950%_
                                            (##cdr _%$%rest285886285895%_))
                                           (_%$%hd285891285948%_
                                            (##car _%$%rest285886285895%_)))
                                       (let ((_%premise285953%_
                                              _%$%hd285891285948%_)
                                             (_%tail285955%_
                                              _%$%tl285892285950%_))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K285890285945%_
                                            _%tail285955%_
                                            _%premise285953%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E285889285899%_))))))
                          (if (null? _%$%rest285886285895%_)
                              (let ()
                                (declare (not safe))
                                (_%$%K285893285961%_))
                              (let ()
                                (declare (not safe))
                                (_%$%try-match285888285957%_)))))))))
          (if (and (symbol? _%name285761%_)
                   (let ()
                     (declare (not safe))
                     (_%atom?285784%_ _%head285762%_))
                   (if (let* ((_%h285795%_ gxc#inference-guards)
                              (_%key285798%_ (car _%head285762%_))
                              (_%key285819%_
                               (let ((_%owner285811%_ _%h285795%_)
                                     (_%candidate285813%_ _%key285798%_))
                                 _%candidate285813%_)))
                         (##fast-call __hash-get _%h285795%_ _%key285819%_))
                       '#f
                       (and (list? _%premises285763%_)
                            (let ()
                              (##fast-call
                               andmap__0
                               _%atom?285784%_
                               _%premises285763%_))
                            (let ()
                              (declare (not safe))
                              (_%bindings-valid?285786%_
                               _%premises285763%_
                               '())))))
              '#!void
              (let ()
                (declare (not safe))
                (error '"Malformed inference rule"
                       _%name285761%_
                       _%head285762%_
                       _%premises285763%_)))
          (let* ((_%h285828%_ _%rules285772%_)
                 (_%key285831%_ (car _%head285762%_))
                 (_%update285838%_
                  (lambda (_%$%g285833285835%_)
                    (cons (cons _%name285761%_
                                (cons _%head285762%_
                                      (cons _%premises285763%_ '())))
                          _%$%g285833285835%_)))
                 (_%default285841%_ '())
                 (_%key285866%_
                  (let ((_%owner285858%_ _%h285828%_)
                        (_%candidate285860%_ _%key285831%_))
                    _%candidate285860%_))
                 (_%update285882%_
                  (let ((_%owner285868%_ _%h285828%_)
                        (_%candidate285870%_ _%update285838%_))
                    _%candidate285870%_)))
            (##fast-call
             __hash-update!__case1
             _%h285828%_
             _%key285866%_
             _%update285882%_
             _%default285841%_))))))
  (define gxc#inference-add-rule!
    (lambda (_%rules285736%_ _%name285737%_ _%head285738%_ _%premises285739%_)
      (let ((_%rules285748%_
             (let ((_g286695_ _%rules285736%_))
               (if (##structure-direct-instance-of? _g286695_ 'HashTable::t)
                   _g286695_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g286695_))))))
        (gxc#__inference-add-rule!
         _%rules285748%_
         _%name285737%_
         _%head285738%_
         _%premises285739%_))))
  (define gxc#inference-match
    (lambda (_%pattern285719%_ _%actual285720%_ _%env285721%_)
      (if (null? _%pattern285719%_)
          (if (null? _%actual285720%_) _%env285721%_ '#f)
          (if (null? _%actual285720%_)
              '#f
              (let ((_%p285726%_ (car _%pattern285719%_))
                    (_%v285727%_ (car _%actual285720%_)))
                (if (gxc#inference-variable? _%p285726%_)
                    (let ((_%$e285730%_ (assq _%p285726%_ _%env285721%_)))
                      (if _%$e285730%_
                          (let ((_%binding285733%_ _%$e285730%_))
                            (if (equal? (##cdr _%binding285733%_) _%v285727%_)
                                (gxc#inference-match
                                 (cdr _%pattern285719%_)
                                 (cdr _%actual285720%_)
                                 _%env285721%_)
                                '#f))
                          (gxc#inference-match
                           (cdr _%pattern285719%_)
                           (cdr _%actual285720%_)
                           (cons (cons _%p285726%_ _%v285727%_)
                                 _%env285721%_))))
                    (if (equal? _%p285726%_ _%v285727%_)
                        (gxc#inference-match
                         (cdr _%pattern285719%_)
                         (cdr _%actual285720%_)
                         _%env285721%_)
                        '#f)))))))
  (define gxc#inference-substitute
    (lambda (_%atom285714%_ _%env285715%_)
      (map (lambda (_%x285717%_)
             (let ()
               (##fast-call
                agetq__case1
                _%x285717%_
                _%env285715%_
                _%x285717%_)))
           _%atom285714%_)))
  (define gxc#__inference-obligations
    (lambda (_%rules285643%_ _%goal285644%_)
      (let ((_%rules285653%_ _%rules285643%_))
        (let ((__tmp286718
               (lambda (_%rule285665%_)
                 (let ((_%$%env285666285668%_
                        (gxc#inference-match
                         (cadr _%rule285665%_)
                         _%goal285644%_
                         '())))
                   (if _%$%env285666285668%_
                       (let ((_%env285670%_ _%$%env285666285668%_))
                         (map (lambda (_%$%g285671285673%_)
                                (gxc#inference-substitute
                                 _%$%g285671285673%_
                                 _%env285670%_))
                              (caddr _%rule285665%_)))
                       '#f))))
              (__tmp286717
               (let* ((_%h285684%_ _%rules285653%_)
                      (_%key285687%_ (car _%goal285644%_))
                      (_%default285690%_ '())
                      (_%key285712%_
                       (let ((_%owner285704%_ _%h285684%_)
                             (_%candidate285706%_ _%key285687%_))
                         _%candidate285706%_)))
                 (##fast-call
                  __hash-ref__case1
                  _%h285684%_
                  _%key285712%_
                  _%default285690%_))))
          (##fast-call ormap__0 __tmp286718 __tmp286717)))))
  (define gxc#inference-obligations
    (lambda (_%rules285621%_ _%goal285622%_)
      (let ((_%rules285631%_
             (let ((_g286696_ _%rules285621%_))
               (if (##structure-direct-instance-of? _g286696_ 'HashTable::t)
                   _g286696_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g286696_))))))
        (gxc#__inference-obligations _%rules285631%_ _%goal285622%_))))
  (define gxc#inference-consequences__%
    (lambda (_%rules285575%_
             _%facts285576%_
             _%relation285577%_
             _%limit285578%_)
      (let* ((_%rules285580%_ _%rules285575%_)
             (_%facts285583%_ _%facts285576%_)
             (_%relation285586%_ _%relation285577%_)
             (_%goal285589%_ '#f)
             (_%budget285592%_ _%limit285578%_)
             (_%rules285596%_
              (let ((_g286697_ _%rules285580%_))
                (if (##structure-direct-instance-of? _g286697_ 'HashTable::t)
                    _g286697_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g286697_))))))
        (gxc#__inference-search
         _%rules285596%_
         _%facts285583%_
         _%relation285586%_
         _%goal285589%_
         _%budget285592%_))))
  (define gxc#inference-consequences__0
    (lambda (_%rules285610%_ _%facts285611%_ _%relation285612%_)
      (let ((_%limit285614%_
             (##unchecked-structure-ref
              (let () (declare (not safe)) (gxc#current-compile-budgets))
              '2
              '#f
              '#f)))
        (gxc#inference-consequences__%
         _%rules285610%_
         _%facts285611%_
         _%relation285612%_
         _%limit285614%_))))
  (define gxc#inference-consequences
    (lambda (_g286719_
             _g286720_
             _g286721_
             #!optional
             (_g286722_ '#!missing-argument))
      (cond ((##eq? _g286722_ '#!missing-argument)
             (gxc#inference-consequences__0 _g286719_ _g286720_ _g286721_))
            (else
             (gxc#inference-consequences__%
              _g286719_
              _g286720_
              _g286721_
              _g286722_)))))
  (define gxc#inference-query__%
    (lambda (_%rules285528%_ _%facts285529%_ _%goal285530%_ _%limit285531%_)
      (let* ((_%rules285533%_ _%rules285528%_)
             (_%facts285536%_ _%facts285529%_)
             (_%relation285539%_ (car _%goal285530%_))
             (_%goal285542%_ _%goal285530%_)
             (_%budget285545%_ _%limit285531%_)
             (_%rules285549%_
              (let ((_g286698_ _%rules285533%_))
                (if (##structure-direct-instance-of? _g286698_ 'HashTable::t)
                    _g286698_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g286698_))))))
        (gxc#__inference-search
         _%rules285549%_
         _%facts285536%_
         _%relation285539%_
         _%goal285542%_
         _%budget285545%_))))
  (define gxc#inference-query__0
    (lambda (_%rules285563%_ _%facts285564%_ _%goal285565%_)
      (let ((_%limit285567%_
             (##unchecked-structure-ref
              (let () (declare (not safe)) (gxc#current-compile-budgets))
              '2
              '#f
              '#f)))
        (gxc#inference-query__%
         _%rules285563%_
         _%facts285564%_
         _%goal285565%_
         _%limit285567%_))))
  (define gxc#inference-query
    (lambda (_g286723_
             _g286724_
             _g286725_
             #!optional
             (_g286726_ '#!missing-argument))
      (cond ((##eq? _g286726_ '#!missing-argument)
             (gxc#inference-query__0 _g286723_ _g286724_ _g286725_))
            (else
             (gxc#inference-query__%
              _g286723_
              _g286724_
              _g286725_
              _g286726_)))))
  (define gxc#__inference-search
    (lambda (_%rules284754%_
             _%facts284755%_
             _%relation284756%_
             _%goal284757%_
             _%budget284758%_)
      (let ((_%rules284767%_ _%rules284754%_))
        (letrec* ((_%limit284779%_ _%budget284758%_)
                  (_%exhausted?284782%_ '#f)
                  (_%known284783%_
                   (let ()
                     (##fast-call
                      make-hash-table__%
                      '#f
                      absent-value
                      absent-value
                      absent-value
                      absent-value
                      absent-value
                      absent-value
                      absent-value)))
                  (_%by-relation284784%_
                   (let () (declare (not safe)) (make-hash-table-eq)))
                  (_%by-operand284785%_
                   (let () (declare (not safe)) (make-hash-table-eq)))
                  (_%matching-facts284786%_
                   (lambda (_%pattern285453%_ _%env285454%_)
                     (let* ((_%first285456%_
                             (if (pair? (cdr _%pattern285453%_))
                                 (cadr _%pattern285453%_)
                                 '#f))
                            (_%key285458%_
                             (if (gxc#inference-variable? _%first285456%_)
                                 (let ()
                                   (##fast-call
                                    agetq__0
                                    _%first285456%_
                                    _%env285454%_))
                                 _%first285456%_)))
                       (if (symbol? _%key285458%_)
                           (let* ((_%h285470%_ _%by-operand284785%_)
                                  (_%key285473%_ _%key285458%_)
                                  (_%key285494%_
                                   (let ((_%owner285486%_ _%h285470%_)
                                         (_%candidate285488%_ _%key285473%_))
                                     _%candidate285488%_)))
                             (##fast-call
                              __hash-get
                              _%h285470%_
                              _%key285494%_))
                           (let* ((_%h285501%_ _%by-relation284784%_)
                                  (_%key285504%_ (car _%pattern285453%_))
                                  (_%key285525%_
                                   (let ((_%owner285517%_ _%h285501%_)
                                         (_%candidate285519%_ _%key285504%_))
                                     _%candidate285519%_)))
                             (##fast-call
                              __hash-get
                              _%h285501%_
                              _%key285525%_))))))
                  (_%selected284787%_ '())
                  (_%seen284788%_ '())
                  (_%changed284789%_ '())
                  (_%contrary284790%_
                   (if _%goal284757%_ (cons 'refutes _%goal284757%_) '#f))
                  (_%select!284791%_
                   (lambda (_%relation285374%_)
                     (if (or (memq _%relation285374%_ _%seen284788%_)
                             (let* ((_%h285386%_ gxc#inference-guards)
                                    (_%key285389%_ _%relation285374%_)
                                    (_%key285410%_
                                     (let ((_%owner285402%_ _%h285386%_)
                                           (_%candidate285404%_ _%key285389%_))
                                       _%candidate285404%_)))
                               (##fast-call
                                __hash-get
                                _%h285386%_
                                _%key285410%_)))
                         '#!void
                         (begin
                           (set! _%seen284788%_
                                 (cons _%relation285374%_ _%seen284788%_))
                           (for-each
                            (lambda (_%rule285412%_)
                              (set! _%selected284787%_
                                    (cons _%rule285412%_ _%selected284787%_))
                              (for-each
                               (lambda (_%atom285414%_)
                                 (let ((__tmp286727 (car _%atom285414%_)))
                                   (declare (not safe))
                                   (_%select!284791%_ __tmp286727)))
                               (caddr _%rule285412%_)))
                            (let* ((_%h285423%_ _%rules284767%_)
                                   (_%key285426%_ _%relation285374%_)
                                   (_%default285429%_ '())
                                   (_%key285451%_
                                    (let ((_%owner285443%_ _%h285423%_)
                                          (_%candidate285445%_ _%key285426%_))
                                      _%candidate285445%_)))
                              (##fast-call
                               __hash-ref__case1
                               _%h285423%_
                               _%key285451%_
                               _%default285429%_)))))))
                  (_%record!284792%_
                   (lambda (_%proof285166%_)
                     (let ((_%atom285168%_
                            (##direct-structure-ref
                             _%proof285166%_
                             '1
                             gxc#inference-proof::t
                             '#f)))
                       (if (let* ((_%h285177%_ _%known284783%_)
                                  (_%key285180%_ _%atom285168%_)
                                  (_%key285201%_
                                   (let ((_%owner285193%_ _%h285177%_)
                                         (_%candidate285195%_ _%key285180%_))
                                     _%candidate285195%_)))
                             (##fast-call
                              __hash-get
                              _%h285177%_
                              _%key285201%_))
                           '#!void
                           (begin
                             (let* ((_%h285208%_ _%known284783%_)
                                    (_%key285211%_ _%atom285168%_)
                                    (_%value285214%_ _%proof285166%_)
                                    (_%key285236%_
                                     (let ((_%owner285228%_ _%h285208%_)
                                           (_%candidate285230%_ _%key285211%_))
                                       _%candidate285230%_))
                                    (_%value285246%_
                                     (let ((_%owner285238%_ _%h285208%_)
                                           (_%candidate285240%_
                                            _%value285214%_))
                                       _%candidate285240%_)))
                               (##fast-call
                                __hash-put!
                                _%h285208%_
                                _%key285236%_
                                _%value285246%_))
                             (let* ((_%h285255%_ _%by-relation284784%_)
                                    (_%key285258%_ (car _%atom285168%_))
                                    (_%update285265%_
                                     (lambda (_%$%g285260285262%_)
                                       (cons _%proof285166%_
                                             _%$%g285260285262%_)))
                                    (_%default285268%_ '())
                                    (_%key285293%_
                                     (let ((_%owner285285%_ _%h285255%_)
                                           (_%candidate285287%_ _%key285258%_))
                                       _%candidate285287%_))
                                    (_%update285309%_
                                     (let ((_%owner285295%_ _%h285255%_)
                                           (_%candidate285297%_
                                            _%update285265%_))
                                       _%candidate285297%_)))
                               (##fast-call
                                __hash-update!__case1
                                _%h285255%_
                                _%key285293%_
                                _%update285309%_
                                _%default285268%_))
                             (if (and (pair? (cdr _%atom285168%_))
                                      (symbol? (cadr _%atom285168%_)))
                                 (let* ((_%h285318%_ _%by-operand284785%_)
                                        (_%key285321%_ (cadr _%atom285168%_))
                                        (_%update285328%_
                                         (lambda (_%$%g285323285325%_)
                                           (cons _%proof285166%_
                                                 _%$%g285323285325%_)))
                                        (_%default285331%_ '())
                                        (_%key285356%_
                                         (let ((_%owner285348%_ _%h285318%_)
                                               (_%candidate285350%_
                                                _%key285321%_))
                                           _%candidate285350%_))
                                        (_%update285372%_
                                         (let ((_%owner285358%_ _%h285318%_)
                                               (_%candidate285360%_
                                                _%update285328%_))
                                           _%candidate285360%_)))
                                   (##fast-call
                                    __hash-update!__case1
                                    _%h285318%_
                                    _%key285356%_
                                    _%update285372%_
                                    _%default285331%_))
                                 '#!void)
                             (if (memq (car _%atom285168%_) _%changed284789%_)
                                 '#!void
                                 (set! _%changed284789%_
                                       (cons (car _%atom285168%_)
                                             _%changed284789%_))))))))
                  (_%apply-rule!284793%_
                   (lambda (_%rule285015%_)
                     (let* ((_%$%rule285016285027%_ _%rule285015%_)
                            (_%$%E285018285031%_
                             (lambda ()
                               (let ()
                                 (declare (not safe))
                                 (error '"No clause matching"
                                        _%$%rule285016285027%_
                                        '([name head premises])))
                               '#!void))
                            (_%$%K285019285142%_
                             (lambda (_%premises285034%_
                                      _%head285035%_
                                      _%name285036%_)
                               (let _%join285038%_ ((_%rest285040%_
                                                     _%premises285034%_)
                                                    (_%env285041%_ '())
                                                    (_%proofs285042%_ '()))
                                 (if _%exhausted?284782%_
                                     '#!void
                                     (if (null? _%rest285040%_)
                                         (let ((_%goal285046%_
                                                (gxc#inference-substitute
                                                 _%head285035%_
                                                 _%env285041%_)))
                                           (if (let* ((_%h285061%_
                                                       _%known284783%_)
                                                      (_%key285064%_
                                                       _%goal285046%_)
                                                      (_%key285085%_
                                                       (let ((_%owner285077%_
                                                              _%h285061%_)
                                                             (_%candidate285079%_
                                                              _%key285064%_))
                                                         _%candidate285079%_)))
                                                 (##fast-call
                                                  __hash-get
                                                  _%h285061%_
                                                  _%key285085%_))
                                               '#!void
                                               (let ((__tmp286728
                                                      (##structure
                                                       gxc#inference-proof::t
                                                       _%goal285046%_
                                                       _%name285036%_
                                                       (reverse _%proofs285042%_))))
                                                 (declare (not safe))
                                                 (_%record!284792%_
                                                  __tmp286728))))
                                         (let ((_%$e285118%_
                                                (let* ((_%h285092%_
                                                        gxc#inference-guards)
                                                       (_%key285095%_
                                                        (caar _%rest285040%_))
                                                       (_%key285116%_
                                                        (let ((_%owner285108%_
                                                               _%h285092%_)
                                                              (_%candidate285110%_
                                                               _%key285095%_))
                                                          _%candidate285110%_)))
                                                  (##fast-call
                                                   __hash-get
                                                   _%h285092%_
                                                   _%key285116%_))))
                                           (if _%$e285118%_
                                               (let* ((_%guard285121%_
                                                       _%$e285118%_)
                                                      (_%premise285123%_
                                                       (gxc#inference-substitute
                                                        (car _%rest285040%_)
                                                        _%env285041%_)))
                                                 (if (let ((__tmp286730
                                                            (##direct-structure-ref
                                                             _%guard285121%_
                                                             '2
                                                             gxc#inference-guard::t
                                                             '#f))
                                                           (__tmp286729
                                                            (cdr _%premise285123%_)))
                                                       (declare (not safe))
                                                       (__tmp286730
                                                        __tmp286729))
                                                     (let ((__tmp286732
                                                            (cdr _%rest285040%_))
                                                           (__tmp286731
                                                            (cons (##structure
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gxc#inference-proof::t
                           _%premise285123%_
                           (car _%premise285123%_)
                           '())
                          _%proofs285042%_)))
               (declare (not safe))
               (_%join285038%_ __tmp286732 _%env285041%_ __tmp286731))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#!void))
                                               (let ((_%pattern285126%_
                                                      (car _%rest285040%_)))
                                                 (let _%scan285128%_ ((_%candidates285130%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (_%matching-facts284786%_
                                  _%pattern285126%_
                                  _%env285041%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if (pair? _%candidates285130%_)
                                                       (if (zero? _%limit284779%_)
                                                           (set! _%exhausted?284782%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#t)
                   (let ()
                     (set! _%limit284779%_ (fx- _%limit284779%_ '1))
                     (let* ((_%proof285135%_ (##car _%candidates285130%_))
                            (_%$%extended285136285138%_
                             (gxc#inference-match
                              _%pattern285126%_
                              (##direct-structure-ref
                               _%proof285135%_
                               '1
                               gxc#inference-proof::t
                               '#f)
                              _%env285041%_)))
                       (if _%$%extended285136285138%_
                           (let ((_%extended285140%_
                                  _%$%extended285136285138%_))
                             (let ((__tmp286734 (cdr _%rest285040%_))
                                   (__tmp286733
                                    (cons _%proof285135%_ _%proofs285042%_)))
                               (declare (not safe))
                               (_%join285038%_
                                __tmp286734
                                _%extended285140%_
                                __tmp286733)))
                           '#f))
                     (let ((__tmp286735 (##cdr _%candidates285130%_)))
                       (declare (not safe))
                       (_%scan285128%_ __tmp286735))))
               '#!void)))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                       (if (pair? _%$%rule285016285027%_)
                           (let ((_%$%hd285020285145%_
                                  (##car _%$%rule285016285027%_))
                                 (_%$%tl285021285147%_
                                  (##cdr _%$%rule285016285027%_)))
                             (let ((_%name285150%_ _%$%hd285020285145%_))
                               (if (pair? _%$%tl285021285147%_)
                                   (let ((_%$%hd285022285152%_
                                          (##car _%$%tl285021285147%_))
                                         (_%$%tl285023285154%_
                                          (##cdr _%$%tl285021285147%_)))
                                     (let ((_%head285157%_
                                            _%$%hd285022285152%_))
                                       (if (pair? _%$%tl285023285154%_)
                                           (let ((_%$%hd285024285159%_
                                                  (##car _%$%tl285023285154%_))
                                                 (_%$%tl285025285161%_
                                                  (##cdr _%$%tl285023285154%_)))
                                             (let ((_%premises285164%_
                                                    _%$%hd285024285159%_))
                                               (if (null? _%$%tl285025285161%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K285019285142%_
                                                      _%premises285164%_
                                                      _%head285157%_
                                                      _%name285150%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E285018285031%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E285018285031%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E285018285031%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E285018285031%_)))))))
          (let () (declare (not safe)) (_%select!284791%_ _%relation284756%_))
          (if _%goal284757%_
              (let () (declare (not safe)) (_%select!284791%_ 'refutes))
              '#!void)
          (for-each _%record!284792%_ _%facts284755%_)
          (let _%saturate284795%_ ((_%dirty284797%_ '#f))
            (let ((_%$e284832%_
                   (if _%goal284757%_
                       (let* ((_%h284806%_ _%known284783%_)
                              (_%key284809%_ _%goal284757%_)
                              (_%key284830%_
                               (let ((_%owner284822%_ _%h284806%_)
                                     (_%candidate284824%_ _%key284809%_))
                                 _%candidate284824%_)))
                         (##fast-call __hash-get _%h284806%_ _%key284830%_))
                       '#f)))
              (if _%$e284832%_
                  (let* ((_%status284839%_ 'proven)
                         (_%proof284842%_ _%$e284832%_)
                         (_%status284849%_
                          (let ((_%val284846%_ _%status284839%_))
                            _%val284846%_))
                         (_%proof284865%_
                          (let ((_%val284857%_ _%proof284842%_))
                            (if (or (not _%val284857%_)
                                    (##structure-direct-instance-of?
                                     _%val284857%_
                                     'gxc#inference-proof::t))
                                _%val284857%_
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (raise-contract-violation-error
                                     '"contract violation"
                                     'context:
                                     'gerbil/compiler/inference
                                     'contract:
                                     '((lambda (val)
                                         (or (not val) (inference-proof? val)))
                                       val)
                                     'value:
                                     _%val284857%_))
                                  '#!void)))))
                    (gxc#__make-inference-answer
                     _%status284849%_
                     _%proof284865%_))
                  (let ((_%$e284900%_
                         (if _%contrary284790%_
                             (let* ((_%h284874%_ _%known284783%_)
                                    (_%key284877%_ _%contrary284790%_)
                                    (_%key284898%_
                                     (let ((_%owner284890%_ _%h284874%_)
                                           (_%candidate284892%_ _%key284877%_))
                                       _%candidate284892%_)))
                               (##fast-call
                                __hash-get
                                _%h284874%_
                                _%key284898%_))
                             '#f)))
                    (if _%$e284900%_
                        (let* ((_%status284907%_ 'refuted)
                               (_%proof284910%_ _%$e284900%_)
                               (_%status284917%_
                                (let ((_%val284914%_ _%status284907%_))
                                  _%val284914%_))
                               (_%proof284933%_
                                (let ((_%val284925%_ _%proof284910%_))
                                  (if (or (not _%val284925%_)
                                          (##structure-direct-instance-of?
                                           _%val284925%_
                                           'gxc#inference-proof::t))
                                      _%val284925%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           'gerbil/compiler/inference
                                           'contract:
                                           '((lambda (val)
                                               (or (not val)
                                                   (inference-proof? val)))
                                             val)
                                           'value:
                                           _%val284925%_))
                                        '#!void)))))
                          (gxc#__make-inference-answer
                           _%status284917%_
                           _%proof284933%_))
                        (if (or (null? _%dirty284797%_) _%exhausted?284782%_)
                            (let ()
                              (if _%exhausted?284782%_
                                  (let ((__tmp286736
                                         (if _%goal284757%_
                                             '"could not settle query for"
                                             '"partial results for")))
                                    (declare (not safe))
                                    (gxc#warn-budget-exhausted
                                     'inference
                                     _%budget284758%_
                                     '#f
                                     __tmp286736
                                     _%relation284756%_))
                                  '#!void)
                              (if _%goal284757%_
                                  (let* ((_%status284941%_ 'unknown)
                                         (_%proof284944%_ '#f)
                                         (_%status284951%_
                                          (let ((_%val284948%_
                                                 _%status284941%_))
                                            _%val284948%_))
                                         (_%proof284966%_ _%proof284944%_))
                                    (gxc#__make-inference-answer
                                     _%status284951%_
                                     _%proof284966%_))
                                  (let* ((_%h284977%_ _%by-relation284784%_)
                                         (_%key284980%_ _%relation284756%_)
                                         (_%default284983%_ '())
                                         (_%key285005%_
                                          (let ((_%owner284997%_ _%h284977%_)
                                                (_%candidate284999%_
                                                 _%key284980%_))
                                            _%candidate284999%_)))
                                    (##fast-call
                                     __hash-ref__case1
                                     _%h284977%_
                                     _%key285005%_
                                     _%default284983%_))))
                            (let ()
                              (set! _%changed284789%_ '())
                              (for-each
                               (lambda (_%rule285008%_)
                                 (if (or (not _%dirty284797%_)
                                         (let ((__tmp286738
                                                (lambda (_%atom285013%_)
                                                  (memq (car _%atom285013%_)
                                                        _%dirty284797%_)))
                                               (__tmp286737
                                                (caddr _%rule285008%_)))
                                           (##fast-call
                                            ormap__0
                                            __tmp286738
                                            __tmp286737)))
                                     (let ()
                                       (declare (not safe))
                                       (_%apply-rule!284793%_ _%rule285008%_))
                                     '#!void))
                               _%selected284787%_)
                              (let ()
                                (declare (not safe))
                                (_%saturate284795%_
                                 _%changed284789%_)))))))))))))
  (define gxc#inference-search
    (lambda (_%rules284729%_
             _%facts284730%_
             _%relation284731%_
             _%goal284732%_
             _%budget284733%_)
      (let ((_%rules284742%_
             (let ((_g286699_ _%rules284729%_))
               (if (##structure-direct-instance-of? _g286699_ 'HashTable::t)
                   _g286699_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g286699_))))))
        (gxc#__inference-search
         _%rules284742%_
         _%facts284730%_
         _%relation284731%_
         _%goal284732%_
         _%budget284733%_)))))
