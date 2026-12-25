(declare (block) (standard-bindings) (extended-bindings))
(begin
  (let ((__tmp258246
         (let ((__obj258243
                (##structure gx#top-context::t '#f '#f '#f '#f '#f)))
           (let () (##fast-call gx#top-context:::init!__0 __obj258243))
           __obj258243)))
    (declare (not safe))
    (gx#current-expander-context __tmp258246))
  (let ()
    (declare (not safe))
    (gx#current-expander-module-import gx#core-import-module))
  (let ()
    (declare (not safe))
    (gx#current-expander-module-eval gx#core-eval-module))
  (let () (declare (not safe)) (gx#current-expander-compile bootstrap-compile))
  (let () (declare (not safe)) (gx#current-expander-eval ##eval))
  (let ((__tmp258247
         (let ((__obj258244
                (##structure
                 gx#prelude-context::t
                 '#f
                 '#f
                 '#f
                 '#f
                 '#f
                 '#f
                 '#f
                 '#f)))
           (let () (##fast-call gx#prelude-context:::init!__0 __obj258244 '#f))
           __obj258244)))
    (##fast-call gx#core-bind-root-syntax!__% ':<root> __tmp258247 '#t))
  (define __load-expander-promise
    (let ((__tmp258248 (lambda () (__load-gxi))))
      (##fast-call make-atomic-promise __tmp258248)))
  (define gerbil-load-expander!
    (lambda ()
      (if __runtime-initialized
          '#!void
          (let ()
            (declare (not safe))
            (error '"runtime has not been initialized")))
      (force __load-expander-promise)))
  (define __load-gxi
    (lambda ()
      (letrec* ((_%+readtable+258219%_ __*readtable*))
        (let* ((_%core258223%_
                (let () (##fast-call gx#import-module__0 ':gerbil/core)))
               (_%pre258225%_
                (let ((__obj258245
                       (##structure
                        gx#prelude-context::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (let ()
                    (##fast-call
                     gx#prelude-context:::init!__0
                     __obj258245
                     _%core258223%_))
                  __obj258245)))
          (let ()
            (declare (not safe))
            (gx#current-expander-module-prelude _%pre258225%_))
          (let ()
            (##fast-call
             gx#core-bind-root-syntax!__%
             ':<core>
             _%pre258225%_
             '#t))
          (let () (##fast-call gx#eval-syntax__0 '(import :gerbil/core))))
        (let ((__tmp258249
               (lambda (_%src258230%_)
                 (##eval (cons '__noexpand: _%src258230%_)))))
          (declare (not safe))
          (gx#current-expander-eval __tmp258249))
        (##expand-source-set! __expand-source)
        (##macro-descr-set! __macro-descr)
        (##main-readtable-set! __*readtable*)
        (for-each
         (lambda (_%port258232%_)
           (input-port-readtable-set! _%port258232%_ _%+readtable+258219%_))
         (list ##stdin-port ##console-port))
        (for-each
         (lambda (_%port258234%_)
           (output-port-readtable-set!
            _%port258234%_
            (readtable-sharing-allowed?-set
             (output-port-readtable _%port258234%_)
             '#t)))
         (list ##stdout-port ##console-port)))))
  (define __expand-source
    (lambda (_%src258200%_)
      (letrec ((_%expand258202%_
                (lambda (_%src258216%_)
                  ((let () (declare (not safe)) (gx#current-expander-compile))
                   (let ((__tmp258250 (__source->syntax _%src258216%_)))
                     (##fast-call gx#core-expand__0 __tmp258250)))))
               (_%no-expand258203%_
                (lambda (_%src258209%_)
                  (if (let () (declare (not safe)) (__scheme-source))
                      _%src258209%_
                      (if (##source? _%src258209%_)
                          (let ((_%code258213%_ (##source-code _%src258209%_)))
                            (if (pair? _%code258213%_)
                                (if (eq? '__noexpand: (##car _%code258213%_))
                                    (##cdr _%code258213%_)
                                    '#f)
                                '#f))
                          '#f)))))
        (let ((_%$e258205%_
               (let ()
                 (declare (not safe))
                 (_%no-expand258203%_ _%src258200%_))))
          (if _%$e258205%_
              _%$e258205%_
              (let ()
                (declare (not safe))
                (_%expand258202%_ _%src258200%_)))))))
  (define __macro-descr
    (lambda (_%src258186%_ _%def-syntax?258187%_)
      (letrec ((_%fail!258189%_
                (lambda ()
                  (##raise-expression-parsing-exception
                   'ill-formed-macro-transformer
                   _%src258186%_)))
               (_%make-descr258190%_
                (lambda (_%size258194%_)
                  (let ((_%expander258197%_
                         (let ((__tmp258251
                                (lambda ()
                                  (##eval-top
                                   _%src258186%_
                                   ##interaction-cte))))
                           (##fast-call
                            call-with-parameters__1
                            __tmp258251
                            __scheme-source
                            'macro))))
                    (if (procedure? _%expander258197%_)
                        (##make-macro-descr
                         _%def-syntax?258187%_
                         _%size258194%_
                         _%expander258197%_
                         _%src258186%_)
                        (let () (declare (not safe)) (_%fail!258189%_)))))))
        (if _%def-syntax?258187%_
            (let () (declare (not safe)) (_%make-descr258190%_ '-1))
            (let ((_%code258192%_ (##source-code _%src258186%_)))
              (if (and (##pair? _%code258192%_)
                       (##memq (##source-code
                                (##sourcify
                                 (##car _%code258192%_)
                                 _%src258186%_))
                               '(##lambda lambda)))
                  (begin
                    (##shape _%src258186%_ _%src258186%_ '-3)
                    (let ((__tmp258252
                           (##form-size
                            (##sourcify
                             (##cadr _%code258192%_)
                             _%src258186%_))))
                      (declare (not safe))
                      (_%make-descr258190%_ __tmp258252)))
                  (let () (declare (not safe)) (_%fail!258189%_))))))))
  (define __source->syntax
    (lambda (_%src258175%_)
      (let _%recur258177%_ ((_%e258179%_ _%src258175%_))
        (if (##source? _%e258179%_)
            (##structure
             AST::t
             (let ((__tmp258253 (##source-code _%e258179%_)))
               (declare (not safe))
               (_%recur258177%_ __tmp258253))
             (##source-locat _%e258179%_))
            (if (pair? _%e258179%_)
                (cons (let ((__tmp258254 (##car _%e258179%_)))
                        (declare (not safe))
                        (_%recur258177%_ __tmp258254))
                      (let ((__tmp258255 (##cdr _%e258179%_)))
                        (declare (not safe))
                        (_%recur258177%_ __tmp258255)))
                (if (vector? _%e258179%_)
                    (vector-map _%recur258177%_ _%e258179%_)
                    (if (box? _%e258179%_)
                        (box (let ((__tmp258256 (unbox _%e258179%_)))
                               (declare (not safe))
                               (_%recur258177%_ __tmp258256)))
                        _%e258179%_)))))))
  (define __modstate (let () (declare (not safe)) (make-hash-table-eq)))
  (define __modstate-mx (make-mutex 'import))
  (define __modstate-cv (make-condition-variable 'import))
  (define __eval-import
    (lambda (_%in257943%_)
      (letrec ((_%import1257945%_
                (lambda (_%in258160%_ _%phi258161%_)
                  (if (##structure-direct-instance-of?
                       _%in258160%_
                       'gx#module-import::t)
                      (let ((_%iphi258164%_
                             (fx+ _%phi258161%_
                                  (##unchecked-structure-ref
                                   _%in258160%_
                                   '3
                                   '#f
                                   '#f))))
                        (if (##fxzero? _%iphi258164%_)
                            (let ((__tmp258257
                                   (##direct-structure-ref
                                    (##unchecked-structure-ref
                                     _%in258160%_
                                     '1
                                     '#f
                                     '#f)
                                    '1
                                    gx#module-export::t
                                    '#f)))
                              (declare (not safe))
                              (_%eval1257946%_ __tmp258257))
                            '#!void))
                      (if (##structure-instance-of?
                           _%in258160%_
                           'gx#module-context::t)
                          (if (fxzero? _%phi258161%_)
                              (let ()
                                (declare (not safe))
                                (_%eval1257946%_ _%in258160%_))
                              '#!void)
                          (if (##structure-direct-instance-of?
                               _%in258160%_
                               'gx#import-set::t)
                              (let ((_%iphi258168%_
                                     (fx+ _%phi258161%_
                                          (##unchecked-structure-ref
                                           _%in258160%_
                                           '2
                                           '#f
                                           '#f))))
                                (if (##fxzero? _%iphi258168%_)
                                    (let ((__tmp258258
                                           (##unchecked-structure-ref
                                            _%in258160%_
                                            '1
                                            '#f
                                            '#f)))
                                      (declare (not safe))
                                      (_%eval1257946%_ __tmp258258))
                                    (if (##fxpositive? _%iphi258168%_)
                                        (for-each
                                         (lambda (_%in258172%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%import1257945%_
                                              _%in258172%_
                                              _%iphi258168%_)))
                                         (##structure-ref
                                          (##unchecked-structure-ref
                                           _%in258160%_
                                           '1
                                           '#f
                                           '#f)
                                          '8
                                          gx#module-context::t
                                          '#f))
                                        '#!void)))
                              (let ()
                                (declare (not safe))
                                (error '"Unexpected import" _%in258160%_)))))))
               (_%eval1257946%_
                (lambda (_%ctx257950%_)
                  (mutex-lock! __modstate-mx)
                  (let ((_%$e257986%_
                         (let* ((_%h257960%_ __modstate)
                                (_%key257963%_ _%ctx257950%_)
                                (_%key257984%_
                                 (let ((_%owner257976%_ _%h257960%_)
                                       (_%candidate257978%_ _%key257963%_))
                                   _%candidate257978%_)))
                           (##fast-call
                            __hash-get
                            _%h257960%_
                            _%key257984%_))))
                    (if _%$e257986%_
                        (let* ((_%state257990%_ _%$e257986%_)
                               (_%$e257993%_ (car _%state257990%_)))
                          (if (eq? 'forcing _%$e257993%_)
                              (begin
                                (mutex-unlock! __modstate-mx __modstate-cv)
                                (let ()
                                  (declare (not safe))
                                  (_%eval1257946%_ _%ctx257950%_)))
                              (if (eq? 'ready _%$e257993%_)
                                  (begin
                                    (mutex-unlock! __modstate-mx)
                                    (cadr _%state257990%_))
                                  (if (eq? 'error _%$e257993%_)
                                      (begin
                                        (mutex-unlock! __modstate-mx)
                                        (let ((__tmp258259
                                               (cadr _%state257990%_)))
                                          (##fast-call raise __tmp258259)))
                                      (begin
                                        (mutex-unlock! __modstate-mx)
                                        (let ()
                                          (declare (not safe))
                                          (error '"internal error; unexpected module state"
                                                 _%state257990%_)))))))
                        (let ()
                          (let* ((_%h258003%_ __modstate)
                                 (_%key258006%_ _%ctx257950%_)
                                 (_%value258009%_ '(forcing))
                                 (_%key258031%_
                                  (let ((_%owner258023%_ _%h258003%_)
                                        (_%candidate258025%_ _%key258006%_))
                                    _%candidate258025%_))
                                 (_%value258041%_
                                  (let ((_%owner258033%_ _%h258003%_)
                                        (_%candidate258035%_ _%value258009%_))
                                    _%candidate258035%_)))
                            (##fast-call
                             __hash-put!
                             _%h258003%_
                             _%key258031%_
                             _%value258041%_))
                          (mutex-unlock! __modstate-mx)
                          (let* ((_%handler258099%_
                                  (lambda (_%exn258048%_)
                                    (mutex-lock! __modstate-mx)
                                    (let* ((_%h258059%_ __modstate)
                                           (_%key258062%_ _%ctx257950%_)
                                           (_%value258065%_
                                            (list 'error _%exn258048%_))
                                           (_%key258087%_
                                            (let ((_%owner258079%_ _%h258059%_)
                                                  (_%candidate258081%_
                                                   _%key258062%_))
                                              _%candidate258081%_))
                                           (_%value258097%_
                                            (let ((_%owner258089%_ _%h258059%_)
                                                  (_%candidate258091%_
                                                   _%value258065%_))
                                              _%candidate258091%_)))
                                      (##fast-call
                                       __hash-put!
                                       _%h258059%_
                                       _%key258087%_
                                       _%value258097%_))
                                    (condition-variable-broadcast!
                                     __modstate-cv)
                                    (mutex-unlock! __modstate-mx)
                                    (let ()
                                      (##fast-call raise _%exn258048%_))))
                                 (_%thunk258153%_
                                  (lambda ()
                                    (let ((_%result258103%_
                                           (let ()
                                             (##fast-call
                                              gx#core-eval-module
                                              _%ctx257950%_))))
                                      (mutex-lock! __modstate-mx)
                                      (let* ((_%h258113%_ __modstate)
                                             (_%key258116%_ _%ctx257950%_)
                                             (_%value258119%_
                                              (list 'ready _%result258103%_))
                                             (_%key258141%_
                                              (let ((_%owner258133%_
                                                     _%h258113%_)
                                                    (_%candidate258135%_
                                                     _%key258116%_))
                                                _%candidate258135%_))
                                             (_%value258151%_
                                              (let ((_%owner258143%_
                                                     _%h258113%_)
                                                    (_%candidate258145%_
                                                     _%value258119%_))
                                                _%candidate258145%_)))
                                        (##fast-call
                                         __hash-put!
                                         _%h258113%_
                                         _%key258141%_
                                         _%value258151%_))
                                      (condition-variable-broadcast!
                                       __modstate-cv)
                                      (mutex-unlock! __modstate-mx)
                                      _%result258103%_))))
                            (##fast-call
                             __with-catch
                             _%handler258099%_
                             _%thunk258153%_))))))))
        (if (list? _%in257943%_)
            (for-each
             (lambda (_%in257948%_)
               (let ()
                 (declare (not safe))
                 (_%import1257945%_ _%in257948%_ '0)))
             _%in257943%_)
            (let ()
              (declare (not safe))
              (_%import1257945%_ _%in257943%_ '0)))))))
