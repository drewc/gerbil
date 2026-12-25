(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __runtime-initialized '#f)
  (define __interrupt-handler
    (lambda ()
      (if __DEBUG
          (begin
            (newline (current-error-port))
            (display '"--- continuation backtrace:" (current-error-port))
            (newline (current-error-port))
            (let ((_%stack-trace-head231855%_
                   (let ((_%$e231852%_
                          (string->number
                           (##getenv '"GERBIL_DEBUG_STACKTRACE" '"10"))))
                     (if _%$e231852%_ _%$e231852%_ '10))))
              (##continuation-capture
               (lambda (_%cont231857%_)
                 (display-continuation-backtrace
                  _%cont231857%_
                  (current-error-port)
                  '1
                  '1
                  '0
                  _%stack-trace-head231855%_)))))
          '#!void)
      (##default-user-interrupt-handler)))
  (define gerbil-runtime-init!
    (lambda (_%builtin-modules231673%_)
      (if __runtime-initialized
          '#!void
          (begin
            (let () (declare (not safe)) (dump-stack-trace? '#t))
            (let* ((_%home231675%_ (let () (##fast-call gerbil-home)))
                   (_%libdir231677%_ (path-expand '"lib" _%home231675%_))
                   (_%userpath231679%_
                    (path-expand '"lib" (let () (##fast-call gerbil-path))))
                   (_%loadpath231681%_
                    (if (##getenv '"GERBIL_BUILD_PREFIX" '#f)
                        (cons _%libdir231677%_ '())
                        (cons _%userpath231679%_ (cons _%libdir231677%_ '()))))
                   (_%loadpath231738%_
                    (let ((_%$e231683%_ (##getenv '"GERBIL_LOADPATH" '#f)))
                      (if _%$e231683%_
                          (let ((_%envvar231686%_ _%$e231683%_))
                            (##append
                             (filter (lambda (_%x231688%_)
                                       (not (let* ((_%str231701%_ _%x231688%_)
                                                   (_%str231708%_
                                                    (let ((_%val231705%_
                                                           _%str231701%_))
                                                      _%val231705%_)))
                                              (##fast-call
                                               __string-empty?
                                               _%str231708%_))))
                                     (let* ((_%str231714%_ _%envvar231686%_)
                                            (_%char231717%_ '#\:)
                                            (_%str231724%_
                                             (let ((_%val231721%_
                                                    _%str231714%_))
                                               (if (string? _%val231721%_)
                                                   _%val231721%_
                                                   (begin
                                                     (let ()
                                                       (declare (not safe))
                                                       (raise-contract-violation-error
                                                        '"contract violation"
                                                        'context:
                                                        'gerbil/runtime/init
                                                        'contract:
                                                        '(string? val)
                                                        'value:
                                                        _%val231721%_))
                                                     '#!void))))
                                            (_%char231733%_
                                             (let ((_%val231730%_
                                                    _%char231717%_))
                                               _%val231730%_)))
                                       (##fast-call
                                        __string-split
                                        _%str231724%_
                                        _%char231733%_)))
                             _%loadpath231681%_))
                          _%loadpath231681%_)))
                   (_%paths231741%_ _%loadpath231738%_)
                   (_%paths231750%_
                    (let ((_%val231745%_ _%paths231741%_))
                      (if (let ()
                            (##fast-call list-of?__1 string? _%val231745%_))
                          _%val231745%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/init
                               'contract:
                               '((lambda (val)
                                   (and (true val) (list-of? string? val)))
                                 val)
                               'value:
                               _%val231745%_))
                            '#!void)))))
              (##fast-call __set-load-path! _%paths231750%_))
            (for-each
             (lambda (_%mod231758%_)
               (let* ((_%h231766%_ __modules)
                      (_%key231769%_ _%mod231758%_)
                      (_%value231772%_ 'builtin)
                      (_%key231794%_
                       (let ((_%owner231786%_ _%h231766%_)
                             (_%candidate231788%_ _%key231769%_))
                         _%candidate231788%_))
                      (_%value231804%_
                       (let ((_%owner231796%_ _%h231766%_)
                             (_%candidate231798%_ _%value231772%_))
                         _%candidate231798%_)))
                 (##fast-call
                  __hash-put!
                  _%h231766%_
                  _%key231794%_
                  _%value231804%_))
               (let* ((_%h231811%_ __modules)
                      (_%key231814%_ (string-append _%mod231758%_ '"~0"))
                      (_%value231817%_ 'builtin)
                      (_%key231839%_
                       (let ((_%owner231831%_ _%h231811%_)
                             (_%candidate231833%_ _%key231814%_))
                         _%candidate231833%_))
                      (_%value231849%_
                       (let ((_%owner231841%_ _%h231811%_)
                             (_%candidate231843%_ _%value231817%_))
                         _%candidate231843%_)))
                 (##fast-call
                  __hash-put!
                  _%h231811%_
                  _%key231839%_
                  _%value231849%_)))
             _%builtin-modules231673%_)
            (current-user-interrupt-handler __interrupt-handler)
            (current-readtable __*readtable*)
            (random-source-randomize! default-random-source)
            (set! __runtime-initialized '#t))))))
