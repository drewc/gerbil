(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil-version-string (lambda () '"v0.19-dev-221-g82d6f8ce6"))
  (define gerbil-system-manifest
    (cons (cons '"Gerbil" (gerbil-version-string))
          (cons (cons '"Mighty Gerbils Gambit" (system-version-string)) '())))
  (define __build-manifest
    (let ((_%val190391%_ gerbil-system-manifest))
      (if (let ((__tmp190398
                 (lambda (_%val190396%_)
                   (and (pair? _%val190396%_)
                        (string? (##car _%val190396%_))
                        (string? (##cdr _%val190396%_))))))
            (##fast-call list-of?__1 __tmp190398 _%val190391%_))
          _%val190391%_
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/system.ss\"@16.29-16.51"
               'contract:
               '((lambda (val)
                   (and (true val)
                        (list-of?
                         (lambda (val)
                           (and (pair? val)
                                (pair-fields? string? string? val)))
                         val)))
                 val)
               'value:
               _%val190391%_))
            '#!void))))
  (define build-manifest (lambda () __build-manifest))
  (define __build-manifest-set!
    (lambda (_%new-value190362%_)
      (let ((_%new-value190371%_ _%new-value190362%_))
        (set! __build-manifest _%new-value190371%_))))
  (define build-manifest-set!
    (lambda (_%new-value190333%_)
      (let ((_%new-value190350%_
             (let ((_%val190343%_ _%new-value190333%_))
               (if (let ((__tmp190399
                          (lambda (_%val190348%_)
                            (and (pair? _%val190348%_)
                                 (string? (##car _%val190348%_))
                                 (string? (##cdr _%val190348%_))))))
                     (##fast-call list-of?__1 __tmp190399 _%val190343%_))
                   _%val190343%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/runtime/system
                        'contract:
                        '((lambda (val)
                            (and (true val)
                                 (list-of?
                                  (lambda (val)
                                    (and (pair? val)
                                         (pair-fields? string? string? val)))
                                  val)))
                          val)
                        'value:
                        _%val190343%_))
                     '#!void)))))
        (__build-manifest-set! _%new-value190350%_))))
  (define __display-build-manifest__%
    (lambda (_%manifest190248%_ _%port190249%_)
      (let* ((_%manifest190258%_ _%manifest190248%_)
             (_%port190263%_ _%port190249%_))
        (let ((_%p190277%_
               (lambda (_%$%g190272190274%_)
                 (display _%$%g190272190274%_ _%port190263%_)))
              (_%i190278%_ '0))
          (for-each
           (lambda (_%layer190280%_)
             (if (zero? _%i190278%_)
                 '#!void
                 (if (= _%i190278%_ '1)
                     (let () (declare (not safe)) (_%p190277%_ '" on "))
                     (let () (declare (not safe)) (_%p190277%_ '", "))))
             (let* ((_%$%layer190289190296%_ _%layer190280%_)
                    (_%$%E190291190300%_
                     (lambda ()
                       (error '"No clause matching"
                              _%$%layer190289190296%_
                              '([name . version]))
                       '#!void))
                    (_%$%K190292190306%_
                     (lambda (_%version190303%_ _%name190304%_)
                       (let ()
                         (declare (not safe))
                         (_%p190277%_ _%name190304%_))
                       (let () (declare (not safe)) (_%p190277%_ '" "))
                       (let ()
                         (declare (not safe))
                         (_%p190277%_ _%version190303%_)))))
               (let ((_%$%hd190293190309%_ (##car _%$%layer190289190296%_))
                     (_%$%tl190294190311%_ (##cdr _%$%layer190289190296%_)))
                 (let* ((_%name190314%_ _%$%hd190293190309%_)
                        (_%version190316%_ _%$%tl190294190311%_))
                   (declare (not safe))
                   (_%$%K190292190306%_ _%version190316%_ _%name190314%_))))
             (set! _%i190278%_ (+ _%i190278%_ '1)))
           _%manifest190258%_)))))
  (define __display-build-manifest__0
    (lambda ()
      (let* ((_%manifest190322%_ __build-manifest)
             (_%port190324%_ (current-output-port)))
        (__display-build-manifest__% _%manifest190322%_ _%port190324%_))))
  (define __display-build-manifest__1
    (lambda (_%manifest190326%_)
      (let ((_%port190328%_ (current-output-port)))
        (__display-build-manifest__% _%manifest190326%_ _%port190328%_))))
  (define __display-build-manifest
    (lambda (#!optional
             (_g190400_ '#!missing-argument)
             (_g190401_ '#!missing-argument))
      (cond ((##eq? _g190400_ '#!missing-argument)
             (__display-build-manifest__0))
            ((##eq? _g190401_ '#!missing-argument)
             (__display-build-manifest__1 _g190400_))
            (else (__display-build-manifest__% _g190400_ _g190401_)))))
  (define display-build-manifest__%
    (lambda (_%manifest190197%_ _%port190198%_)
      (let* ((_%manifest190214%_
              (let ((_%val190207%_ _%manifest190197%_))
                (if (let ((__tmp190402
                           (lambda (_%val190212%_)
                             (and (pair? _%val190212%_)
                                  (string? (##car _%val190212%_))
                                  (string? (##cdr _%val190212%_))))))
                      (##fast-call list-of?__1 __tmp190402 _%val190207%_))
                    _%val190207%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/system.ss\"@19.31-19.39"
                         'contract:
                         '((lambda (val)
                             (and (true val)
                                  (list-of?
                                   (lambda (val)
                                     (and (pair? val)
                                          (pair-fields? string? string? val)))
                                   val)))
                           val)
                         'value:
                         _%val190207%_))
                      '#!void))))
             (_%port190222%_
              (let ((_%val190219%_ _%port190198%_))
                (if (port? _%val190219%_)
                    _%val190219%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/system.ss\"@20.31-20.35"
                         'contract:
                         '(port? val)
                         'value:
                         _%val190219%_))
                      '#!void)))))
        (__display-build-manifest__% _%manifest190214%_ _%port190222%_))))
  (define display-build-manifest__0
    (lambda ()
      (let* ((_%manifest190236%_ __build-manifest)
             (_%port190238%_ (current-output-port)))
        (display-build-manifest__% _%manifest190236%_ _%port190238%_))))
  (define display-build-manifest__1
    (lambda (_%manifest190240%_)
      (let ((_%port190242%_ (current-output-port)))
        (display-build-manifest__% _%manifest190240%_ _%port190242%_))))
  (define display-build-manifest
    (lambda (#!optional
             (_g190403_ '#!missing-argument)
             (_g190404_ '#!missing-argument))
      (cond ((##eq? _g190403_ '#!missing-argument) (display-build-manifest__0))
            ((##eq? _g190404_ '#!missing-argument)
             (display-build-manifest__1 _g190403_))
            (else (display-build-manifest__% _g190403_ _g190404_)))))
  (define build-manifest/layer
    (lambda (_%layer190191%_)
      (let ((_%l190194%_ (assoc _%layer190191%_ __build-manifest)))
        (if _%l190194%_ (cons _%l190194%_ '()) '()))))
  (define build-manifest/head (lambda () (cons (car __build-manifest) '())))
  (define __build-manifest-string__%
    (lambda (_%manifest190132%_)
      (call-with-output-string
       '()
       (lambda (_%p190150%_)
         (let* ((_%manifest190152%_ _%manifest190132%_)
                (_%port190155%_ _%p190150%_)
                (_%manifest190166%_
                 (let ((_%val190159%_ _%manifest190152%_))
                   (if (let ((__tmp190405
                              (lambda (_%val190164%_)
                                (and (pair? _%val190164%_)
                                     (string? (##car _%val190164%_))
                                     (string? (##cdr _%val190164%_))))))
                         (##fast-call list-of?__1 __tmp190405 _%val190159%_))
                       _%val190159%_
                       (begin
                         (let ()
                           (declare (not safe))
                           (raise-contract-violation-error
                            '"contract violation"
                            'context:
                            'gerbil/runtime/system
                            'contract:
                            '((lambda (val)
                                (and (true val)
                                     (list-of?
                                      (lambda (val)
                                        (and (pair? val)
                                             (pair-fields?
                                              string?
                                              string?
                                              val)))
                                      val)))
                              val)
                            'value:
                            _%val190159%_))
                         '#!void))))
                (_%port190177%_
                 (let ((_%val190174%_ _%port190155%_))
                   (if (port? _%val190174%_)
                       _%val190174%_
                       (begin
                         (let ()
                           (declare (not safe))
                           (raise-contract-violation-error
                            '"contract violation"
                            'context:
                            'gerbil/runtime/system
                            'contract:
                            '(port? val)
                            'value:
                            _%val190174%_))
                         '#!void)))))
           (__display-build-manifest__% _%manifest190166%_ _%port190177%_))))))
  (define __build-manifest-string__0
    (lambda ()
      (let ((_%manifest190185%_ __build-manifest))
        (__build-manifest-string__% _%manifest190185%_))))
  (define __build-manifest-string
    (lambda (#!optional (_g190406_ '#!missing-argument))
      (cond ((##eq? _g190406_ '#!missing-argument)
             (__build-manifest-string__0))
            (else (__build-manifest-string__% _g190406_)))))
  (define build-manifest-string__%
    (lambda (_%manifest190105%_)
      (__build-manifest-string__% _%manifest190105%_)))
  (define build-manifest-string__0
    (lambda ()
      (let ((_%manifest190127%_ __build-manifest))
        (__build-manifest-string__% _%manifest190127%_))))
  (define build-manifest-string
    (lambda (#!optional (_g190407_ '#!missing-argument))
      (cond ((##eq? _g190407_ '#!missing-argument) (build-manifest-string__0))
            (else (__build-manifest-string__% _g190407_)))))
  (define gerbil-system-version-string
    (lambda ()
      (let ((_%manifest190099%_ gerbil-system-manifest))
        (__build-manifest-string__% _%manifest190099%_))))
  (define __gerbil-greeting
    (let ((_%val190094%_ (gerbil-system-version-string))) _%val190094%_))
  (define gerbil-greeting (lambda () __gerbil-greeting))
  (define __gerbil-greeting-set!
    (lambda (_%new-value190069%_)
      (let ((_%new-value190078%_ _%new-value190069%_))
        (set! __gerbil-greeting
              (let ((_%val190090%_ _%new-value190078%_)) _%val190090%_)))))
  (define gerbil-greeting-set!
    (lambda (_%new-value190044%_)
      (let ((_%new-value190057%_
             (let ((_%val190054%_ _%new-value190044%_))
               (if (string? _%val190054%_)
                   _%val190054%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/runtime/system
                        'contract:
                        '(string? val)
                        'value:
                        _%val190054%_))
                     '#!void)))))
        (__gerbil-greeting-set! _%new-value190057%_))))
  (define gerbil-system (lambda () 'gerbil-gambit))
  (define gerbil-home
    (lambda ()
      (let ((_%$e190040%_ (##getenv '"GERBIL_HOME" '#f)))
        (if _%$e190040%_ _%$e190040%_ (path-expand '"~~")))))
  (define gerbil-path
    (lambda ()
      (let ((_%$e190036%_ (##getenv '"GERBIL_PATH" '#f)))
        (if _%$e190036%_ _%$e190036%_ (path-expand '"~/.gerbil")))))
  (define __smp?
    (let ((__tmp190408
           (lambda ()
             (if (member '"--enable-smp"
                         (let* ((_%str190011%_ (configure-command-string))
                                (_%char190014%_ '#\')
                                (_%str190021%_
                                 (let ((_%val190018%_ _%str190011%_))
                                   _%val190018%_))
                                (_%char190031%_
                                 (let ((_%val190028%_ _%char190014%_))
                                   _%val190028%_)))
                           (##fast-call
                            __string-split
                            _%str190021%_
                            _%char190031%_)))
                 '#t
                 '#f))))
      (##fast-call make-atomic-promise __tmp190408)))
  (define gerbil-runtime-smp? (lambda () (force __smp?)))
  (define __DEBUG (##getenv '"GERBIL_DEBUG" '#f)))
