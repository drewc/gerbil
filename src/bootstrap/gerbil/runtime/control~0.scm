(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __make-promise
    (lambda (_%thunk189825%_)
      (let ((_%thunk189835%_ _%thunk189825%_))
        (##make-delay-promise _%thunk189835%_))))
  (define make-promise
    (lambda (_%thunk189799%_)
      (if (procedure? _%thunk189799%_)
          (let ((_%thunk189810%_ _%thunk189799%_))
            (declare (not safe))
            (__make-promise _%thunk189810%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/control.ss\"@11.25-11.30"
               'contract:
               'procedure?
               'value:
               _%thunk189799%_))
            '#!void))))
  (define __make-atomic-promise
    (lambda (_%thunk189743%_)
      (let ((_%thunk189753%_ _%thunk189743%_))
        (let ((_%mx189777%_ (make-mutex 'promise))
              (_%inner189778%_
               (let ((_%thunk189771%_ _%thunk189753%_))
                 (declare (not safe))
                 (__make-promise _%thunk189771%_))))
          (let ((_%thunk189791%_
                 (lambda ()
                   (let ((_%once189785%_ (vector '0)))
                     (##dynamic-wind
                      (lambda ()
                        (declare (not interrupts-enabled))
                        (begin
                          (if (##fx= (##vector-cas! _%once189785%_ '0 '1 '0)
                                     '0)
                              '#!void
                              (error '"Cannot reenter atomic block"))
                          (mutex-lock! _%mx189777%_)))
                      (lambda () (##force-out-of-line _%inner189778%_))
                      (lambda () (mutex-unlock! _%mx189777%_)))))))
            (declare (not safe))
            (__make-promise _%thunk189791%_))))))
  (define make-atomic-promise
    (lambda (_%thunk189717%_)
      (if (procedure? _%thunk189717%_)
          (let ((_%thunk189728%_ _%thunk189717%_))
            (declare (not safe))
            (__make-atomic-promise _%thunk189728%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/control.ss\"@15.32-15.37"
               'contract:
               'procedure?
               'value:
               _%thunk189717%_))
            '#!void))))
  (define __call-with-parameters__case0
    (lambda (_%thunk189692%_)
      (let ((_%thunk189702%_ _%thunk189692%_))
        (declare (not safe))
        (_%thunk189702%_))))
  (define call-with-parameters__case0
    (lambda (_%thunk189666%_)
      (if (procedure? _%thunk189666%_)
          (let ((_%thunk189677%_ _%thunk189666%_))
            (declare (not safe))
            (__call-with-parameters__case0 _%thunk189677%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/control.ss\"@32.6-32.11"
               'contract:
               'procedure?
               'value:
               _%thunk189666%_))
            '#!void))))
  (define __call-with-parameters__case1
    (lambda (_%thunk189639%_ _%param189640%_ _%val189641%_)
      (let ((_%thunk189651%_ _%thunk189639%_))
        (##parameterize1 _%param189640%_ _%val189641%_ _%thunk189651%_))))
  (define call-with-parameters__case1
    (lambda (_%thunk189611%_ _%param189612%_ _%val189613%_)
      (if (procedure? _%thunk189611%_)
          (let ((_%thunk189624%_ _%thunk189611%_))
            (declare (not safe))
            (__call-with-parameters__case1
             _%thunk189624%_
             _%param189612%_
             _%val189613%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/control.ss\"@35.6-35.11"
               'contract:
               'procedure?
               'value:
               _%thunk189611%_))
            '#!void))))
  (define call-with-parameters__0
    (lambda (_%$%arg188906189533%_)
      (let ((_%thunk189540%_ _%$%arg188906189533%_))
        (if (procedure? _%thunk189540%_)
            (let ()
              (declare (not safe))
              (__call-with-parameters__case0 _%thunk189540%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/control
                 'contract:
                 'procedure?
                 'value:
                 _%thunk189540%_))
              '#!void)))))
  (define call-with-parameters__1
    (lambda (_%$%arg188907189546%_ _%$%arg188908189547%_ _%$%arg188909189548%_)
      (let* ((_%thunk189554%_ _%$%arg188907189546%_)
             (_%param189557%_ _%$%arg188908189547%_)
             (_%val189560%_ _%$%arg188909189548%_))
        (if (procedure? _%thunk189554%_)
            (let ()
              (declare (not safe))
              (__call-with-parameters__case1
               _%thunk189554%_
               _%param189557%_
               _%val189560%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/control
                 'contract:
                 'procedure?
                 'value:
                 _%thunk189554%_))
              '#!void)))))
  (define call-with-parameters__2
    (lambda (_%thunk189566%_ _%param189567%_ _%val189568%_ . _%rest189569%_)
      (if (procedure? _%thunk189566%_)
          (let* ((_%thunk189579%_ _%thunk189566%_)
                 (_%thunk189597%_
                  (lambda ()
                    (##apply call-with-parameters
                             _%thunk189579%_
                             _%rest189569%_)))
                 (_%param189600%_ _%param189567%_)
                 (_%val189603%_ _%val189568%_))
            (declare (not safe))
            (__call-with-parameters__case1
             _%thunk189597%_
             _%param189600%_
             _%val189603%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/control.ss\"@38.6-38.11"
               'contract:
               'procedure?
               'value:
               _%thunk189566%_))
            '#!void))))
  (define call-with-parameters
    (lambda _g189970_
      (let ((_g189971_ (##length _g189970_)))
        (cond ((##fx= _g189971_ 1) (apply call-with-parameters__0 _g189970_))
              ((##fx= _g189971_ 3) (apply call-with-parameters__1 _g189970_))
              ((##fx>= _g189971_ 3)
               (apply (lambda (_%thunk189566%_
                               _%param189567%_
                               _%val189568%_
                               .
                               _%rest189569%_)
                        (##apply call-with-parameters__2
                                 _%thunk189566%_
                                 _%param189567%_
                                 _%val189568%_
                                 _%rest189569%_))
                      _g189970_))
              (else
               (##raise-wrong-number-of-arguments-exception
                call-with-parameters
                _g189970_))))))
  (define __with-unwind-protect
    (lambda (_%K189500%_ _%fini189501%_)
      (let* ((_%K189511%_ _%K189500%_)
             (_%fini189516%_ _%fini189501%_)
             (_%once189527%_ (vector '0)))
        (##dynamic-wind
         (lambda ()
           (declare (not interrupts-enabled))
           (if (##fx= (##vector-cas! _%once189527%_ '0 '1 '0) '0)
               '#!void
               (error '"Cannot re-enter unwind protected block")))
         _%K189511%_
         _%fini189516%_))))
  (define with-unwind-protect
    (lambda (_%K189468%_ _%fini189469%_)
      (if (procedure? _%K189468%_)
          (let ((_%K189480%_ _%K189468%_))
            (if (procedure? _%fini189469%_)
                (let ((_%fini189487%_ _%fini189469%_))
                  (declare (not safe))
                  (__with-unwind-protect _%K189480%_ _%fini189487%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/control.ss\"@45.32-45.36"
                     'contract:
                     'procedure?
                     'value:
                     _%fini189469%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/control.ss\"@44.32-44.33"
               'contract:
               'procedure?
               'value:
               _%K189468%_))
            '#!void))))
  (define __with-unwind-protect!
    (lambda (_%K189423%_ _%fini189424%_)
      (let* ((_%K189434%_ _%K189423%_)
             (_%fini189439%_ _%fini189424%_)
             (_%unwinding189450%_ '#f)
             (_%E189455%_ (current-exception-handler)))
        (with-exception-handler
         (lambda (_%e189457%_)
           (##with-exception-handler
            _%E189455%_
            (lambda ()
              (if _%unwinding189450%_
                  '#!void
                  (begin
                    (set! _%unwinding189450%_ '#t)
                    (let () (declare (not safe)) (_%fini189439%_))))
              (let () (declare (not safe)) (_%E189455%_ _%e189457%_)))))
         (lambda ()
           (let ((_%result189461%_
                  (let () (declare (not safe)) (_%K189434%_))))
             (if _%unwinding189450%_
                 '#!void
                 (begin
                   (set! _%unwinding189450%_ '#t)
                   (let () (declare (not safe)) (_%fini189439%_))))
             _%result189461%_))))))
  (define with-unwind-protect!
    (lambda (_%K189391%_ _%fini189392%_)
      (if (procedure? _%K189391%_)
          (let ((_%K189403%_ _%K189391%_))
            (if (procedure? _%fini189392%_)
                (let ((_%fini189410%_ _%fini189392%_))
                  (declare (not safe))
                  (__with-unwind-protect! _%K189403%_ _%fini189410%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/control.ss\"@60.33-60.37"
                     'contract:
                     'procedure?
                     'value:
                     _%fini189392%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/control.ss\"@59.33-59.34"
               'contract:
               'procedure?
               'value:
               _%K189391%_))
            '#!void))))
  (define keyword-dispatch
    (lambda (_%kwt189270%_ _%K189271%_ . _%all-args189272%_)
      (letrec* ((_%table189274%_
                 (let ((_%val189386%_
                        (let ((_%$e189383%_ _%kwt189270%_))
                          (if _%$e189383%_ _%$e189383%_ '#()))))
                   (if (vector? _%val189386%_)
                       _%val189386%_
                       (begin
                         (let ()
                           (declare (not safe))
                           (raise-contract-violation-error
                            '"contract violation"
                            'context:
                            '"\"gerbil/runtime/control.ss\"@84.14-84.27"
                            'contract:
                            '(vector? val)
                            'value:
                            _%val189386%_))
                         '#!void)))))
        (if (procedure? _%K189271%_)
            '#!void
            (error '"keyword-dispatch: expected procedure" _%K189271%_))
        (let ((_%keys189278%_
               (let () (##fast-call make-symbolic-table__% '#f '0))))
          (let _%lp189280%_ ((_%rest189282%_ _%all-args189272%_)
                             (_%args189283%_ '#f)
                             (_%tail189284%_ '#f))
            (let* ((_%$%rest189285189293%_ _%rest189282%_)
                   (_%$%else189287189301%_
                    (lambda ()
                      (if _%args189283%_
                          (begin
                            (##set-cdr! _%tail189284%_ '())
                            (##apply _%K189271%_
                                     (cons _%keys189278%_ _%args189283%_)))
                          (_%K189271%_ _%keys189278%_))))
                   (_%$%K189289189371%_
                    (lambda (_%hd-rest189304%_ _%hd189305%_)
                      (if (keyword? _%hd189305%_)
                          (let* ((_%$%hd-rest189307189314%_ _%hd-rest189304%_)
                                 (_%$%E189309189318%_
                                  (lambda ()
                                    (error '"No clause matching"
                                           _%$%hd-rest189307189314%_
                                           '([val . rest]))
                                    '#!void))
                                 (_%$%K189310189328%_
                                  (lambda (_%rest189321%_ _%val189322%_)
                                    (if _%kwt189270%_
                                        (let ((_%n189324%_
                                               (##vector-length
                                                _%table189274%_)))
                                          (if (and (##fxpositive? _%n189324%_)
                                                   (let ((_%pos189326%_
                                                          (##fxmodulo
                                                           (##keyword-hash
                                                            _%hd189305%_)
                                                           _%n189324%_)))
                                                     (eq? _%hd189305%_
                                                          (##vector-ref
                                                           _%table189274%_
                                                           _%pos189326%_))))
                                              '#!void
                                              (error '"Unexpected keyword argument"
                                                     _%K189271%_
                                                     _%hd189305%_)))
                                        '#!void)
                                    (if (eq? (let ()
                                               (##fast-call
                                                symbolic-table-ref
                                                _%keys189278%_
                                                _%hd189305%_
                                                absent-value))
                                             absent-value)
                                        '#!void
                                        (error '"Duplicate keyword argument"
                                               _%K189271%_
                                               _%hd189305%_))
                                    (let ()
                                      (##fast-call
                                       symbolic-table-set!
                                       _%keys189278%_
                                       _%hd189305%_
                                       _%val189322%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%lp189280%_
                                       _%rest189321%_
                                       _%args189283%_
                                       _%tail189284%_)))))
                            (if (pair? _%$%hd-rest189307189314%_)
                                (let ((_%$%hd189311189331%_
                                       (##car _%$%hd-rest189307189314%_))
                                      (_%$%tl189312189333%_
                                       (##cdr _%$%hd-rest189307189314%_)))
                                  (let* ((_%val189336%_ _%$%hd189311189331%_)
                                         (_%rest189338%_ _%$%tl189312189333%_))
                                    (declare (not safe))
                                    (_%$%K189310189328%_
                                     _%rest189338%_
                                     _%val189336%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E189309189318%_))))
                          (if (eq? _%hd189305%_ '#!key)
                              (let* ((_%$%hd-rest189340189347%_
                                      _%hd-rest189304%_)
                                     (_%$%E189342189351%_
                                      (lambda ()
                                        (error '"No clause matching"
                                               _%$%hd-rest189340189347%_
                                               '([val . rest]))
                                        '#!void))
                                     (_%$%K189343189357%_
                                      (lambda (_%rest189354%_ _%val189355%_)
                                        (if _%args189283%_
                                            (begin
                                              (##set-cdr!
                                               _%tail189284%_
                                               _%hd-rest189304%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%lp189280%_
                                                 _%rest189354%_
                                                 _%args189283%_
                                                 _%hd-rest189304%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%lp189280%_
                                               _%rest189354%_
                                               _%hd-rest189304%_
                                               _%hd-rest189304%_))))))
                                (if (pair? _%$%hd-rest189340189347%_)
                                    (let ((_%$%hd189344189360%_
                                           (##car _%$%hd-rest189340189347%_))
                                          (_%$%tl189345189362%_
                                           (##cdr _%$%hd-rest189340189347%_)))
                                      (let* ((_%val189365%_
                                              _%$%hd189344189360%_)
                                             (_%rest189367%_
                                              _%$%tl189345189362%_))
                                        (declare (not safe))
                                        (_%$%K189343189357%_
                                         _%rest189367%_
                                         _%val189365%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E189342189351%_))))
                              (if (eq? _%hd189305%_ '#!rest)
                                  (if _%args189283%_
                                      (begin
                                        (##set-cdr!
                                         _%tail189284%_
                                         _%hd-rest189304%_)
                                        (##apply _%K189271%_
                                                 (cons _%keys189278%_
                                                       _%args189283%_)))
                                      (##apply _%K189271%_
                                               (cons _%keys189278%_
                                                     _%hd-rest189304%_)))
                                  (if _%args189283%_
                                      (begin
                                        (##set-cdr!
                                         _%tail189284%_
                                         _%rest189282%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%lp189280%_
                                           _%hd-rest189304%_
                                           _%args189283%_
                                           _%rest189282%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%lp189280%_
                                         _%hd-rest189304%_
                                         _%rest189282%_
                                         _%rest189282%_)))))))))
              (if (pair? _%$%rest189285189293%_)
                  (let ((_%$%hd189290189374%_ (##car _%$%rest189285189293%_))
                        (_%$%tl189291189376%_ (##cdr _%$%rest189285189293%_)))
                    (let* ((_%hd189379%_ _%$%hd189290189374%_)
                           (_%hd-rest189381%_ _%$%tl189291189376%_))
                      (declare (not safe))
                      (_%$%K189289189371%_ _%hd-rest189381%_ _%hd189379%_)))
                  (let () (declare (not safe)) (_%$%else189287189301%_)))))))))
  (define keyword-rest
    (lambda (_%kwt189262%_ . _%drop189263%_)
      (let ((_%rest189265%_ '()))
        (let ((__tmp189972
               (lambda (_%k189267%_ _%v189268%_)
                 (if (memq _%k189267%_ _%drop189263%_)
                     '#!void
                     (set! _%rest189265%_
                           (cons _%k189267%_
                                 (cons _%v189268%_ _%rest189265%_)))))))
          (##fast-call raw-table-for-each _%kwt189262%_ __tmp189972))
        _%rest189265%_))))
