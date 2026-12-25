(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define AST::t
    (##fast-call
     make-class-type
     'AST::t
     'syntax
     (list)
     '(e source)
     (cons (cons 'struct: '#t) '((print: e)))
     '#f))
  (define AST? (##fast-call __make-class-predicate AST::t))
  (define make-AST
    (lambda _%$args232415%_ (##apply make-instance AST::t _%$args232415%_)))
  (define AST-e (##fast-call __make-class-slot-accessor AST::t 'e))
  (define AST-source (##fast-call __make-class-slot-accessor AST::t 'source))
  (define AST-e-set! (##fast-call __make-class-slot-mutator AST::t 'e))
  (define AST-source-set!
    (##fast-call __make-class-slot-mutator AST::t 'source))
  (define &AST-e (##fast-call __make-class-slot-unchecked-accessor AST::t 'e))
  (define &AST-source
    (##fast-call __make-class-slot-unchecked-accessor AST::t 'source))
  (define &AST-e-set!
    (##fast-call __make-class-slot-unchecked-mutator AST::t 'e))
  (define &AST-source-set!
    (##fast-call __make-class-slot-unchecked-mutator AST::t 'source))
  (define __AST-e
    (lambda (_%stx232413%_)
      (if (##structure-instance-of? _%stx232413%_ 'AST::t)
          (##unchecked-structure-ref _%stx232413%_ '1 '#f '#f)
          _%stx232413%_)))
  (define AST-locat
    (lambda (_%stx232411%_)
      (if (##structure-instance-of? _%stx232411%_ 'AST::t)
          (__AST-source (##unchecked-structure-ref _%stx232411%_ '2 '#f '#f))
          '#f)))
  (define __AST-source
    (lambda (_%stx232402%_)
      (let _%lp232404%_ ((_%src232406%_ _%stx232402%_))
        (if (##structure-instance-of? _%src232406%_ 'AST::t)
            (_%lp232404%_ (##unchecked-structure-ref _%src232406%_ '2 '#f '#f))
            (if (##locat? _%src232406%_) _%src232406%_ '#f)))))
  (define __AST->datum
    (lambda (_%stx232395%_)
      (if (##structure-instance-of? _%stx232395%_ 'AST::t)
          (__AST->datum (__AST-e _%stx232395%_))
          (if (pair? _%stx232395%_)
              (cons (__AST->datum (##car _%stx232395%_))
                    (__AST->datum (##cdr _%stx232395%_)))
              (if (vector? _%stx232395%_)
                  (vector-map __AST->datum _%stx232395%_)
                  (if (box? _%stx232395%_)
                      (box (__AST->datum (unbox _%stx232395%_)))
                      _%stx232395%_))))))
  (define get-readenv
    (lambda (_%port232393%_)
      (##make-readenv
       _%port232393%_
       (current-readtable)
       __wrap-syntax
       __unwrap-syntax
       '#f
       '()
       '#f)))
  (define read-syntax__%
    (lambda (_%in232381%_)
      (let ((_%e232383%_ (##read-datum-or-eof (get-readenv _%in232381%_))))
        (if (eof-object? (__AST-e _%e232383%_))
            (__AST-e _%e232383%_)
            _%e232383%_))))
  (define read-syntax__0
    (lambda ()
      (let ((_%in232389%_ (current-input-port)))
        (read-syntax__% _%in232389%_))))
  (define read-syntax
    (lambda (#!optional (_g232420_ '#!missing-argument))
      (cond ((##eq? _g232420_ '#!missing-argument) (read-syntax__0))
            (else (read-syntax__% _g232420_)))))
  (define read-syntax-from-file
    (lambda (_%path232373%_)
      (let ((_%$e232375%_ '#f))
        (if _%$e232375%_
            _%$e232375%_
            (let ((_%r232378%_
                   (##read-all-as-a-begin-expr-from-path
                    (path-normalize _%path232373%_)
                    (current-readtable)
                    __wrap-syntax
                    __unwrap-syntax)))
              (if (vector? _%r232378%_)
                  (cdr (__AST-e (if (##fx< '1 (##vector-length _%r232378%_))
                                    (##vector-ref _%r232378%_ '1)
                                    (vector-ref _%r232378%_ '1))))
                  (error (err-code->string _%r232378%_) _%path232373%_)))))))
  (define __wrap-syntax
    (lambda (_%re232370%_ _%e232371%_)
      (if (eof-object? _%e232371%_)
          _%e232371%_
          (##structure AST::t _%e232371%_ (##readenv->locat _%re232370%_)))))
  (define __unwrap-syntax
    (lambda (_%re232367%_ _%e232368%_) (__AST-e _%e232368%_)))
  (define __pp-syntax
    (lambda (_%stx232365%_)
      (pp (__AST->datum _%stx232365%_) (current-output-port))))
  (define source-location? ##locat?)
  (define source-location-path?
    (lambda (_%obj232363%_)
      (if (source-location? _%obj232363%_)
          (string? (##locat-container _%obj232363%_))
          '#f)))
  (define source-location-path
    (lambda (_%obj232361%_)
      (if (##locat? _%obj232361%_)
          (##container->path (##locat-container _%obj232361%_))
          '#f)))
  (define SyntaxError::t
    (##fast-call
     make-class-type
     'SyntaxError::t
     'SyntaxError
     (list Exception::t StackTrace::t)
     '(message irritants where context phi marks)
     (cons (cons 'final: '#t) '())
     '#f))
  (define SyntaxError? (##fast-call __make-class-predicate SyntaxError::t))
  (define make-SyntaxError
    (lambda _%$args232358%_
      (##apply make-instance SyntaxError::t _%$args232358%_)))
  (define SyntaxError-message
    (##fast-call __make-class-slot-accessor SyntaxError::t 'message))
  (define SyntaxError-irritants
    (##fast-call __make-class-slot-accessor SyntaxError::t 'irritants))
  (define SyntaxError-where
    (##fast-call __make-class-slot-accessor SyntaxError::t 'where))
  (define SyntaxError-context
    (##fast-call __make-class-slot-accessor SyntaxError::t 'context))
  (define SyntaxError-phi
    (##fast-call __make-class-slot-accessor SyntaxError::t 'phi))
  (define SyntaxError-marks
    (##fast-call __make-class-slot-accessor SyntaxError::t 'marks))
  (define SyntaxError-continuation
    (##fast-call __make-class-slot-accessor SyntaxError::t 'continuation))
  (define SyntaxError-message-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'message))
  (define SyntaxError-irritants-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'irritants))
  (define SyntaxError-where-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'where))
  (define SyntaxError-context-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'context))
  (define SyntaxError-phi-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'phi))
  (define SyntaxError-marks-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'marks))
  (define SyntaxError-continuation-set!
    (##fast-call __make-class-slot-mutator SyntaxError::t 'continuation))
  (define &SyntaxError-message
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'message))
  (define &SyntaxError-irritants
    (##fast-call
     __make-class-slot-unchecked-accessor
     SyntaxError::t
     'irritants))
  (define &SyntaxError-where
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'where))
  (define &SyntaxError-context
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'context))
  (define &SyntaxError-phi
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'phi))
  (define &SyntaxError-marks
    (##fast-call __make-class-slot-unchecked-accessor SyntaxError::t 'marks))
  (define &SyntaxError-continuation
    (##fast-call
     __make-class-slot-unchecked-accessor
     SyntaxError::t
     'continuation))
  (define &SyntaxError-message-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'message))
  (define &SyntaxError-irritants-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     SyntaxError::t
     'irritants))
  (define &SyntaxError-where-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'where))
  (define &SyntaxError-context-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'context))
  (define &SyntaxError-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'phi))
  (define &SyntaxError-marks-set!
    (##fast-call __make-class-slot-unchecked-mutator SyntaxError::t 'marks))
  (define &SyntaxError-continuation-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     SyntaxError::t
     'continuation))
  (define SyntaxError::display-exception
    (lambda (_%self232068%_ _%port232069%_)
      (let ((_%self232079%_ _%self232068%_))
        (letrec ((_%location232092%_
                  (lambda ()
                    (letrec ((_%from-irritants232233%_
                              (lambda ()
                                (let _%lp232318%_ ((_%rest232320%_
                                                    (##unchecked-structure-ref
                                                     _%self232079%_
                                                     '3
                                                     '#f
                                                     '#f)))
                                  (let* ((_%$%rest232321232329%_
                                          _%rest232320%_)
                                         (_%$%else232323232337%_
                                          (lambda () '#f))
                                         (_%$%K232325232346%_
                                          (lambda (_%rest232340%_ _%hd232341%_)
                                            (let ((_%$e232343%_
                                                   (__AST-source
                                                    _%hd232341%_)))
                                              (if _%$e232343%_
                                                  _%$e232343%_
                                                  (_%lp232318%_
                                                   _%rest232340%_))))))
                                    (if (pair? _%$%rest232321232329%_)
                                        (let ((_%$%hd232326232349%_
                                               (##car _%$%rest232321232329%_))
                                              (_%$%tl232327232351%_
                                               (##cdr _%$%rest232321232329%_)))
                                          (let* ((_%hd232354%_
                                                  _%$%hd232326232349%_)
                                                 (_%rest232356%_
                                                  _%$%tl232327232351%_))
                                            (_%$%K232325232346%_
                                             _%rest232356%_
                                             _%hd232354%_)))
                                        (_%$%else232323232337%_))))))
                             (_%from-context232234%_
                              (lambda ()
                                (let _%lp232240%_ ((_%rest232242%_
                                                    (##unchecked-structure-ref
                                                     _%self232079%_
                                                     '4
                                                     '#f
                                                     '#f)))
                                  (let* ((_%$%rest232243232251%_
                                          _%rest232242%_)
                                         (_%$%else232245232259%_
                                          (lambda () '#f))
                                         (_%$%K232247232305%_
                                          (lambda (_%rest232262%_ _%hd232263%_)
                                            (let* ((_%$%hd232264232274%_
                                                    _%hd232263%_)
                                                   (_%$%else232266232282%_
                                                    (lambda ()
                                                      (_%lp232240%_
                                                       _%rest232262%_)))
                                                   (_%$%K232268232290%_
                                                    (lambda (_%loc232285%_)
                                                      (let ((_%$e232287%_
                                                             (__AST-source
                                                              _%loc232285%_)))
                                                        (if _%$e232287%_
                                                            _%$e232287%_
                                                            (_%lp232240%_
                                                             _%rest232262%_))))))
                                              (if (pair? _%$%hd232264232274%_)
                                                  (let ((_%$%hd232269232293%_
                                                         (##car _%$%hd232264232274%_))
                                                        (_%$%tl232270232295%_
                                                         (##cdr _%$%hd232264232274%_)))
                                                    (if (##eq? _%$%hd232269232293%_
                                                               '@)
                                                        (if (pair? _%$%tl232270232295%_)
                                                            (let ((_%$%hd232271232298%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##car _%$%tl232270232295%_))
                          (_%$%tl232272232300%_ (##cdr _%$%tl232270232295%_)))
                      (let ((_%loc232303%_ _%$%hd232271232298%_))
                        (if (null? _%$%tl232272232300%_)
                            (_%$%K232268232290%_ _%loc232303%_)
                            (_%$%else232266232282%_))))
                    (_%$%else232266232282%_))
                (_%$%else232266232282%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%else232266232282%_))))))
                                    (if (pair? _%$%rest232243232251%_)
                                        (let ((_%$%hd232248232308%_
                                               (##car _%$%rest232243232251%_))
                                              (_%$%tl232249232310%_
                                               (##cdr _%$%rest232243232251%_)))
                                          (let* ((_%hd232313%_
                                                  _%$%hd232248232308%_)
                                                 (_%rest232315%_
                                                  _%$%tl232249232310%_))
                                            (_%$%K232247232305%_
                                             _%rest232315%_
                                             _%hd232313%_)))
                                        (_%$%else232245232259%_)))))))
                      (let ((_%$e232236%_ (_%from-irritants232233%_)))
                        (if _%$e232236%_
                            _%$e232236%_
                            (_%from-context232234%_)))))))
          (##fast-call
           call-with-parameters__1
           (lambda ()
             (newline)
             (display '"*** ERROR IN ")
             (let ((_%$e232095%_ (_%location232092%_)))
               (if _%$e232095%_
                   (let ((_%loc232098%_ _%$e232095%_))
                     (##display-locat _%loc232098%_ '#t _%port232069%_))
                   (display '"?")))
             (newline)
             (displayln
              '"--- Syntax Error: "
              (##unchecked-structure-ref _%self232079%_ '2 '#f '#f))
             (let ((_%$e232101%_
                    (##unchecked-structure-ref _%self232079%_ '4 '#f '#f)))
               (if _%$e232101%_
                   (let ((_%where232104%_ _%$e232101%_))
                     (displayln '"--- Context: ")
                     (let _%lp232106%_ ((_%rest232108%_ _%where232104%_))
                       (let* ((_%$%rest232109232117%_ _%rest232108%_)
                              (_%$%else232111232125%_ (lambda () '#!void))
                              (_%$%K232113232175%_
                               (lambda (_%rest232128%_ _%hd232129%_)
                                 (let* ((_%$%hd232130232140%_ _%hd232129%_)
                                        (_%$%else232132232148%_
                                         (lambda ()
                                           (displayln '" at " _%hd232129%_)
                                           (_%lp232106%_ _%rest232128%_)))
                                        (_%$%K232134232160%_
                                         (lambda (_%ctx232151%_)
                                           (let ((_%$e232153%_
                                                  (__AST-source
                                                   _%ctx232151%_)))
                                             (if _%$e232153%_
                                                 (let ((_%loc232156%_
                                                        _%$e232153%_))
                                                   (display '" at ")
                                                   (##display-locat
                                                    _%loc232156%_
                                                    '#t
                                                    _%port232069%_)
                                                   (newline)
                                                   (_%lp232106%_
                                                    _%rest232128%_))
                                                 (if (##structure-instance-of?
                                                      _%ctx232151%_
                                                      'AST::t)
                                                     (let ()
                                                       (display '" at ")
                                                       (__pp-syntax
                                                        _%ctx232151%_)
                                                       (_%lp232106%_
                                                        _%rest232128%_))
                                                     (_%lp232106%_
                                                      _%rest232128%_)))))))
                                   (if (pair? _%$%hd232130232140%_)
                                       (let ((_%$%hd232135232163%_
                                              (##car _%$%hd232130232140%_))
                                             (_%$%tl232136232165%_
                                              (##cdr _%$%hd232130232140%_)))
                                         (if (##eq? _%$%hd232135232163%_ '@)
                                             (if (pair? _%$%tl232136232165%_)
                                                 (let ((_%$%hd232137232168%_
                                                        (##car _%$%tl232136232165%_))
                                                       (_%$%tl232138232170%_
                                                        (##cdr _%$%tl232136232165%_)))
                                                   (let ((_%ctx232173%_
                                                          _%$%hd232137232168%_))
                                                     (if (null? _%$%tl232138232170%_)
                                                         (_%$%K232134232160%_
                                                          _%ctx232173%_)
                                                         (_%$%else232132232148%_))))
                                                 (_%$%else232132232148%_))
                                             (_%$%else232132232148%_)))
                                       (_%$%else232132232148%_))))))
                         (if (pair? _%$%rest232109232117%_)
                             (let ((_%$%hd232114232178%_
                                    (##car _%$%rest232109232117%_))
                                   (_%$%tl232115232180%_
                                    (##cdr _%$%rest232109232117%_)))
                               (let* ((_%hd232183%_ _%$%hd232114232178%_)
                                      (_%rest232185%_ _%$%tl232115232180%_))
                                 (_%$%K232113232175%_
                                  _%rest232185%_
                                  _%hd232183%_)))
                             '#!void))))
                   '#!void))
             (let* ((_%$%self.irritants232186232194%_
                     (##unchecked-structure-ref _%self232079%_ '3 '#f '#f))
                    (_%$%else232188232202%_ (lambda () '#!void))
                    (_%$%K232190232215%_
                     (lambda (_%rest232205%_ _%stx232206%_)
                       (display '"... form:   ")
                       (__pp-syntax _%stx232206%_)
                       (for-each
                        (lambda (_%detail232208%_)
                          (display '"... detail: ")
                          (##write (__AST->datum _%detail232208%_))
                          (let ((_%$e232210%_ (__AST-source _%detail232208%_)))
                            (if _%$e232210%_
                                (let ((_%loc232213%_ _%$e232210%_))
                                  (display '" at ")
                                  (##display-locat
                                   _%loc232213%_
                                   '#t
                                   _%port232069%_))
                                '#!void))
                          (newline))
                        _%rest232205%_))))
               (if (pair? _%$%self.irritants232186232194%_)
                   (let ((_%$%hd232191232218%_
                          (##car _%$%self.irritants232186232194%_))
                         (_%$%tl232192232220%_
                          (##cdr _%$%self.irritants232186232194%_)))
                     (let* ((_%stx232223%_ _%$%hd232191232218%_)
                            (_%rest232225%_ _%$%tl232192232220%_))
                       (_%$%K232190232215%_ _%rest232225%_ _%stx232223%_)))
                   '#!void))
             (if __DEBUG
                 (let ((_%$%cont232226232228%_
                        (##unchecked-structure-ref _%self232079%_ '1 '#f '#f)))
                   (if _%$%cont232226232228%_
                       (let ((_%cont232230%_ _%$%cont232226232228%_))
                         (display '"--- continuation backtrace:")
                         (newline)
                         (display-continuation-backtrace _%cont232230%_))
                       '#f))
                 '#!void))
           current-output-port
           _%port232069%_)))))
  (##fast-call
   bind-method!__%
   SyntaxError::t
   'display-exception
   SyntaxError::display-exception
   '#f)
  (let* ((_%klass231933%_ SyntaxError::t)
         (_%klass231940%_
          (let ((_%val231937%_ _%klass231933%_)) _%val231937%_)))
    (##fast-call __seal-class! _%klass231940%_))
  (define make-syntax-error
    (lambda (_%message231926%_
             _%irritants231927%_
             _%where231928%_
             _%context231929%_
             _%marks231930%_
             _%phi231931%_)
      (let ((__obj232419
             (##structure SyntaxError::t '#f '#f '#f '#f '#f '#f '#f)))
        (##unchecked-structure-set! __obj232419 _%message231926%_ '2 '#f '#f)
        (##unchecked-structure-set! __obj232419 _%irritants231927%_ '3 '#f '#f)
        (##unchecked-structure-set! __obj232419 _%where231928%_ '4 '#f '#f)
        (##unchecked-structure-set! __obj232419 _%context231929%_ '5 '#f '#f)
        (##unchecked-structure-set! __obj232419 _%marks231930%_ '7 '#f '#f)
        (##unchecked-structure-set! __obj232419 _%phi231931%_ '6 '#f '#f)
        __obj232419)))
  (define syntax-error? SyntaxError?))
