(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g190421_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value190334%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g190422_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (list |[1]#_g190421_|)
     #f))
  (define |[1]#_g190432_|
    (gx#core-deserialize-mark
     '(0 (new-value . _%new-value190045%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g190433_|
    (##structure
     gx#syntax-quote::t
     'new-value
     #f
     (gx#current-expander-context)
     (list |[1]#_g190432_|)
     #f))
  (begin
    (define |[:0:]#@build-manifest-set!|
      (let ((__tmp190424 (gx#datum->syntax '#f 'build-manifest-set!))
            (__tmp190423 (gx#datum->syntax '#f '__build-manifest-set!))
            (__tmp190420
             (cons (cons (gx#datum->syntax |[1]#_g190422_| 'new-value '#f '#f)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'AList)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':string)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':string)
                                                       '())))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp190424
         __tmp190423
         __tmp190420)))
    (define |[:0:]#@display-build-manifest|
      (let ((__tmp190427 (gx#datum->syntax '#f 'display-build-manifest))
            (__tmp190426 (gx#datum->syntax '#f '__display-build-manifest))
            (__tmp190425
             (cons (cons (gx#datum->syntax '#f 'manifest)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'AList)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':string)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':string)
                                                       '())))
                                     (cons (gx#datum->syntax '#f ':=)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  '__build-manifest)
                                                 '())))))
                   (cons (cons (gx#datum->syntax '#f 'port)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':port)
                                           (cons (gx#datum->syntax '#f ':=)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'current-output-port)
                                                             '())
                                                       '())))))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp190427
         __tmp190426
         __tmp190425)))
    (define |[:0:]#@build-manifest-string|
      (let ((__tmp190430 (gx#datum->syntax '#f 'build-manifest-string))
            (__tmp190429 (gx#datum->syntax '#f '__build-manifest-string))
            (__tmp190428
             (cons (cons (gx#datum->syntax '#f 'manifest)
                         (cons (gx#datum->syntax '#f ':^)
                               (cons (cons (gx#datum->syntax '#f 'AList)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':string)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':string)
                                                       '())))
                                     (cons (gx#datum->syntax '#f ':=)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  '__build-manifest)
                                                 '())))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp190430
         __tmp190429
         __tmp190428)))
    (define |[:0:]#@gerbil-greeting-set!|
      (let ((__tmp190435 (gx#datum->syntax '#f 'gerbil-greeting-set!))
            (__tmp190434 (gx#datum->syntax '#f '__gerbil-greeting-set!))
            (__tmp190431
             (cons (cons (gx#datum->syntax |[1]#_g190433_| 'new-value '#f '#f)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':string) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp190435
         __tmp190434
         __tmp190431)))))
