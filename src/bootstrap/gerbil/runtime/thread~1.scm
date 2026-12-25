(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g230052_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value228941%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g230053_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (list |[1]#_g230052_|)
     #f))
  (begin
    (define |[:0:]#@make-system-thread|
      (let ((__tmp230032 (gx#datum->syntax '#f 'make-system-thread))
            (__tmp230031 (gx#datum->syntax '#f '__make-system-thread))
            (__tmp230030
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'name)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230032
         __tmp230031
         __tmp230030)))
    (define |[:0:]#@system-thread!|
      (let ((__tmp230035 (gx#datum->syntax '#f 'system-thread!))
            (__tmp230034 (gx#datum->syntax '#f '__system-thread!))
            (__tmp230033
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'name)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230035
         __tmp230034
         __tmp230033)))
    (define |[:0:]#@system-actor!|
      (let ((__tmp230038 (gx#datum->syntax '#f 'system-actor!))
            (__tmp230037 (gx#datum->syntax '#f '__system-actor!))
            (__tmp230036
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'name)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230038
         __tmp230037
         __tmp230036)))
    (define |[:0:]#@spawn|
      (let ((__tmp230041 (gx#datum->syntax '#f 'spawn))
            (__tmp230040 (gx#datum->syntax '#f '__spawn))
            (__tmp230039
             (cons (cons (gx#datum->syntax '#f 'f)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (gx#datum->syntax '#f 'args))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230041
         __tmp230040
         __tmp230039)))
    (define |[:0:]#@spawn/name|
      (let ((__tmp230044 (gx#datum->syntax '#f 'spawn/name))
            (__tmp230043 (gx#datum->syntax '#f '__spawn/name))
            (__tmp230042
             (cons (gx#datum->syntax '#f 'name)
                   (cons (cons (gx#datum->syntax '#f 'f)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':procedure)
                                           '())))
                         (gx#datum->syntax '#f 'args)))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230044
         __tmp230043
         __tmp230042)))
    (define |[:0:]#@spawn/group|
      (let ((__tmp230047 (gx#datum->syntax '#f 'spawn/group))
            (__tmp230046 (gx#datum->syntax '#f '__spawn/group))
            (__tmp230045
             (cons (gx#datum->syntax '#f 'name)
                   (cons (cons (gx#datum->syntax '#f 'f)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':procedure)
                                           '())))
                         (gx#datum->syntax '#f 'args)))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230047
         __tmp230046
         __tmp230045)))
    (define |[:0:]#@spawn-actor|
      (let ((__tmp230050 (gx#datum->syntax '#f 'spawn-actor))
            (__tmp230049 (gx#datum->syntax '#f '__spawn-actor))
            (__tmp230048
             (cons (cons (gx#datum->syntax '#f 'f)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'args)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f 'List) '())))
                         (cons (cons (gx#datum->syntax '#f 'name)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax '#f ':t)
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f 'tgroup)
                                           (cons (gx#datum->syntax '#f ':?)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':thread-group)
                                                       '())))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230050
         __tmp230049
         __tmp230048)))
    (define |[:0:]#@unhandled-actor-exception-hook-set!|
      (let ((__tmp230055
             (gx#datum->syntax '#f 'unhandled-actor-exception-hook-set!))
            (__tmp230054
             (gx#datum->syntax '#f '__unhandled-actor-exception-hook-set!))
            (__tmp230051
             (cons (cons (gx#datum->syntax |[1]#_g230053_| 'new-value '#f '#f)
                         (cons (gx#datum->syntax '#f ':?)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230055
         __tmp230054
         __tmp230051)))
    (define |[:0:]#@with-lock|
      (let ((__tmp230059 (gx#datum->syntax '#f 'with-lock))
            (__tmp230058 (gx#datum->syntax '#f '__with-lock))
            (__tmp230057
             (cons (cons (gx#datum->syntax '#f 'mx)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':mutex) '())))
                   (cons (cons (gx#datum->syntax '#f 'proc)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (cons (gx#datum->syntax '#f 'Fn)
                                                 (cons '()
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              'R)
                                                             '())))
                                           '())))
                         '())))
            (__tmp230056 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp230059
         __tmp230058
         __tmp230057
         __tmp230056)))
    (define |[:0:]#@with-dynamic-lock|
      (let ((__tmp230063 (gx#datum->syntax '#f 'with-dynamic-lock))
            (__tmp230062 (gx#datum->syntax '#f '__with-dynamic-lock))
            (__tmp230061
             (cons (cons (gx#datum->syntax '#f 'mx)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':mutex) '())))
                   (cons (cons (gx#datum->syntax '#f 'proc)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (cons (gx#datum->syntax '#f 'Fn)
                                                 (cons '()
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              'R)
                                                             '())))
                                           '())))
                         '())))
            (__tmp230060 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp230063
         __tmp230062
         __tmp230061
         __tmp230060)))
    (define |[:0:]#@with-exception-stack-trace|
      (let ((__tmp230066 (gx#datum->syntax '#f 'with-exception-stack-trace))
            (__tmp230065 (gx#datum->syntax '#f '__with-exception-stack-trace))
            (__tmp230064
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':procedure) '())))
                   (cons (cons (gx#datum->syntax '#f 'error-port)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':port)
                                           (cons (gx#datum->syntax '#f ':=)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'current-error-port)
                                                             '())
                                                       '())))))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230066
         __tmp230065
         __tmp230064)))
    (define |[:0:]#@thread-dead?|
      (let ((__tmp230069 (gx#datum->syntax '#f 'thread-dead?))
            (__tmp230068 (gx#datum->syntax '#f '__thread-dead?))
            (__tmp230067
             (cons (cons (gx#datum->syntax '#f 'thread)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':thread) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp230069
         __tmp230068
         __tmp230067)))))
