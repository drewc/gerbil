(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __system_thread-group (make-thread-group 'system))
  (define system-thread-group (lambda () __system_thread-group))
  (define __make-system-thread
    (lambda (_%thunk229956%_ _%name229957%_)
      (let* ((_%thunk229966%_ _%thunk229956%_) (_%name229971%_ _%name229957%_))
        (make-thread
         (lambda () (thread-main _%thunk229966%_))
         _%name229971%_
         (system-thread-group)))))
  (define make-system-thread
    (lambda (_%thunk229925%_ _%name229926%_)
      (let* ((_%thunk229938%_
              (let ((_%val229935%_ _%thunk229925%_))
                (if (procedure? _%val229935%_)
                    _%val229935%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@18.27-18.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val229935%_))
                      '#!void))))
             (_%name229946%_
              (let ((_%val229943%_ _%name229926%_))
                (if (symbol? _%val229943%_)
                    _%val229943%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@18.48-18.52"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val229943%_))
                      '#!void)))))
        (__make-system-thread _%thunk229938%_ _%name229946%_))))
  (define __system-thread!
    (lambda (_%thunk229876%_ _%name229877%_)
      (let* ((_%thunk229886%_ _%thunk229876%_) (_%name229891%_ _%name229877%_))
        (thread-start!
         (let* ((_%thunk229901%_ _%thunk229886%_)
                (_%name229904%_ _%name229891%_)
                (_%thunk229911%_
                 (let ((_%val229908%_ _%thunk229901%_)) _%val229908%_))
                (_%name229921%_
                 (let ((_%val229918%_ _%name229904%_)) _%val229918%_)))
           (__make-system-thread _%thunk229911%_ _%name229921%_))))))
  (define system-thread!
    (lambda (_%thunk229845%_ _%name229846%_)
      (let* ((_%thunk229858%_
              (let ((_%val229855%_ _%thunk229845%_))
                (if (procedure? _%val229855%_)
                    _%val229855%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@21.23-21.28"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val229855%_))
                      '#!void))))
             (_%name229866%_
              (let ((_%val229863%_ _%name229846%_))
                (if (symbol? _%val229863%_)
                    _%val229863%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@21.44-21.48"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val229863%_))
                      '#!void)))))
        (__system-thread! _%thunk229858%_ _%name229866%_))))
  (define __system-actor!
    (lambda (_%thunk229772%_ _%name229773%_)
      (let* ((_%thunk229782%_ _%thunk229772%_)
             (_%name229787%_ _%name229773%_)
             (_%f229797%_ _%thunk229782%_)
             (_%args229800%_ '())
             (_%name229803%_ _%name229787%_)
             (_%tgroup229806%_ (system-thread-group))
             (_%f229813%_ (let ((_%val229810%_ _%f229797%_)) _%val229810%_))
             (_%args229827%_ _%args229800%_)
             (_%name229830%_ _%name229803%_)
             (_%tgroup229841%_ _%tgroup229806%_))
        (__spawn-actor
         _%f229813%_
         _%args229827%_
         _%name229830%_
         _%tgroup229841%_))))
  (define system-actor!
    (lambda (_%thunk229741%_ _%name229742%_)
      (let* ((_%thunk229754%_
              (let ((_%val229751%_ _%thunk229741%_))
                (if (procedure? _%val229751%_)
                    _%val229751%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@24.22-24.27"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val229751%_))
                      '#!void))))
             (_%name229762%_
              (let ((_%val229759%_ _%name229742%_))
                (if (symbol? _%val229759%_)
                    _%val229759%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@24.43-24.47"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val229759%_))
                      '#!void)))))
        (__system-actor! _%thunk229754%_ _%name229762%_))))
  (define __spawn
    (lambda (_%f229671%_ . _%args229672%_)
      (let* ((_%f229681%_ _%f229671%_)
             (_%f229693%_ _%f229681%_)
             (_%args229696%_ _%args229672%_)
             (_%name229699%_ '#!void)
             (_%tgroup229702%_ '#f)
             (_%f229709%_ (let ((_%val229706%_ _%f229693%_)) _%val229706%_))
             (_%args229723%_
              (let ((_%val229718%_ _%args229696%_))
                (if (let () (##fast-call list-of?__1 true _%val229718%_))
                    _%val229718%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/thread
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val229718%_))
                      '#!void))))
             (_%name229726%_ _%name229699%_)
             (_%tgroup229737%_ _%tgroup229702%_))
        (__spawn-actor
         _%f229709%_
         _%args229723%_
         _%name229726%_
         _%tgroup229737%_))))
  (define spawn
    (lambda (_%f229646%_ . _%args229647%_)
      (let ((_%f229659%_
             (let ((_%val229656%_ _%f229646%_))
               (if (procedure? _%val229656%_)
                   _%val229656%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/thread.ss\"@28.14-28.15"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val229656%_))
                     '#!void)))))
        (##apply __spawn _%f229659%_ _%args229647%_))))
  (define __spawn/name
    (lambda (_%name229575%_ _%f229576%_ . _%args229577%_)
      (let* ((_%f229586%_ _%f229576%_)
             (_%f229598%_ _%f229586%_)
             (_%args229601%_ _%args229577%_)
             (_%name229604%_ _%name229575%_)
             (_%tgroup229607%_ '#f)
             (_%f229614%_ (let ((_%val229611%_ _%f229598%_)) _%val229611%_))
             (_%args229628%_
              (let ((_%val229623%_ _%args229601%_))
                (if (let () (##fast-call list-of?__1 true _%val229623%_))
                    _%val229623%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/thread
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val229623%_))
                      '#!void))))
             (_%name229631%_ _%name229604%_)
             (_%tgroup229642%_ _%tgroup229607%_))
        (__spawn-actor
         _%f229614%_
         _%args229628%_
         _%name229631%_
         _%tgroup229642%_))))
  (define spawn/name
    (lambda (_%name229549%_ _%f229550%_ . _%args229551%_)
      (let ((_%f229563%_
             (let ((_%val229560%_ _%f229550%_))
               (if (procedure? _%val229560%_)
                   _%val229560%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/thread.ss\"@33.24-33.25"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val229560%_))
                     '#!void)))))
        (##apply __spawn/name _%name229549%_ _%f229563%_ _%args229551%_))))
  (define __spawn/group
    (lambda (_%name229475%_ _%f229476%_ . _%args229477%_)
      (let* ((_%f229486%_ _%f229476%_)
             (_%tgroup229498%_ (make-thread-group _%name229475%_))
             (_%f229500%_ _%f229486%_)
             (_%args229503%_ _%args229477%_)
             (_%name229506%_ _%name229475%_)
             (_%tgroup229509%_ _%tgroup229498%_)
             (_%f229516%_ (let ((_%val229513%_ _%f229500%_)) _%val229513%_))
             (_%args229531%_
              (let ((_%val229526%_ _%args229503%_))
                (if (let () (##fast-call list-of?__1 true _%val229526%_))
                    _%val229526%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/thread
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val229526%_))
                      '#!void))))
             (_%name229534%_ _%name229506%_)
             (_%tgroup229545%_ _%tgroup229509%_))
        (__spawn-actor
         _%f229516%_
         _%args229531%_
         _%name229534%_
         _%tgroup229545%_))))
  (define spawn/group
    (lambda (_%name229449%_ _%f229450%_ . _%args229451%_)
      (let ((_%f229463%_
             (let ((_%val229460%_ _%f229450%_))
               (if (procedure? _%val229460%_)
                   _%val229460%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/thread.ss\"@38.25-38.26"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val229460%_))
                     '#!void)))))
        (##apply __spawn/group _%name229449%_ _%f229463%_ _%args229451%_))))
  (define __spawn-actor
    (lambda (_%f229377%_ _%args229378%_ _%name229379%_ _%tgroup229380%_)
      (let* ((_%f229389%_ _%f229377%_)
             (_%args229394%_ _%args229378%_)
             (_%name229397%_ _%name229379%_)
             (_%tgroup229400%_ _%tgroup229380%_)
             (_%thunk229411%_
              (if (null? _%args229394%_)
                  _%f229389%_
                  (lambda ()
                    (let ((_g230004_ _%f229389%_) (_g230005_ _%args229394%_))
                      (if (list? _g230005_)
                          (##apply _g230004_ _g230005_)
                          (apply _g230004_ _g230005_))))))
             (_%thunk229440%_
              (lambda ()
                (let* ((_%thunk229414%_ _%thunk229411%_)
                       (_%error-port229417%_ (current-error-port))
                       (_%thunk229424%_
                        (let ((_%val229421%_ _%thunk229414%_)) _%val229421%_))
                       (_%error-port229436%_
                        (let ((_%val229433%_ _%error-port229417%_))
                          _%val229433%_)))
                  (__with-exception-stack-trace__%
                   _%thunk229424%_
                   _%error-port229436%_))))
             (_%tgroup229445%_
              (let ((_%$e229442%_ _%tgroup229400%_))
                (if _%$e229442%_ _%$e229442%_ (current-thread-group)))))
        (thread-start!
         (thread-init!
          (construct-actor-thread '#f '#f)
          (lambda () (thread-main _%thunk229440%_))
          _%name229397%_
          _%tgroup229445%_)))))
  (define spawn-actor
    (lambda (_%f229328%_ _%args229329%_ _%name229330%_ _%tgroup229331%_)
      (let* ((_%f229343%_
              (let ((_%val229340%_ _%f229328%_))
                (if (procedure? _%val229340%_)
                    _%val229340%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@43.20-43.21"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val229340%_))
                      '#!void))))
             (_%args229353%_
              (let ((_%val229348%_ _%args229329%_))
                (if (let () (##fast-call list-of?__1 true _%val229348%_))
                    _%val229348%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@44.20-44.24"
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val229348%_))
                      '#!void))))
             (_%name229356%_ _%name229330%_)
             (_%tgroup229367%_
              (let ((_%val229359%_ _%tgroup229331%_))
                (if (or (not _%val229359%_) (thread-group? _%val229359%_))
                    _%val229359%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@46.20-46.26"
                         'contract:
                         '((lambda (val) (or (not val) (thread-group? val)))
                           val)
                         'value:
                         _%val229359%_))
                      '#!void)))))
        (__spawn-actor
         _%f229343%_
         _%args229353%_
         _%name229356%_
         _%tgroup229367%_))))
  (define spawn-thread__%
    (lambda (_%thunk229305%_ _%name229306%_ _%tgroup229307%_)
      (thread-start!
       (make-thread
        (lambda () (thread-main _%thunk229305%_))
        _%name229306%_
        _%tgroup229307%_))))
  (define spawn-thread__0
    (lambda (_%thunk229313%_)
      (let* ((_%name229315%_ absent-obj) (_%tgroup229317%_ absent-obj))
        (spawn-thread__% _%thunk229313%_ _%name229315%_ _%tgroup229317%_))))
  (define spawn-thread__1
    (lambda (_%thunk229319%_ _%name229320%_)
      (let ((_%tgroup229322%_ absent-obj))
        (spawn-thread__% _%thunk229319%_ _%name229320%_ _%tgroup229322%_))))
  (define spawn-thread
    (lambda (_g230010_
             #!optional
             (_g230011_ '#!missing-argument)
             (_g230012_ '#!missing-argument))
      (cond ((##eq? _g230011_ '#!missing-argument) (spawn-thread__0 _g230010_))
            ((##eq? _g230012_ '#!missing-argument)
             (spawn-thread__1 _g230010_ _g230011_))
            (else (spawn-thread__% _g230010_ _g230011_ _g230012_)))))
  (define thread-main
    (lambda (_%thunk229261%_)
      (let* ((_%handler229294%_
              (lambda (_%exn229269%_)
                (##continuation-capture
                 (lambda (_%cont229275%_)
                   (if (procedure? __unhandled-actor-exception-hook)
                       (let* ((_%handler229283%_ void)
                              (_%thunk229287%_
                               (lambda ()
                                 (__unhandled-actor-exception-hook
                                  _%cont229275%_
                                  _%exn229269%_))))
                         (##fast-call
                          __with-catch
                          _%handler229283%_
                          _%thunk229287%_))
                       '#!void)
                   (##continuation-graft
                    (##continuation-last _%cont229275%_)
                    ##primordial-exception-handler
                    _%exn229269%_)))))
             (_%thunk229297%_ _%thunk229261%_))
        (if (procedure? _%thunk229297%_)
            (let ()
              (##fast-call
               __with-exception-handler
               _%handler229294%_
               _%thunk229297%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/thread
                 'contract:
                 'procedure?
                 'value:
                 _%thunk229297%_))
              '#!void)))))
  (define thread-local-ref__%
    (lambda (_%key229207%_ _%default229208%_)
      (let* ((_%tab229210%_ (thread-local-table))
             (_%h229221%_ _%tab229210%_)
             (_%key229224%_ _%key229207%_)
             (_%default229227%_ _%default229208%_))
        (if (##structure-instance-of? _%h229221%_ 'Table::template::t)
            (let ((_%key229249%_
                   (let ((_%owner229241%_ _%h229221%_)
                         (_%candidate229243%_ _%key229224%_))
                     ((let* ((_%obj229246%_ _%owner229241%_)
                             (__method230006
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj229246%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method230006
                            (let ()
                              (declare (not safe))
                              (__method230006 _%obj229246%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj229246%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate229243%_))))
              (##fast-call
               __hash-ref__case1
               _%h229221%_
               _%key229249%_
               _%default229227%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/thread
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h229221%_))
              '#!void)))))
  (define thread-local-ref__0
    (lambda (_%key229254%_)
      (let ((_%default229256%_ absent-obj))
        (thread-local-ref__% _%key229254%_ _%default229256%_))))
  (define thread-local-ref
    (lambda (_g230013_ #!optional (_g230014_ '#!missing-argument))
      (cond ((##eq? _g230014_ '#!missing-argument)
             (thread-local-ref__0 _g230013_))
            (else (thread-local-ref__% _g230013_ _g230014_)))))
  (define thread-local-get
    (lambda (_%key229204%_) (thread-local-ref__% _%key229204%_ '#f)))
  (define thread-local-set!
    (lambda (_%key229152%_ _%value229153%_)
      (let* ((_%tab229155%_ (thread-local-table))
             (_%h229164%_ _%tab229155%_)
             (_%key229167%_ _%key229152%_)
             (_%value229170%_ _%value229153%_))
        (if (##structure-instance-of? _%h229164%_ 'Table::template::t)
            (let* ((_%key229192%_
                    (let ((_%owner229184%_ _%h229164%_)
                          (_%candidate229186%_ _%key229167%_))
                      ((let* ((_%obj229189%_ _%owner229184%_)
                              (__method230007
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj229189%_
                                  '|[:0:]#Table::check-argument-0|))))
                         (if __method230007
                             (let ()
                               (declare (not safe))
                               (__method230007 _%obj229189%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj229189%_
                                        '|[:0:]#Table::check-argument-0|))
                               '#!void)))
                       _%candidate229186%_)))
                   (_%value229202%_
                    (let ((_%owner229194%_ _%h229164%_)
                          (_%candidate229196%_ _%value229170%_))
                      ((let* ((_%obj229199%_ _%owner229194%_)
                              (__method230008
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj229199%_
                                  '|[:0:]#Table::check-argument-1|))))
                         (if __method230008
                             (let ()
                               (declare (not safe))
                               (__method230008 _%obj229199%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj229199%_
                                        '|[:0:]#Table::check-argument-1|))
                               '#!void)))
                       _%candidate229196%_))))
              (##fast-call
               __hash-put!
               _%h229164%_
               _%key229192%_
               _%value229202%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/thread
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h229164%_))
              '#!void)))))
  (define thread-local-delete!
    (lambda (_%key229115%_)
      (let* ((_%tab229117%_ (thread-local-table))
             (_%h229126%_ _%tab229117%_)
             (_%key229129%_ _%key229115%_))
        (if (##structure-instance-of? _%h229126%_ 'Table::template::t)
            (let ((_%key229150%_
                   (let ((_%owner229142%_ _%h229126%_)
                         (_%candidate229144%_ _%key229129%_))
                     ((let* ((_%obj229147%_ _%owner229142%_)
                             (__method230009
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj229147%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method230009
                            (let ()
                              (declare (not safe))
                              (__method230009 _%obj229147%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj229147%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate229144%_))))
              (##fast-call __hash-remove! _%h229126%_ _%key229150%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/thread
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h229126%_))
              '#!void)))))
  (define thread-local-table
    (lambda ()
      (let ((_%thr229009%_ (current-thread)))
        (if (actor-thread? _%thr229009%_)
            (let ((_%$e229012%_ (actor-thread-locals _%thr229009%_)))
              (if _%$e229012%_
                  _%$e229012%_
                  (let ((_%tab229016%_
                         (let () (declare (not safe)) (make-hash-table-eq))))
                    (actor-thread-locals-set! _%thr229009%_ _%tab229016%_)
                    _%tab229016%_)))
            (if (eq? _%thr229009%_ ##primordial-thread)
                __primordial-thread-locals
                (let ()
                  (mutex-lock! __thread-locals-mutex)
                  (let ((_%$e229058%_
                         (let* ((_%h229032%_ __thread-locals)
                                (_%key229035%_ _%thr229009%_)
                                (_%key229056%_
                                 (let ((_%owner229048%_ _%h229032%_)
                                       (_%candidate229050%_ _%key229035%_))
                                   _%candidate229050%_)))
                           (##fast-call
                            __hash-get
                            _%h229032%_
                            _%key229056%_))))
                    (if _%$e229058%_
                        (let ((_%tab229062%_ _%$e229058%_))
                          (mutex-unlock! __thread-locals-mutex)
                          _%tab229062%_)
                        (let ((_%tab229066%_
                               (let ()
                                 (declare (not safe))
                                 (make-hash-table-eq))))
                          (let* ((_%h229075%_ __thread-locals)
                                 (_%key229078%_ _%thr229009%_)
                                 (_%value229081%_ _%tab229066%_)
                                 (_%key229103%_
                                  (let ((_%owner229095%_ _%h229075%_)
                                        (_%candidate229097%_ _%key229078%_))
                                    _%candidate229097%_))
                                 (_%value229113%_
                                  (let ((_%owner229105%_ _%h229075%_)
                                        (_%candidate229107%_ _%value229081%_))
                                    _%candidate229107%_)))
                            (##fast-call
                             __hash-put!
                             _%h229075%_
                             _%key229103%_
                             _%value229113%_))
                          (mutex-unlock! __thread-locals-mutex)
                          _%tab229066%_)))))))))
  (define __primordial-thread-locals
    (let () (declare (not safe)) (make-hash-table-eq)))
  (define __thread-locals
    (let () (declare (not safe)) (make-hash-table-eq 'weak-keys: '#t)))
  (define __thread-locals-mutex (make-mutex 'thread-locals))
  (define __unhandled-actor-exception-hook '#f)
  (define unhandled-actor-exception-hook
    (lambda () __unhandled-actor-exception-hook))
  (define __unhandled-actor-exception-hook-set!
    (lambda (_%new-value228970%_)
      (let ((_%new-value228979%_ _%new-value228970%_))
        (set! __unhandled-actor-exception-hook _%new-value228979%_))))
  (define unhandled-actor-exception-hook-set!
    (lambda (_%new-value228940%_)
      (let ((_%new-value228958%_
             (let ((_%val228950%_ _%new-value228940%_))
               (if (or (not _%val228950%_) (procedure? _%val228950%_))
                   _%val228950%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/runtime/thread
                        'contract:
                        '((lambda (val) (or (not val) (procedure? val))) val)
                        'value:
                        _%val228950%_))
                     '#!void)))))
        (__unhandled-actor-exception-hook-set! _%new-value228958%_))))
  (define current-thread-group
    (lambda () (thread-thread-group (current-thread))))
  (define __with-lock
    (lambda (_%mx228864%_ _%proc228865%_)
      (let* ((_%mx228875%_ _%mx228864%_)
             (_%proc228880%_ _%proc228865%_)
             (_%handler228891%_ (current-exception-handler))
             (_%handler228923%_
              (lambda (_%e228901%_)
                (mutex-unlock! _%mx228875%_)
                (let* ((_%handler228912%_ _%handler228891%_)
                       (_%thunk228916%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (_%handler228891%_ _%e228901%_)))))
                  (if (procedure? _%handler228912%_)
                      (let ()
                        (##fast-call
                         __with-exception-handler
                         _%handler228912%_
                         _%thunk228916%_))
                      (begin
                        (let ()
                          (declare (not safe))
                          (raise-contract-violation-error
                           '"contract violation"
                           'context:
                           'gerbil/runtime/thread
                           'contract:
                           'procedure?
                           'value:
                           _%handler228912%_))
                        '#!void)))
                (##thread-end-with-uncaught-exception! _%e228901%_)))
             (_%thunk228932%_
              (lambda ()
                (mutex-lock! _%mx228875%_)
                (let ((_%result228927%_
                       (let () (declare (not safe)) (_%proc228880%_))))
                  (mutex-unlock! _%mx228875%_)
                  _%result228927%_))))
        (##fast-call
         __with-exception-handler
         _%handler228923%_
         _%thunk228932%_))))
  (define with-lock
    (lambda (_%mx228831%_ _%proc228832%_)
      (let ((_%mx228845%_
             (let ((_%val228842%_ _%mx228831%_))
               (if (mutex? _%val228842%_)
                   _%val228842%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/thread.ss\"@138.22-138.24"
                        'contract:
                        '(mutex? val)
                        'value:
                        _%val228842%_))
                     '#!void)))))
        (if (procedure? _%proc228832%_)
            (let ((_%proc228851%_ _%proc228832%_))
              (declare (not safe))
              (__with-lock _%mx228845%_ _%proc228851%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/thread.ss\"@139.22-139.26"
                 'contract:
                 'procedure?
                 'value:
                 _%proc228832%_))
              '#!void)))))
  (define __with-dynamic-lock
    (lambda (_%mx228800%_ _%proc228801%_)
      (let* ((_%mx228811%_ _%mx228800%_) (_%proc228816%_ _%proc228801%_))
        (##dynamic-wind
         (lambda () (mutex-lock! _%mx228811%_))
         _%proc228816%_
         (lambda () (mutex-unlock! _%mx228811%_))))))
  (define with-dynamic-lock
    (lambda (_%mx228767%_ _%proc228768%_)
      (let ((_%mx228781%_
             (let ((_%val228778%_ _%mx228767%_))
               (if (mutex? _%val228778%_)
                   _%val228778%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/thread.ss\"@155.30-155.32"
                        'contract:
                        '(mutex? val)
                        'value:
                        _%val228778%_))
                     '#!void)))))
        (if (procedure? _%proc228768%_)
            (let ((_%proc228787%_ _%proc228768%_))
              (declare (not safe))
              (__with-dynamic-lock _%mx228781%_ _%proc228787%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/thread.ss\"@156.30-156.34"
                 'contract:
                 'procedure?
                 'value:
                 _%proc228768%_))
              '#!void)))))
  (define __with-exception-stack-trace__%
    (lambda (_%thunk228708%_ _%error-port228709%_)
      (let* ((_%thunk228718%_ _%thunk228708%_)
             (_%error-port228723%_ _%error-port228709%_)
             (_%handler228745%_
              (let ((_%E228739%_ (current-exception-handler)))
                (lambda (_%exn228741%_)
                  (##continuation-capture
                   (lambda (_%cont228743%_)
                     (if (let () (declare (not safe)) (dump-stack-trace?))
                         (dump-stack-trace!__%
                          _%cont228743%_
                          _%exn228741%_
                          _%error-port228723%_)
                         '#!void)
                     (let ()
                       (declare (not safe))
                       (_%E228739%_ _%exn228741%_)))))))
             (_%thunk228748%_ _%thunk228718%_))
        (##fast-call
         __with-exception-handler
         _%handler228745%_
         _%thunk228748%_))))
  (define __with-exception-stack-trace__0
    (lambda (_%thunk228758%_)
      (let ((_%error-port228760%_ (current-error-port)))
        (__with-exception-stack-trace__%
         _%thunk228758%_
         _%error-port228760%_))))
  (define __with-exception-stack-trace
    (lambda (_g230015_ #!optional (_g230016_ '#!missing-argument))
      (cond ((##eq? _g230016_ '#!missing-argument)
             (__with-exception-stack-trace__0 _g230015_))
            (else (__with-exception-stack-trace__% _g230015_ _g230016_)))))
  (define with-exception-stack-trace__%
    (lambda (_%thunk228666%_ _%error-port228667%_)
      (let* ((_%thunk228679%_
              (let ((_%val228676%_ _%thunk228666%_))
                (if (procedure? _%val228676%_)
                    _%val228676%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@164.35-164.40"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val228676%_))
                      '#!void))))
             (_%error-port228687%_
              (let ((_%val228684%_ _%error-port228667%_))
                (if (port? _%val228684%_)
                    _%val228684%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/thread.ss\"@165.35-165.45"
                         'contract:
                         '(port? val)
                         'value:
                         _%val228684%_))
                      '#!void)))))
        (__with-exception-stack-trace__%
         _%thunk228679%_
         _%error-port228687%_))))
  (define with-exception-stack-trace__0
    (lambda (_%thunk228700%_)
      (let ((_%error-port228702%_ (current-error-port)))
        (with-exception-stack-trace__% _%thunk228700%_ _%error-port228702%_))))
  (define with-exception-stack-trace
    (lambda (_g230017_ #!optional (_g230018_ '#!missing-argument))
      (cond ((##eq? _g230018_ '#!missing-argument)
             (with-exception-stack-trace__0 _g230017_))
            (else (with-exception-stack-trace__% _g230017_ _g230018_)))))
  (define dump-stack-trace!__%
    (lambda (_%cont228647%_ _%exn228648%_ _%error-port228649%_)
      (let ((_%out228651%_ (open-output-string)))
        (let () (##fast-call fix-port-width! _%out228651%_))
        (display '"*** Unhandled exception in " _%out228651%_)
        (display (current-thread) _%out228651%_)
        (newline _%out228651%_)
        (let () (##fast-call display-exception__% _%exn228648%_ _%out228651%_))
        (if (let () (##fast-call class-instance? StackTrace::t _%exn228648%_))
            '#!void
            (begin
              (display '"Continuation backtrace: " _%out228651%_)
              (newline _%out228651%_)
              (display-continuation-backtrace _%cont228647%_ _%out228651%_)))
        (##write-string
         (get-output-string _%out228651%_)
         _%error-port228649%_))))
  (define dump-stack-trace!__0
    (lambda (_%cont228656%_ _%exn228657%_)
      (let ((_%error-port228659%_ (current-error-port)))
        (dump-stack-trace!__%
         _%cont228656%_
         _%exn228657%_
         _%error-port228659%_))))
  (define dump-stack-trace!
    (lambda (_g230019_ _g230020_ #!optional (_g230021_ '#!missing-argument))
      (cond ((##eq? _g230021_ '#!missing-argument)
             (dump-stack-trace!__0 _g230019_ _g230020_))
            (else (dump-stack-trace!__% _g230019_ _g230020_ _g230021_)))))
  (define __thread-dead?
    (lambda (_%thread228625%_)
      (let ((_%thread228634%_ _%thread228625%_))
        (not (macro-thread-end-condvar _%thread228634%_)))))
  (define thread-dead?
    (lambda (_%thread228601%_)
      (let ((_%thread228613%_
             (let ((_%val228610%_ _%thread228601%_))
               (if (thread? _%val228610%_)
                   _%val228610%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/thread.ss\"@191.21-191.27"
                        'contract:
                        '(thread? val)
                        'value:
                        _%val228610%_))
                     '#!void)))))
        (__thread-dead? _%thread228613%_))))
  (define-type-of-thread
   actor-thread
   constructor:
   construct-actor-thread
   id:
   actor::t
   state
   locals))
