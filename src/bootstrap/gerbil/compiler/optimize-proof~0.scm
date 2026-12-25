(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#indexed-literal-folders
    (cons (cons 'vector-length (cons vector? (cons vector-length '())))
          (cons (cons 'string-length (cons string? (cons string-length '())))
                (cons (cons 'u8vector-length
                            (cons u8vector? (cons u8vector-length '())))
                      (cons (cons 's8vector-length
                                  (cons s8vector? (cons s8vector-length '())))
                            (cons (cons 'u16vector-length
                                        (cons u16vector?
                                              (cons u16vector-length '())))
                                  (cons (cons 's16vector-length
                                              (cons s16vector?
                                                    (cons s16vector-length
                                                          '())))
                                        (cons (cons 'u32vector-length
                                                    (cons u32vector?
                                                          (cons u32vector-length
                                                                '())))
                                              (cons (cons 's32vector-length
                                                          (cons s32vector?
                                                                (cons s32vector-length
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons 'u64vector-length
                                                                (cons u64vector?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons u64vector-length '())))
                  (cons (cons 's64vector-length
                              (cons s64vector? (cons s64vector-length '())))
                        (cons (cons 'f32vector-length
                                    (cons f32vector?
                                          (cons f32vector-length '())))
                              (cons (cons 'f64vector-length
                                          (cons f64vector?
                                                (cons f64vector-length '())))
                                    '())))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gxc#indexed-family::t
    (let ((__tmp393725 (list))
          (__tmp393724
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-family::t
       'indexed-family
       __tmp393725
       '(length kind predicate element literal-folder)
       __tmp393724
       '#f)))
  (define gxc#indexed-family?
    (let () (##fast-call __make-class-predicate gxc#indexed-family::t)))
  (define gxc#indexed-family-length
    (let ()
      (##fast-call __make-class-slot-accessor gxc#indexed-family::t 'length)))
  (define gxc#indexed-family-kind
    (let ()
      (##fast-call __make-class-slot-accessor gxc#indexed-family::t 'kind)))
  (define gxc#indexed-family-predicate
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-family::t
       'predicate)))
  (define gxc#indexed-family-element
    (let ()
      (##fast-call __make-class-slot-accessor gxc#indexed-family::t 'element)))
  (define gxc#indexed-family-literal-folder
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-family::t
       'literal-folder)))
  (define gxc#indexed-family-unchecked-length-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#indexed-family::t 'length)))
  (define gxc#indexed-family-unchecked-kind-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#indexed-family::t 'kind)))
  (define gxc#indexed-family-unchecked-predicate-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-family::t
       'predicate)))
  (define gxc#indexed-family-unchecked-element-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#indexed-family::t 'element)))
  (define gxc#indexed-family-literal-folder-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-family::t
       'literal-folder)))
  (define gxc#&indexed-family-length
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'length)))
  (define gxc#&indexed-family-kind
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'kind)))
  (define gxc#&indexed-family-predicate
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'predicate)))
  (define gxc#&indexed-family-element
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'element)))
  (define gxc#&indexed-family-literal-folder
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-family::t
       'literal-folder)))
  (define gxc#&indexed-family-unchecked-length-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'length)))
  (define gxc#&indexed-family-unchecked-kind-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'kind)))
  (define gxc#&indexed-family-unchecked-predicate-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'predicate)))
  (define gxc#&indexed-family-unchecked-element-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'element)))
  (define gxc#&indexed-family-literal-folder-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-family::t
       'literal-folder)))
  (define gxc#__make-indexed-family
    (lambda (_%length392032%_
             _%kind392033%_
             _%predicate392034%_
             _%element392035%_
             _%literal-folder392036%_)
      (let* ((_%length392045%_ _%length392032%_)
             (_%kind392050%_ _%kind392033%_)
             (_%predicate392053%_ _%predicate392034%_)
             (_%element392056%_ _%element392035%_))
        (##structure
         gxc#indexed-family::t
         _%length392045%_
         _%kind392050%_
         _%predicate392053%_
         _%element392056%_
         _%literal-folder392036%_))))
  (define gxc#make-indexed-family
    (lambda (_%length391975%_
             _%kind391976%_
             _%predicate391977%_
             _%element391978%_
             _%literal-folder391979%_)
      (let* ((_%length391992%_
              (let ((_%val391989%_ _%length391975%_))
                (if (symbol? _%val391989%_)
                    _%val391989%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val391989%_))
                      '#!void))))
             (_%kind392000%_
              (let ((_%val391997%_ _%kind391976%_))
                (if (symbol? _%val391997%_)
                    _%val391997%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val391997%_))
                      '#!void))))
             (_%predicate392011%_
              (let ((_%val392003%_ _%predicate391977%_))
                (if (or (not _%val392003%_) (symbol? _%val392003%_))
                    _%val392003%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val392003%_))
                      '#!void))))
             (_%element392022%_
              (let ((_%val392014%_ _%element391978%_))
                (if (or (not _%val392014%_) (symbol? _%val392014%_))
                    _%val392014%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val392014%_))
                      '#!void)))))
        (gxc#__make-indexed-family
         _%length391992%_
         _%kind392000%_
         _%predicate392011%_
         _%element392022%_
         _%literal-folder391979%_))))
  (define gxc#__indexed-family-length-set!
    (lambda (_%$obj391950%_ _%length391951%_)
      (let* ((_%$obj391960%_ _%$obj391950%_)
             (_%length391965%_ _%length391951%_))
        (##unchecked-structure-set!
         _%$obj391960%_
         _%length391965%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-family-length-set!
    (lambda (_%$obj391918%_ _%length391919%_)
      (let* ((_%$obj391932%_
              (let ((_%val391929%_ _%$obj391918%_))
                (if (##structure-direct-instance-of?
                     _%val391929%_
                     'gxc#indexed-family::t)
                    _%val391929%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-family? val)
                         'value:
                         _%val391929%_))
                      '#!void))))
             (_%length391940%_
              (let ((_%val391937%_ _%length391919%_))
                (if (symbol? _%val391937%_)
                    _%val391937%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val391937%_))
                      '#!void)))))
        (gxc#__indexed-family-length-set! _%$obj391932%_ _%length391940%_))))
  (define gxc#__indexed-family-kind-set!
    (lambda (_%$obj391893%_ _%kind391894%_)
      (let* ((_%$obj391903%_ _%$obj391893%_) (_%kind391908%_ _%kind391894%_))
        (##unchecked-structure-set!
         _%$obj391903%_
         _%kind391908%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-family-kind-set!
    (lambda (_%$obj391861%_ _%kind391862%_)
      (let* ((_%$obj391875%_
              (let ((_%val391872%_ _%$obj391861%_))
                (if (##structure-direct-instance-of?
                     _%val391872%_
                     'gxc#indexed-family::t)
                    _%val391872%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-family? val)
                         'value:
                         _%val391872%_))
                      '#!void))))
             (_%kind391883%_
              (let ((_%val391880%_ _%kind391862%_))
                (if (symbol? _%val391880%_)
                    _%val391880%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val391880%_))
                      '#!void)))))
        (gxc#__indexed-family-kind-set! _%$obj391875%_ _%kind391883%_))))
  (define gxc#__indexed-family-predicate-set!
    (lambda (_%$obj391836%_ _%predicate391837%_)
      (let* ((_%$obj391846%_ _%$obj391836%_)
             (_%predicate391851%_ _%predicate391837%_))
        (##unchecked-structure-set!
         _%$obj391846%_
         _%predicate391851%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-family-predicate-set!
    (lambda (_%$obj391799%_ _%predicate391800%_)
      (let* ((_%$obj391813%_
              (let ((_%val391810%_ _%$obj391799%_))
                (if (##structure-direct-instance-of?
                     _%val391810%_
                     'gxc#indexed-family::t)
                    _%val391810%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-family? val)
                         'value:
                         _%val391810%_))
                      '#!void))))
             (_%predicate391826%_
              (let ((_%val391818%_ _%predicate391800%_))
                (if (or (not _%val391818%_) (symbol? _%val391818%_))
                    _%val391818%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val391818%_))
                      '#!void)))))
        (gxc#__indexed-family-predicate-set!
         _%$obj391813%_
         _%predicate391826%_))))
  (define gxc#__indexed-family-element-set!
    (lambda (_%$obj391774%_ _%element391775%_)
      (let* ((_%$obj391784%_ _%$obj391774%_)
             (_%element391789%_ _%element391775%_))
        (##unchecked-structure-set!
         _%$obj391784%_
         _%element391789%_
         '4
         '#f
         '#f))))
  (define gxc#indexed-family-element-set!
    (lambda (_%$obj391736%_ _%element391738%_)
      (let* ((_%$obj391751%_
              (let ((_%val391748%_ _%$obj391736%_))
                (if (##structure-direct-instance-of?
                     _%val391748%_
                     'gxc#indexed-family::t)
                    _%val391748%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-family? val)
                         'value:
                         _%val391748%_))
                      '#!void))))
             (_%element391764%_
              (let ((_%val391756%_ _%element391738%_))
                (if (or (not _%val391756%_) (symbol? _%val391756%_))
                    _%val391756%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val391756%_))
                      '#!void)))))
        (gxc#__indexed-family-element-set! _%$obj391751%_ _%element391764%_))))
  (define gxc#indexed-operation::t
    (let ((__tmp393727 (list))
          (__tmp393726
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-operation::t
       'indexed-operation
       __tmp393727
       '(unchecked family setter?)
       __tmp393726
       '#f)))
  (define gxc#indexed-operation?
    (let () (##fast-call __make-class-predicate gxc#indexed-operation::t)))
  (define gxc#indexed-operation-unchecked
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operation::t
       'unchecked)))
  (define gxc#indexed-operation-family
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operation::t
       'family)))
  (define gxc#indexed-operation-setter?
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operation::t
       'setter?)))
  (define gxc#indexed-operation-unchecked-unchecked-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operation::t
       'unchecked)))
  (define gxc#indexed-operation-unchecked-family-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operation::t
       'family)))
  (define gxc#indexed-operation-unchecked-setter?-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operation::t
       'setter?)))
  (define gxc#&indexed-operation-unchecked
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operation::t
       'unchecked)))
  (define gxc#&indexed-operation-family
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operation::t
       'family)))
  (define gxc#&indexed-operation-setter?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operation::t
       'setter?)))
  (define gxc#&indexed-operation-unchecked-unchecked-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operation::t
       'unchecked)))
  (define gxc#&indexed-operation-unchecked-family-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operation::t
       'family)))
  (define gxc#&indexed-operation-unchecked-setter?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operation::t
       'setter?)))
  (define gxc#__make-indexed-operation
    (lambda (_%unchecked391707%_ _%family391708%_ _%setter?391709%_)
      (let* ((_%unchecked391718%_ _%unchecked391707%_)
             (_%family391723%_ _%family391708%_)
             (_%setter?391726%_ _%setter?391709%_))
        (##structure
         gxc#indexed-operation::t
         _%unchecked391718%_
         _%family391723%_
         _%setter?391726%_))))
  (define gxc#make-indexed-operation
    (lambda (_%unchecked391669%_ _%family391670%_ _%setter?391671%_)
      (let* ((_%unchecked391683%_
              (let ((_%val391680%_ _%unchecked391669%_))
                (if (symbol? _%val391680%_)
                    _%val391680%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val391680%_))
                      '#!void))))
             (_%family391691%_
              (let ((_%val391688%_ _%family391670%_))
                (if (##structure-direct-instance-of?
                     _%val391688%_
                     'gxc#indexed-family::t)
                    _%val391688%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-family? val)
                         'value:
                         _%val391688%_))
                      '#!void))))
             (_%setter?391697%_
              (let ((_%val391694%_ _%setter?391671%_))
                (if (boolean? _%val391694%_)
                    _%val391694%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(boolean? val)
                         'value:
                         _%val391694%_))
                      '#!void)))))
        (gxc#__make-indexed-operation
         _%unchecked391683%_
         _%family391691%_
         _%setter?391697%_))))
  (define gxc#__indexed-operation-unchecked-set!
    (lambda (_%$obj391644%_ _%unchecked391645%_)
      (let* ((_%$obj391654%_ _%$obj391644%_)
             (_%unchecked391659%_ _%unchecked391645%_))
        (##unchecked-structure-set!
         _%$obj391654%_
         _%unchecked391659%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-operation-unchecked-set!
    (lambda (_%$obj391612%_ _%unchecked391613%_)
      (let* ((_%$obj391626%_
              (let ((_%val391623%_ _%$obj391612%_))
                (if (##structure-direct-instance-of?
                     _%val391623%_
                     'gxc#indexed-operation::t)
                    _%val391623%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operation? val)
                         'value:
                         _%val391623%_))
                      '#!void))))
             (_%unchecked391634%_
              (let ((_%val391631%_ _%unchecked391613%_))
                (if (symbol? _%val391631%_)
                    _%val391631%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val391631%_))
                      '#!void)))))
        (gxc#__indexed-operation-unchecked-set!
         _%$obj391626%_
         _%unchecked391634%_))))
  (define gxc#__indexed-operation-family-set!
    (lambda (_%$obj391587%_ _%family391588%_)
      (let* ((_%$obj391597%_ _%$obj391587%_)
             (_%family391602%_ _%family391588%_))
        (##unchecked-structure-set!
         _%$obj391597%_
         _%family391602%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-operation-family-set!
    (lambda (_%$obj391555%_ _%family391556%_)
      (let* ((_%$obj391569%_
              (let ((_%val391566%_ _%$obj391555%_))
                (if (##structure-direct-instance-of?
                     _%val391566%_
                     'gxc#indexed-operation::t)
                    _%val391566%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operation? val)
                         'value:
                         _%val391566%_))
                      '#!void))))
             (_%family391577%_
              (let ((_%val391574%_ _%family391556%_))
                (if (##structure-direct-instance-of?
                     _%val391574%_
                     'gxc#indexed-family::t)
                    _%val391574%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-family? val)
                         'value:
                         _%val391574%_))
                      '#!void)))))
        (gxc#__indexed-operation-family-set!
         _%$obj391569%_
         _%family391577%_))))
  (define gxc#__indexed-operation-setter?-set!
    (lambda (_%$obj391530%_ _%setter?391531%_)
      (let* ((_%$obj391540%_ _%$obj391530%_)
             (_%setter?391545%_ _%setter?391531%_))
        (##unchecked-structure-set!
         _%$obj391540%_
         _%setter?391545%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-operation-setter?-set!
    (lambda (_%$obj391497%_ _%setter?391499%_)
      (let* ((_%$obj391512%_
              (let ((_%val391509%_ _%$obj391497%_))
                (if (##structure-direct-instance-of?
                     _%val391509%_
                     'gxc#indexed-operation::t)
                    _%val391509%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operation? val)
                         'value:
                         _%val391509%_))
                      '#!void))))
             (_%setter?391520%_
              (let ((_%val391517%_ _%setter?391499%_))
                (if (boolean? _%val391517%_)
                    _%val391517%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(boolean? val)
                         'value:
                         _%val391517%_))
                      '#!void)))))
        (gxc#__indexed-operation-setter?-set!
         _%$obj391512%_
         _%setter?391520%_))))
  (define gxc#indexed-operations::t
    (let ((__tmp393729 (list))
          (__tmp393728
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#indexed-operations::t
       'indexed-operations
       __tmp393729
       '(calls lengths
               constructors
               results
               arguments
               stores
               store-relations
               queries
               result-operations)
       __tmp393728
       '#f)))
  (define gxc#indexed-operations?
    (let () (##fast-call __make-class-predicate gxc#indexed-operations::t)))
  (define gxc#indexed-operations-calls
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'calls)))
  (define gxc#indexed-operations-lengths
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'lengths)))
  (define gxc#indexed-operations-constructors
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'constructors)))
  (define gxc#indexed-operations-results
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'results)))
  (define gxc#indexed-operations-arguments
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'arguments)))
  (define gxc#indexed-operations-stores
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'stores)))
  (define gxc#indexed-operations-store-relations
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'store-relations)))
  (define gxc#indexed-operations-queries
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'queries)))
  (define gxc#indexed-operations-result-operations
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#indexed-operations::t
       'result-operations)))
  (define gxc#indexed-operations-unchecked-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'calls)))
  (define gxc#indexed-operations-unchecked-lengths-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'lengths)))
  (define gxc#indexed-operations-unchecked-constructors-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'constructors)))
  (define gxc#indexed-operations-unchecked-results-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'results)))
  (define gxc#indexed-operations-unchecked-arguments-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'arguments)))
  (define gxc#indexed-operations-unchecked-stores-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'stores)))
  (define gxc#indexed-operations-store-relations-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'store-relations)))
  (define gxc#indexed-operations-unchecked-queries-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'queries)))
  (define gxc#indexed-operations-unchecked-result-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#indexed-operations::t
       'result-operations)))
  (define gxc#&indexed-operations-calls
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'calls)))
  (define gxc#&indexed-operations-lengths
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'lengths)))
  (define gxc#&indexed-operations-constructors
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'constructors)))
  (define gxc#&indexed-operations-results
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'results)))
  (define gxc#&indexed-operations-arguments
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'arguments)))
  (define gxc#&indexed-operations-stores
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'stores)))
  (define gxc#&indexed-operations-store-relations
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'store-relations)))
  (define gxc#&indexed-operations-queries
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'queries)))
  (define gxc#&indexed-operations-result-operations
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#indexed-operations::t
       'result-operations)))
  (define gxc#&indexed-operations-unchecked-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'calls)))
  (define gxc#&indexed-operations-unchecked-lengths-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'lengths)))
  (define gxc#&indexed-operations-unchecked-constructors-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'constructors)))
  (define gxc#&indexed-operations-unchecked-results-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'results)))
  (define gxc#&indexed-operations-unchecked-arguments-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'arguments)))
  (define gxc#&indexed-operations-unchecked-stores-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'stores)))
  (define gxc#&indexed-operations-store-relations-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'store-relations)))
  (define gxc#&indexed-operations-unchecked-queries-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'queries)))
  (define gxc#&indexed-operations-unchecked-result-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#indexed-operations::t
       'result-operations)))
  (define gxc#__make-indexed-operations
    (lambda (_%calls391447%_
             _%lengths391448%_
             _%constructors391449%_
             _%results391450%_
             _%arguments391451%_
             _%stores391452%_
             _%store-relations391453%_
             _%queries391454%_
             _%result-operations391455%_)
      (let* ((_%calls391464%_ _%calls391447%_)
             (_%lengths391469%_ _%lengths391448%_)
             (_%constructors391472%_ _%constructors391449%_)
             (_%results391475%_ _%results391450%_)
             (_%arguments391478%_ _%arguments391451%_)
             (_%stores391481%_ _%stores391452%_)
             (_%queries391484%_ _%queries391454%_)
             (_%result-operations391487%_ _%result-operations391455%_))
        (##structure
         gxc#indexed-operations::t
         _%calls391464%_
         _%lengths391469%_
         _%constructors391472%_
         _%results391475%_
         _%arguments391478%_
         _%stores391481%_
         _%store-relations391453%_
         _%queries391484%_
         _%result-operations391487%_))))
  (define gxc#make-indexed-operations
    (lambda (_%calls391396%_
             _%lengths391397%_
             _%constructors391398%_
             _%results391399%_
             _%arguments391400%_
             _%stores391401%_
             _%store-relations391402%_
             _%queries391404%_
             _%result-operations391405%_)
      (let* ((_%calls391414%_
              (let ((_g393678_ _%calls391396%_))
                (if (##structure-direct-instance-of? _g393678_ 'HashTable::t)
                    _g393678_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393678_)))))
             (_%lengths391419%_
              (let ((_g393679_ _%lengths391397%_))
                (if (##structure-direct-instance-of? _g393679_ 'HashTable::t)
                    _g393679_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393679_)))))
             (_%constructors391422%_
              (let ((_g393680_ _%constructors391398%_))
                (if (##structure-direct-instance-of? _g393680_ 'HashTable::t)
                    _g393680_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393680_)))))
             (_%results391425%_
              (let ((_g393681_ _%results391399%_))
                (if (##structure-direct-instance-of? _g393681_ 'HashTable::t)
                    _g393681_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393681_)))))
             (_%arguments391428%_
              (let ((_g393682_ _%arguments391400%_))
                (if (##structure-direct-instance-of? _g393682_ 'HashTable::t)
                    _g393682_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393682_)))))
             (_%stores391431%_
              (let ((_g393683_ _%stores391401%_))
                (if (##structure-direct-instance-of? _g393683_ 'HashTable::t)
                    _g393683_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393683_)))))
             (_%queries391434%_
              (let ((_g393684_ _%queries391404%_))
                (if (##structure-direct-instance-of? _g393684_ 'HashTable::t)
                    _g393684_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393684_)))))
             (_%result-operations391437%_
              (let ((_g393685_ _%result-operations391405%_))
                (if (##structure-direct-instance-of? _g393685_ 'HashTable::t)
                    _g393685_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393685_))))))
        (gxc#__make-indexed-operations
         _%calls391414%_
         _%lengths391419%_
         _%constructors391422%_
         _%results391425%_
         _%arguments391428%_
         _%stores391431%_
         _%store-relations391402%_
         _%queries391434%_
         _%result-operations391437%_))))
  (define gxc#__indexed-operations-calls-set!
    (lambda (_%$obj391371%_ _%calls391372%_)
      (let* ((_%$obj391381%_ _%$obj391371%_) (_%calls391386%_ _%calls391372%_))
        (##unchecked-structure-set!
         _%$obj391381%_
         _%calls391386%_
         '1
         '#f
         '#f))))
  (define gxc#indexed-operations-calls-set!
    (lambda (_%$obj391342%_ _%calls391343%_)
      (let* ((_%$obj391356%_
              (let ((_%val391353%_ _%$obj391342%_))
                (if (##structure-direct-instance-of?
                     _%val391353%_
                     'gxc#indexed-operations::t)
                    _%val391353%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val391353%_))
                      '#!void))))
             (_%calls391361%_
              (let ((_g393686_ _%calls391343%_))
                (if (##structure-direct-instance-of? _g393686_ 'HashTable::t)
                    _g393686_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393686_))))))
        (gxc#__indexed-operations-calls-set! _%$obj391356%_ _%calls391361%_))))
  (define gxc#__indexed-operations-lengths-set!
    (lambda (_%$obj391317%_ _%lengths391318%_)
      (let* ((_%$obj391327%_ _%$obj391317%_)
             (_%lengths391332%_ _%lengths391318%_))
        (##unchecked-structure-set!
         _%$obj391327%_
         _%lengths391332%_
         '2
         '#f
         '#f))))
  (define gxc#indexed-operations-lengths-set!
    (lambda (_%$obj391288%_ _%lengths391289%_)
      (let* ((_%$obj391302%_
              (let ((_%val391299%_ _%$obj391288%_))
                (if (##structure-direct-instance-of?
                     _%val391299%_
                     'gxc#indexed-operations::t)
                    _%val391299%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val391299%_))
                      '#!void))))
             (_%lengths391307%_
              (let ((_g393687_ _%lengths391289%_))
                (if (##structure-direct-instance-of? _g393687_ 'HashTable::t)
                    _g393687_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393687_))))))
        (gxc#__indexed-operations-lengths-set!
         _%$obj391302%_
         _%lengths391307%_))))
  (define gxc#__indexed-operations-constructors-set!
    (lambda (_%$obj391263%_ _%constructors391264%_)
      (let* ((_%$obj391273%_ _%$obj391263%_)
             (_%constructors391278%_ _%constructors391264%_))
        (##unchecked-structure-set!
         _%$obj391273%_
         _%constructors391278%_
         '3
         '#f
         '#f))))
  (define gxc#indexed-operations-constructors-set!
    (lambda (_%$obj391234%_ _%constructors391235%_)
      (let* ((_%$obj391248%_
              (let ((_%val391245%_ _%$obj391234%_))
                (if (##structure-direct-instance-of?
                     _%val391245%_
                     'gxc#indexed-operations::t)
                    _%val391245%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val391245%_))
                      '#!void))))
             (_%constructors391253%_
              (let ((_g393688_ _%constructors391235%_))
                (if (##structure-direct-instance-of? _g393688_ 'HashTable::t)
                    _g393688_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393688_))))))
        (gxc#__indexed-operations-constructors-set!
         _%$obj391248%_
         _%constructors391253%_))))
  (define gxc#__indexed-operations-results-set!
    (lambda (_%$obj391209%_ _%results391210%_)
      (let* ((_%$obj391219%_ _%$obj391209%_)
             (_%results391224%_ _%results391210%_))
        (##unchecked-structure-set!
         _%$obj391219%_
         _%results391224%_
         '4
         '#f
         '#f))))
  (define gxc#indexed-operations-results-set!
    (lambda (_%$obj391180%_ _%results391181%_)
      (let* ((_%$obj391194%_
              (let ((_%val391191%_ _%$obj391180%_))
                (if (##structure-direct-instance-of?
                     _%val391191%_
                     'gxc#indexed-operations::t)
                    _%val391191%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val391191%_))
                      '#!void))))
             (_%results391199%_
              (let ((_g393689_ _%results391181%_))
                (if (##structure-direct-instance-of? _g393689_ 'HashTable::t)
                    _g393689_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393689_))))))
        (gxc#__indexed-operations-results-set!
         _%$obj391194%_
         _%results391199%_))))
  (define gxc#__indexed-operations-arguments-set!
    (lambda (_%$obj391155%_ _%arguments391156%_)
      (let* ((_%$obj391165%_ _%$obj391155%_)
             (_%arguments391170%_ _%arguments391156%_))
        (##unchecked-structure-set!
         _%$obj391165%_
         _%arguments391170%_
         '5
         '#f
         '#f))))
  (define gxc#indexed-operations-arguments-set!
    (lambda (_%$obj391126%_ _%arguments391127%_)
      (let* ((_%$obj391140%_
              (let ((_%val391137%_ _%$obj391126%_))
                (if (##structure-direct-instance-of?
                     _%val391137%_
                     'gxc#indexed-operations::t)
                    _%val391137%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val391137%_))
                      '#!void))))
             (_%arguments391145%_
              (let ((_g393690_ _%arguments391127%_))
                (if (##structure-direct-instance-of? _g393690_ 'HashTable::t)
                    _g393690_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393690_))))))
        (gxc#__indexed-operations-arguments-set!
         _%$obj391140%_
         _%arguments391145%_))))
  (define gxc#__indexed-operations-stores-set!
    (lambda (_%$obj391101%_ _%stores391102%_)
      (let* ((_%$obj391111%_ _%$obj391101%_)
             (_%stores391116%_ _%stores391102%_))
        (##unchecked-structure-set!
         _%$obj391111%_
         _%stores391116%_
         '6
         '#f
         '#f))))
  (define gxc#indexed-operations-stores-set!
    (lambda (_%$obj391072%_ _%stores391073%_)
      (let* ((_%$obj391086%_
              (let ((_%val391083%_ _%$obj391072%_))
                (if (##structure-direct-instance-of?
                     _%val391083%_
                     'gxc#indexed-operations::t)
                    _%val391083%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val391083%_))
                      '#!void))))
             (_%stores391091%_
              (let ((_g393691_ _%stores391073%_))
                (if (##structure-direct-instance-of? _g393691_ 'HashTable::t)
                    _g393691_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393691_))))))
        (gxc#__indexed-operations-stores-set!
         _%$obj391086%_
         _%stores391091%_))))
  (define gxc#__indexed-operations-queries-set!
    (lambda (_%$obj391047%_ _%queries391048%_)
      (let* ((_%$obj391057%_ _%$obj391047%_)
             (_%queries391062%_ _%queries391048%_))
        (##unchecked-structure-set!
         _%$obj391057%_
         _%queries391062%_
         '8
         '#f
         '#f))))
  (define gxc#indexed-operations-queries-set!
    (lambda (_%$obj391018%_ _%queries391019%_)
      (let* ((_%$obj391032%_
              (let ((_%val391029%_ _%$obj391018%_))
                (if (##structure-direct-instance-of?
                     _%val391029%_
                     'gxc#indexed-operations::t)
                    _%val391029%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val391029%_))
                      '#!void))))
             (_%queries391037%_
              (let ((_g393692_ _%queries391019%_))
                (if (##structure-direct-instance-of? _g393692_ 'HashTable::t)
                    _g393692_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393692_))))))
        (gxc#__indexed-operations-queries-set!
         _%$obj391032%_
         _%queries391037%_))))
  (define gxc#__indexed-operations-result-operations-set!
    (lambda (_%$obj390993%_ _%result-operations390994%_)
      (let* ((_%$obj391003%_ _%$obj390993%_)
             (_%result-operations391008%_ _%result-operations390994%_))
        (##unchecked-structure-set!
         _%$obj391003%_
         _%result-operations391008%_
         '9
         '#f
         '#f))))
  (define gxc#indexed-operations-result-operations-set!
    (lambda (_%$obj390963%_ _%result-operations390965%_)
      (let* ((_%$obj390978%_
              (let ((_%val390975%_ _%$obj390963%_))
                (if (##structure-direct-instance-of?
                     _%val390975%_
                     'gxc#indexed-operations::t)
                    _%val390975%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val390975%_))
                      '#!void))))
             (_%result-operations390983%_
              (let ((_g393693_ _%result-operations390965%_))
                (if (##structure-direct-instance-of? _g393693_ 'HashTable::t)
                    _g393693_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393693_))))))
        (gxc#__indexed-operations-result-operations-set!
         _%$obj390978%_
         _%result-operations390983%_))))
  (define gxc#__collect-indexed-operations
    (lambda (_%rules389279%_)
      (let ((_%rules389288%_ _%rules389279%_))
        (let ((_%calls389300%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%lengths389301%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%elements389302%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (for-each
           (lambda (_%rule389304%_)
             (let* ((_%$%rule389305389325%_ _%rule389304%_)
                    (_%$%else389307389333%_ (lambda () '#!void))
                    (_%$%K389309389392%_
                     (lambda (_%element389336%_ _%pred389337%_ _%kind389338%_)
                       (let* ((_%h389352%_ _%elements389302%_)
                              (_%key389355%_ _%kind389338%_)
                              (_%value389358%_
                               (cons _%pred389337%_
                                     (cons _%element389336%_ '())))
                              (_%key389380%_
                               (let ((_%owner389372%_ _%h389352%_)
                                     (_%candidate389374%_ _%key389355%_))
                                 _%candidate389374%_))
                              (_%value389390%_
                               (let ((_%owner389382%_ _%h389352%_)
                                     (_%candidate389384%_ _%value389358%_))
                                 _%candidate389384%_)))
                         (##fast-call
                          __hash-put!
                          _%h389352%_
                          _%key389380%_
                          _%value389390%_)))))
               (if (pair? _%$%rule389305389325%_)
                   (let ((_%$%tl389311389395%_ (##cdr _%$%rule389305389325%_)))
                     (if (pair? _%$%tl389311389395%_)
                         (let ((_%$%hd389312389398%_
                                (##car _%$%tl389311389395%_))
                               (_%$%tl389313389400%_
                                (##cdr _%$%tl389311389395%_)))
                           (if (pair? _%$%hd389312389398%_)
                               (let ((_%$%hd389316389403%_
                                      (##car _%$%hd389312389398%_))
                                     (_%$%tl389317389405%_
                                      (##cdr _%$%hd389312389398%_)))
                                 (if (##eq? _%$%hd389316389403%_
                                            'indexed-elements)
                                     (if (pair? _%$%tl389317389405%_)
                                         (let ((_%$%hd389318389408%_
                                                (##car _%$%tl389317389405%_))
                                               (_%$%tl389319389410%_
                                                (##cdr _%$%tl389317389405%_)))
                                           (let ((_%kind389413%_
                                                  _%$%hd389318389408%_))
                                             (if (pair? _%$%tl389319389410%_)
                                                 (let ((_%$%hd389320389415%_
                                                        (##car _%$%tl389319389410%_))
                                                       (_%$%tl389321389417%_
                                                        (##cdr _%$%tl389319389410%_)))
                                                   (let ((_%pred389420%_
                                                          _%$%hd389320389415%_))
                                                     (if (pair? _%$%tl389321389417%_)
                                                         (let ((_%$%hd389322389422%_
                                                                (##car _%$%tl389321389417%_))
                                                               (_%$%tl389323389424%_
                                                                (##cdr _%$%tl389321389417%_)))
                                                           (let ((_%element389427%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd389322389422%_))
                     (if (null? _%$%tl389323389424%_)
                         (if (pair? _%$%tl389313389400%_)
                             (let ((_%$%hd389314389429%_
                                    (##car _%$%tl389313389400%_))
                                   (_%$%tl389315389431%_
                                    (##cdr _%$%tl389313389400%_)))
                               (if (null? _%$%hd389314389429%_)
                                   (if (null? _%$%tl389315389431%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K389309389392%_
                                          _%element389427%_
                                          _%pred389420%_
                                          _%kind389413%_))
                                       '#!void)
                                   '#!void))
                             '#!void)
                         '#!void)))
                 '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#!void)))
                                         '#!void)
                                     '#!void))
                               '#!void))
                         '#!void))
                   '#!void)))
           (let* ((_%h389441%_ _%rules389288%_)
                  (_%key389444%_ 'indexed-elements)
                  (_%default389447%_ '())
                  (_%key389469%_
                   (let ((_%owner389461%_ _%h389441%_)
                         (_%candidate389463%_ _%key389444%_))
                     _%candidate389463%_)))
             (##fast-call
              __hash-ref__case1
              _%h389441%_
              _%key389469%_
              _%default389447%_)))
          (for-each
           (lambda (_%rule389471%_)
             (let* ((_%$%rule389472389492%_ _%rule389471%_)
                    (_%$%else389474389500%_ (lambda () '#!void))
                    (_%$%K389476389648%_
                     (lambda (_%kind389503%_
                              _%unchecked389504%_
                              _%name389505%_)
                       (let* ((_%spec389543%_
                               (let* ((_%h389517%_ _%elements389302%_)
                                      (_%key389520%_ _%kind389503%_)
                                      (_%key389541%_
                                       (let ((_%owner389533%_ _%h389517%_)
                                             (_%candidate389535%_
                                              _%key389520%_))
                                         _%candidate389535%_)))
                                 (##fast-call
                                  __hash-get
                                  _%h389517%_
                                  _%key389541%_)))
                              (_%h389551%_ _%lengths389301%_)
                              (_%key389554%_ _%name389505%_)
                              (_%value389617%_
                               (let* ((_%length389557%_ _%unchecked389504%_)
                                      (_%kind389560%_ _%kind389503%_)
                                      (_%predicate389563%_
                                       (if _%spec389543%_
                                           (car _%spec389543%_)
                                           '#f))
                                      (_%element389566%_
                                       (if _%spec389543%_
                                           (cadr _%spec389543%_)
                                           '#f))
                                      (_%literal-folder389569%_
                                       (let ()
                                         (##fast-call
                                          agetq__0
                                          _%name389505%_
                                          gxc#indexed-literal-folders)))
                                      (_%length389576%_
                                       (let ((_%val389573%_ _%length389557%_))
                                         (if (symbol? _%val389573%_)
                                             _%val389573%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (raise-contract-violation-error
                                                  '"contract violation"
                                                  'context:
                                                  'gerbil/compiler/optimize-proof
                                                  'contract:
                                                  '(symbol? val)
                                                  'value:
                                                  _%val389573%_))
                                               '#!void))))
                                      (_%kind389591%_
                                       (let ((_%val389588%_ _%kind389560%_))
                                         (if (symbol? _%val389588%_)
                                             _%val389588%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (raise-contract-violation-error
                                                  '"contract violation"
                                                  'context:
                                                  'gerbil/compiler/optimize-proof
                                                  'contract:
                                                  '(symbol? val)
                                                  'value:
                                                  _%val389588%_))
                                               '#!void))))
                                      (_%predicate389602%_
                                       (let ((_%val389594%_
                                              _%predicate389563%_))
                                         (if (or (not _%val389594%_)
                                                 (symbol? _%val389594%_))
                                             _%val389594%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (raise-contract-violation-error
                                                  '"contract violation"
                                                  'context:
                                                  'gerbil/compiler/optimize-proof
                                                  'contract:
                                                  '((lambda (val)
                                                      (or (not val)
                                                          (symbol? val)))
                                                    val)
                                                  'value:
                                                  _%val389594%_))
                                               '#!void))))
                                      (_%element389613%_
                                       (let ((_%val389605%_ _%element389566%_))
                                         (if (or (not _%val389605%_)
                                                 (symbol? _%val389605%_))
                                             _%val389605%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (raise-contract-violation-error
                                                  '"contract violation"
                                                  'context:
                                                  'gerbil/compiler/optimize-proof
                                                  'contract:
                                                  '((lambda (val)
                                                      (or (not val)
                                                          (symbol? val)))
                                                    val)
                                                  'value:
                                                  _%val389605%_))
                                               '#!void)))))
                                 (gxc#__make-indexed-family
                                  _%length389576%_
                                  _%kind389591%_
                                  _%predicate389602%_
                                  _%element389613%_
                                  _%literal-folder389569%_)))
                              (_%key389636%_
                               (let ((_%owner389628%_ _%h389551%_)
                                     (_%candidate389630%_ _%key389554%_))
                                 _%candidate389630%_))
                              (_%value389646%_
                               (let ((_%owner389638%_ _%h389551%_)
                                     (_%candidate389640%_ _%value389617%_))
                                 _%candidate389640%_)))
                         (##fast-call
                          __hash-put!
                          _%h389551%_
                          _%key389636%_
                          _%value389646%_)))))
               (if (pair? _%$%rule389472389492%_)
                   (let ((_%$%tl389478389651%_ (##cdr _%$%rule389472389492%_)))
                     (if (pair? _%$%tl389478389651%_)
                         (let ((_%$%hd389479389654%_
                                (##car _%$%tl389478389651%_))
                               (_%$%tl389480389656%_
                                (##cdr _%$%tl389478389651%_)))
                           (if (pair? _%$%hd389479389654%_)
                               (let ((_%$%hd389483389659%_
                                      (##car _%$%hd389479389654%_))
                                     (_%$%tl389484389661%_
                                      (##cdr _%$%hd389479389654%_)))
                                 (if (##eq? _%$%hd389483389659%_
                                            'indexed-length)
                                     (if (pair? _%$%tl389484389661%_)
                                         (let ((_%$%hd389485389664%_
                                                (##car _%$%tl389484389661%_))
                                               (_%$%tl389486389666%_
                                                (##cdr _%$%tl389484389661%_)))
                                           (let ((_%name389669%_
                                                  _%$%hd389485389664%_))
                                             (if (pair? _%$%tl389486389666%_)
                                                 (let ((_%$%hd389487389671%_
                                                        (##car _%$%tl389486389666%_))
                                                       (_%$%tl389488389673%_
                                                        (##cdr _%$%tl389486389666%_)))
                                                   (let ((_%unchecked389676%_
                                                          _%$%hd389487389671%_))
                                                     (if (pair? _%$%tl389488389673%_)
                                                         (let ((_%$%hd389489389678%_
                                                                (##car _%$%tl389488389673%_))
                                                               (_%$%tl389490389680%_
                                                                (##cdr _%$%tl389488389673%_)))
                                                           (let ((_%kind389683%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd389489389678%_))
                     (if (null? _%$%tl389490389680%_)
                         (if (pair? _%$%tl389480389656%_)
                             (let ((_%$%hd389481389685%_
                                    (##car _%$%tl389480389656%_))
                                   (_%$%tl389482389687%_
                                    (##cdr _%$%tl389480389656%_)))
                               (if (null? _%$%hd389481389685%_)
                                   (if (null? _%$%tl389482389687%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K389476389648%_
                                          _%kind389683%_
                                          _%unchecked389676%_
                                          _%name389669%_))
                                       '#!void)
                                   '#!void))
                             '#!void)
                         '#!void)))
                 '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#!void)))
                                         '#!void)
                                     '#!void))
                               '#!void))
                         '#!void))
                   '#!void)))
           (let* ((_%h389697%_ _%rules389288%_)
                  (_%key389700%_ 'indexed-length)
                  (_%default389703%_ '())
                  (_%key389725%_
                   (let ((_%owner389717%_ _%h389697%_)
                         (_%candidate389719%_ _%key389700%_))
                     _%candidate389719%_)))
             (##fast-call
              __hash-ref__case1
              _%h389697%_
              _%key389725%_
              _%default389703%_)))
          (for-each
           (lambda (_%rule389727%_)
             (let* ((_%$%rule389728389750%_ _%rule389727%_)
                    (_%$%else389730389758%_ (lambda () '#!void))
                    (_%$%K389732389887%_
                     (lambda (_%mode389761%_
                              _%length389762%_
                              _%unchecked389763%_
                              _%name389764%_)
                       (let ((_%$%family389765389803%_
                              (let* ((_%h389777%_ _%lengths389301%_)
                                     (_%key389780%_ _%length389762%_)
                                     (_%key389801%_
                                      (let ((_%owner389793%_ _%h389777%_)
                                            (_%candidate389795%_
                                             _%key389780%_))
                                        _%candidate389795%_)))
                                (##fast-call
                                 __hash-get
                                 _%h389777%_
                                 _%key389801%_))))
                         (if _%$%family389765389803%_
                             (let ((_%family389805%_ _%$%family389765389803%_))
                               (if (memq _%mode389761%_ '(ref set!))
                                   (let* ((_%h389814%_ _%calls389300%_)
                                          (_%key389817%_ _%name389764%_)
                                          (_%value389856%_
                                           (let* ((_%unchecked389820%_
                                                   _%unchecked389763%_)
                                                  (_%family389823%_
                                                   _%family389805%_)
                                                  (_%setter?389826%_
                                                   (eq? _%mode389761%_ 'set!))
                                                  (_%unchecked389833%_
                                                   (let ((_%val389830%_
                                                          _%unchecked389820%_))
                                                     (if (symbol? _%val389830%_)
                                                         _%val389830%_
                                                         (begin
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (raise-contract-violation-error
                                                              '"contract violation"
                                                              'context:
                                                              'gerbil/compiler/optimize-proof
                                                              'contract:
                                                              '(symbol? val)
                                                              'value:
                                                              _%val389830%_))
                                                           '#!void))))
                                                  (_%family389846%_
                                                   (let ((_%val389843%_
                                                          _%family389823%_))
                                                     (if (##structure-direct-instance-of?
                                                          _%val389843%_
                                                          'gxc#indexed-family::t)
                                                         _%val389843%_
                                                         (begin
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (raise-contract-violation-error
                                                              '"contract violation"
                                                              'context:
                                                              'gerbil/compiler/optimize-proof
                                                              'contract:
                                                              '(indexed-family?
                                                                val)
                                                              'value:
                                                              _%val389843%_))
                                                           '#!void))))
                                                  (_%setter?389852%_
                                                   (let ((_%val389849%_
                                                          _%setter?389826%_))
                                                     _%val389849%_)))
                                             (gxc#__make-indexed-operation
                                              _%unchecked389833%_
                                              _%family389846%_
                                              _%setter?389852%_)))
                                          (_%key389875%_
                                           (let ((_%owner389867%_ _%h389814%_)
                                                 (_%candidate389869%_
                                                  _%key389817%_))
                                             _%candidate389869%_))
                                          (_%value389885%_
                                           (let ((_%owner389877%_ _%h389814%_)
                                                 (_%candidate389879%_
                                                  _%value389856%_))
                                             _%candidate389879%_)))
                                     (##fast-call
                                      __hash-put!
                                      _%h389814%_
                                      _%key389875%_
                                      _%value389885%_))
                                   '#!void))
                             '#f)))))
               (if (pair? _%$%rule389728389750%_)
                   (let ((_%$%tl389734389890%_ (##cdr _%$%rule389728389750%_)))
                     (if (pair? _%$%tl389734389890%_)
                         (let ((_%$%hd389735389893%_
                                (##car _%$%tl389734389890%_))
                               (_%$%tl389736389895%_
                                (##cdr _%$%tl389734389890%_)))
                           (if (pair? _%$%hd389735389893%_)
                               (let ((_%$%hd389739389898%_
                                      (##car _%$%hd389735389893%_))
                                     (_%$%tl389740389900%_
                                      (##cdr _%$%hd389735389893%_)))
                                 (if (##eq? _%$%hd389739389898%_
                                            'indexed-operation)
                                     (if (pair? _%$%tl389740389900%_)
                                         (let ((_%$%hd389741389903%_
                                                (##car _%$%tl389740389900%_))
                                               (_%$%tl389742389905%_
                                                (##cdr _%$%tl389740389900%_)))
                                           (let ((_%name389908%_
                                                  _%$%hd389741389903%_))
                                             (if (pair? _%$%tl389742389905%_)
                                                 (let ((_%$%hd389743389910%_
                                                        (##car _%$%tl389742389905%_))
                                                       (_%$%tl389744389912%_
                                                        (##cdr _%$%tl389742389905%_)))
                                                   (let ((_%unchecked389915%_
                                                          _%$%hd389743389910%_))
                                                     (if (pair? _%$%tl389744389912%_)
                                                         (let ((_%$%hd389745389917%_
                                                                (##car _%$%tl389744389912%_))
                                                               (_%$%tl389746389919%_
                                                                (##cdr _%$%tl389744389912%_)))
                                                           (let ((_%length389922%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd389745389917%_))
                     (if (pair? _%$%tl389746389919%_)
                         (let ((_%$%hd389747389924%_
                                (##car _%$%tl389746389919%_))
                               (_%$%tl389748389926%_
                                (##cdr _%$%tl389746389919%_)))
                           (let ((_%mode389929%_ _%$%hd389747389924%_))
                             (if (null? _%$%tl389748389926%_)
                                 (if (pair? _%$%tl389736389895%_)
                                     (let ((_%$%hd389737389931%_
                                            (##car _%$%tl389736389895%_))
                                           (_%$%tl389738389933%_
                                            (##cdr _%$%tl389736389895%_)))
                                       (if (null? _%$%hd389737389931%_)
                                           (if (null? _%$%tl389738389933%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%K389732389887%_
                                                  _%mode389929%_
                                                  _%length389922%_
                                                  _%unchecked389915%_
                                                  _%name389908%_))
                                               '#!void)
                                           '#!void))
                                     '#!void)
                                 '#!void)))
                         '#!void)))
                 '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#!void)))
                                         '#!void)
                                     '#!void))
                               '#!void))
                         '#!void))
                   '#!void)))
           (let* ((_%h389943%_ _%rules389288%_)
                  (_%key389946%_ 'indexed-operation)
                  (_%default389949%_ '())
                  (_%key389971%_
                   (let ((_%owner389963%_ _%h389943%_)
                         (_%candidate389965%_ _%key389946%_))
                     _%candidate389965%_)))
             (##fast-call
              __hash-ref__case1
              _%h389943%_
              _%key389971%_
              _%default389949%_)))
          (let ((_%constructors389973%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%results389974%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%arguments389975%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%stores389976%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%store-relations389977%_ '())
                (_%queries389978%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%result-operations389979%_
                 (let () (declare (not safe)) (make-hash-table-eq))))
            (for-each
             (lambda (_%rule389981%_)
               (let* ((_%$%g389982389993%_ (cadr _%rule389981%_))
                      (_%$%E389984389997%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g389982389993%_
                                  '([_ op kind])))
                         '#!void))
                      (_%$%K389985390053%_
                       (lambda (_%kind390000%_ _%op390001%_)
                         (let* ((_%h390013%_ _%constructors389973%_)
                                (_%key390016%_ _%op390001%_)
                                (_%value390019%_ _%kind390000%_)
                                (_%key390041%_
                                 (let ((_%owner390033%_ _%h390013%_)
                                       (_%candidate390035%_ _%key390016%_))
                                   _%candidate390035%_))
                                (_%value390051%_
                                 (let ((_%owner390043%_ _%h390013%_)
                                       (_%candidate390045%_ _%value390019%_))
                                   _%candidate390045%_)))
                           (##fast-call
                            __hash-put!
                            _%h390013%_
                            _%key390041%_
                            _%value390051%_)))))
                 (if (pair? _%$%g389982389993%_)
                     (let ((_%$%tl389987390056%_ (##cdr _%$%g389982389993%_)))
                       (if (pair? _%$%tl389987390056%_)
                           (let ((_%$%hd389988390059%_
                                  (##car _%$%tl389987390056%_))
                                 (_%$%tl389989390061%_
                                  (##cdr _%$%tl389987390056%_)))
                             (let ((_%op390064%_ _%$%hd389988390059%_))
                               (if (pair? _%$%tl389989390061%_)
                                   (let ((_%$%hd389990390066%_
                                          (##car _%$%tl389989390061%_))
                                         (_%$%tl389991390068%_
                                          (##cdr _%$%tl389989390061%_)))
                                     (let ((_%kind390071%_
                                            _%$%hd389990390066%_))
                                       (if (null? _%$%tl389991390068%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K389985390053%_
                                              _%kind390071%_
                                              _%op390064%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E389984389997%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E389984389997%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E389984389997%_))))
                     (let () (declare (not safe)) (_%$%E389984389997%_)))))
             (let* ((_%h390080%_ _%rules389288%_)
                    (_%key390083%_ 'indexed-constructor)
                    (_%default390086%_ '())
                    (_%key390108%_
                     (let ((_%owner390100%_ _%h390080%_)
                           (_%candidate390102%_ _%key390083%_))
                       _%candidate390102%_)))
               (##fast-call
                __hash-ref__case1
                _%h390080%_
                _%key390108%_
                _%default390086%_)))
            (for-each
             (lambda (_%rule390110%_)
               (let* ((_%$%g390111390122%_ (cadr _%rule390110%_))
                      (_%$%E390113390126%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g390111390122%_
                                  '([_ op relation])))
                         '#!void))
                      (_%$%K390114390181%_
                       (lambda (_%relation390129%_ _%op390130%_)
                         (let* ((_%h390141%_ _%result-operations389979%_)
                                (_%key390144%_ _%op390130%_)
                                (_%value390147%_ _%relation390129%_)
                                (_%key390169%_
                                 (let ((_%owner390161%_ _%h390141%_)
                                       (_%candidate390163%_ _%key390144%_))
                                   _%candidate390163%_))
                                (_%value390179%_
                                 (let ((_%owner390171%_ _%h390141%_)
                                       (_%candidate390173%_ _%value390147%_))
                                   _%candidate390173%_)))
                           (##fast-call
                            __hash-put!
                            _%h390141%_
                            _%key390169%_
                            _%value390179%_)))))
                 (if (pair? _%$%g390111390122%_)
                     (let ((_%$%tl390116390184%_ (##cdr _%$%g390111390122%_)))
                       (if (pair? _%$%tl390116390184%_)
                           (let ((_%$%hd390117390187%_
                                  (##car _%$%tl390116390184%_))
                                 (_%$%tl390118390189%_
                                  (##cdr _%$%tl390116390184%_)))
                             (let ((_%op390192%_ _%$%hd390117390187%_))
                               (if (pair? _%$%tl390118390189%_)
                                   (let ((_%$%hd390119390194%_
                                          (##car _%$%tl390118390189%_))
                                         (_%$%tl390120390196%_
                                          (##cdr _%$%tl390118390189%_)))
                                     (let ((_%relation390199%_
                                            _%$%hd390119390194%_))
                                       (if (null? _%$%tl390120390196%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K390114390181%_
                                              _%relation390199%_
                                              _%op390192%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E390113390126%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E390113390126%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E390113390126%_))))
                     (let () (declare (not safe)) (_%$%E390113390126%_)))))
             (let* ((_%h390208%_ _%rules389288%_)
                    (_%key390211%_ 'result-operation)
                    (_%default390214%_ '())
                    (_%key390236%_
                     (let ((_%owner390228%_ _%h390208%_)
                           (_%candidate390230%_ _%key390211%_))
                       _%candidate390230%_)))
               (##fast-call
                __hash-ref__case1
                _%h390208%_
                _%key390236%_
                _%default390214%_)))
            (for-each
             (lambda (_%rule390238%_)
               (let* ((_%$%g390239390250%_ (cadr _%rule390238%_))
                      (_%$%E390241390254%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g390239390250%_
                                  '([_ op relation])))
                         '#!void))
                      (_%$%K390242390309%_
                       (lambda (_%relation390257%_ _%op390258%_)
                         (let* ((_%h390269%_ _%queries389978%_)
                                (_%key390272%_ _%op390258%_)
                                (_%value390275%_ _%relation390257%_)
                                (_%key390297%_
                                 (let ((_%owner390289%_ _%h390269%_)
                                       (_%candidate390291%_ _%key390272%_))
                                   _%candidate390291%_))
                                (_%value390307%_
                                 (let ((_%owner390299%_ _%h390269%_)
                                       (_%candidate390301%_ _%value390275%_))
                                   _%candidate390301%_)))
                           (##fast-call
                            __hash-put!
                            _%h390269%_
                            _%key390297%_
                            _%value390307%_)))))
                 (if (pair? _%$%g390239390250%_)
                     (let ((_%$%tl390244390312%_ (##cdr _%$%g390239390250%_)))
                       (if (pair? _%$%tl390244390312%_)
                           (let ((_%$%hd390245390315%_
                                  (##car _%$%tl390244390312%_))
                                 (_%$%tl390246390317%_
                                  (##cdr _%$%tl390244390312%_)))
                             (let ((_%op390320%_ _%$%hd390245390315%_))
                               (if (pair? _%$%tl390246390317%_)
                                   (let ((_%$%hd390247390322%_
                                          (##car _%$%tl390246390317%_))
                                         (_%$%tl390248390324%_
                                          (##cdr _%$%tl390246390317%_)))
                                     (let ((_%relation390327%_
                                            _%$%hd390247390322%_))
                                       (if (null? _%$%tl390248390324%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K390242390309%_
                                              _%relation390327%_
                                              _%op390320%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E390241390254%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E390241390254%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E390241390254%_))))
                     (let () (declare (not safe)) (_%$%E390241390254%_)))))
             (let* ((_%h390336%_ _%rules389288%_)
                    (_%key390339%_ 'field-query)
                    (_%default390342%_ '())
                    (_%key390364%_
                     (let ((_%owner390356%_ _%h390336%_)
                           (_%candidate390358%_ _%key390339%_))
                       _%candidate390358%_)))
               (##fast-call
                __hash-ref__case1
                _%h390336%_
                _%key390364%_
                _%default390342%_)))
            (for-each
             (lambda (_%rule390366%_)
               (let* ((_%$%g390367390378%_ (cadr _%rule390366%_))
                      (_%$%E390369390382%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (error '"No clause matching"
                                  _%$%g390367390378%_
                                  '([_ op field])))
                         '#!void))
                      (_%$%K390370390467%_
                       (lambda (_%field390385%_ _%op390386%_)
                         (let* ((_%klass390419%_
                                 (let ((_%$%proc390387390389%_
                                        (let ()
                                          (##fast-call
                                           gxc#optimizer-lookup-type
                                           _%op390386%_))))
                                   (if _%$%proc390387390389%_
                                       (let* ((_%proc390391%_
                                               _%$%proc390387390389%_)
                                              (_%$%_390392390394%_
                                               (##structure-instance-of?
                                                _%proc390391%_
                                                'gxc#!primitive-lambda::t)))
                                         (if _%$%_390392390394%_
                                             (let* ((_%_390403%_
                                                     _%$%_390392390394%_)
                                                    (_%$%sig390405390407%_
                                                     (##structure-ref
                                                      _%proc390391%_
                                                      '2
                                                      gxc#!procedure::t
                                                      '#f)))
                                               (if _%$%sig390405390407%_
                                                   (let* ((_%sig390410%_
                                                           _%$%sig390405390407%_)
                                                          (_%$%args390412390414%_
                                                           (##unchecked-structure-ref
                                                            _%sig390410%_
                                                            '3
                                                            '#f
                                                            '#f)))
                                                     (if _%$%args390412390414%_
                                                         (let ((_%args390416%_
                                                                _%$%args390412390414%_))
                                                           (if (pair? _%args390416%_)
                                                               (let ((__tmp393730
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##car _%args390416%_)))
                         (##fast-call gxc#optimizer-lookup-class __tmp393730))
                       '#f))
                 '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f))
                                             '#f))
                                       '#f)))
                                (_%h390427%_ _%stores389976%_)
                                (_%key390430%_ _%op390386%_)
                                (_%value390433%_
                                 (cons _%field390385%_ _%klass390419%_))
                                (_%key390455%_
                                 (let ((_%owner390447%_ _%h390427%_)
                                       (_%candidate390449%_ _%key390430%_))
                                   _%candidate390449%_))
                                (_%value390465%_
                                 (let ((_%owner390457%_ _%h390427%_)
                                       (_%candidate390459%_ _%value390433%_))
                                   _%candidate390459%_)))
                           (##fast-call
                            __hash-put!
                            _%h390427%_
                            _%key390455%_
                            _%value390465%_))
                         (if (memq _%field390385%_ _%store-relations389977%_)
                             '#!void
                             (set! _%store-relations389977%_
                                   (cons _%field390385%_
                                         _%store-relations389977%_))))))
                 (if (pair? _%$%g390367390378%_)
                     (let ((_%$%tl390372390470%_ (##cdr _%$%g390367390378%_)))
                       (if (pair? _%$%tl390372390470%_)
                           (let ((_%$%hd390373390473%_
                                  (##car _%$%tl390372390470%_))
                                 (_%$%tl390374390475%_
                                  (##cdr _%$%tl390372390470%_)))
                             (let ((_%op390478%_ _%$%hd390373390473%_))
                               (if (pair? _%$%tl390374390475%_)
                                   (let ((_%$%hd390375390480%_
                                          (##car _%$%tl390374390475%_))
                                         (_%$%tl390376390482%_
                                          (##cdr _%$%tl390374390475%_)))
                                     (let ((_%field390485%_
                                            _%$%hd390375390480%_))
                                       (if (null? _%$%tl390376390482%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K390370390467%_
                                              _%field390485%_
                                              _%op390478%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E390369390382%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E390369390382%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E390369390382%_))))
                     (let () (declare (not safe)) (_%$%E390369390382%_)))))
             (let* ((_%h390494%_ _%rules389288%_)
                    (_%key390497%_ 'field-store)
                    (_%default390500%_ '())
                    (_%key390522%_
                     (let ((_%owner390514%_ _%h390494%_)
                           (_%candidate390516%_ _%key390497%_))
                       _%candidate390516%_)))
               (##fast-call
                __hash-ref__case1
                _%h390494%_
                _%key390522%_
                _%default390500%_)))
            (for-each
             (lambda (_%rule390524%_)
               (let* ((_%$%rule390525390545%_ _%rule390524%_)
                      (_%$%else390527390553%_ (lambda () '#!void))
                      (_%$%K390529390628%_
                       (lambda (_%pred390556%_ _%arity390557%_ _%proc390558%_)
                         (let* ((_%h390572%_ _%results389974%_)
                                (_%key390575%_ _%proc390558%_)
                                (_%update390582%_
                                 (lambda (_%$%g390577390579%_)
                                   (cons (cons _%arity390557%_ _%pred390556%_)
                                         _%$%g390577390579%_)))
                                (_%default390585%_ '())
                                (_%key390610%_
                                 (let ((_%owner390602%_ _%h390572%_)
                                       (_%candidate390604%_ _%key390575%_))
                                   _%candidate390604%_))
                                (_%update390626%_
                                 (let ((_%owner390612%_ _%h390572%_)
                                       (_%candidate390614%_ _%update390582%_))
                                   _%candidate390614%_)))
                           (##fast-call
                            __hash-update!__case1
                            _%h390572%_
                            _%key390610%_
                            _%update390626%_
                            _%default390585%_)))))
                 (if (pair? _%$%rule390525390545%_)
                     (let ((_%$%tl390531390631%_
                            (##cdr _%$%rule390525390545%_)))
                       (if (pair? _%$%tl390531390631%_)
                           (let ((_%$%hd390532390634%_
                                  (##car _%$%tl390531390631%_))
                                 (_%$%tl390533390636%_
                                  (##cdr _%$%tl390531390631%_)))
                             (if (pair? _%$%hd390532390634%_)
                                 (let ((_%$%hd390536390639%_
                                        (##car _%$%hd390532390634%_))
                                       (_%$%tl390537390641%_
                                        (##cdr _%$%hd390532390634%_)))
                                   (if (##eq? _%$%hd390536390639%_
                                              'result-predicate)
                                       (if (pair? _%$%tl390537390641%_)
                                           (let ((_%$%hd390538390644%_
                                                  (##car _%$%tl390537390641%_))
                                                 (_%$%tl390539390646%_
                                                  (##cdr _%$%tl390537390641%_)))
                                             (let ((_%proc390649%_
                                                    _%$%hd390538390644%_))
                                               (if (pair? _%$%tl390539390646%_)
                                                   (let ((_%$%hd390540390651%_
                                                          (##car _%$%tl390539390646%_))
                                                         (_%$%tl390541390653%_
                                                          (##cdr _%$%tl390539390646%_)))
                                                     (let ((_%arity390656%_
                                                            _%$%hd390540390651%_))
                                                       (if (pair? _%$%tl390541390653%_)
                                                           (let ((_%$%hd390542390658%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl390541390653%_))
                         (_%$%tl390543390660%_ (##cdr _%$%tl390541390653%_)))
                     (let ((_%pred390663%_ _%$%hd390542390658%_))
                       (if (null? _%$%tl390543390660%_)
                           (if (pair? _%$%tl390533390636%_)
                               (let ((_%$%hd390534390665%_
                                      (##car _%$%tl390533390636%_))
                                     (_%$%tl390535390667%_
                                      (##cdr _%$%tl390533390636%_)))
                                 (if (null? _%$%hd390534390665%_)
                                     (if (null? _%$%tl390535390667%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K390529390628%_
                                            _%pred390663%_
                                            _%arity390656%_
                                            _%proc390649%_))
                                         '#!void)
                                     '#!void))
                               '#!void)
                           '#!void)))
                   '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)))
                                           '#!void)
                                       '#!void))
                                 '#!void))
                           '#!void))
                     '#!void)))
             (let* ((_%h390677%_ _%rules389288%_)
                    (_%key390680%_ 'result-predicate)
                    (_%default390683%_ '())
                    (_%key390705%_
                     (let ((_%owner390697%_ _%h390677%_)
                           (_%candidate390699%_ _%key390680%_))
                       _%candidate390699%_)))
               (##fast-call
                __hash-ref__case1
                _%h390677%_
                _%key390705%_
                _%default390683%_)))
            (for-each
             (lambda (_%rule390707%_)
               (let* ((_%$%rule390708390730%_ _%rule390707%_)
                      (_%$%else390710390738%_ (lambda () '#!void))
                      (_%$%K390712390814%_
                       (lambda (_%pred390741%_
                                _%position390742%_
                                _%arity390743%_
                                _%proc390744%_)
                         (let* ((_%h390758%_ _%arguments389975%_)
                                (_%key390761%_ _%proc390744%_)
                                (_%update390768%_
                                 (lambda (_%$%g390763390765%_)
                                   (cons (cons _%arity390743%_
                                               (cons _%position390742%_
                                                     (cons _%pred390741%_
                                                           '())))
                                         _%$%g390763390765%_)))
                                (_%default390771%_ '())
                                (_%key390796%_
                                 (let ((_%owner390788%_ _%h390758%_)
                                       (_%candidate390790%_ _%key390761%_))
                                   _%candidate390790%_))
                                (_%update390812%_
                                 (let ((_%owner390798%_ _%h390758%_)
                                       (_%candidate390800%_ _%update390768%_))
                                   _%candidate390800%_)))
                           (##fast-call
                            __hash-update!__case1
                            _%h390758%_
                            _%key390796%_
                            _%update390812%_
                            _%default390771%_)))))
                 (if (pair? _%$%rule390708390730%_)
                     (let ((_%$%tl390714390817%_
                            (##cdr _%$%rule390708390730%_)))
                       (if (pair? _%$%tl390714390817%_)
                           (let ((_%$%hd390715390820%_
                                  (##car _%$%tl390714390817%_))
                                 (_%$%tl390716390822%_
                                  (##cdr _%$%tl390714390817%_)))
                             (if (pair? _%$%hd390715390820%_)
                                 (let ((_%$%hd390719390825%_
                                        (##car _%$%hd390715390820%_))
                                       (_%$%tl390720390827%_
                                        (##cdr _%$%hd390715390820%_)))
                                   (if (##eq? _%$%hd390719390825%_
                                              'argument-predicate)
                                       (if (pair? _%$%tl390720390827%_)
                                           (let ((_%$%hd390721390830%_
                                                  (##car _%$%tl390720390827%_))
                                                 (_%$%tl390722390832%_
                                                  (##cdr _%$%tl390720390827%_)))
                                             (let ((_%proc390835%_
                                                    _%$%hd390721390830%_))
                                               (if (pair? _%$%tl390722390832%_)
                                                   (let ((_%$%hd390723390837%_
                                                          (##car _%$%tl390722390832%_))
                                                         (_%$%tl390724390839%_
                                                          (##cdr _%$%tl390722390832%_)))
                                                     (let ((_%arity390842%_
                                                            _%$%hd390723390837%_))
                                                       (if (pair? _%$%tl390724390839%_)
                                                           (let ((_%$%hd390725390844%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl390724390839%_))
                         (_%$%tl390726390846%_ (##cdr _%$%tl390724390839%_)))
                     (let ((_%position390849%_ _%$%hd390725390844%_))
                       (if (pair? _%$%tl390726390846%_)
                           (let ((_%$%hd390727390851%_
                                  (##car _%$%tl390726390846%_))
                                 (_%$%tl390728390853%_
                                  (##cdr _%$%tl390726390846%_)))
                             (let ((_%pred390856%_ _%$%hd390727390851%_))
                               (if (null? _%$%tl390728390853%_)
                                   (if (pair? _%$%tl390716390822%_)
                                       (let ((_%$%hd390717390858%_
                                              (##car _%$%tl390716390822%_))
                                             (_%$%tl390718390860%_
                                              (##cdr _%$%tl390716390822%_)))
                                         (if (null? _%$%hd390717390858%_)
                                             (if (null? _%$%tl390718390860%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%K390712390814%_
                                                    _%pred390856%_
                                                    _%position390849%_
                                                    _%arity390842%_
                                                    _%proc390835%_))
                                                 '#!void)
                                             '#!void))
                                       '#!void)
                                   '#!void)))
                           '#!void)))
                   '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)))
                                           '#!void)
                                       '#!void))
                                 '#!void))
                           '#!void))
                     '#!void)))
             (let* ((_%h390870%_ _%rules389288%_)
                    (_%key390873%_ 'argument-predicate)
                    (_%default390876%_ '())
                    (_%key390898%_
                     (let ((_%owner390890%_ _%h390870%_)
                           (_%candidate390892%_ _%key390873%_))
                       _%candidate390892%_)))
               (##fast-call
                __hash-ref__case1
                _%h390870%_
                _%key390898%_
                _%default390876%_)))
            (let* ((_%calls390900%_ _%calls389300%_)
                   (_%lengths390903%_ _%lengths389301%_)
                   (_%constructors390906%_ _%constructors389973%_)
                   (_%results390909%_ _%results389974%_)
                   (_%arguments390912%_ _%arguments389975%_)
                   (_%stores390915%_ _%stores389976%_)
                   (_%store-relations390918%_ _%store-relations389977%_)
                   (_%queries390921%_ _%queries389978%_)
                   (_%result-operations390924%_ _%result-operations389979%_)
                   (_%calls390928%_ _%calls390900%_)
                   (_%lengths390941%_ _%lengths390903%_)
                   (_%constructors390944%_ _%constructors390906%_)
                   (_%results390947%_ _%results390909%_)
                   (_%arguments390950%_ _%arguments390912%_)
                   (_%stores390953%_ _%stores390915%_)
                   (_%queries390956%_ _%queries390921%_)
                   (_%result-operations390959%_ _%result-operations390924%_))
              (gxc#__make-indexed-operations
               _%calls390928%_
               _%lengths390941%_
               _%constructors390944%_
               _%results390947%_
               _%arguments390950%_
               _%stores390953%_
               _%store-relations390918%_
               _%queries390956%_
               _%result-operations390959%_)))))))
  (define gxc#collect-indexed-operations
    (lambda (_%rules389258%_)
      (let ((_%rules389267%_
             (let ((_g393694_ _%rules389258%_))
               (if (##structure-direct-instance-of? _g393694_ 'HashTable::t)
                   _g393694_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g393694_))))))
        (gxc#__collect-indexed-operations _%rules389267%_))))
  (define gxc#::find-proof-site::t
    (let ((__tmp393732 (list gxc#::find-code::t))
          (__tmp393731 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::find-proof-site::t
       '::find-proof-site
       __tmp393732
       '(indexed)
       __tmp393731
       '#f)))
  (define gxc#::find-proof-site?
    (let () (##fast-call __make-class-predicate gxc#::find-proof-site::t)))
  (define gxc#::find-proof-site-indexed
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::find-proof-site::t
       'indexed)))
  (define gxc#::find-proof-site-unchecked-indexed-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::find-proof-site::t
       'indexed)))
  (define gxc#&::find-proof-site-indexed
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::find-proof-site::t
       'indexed)))
  (define gxc#&::find-proof-site-unchecked-indexed-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::find-proof-site::t
       'indexed)))
  (define gxc#__make-::find-proof-site__%
    (lambda (_%@@keywords389219%_ _%$%indexed389216389220%_)
      (let* ((_%indexed389223%_
              (if (eq? _%$%indexed389216389220%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed389216389220%_))
             (_%indexed389233%_ _%indexed389223%_))
        (##structure gxc#::find-proof-site::t _%indexed389233%_))))
  (define gxc#__make-::find-proof-site__@
    (letrec ((_g393734_
              (lambda (_g393735_
                       #!optional
                       (_g393737_ '#!missing-argument)
                       #!rest
                       _g393736_)
                (if (##vector? _g393735_)
                    (let _g393738_ ((_g393740_ _g393737_) (_g393741_ #f))
                      (cond ((##not (##pair? _g393740_))
                             (##apply gxc#__make-::find-proof-site__%
                                      #f
                                      absent-value
                                      _g393737_))
                            ((##keyword? (##car _g393740_))
                             (let _g393739_ ((_g393740_ _g393740_)
                                             (_g393733_ absent-value))
                               (if (##pair? _g393740_)
                                   (let ((_g393742_ (##car _g393740_))
                                         (_g393743_ (##cdr _g393740_)))
                                     (cond ((##not (##pair? _g393743_))
                                            (##apply keyword-dispatch
                                                     _g393735_
                                                     _g393734_
                                                     _g393737_))
                                           ((and (##eq? _g393742_ 'indexed:)
                                                 (##eq? _g393733_
                                                        absent-value))
                                            (_g393739_
                                             (##cdr _g393743_)
                                             (##car _g393743_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g393735_
                                                     _g393734_
                                                     _g393737_))))
                                   (if _g393741_
                                       (begin
                                         (##set-cdr! _g393741_ '())
                                         (##apply gxc#__make-::find-proof-site__%
                                                  #f
                                                  _g393733_
                                                  _g393737_))
                                       (gxc#__make-::find-proof-site__%
                                        #f
                                        _g393733_)))))
                            ((or (##eq? (##car _g393740_) '#!key)
                                 (##eq? (##car _g393740_) '#!rest))
                             (##apply keyword-dispatch
                                      _g393735_
                                      _g393734_
                                      _g393737_))
                            (else (_g393738_ (##cdr _g393740_) _g393740_))))
                    (##apply gxc#__make-::find-proof-site__%
                             _g393735_
                             (symbolic-table-ref
                              _g393735_
                              'indexed:
                              absent-value)
                             (if (##eq? _g393737_ '#!missing-argument)
                                 _g393736_
                                 (##cons _g393737_ _g393736_)))))))
      _g393734_))
  (define gxc#__make-::find-proof-site
    (lambda _%$%args389217389255%_
      (gxc#__make-::find-proof-site__@ '#(indexed:) _%$%args389217389255%_)))
  (define gxc#make-::find-proof-site__%
    (lambda (_%@@keywords389173%_ _%$%indexed389170389174%_)
      (let* ((_%indexed389177%_
              (if (eq? _%$%indexed389170389174%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed389170389174%_))
             (_%indexed389190%_
              (let ((_%val389187%_ _%indexed389177%_))
                (if (##structure-direct-instance-of?
                     _%val389187%_
                     'gxc#indexed-operations::t)
                    _%val389187%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val389187%_))
                      '#!void)))))
        (gxc#__make-::find-proof-site__% '#f _%indexed389190%_))))
  (define gxc#make-::find-proof-site__@
    (letrec ((_g393745_
              (lambda (_g393746_
                       #!optional
                       (_g393748_ '#!missing-argument)
                       #!rest
                       _g393747_)
                (if (##vector? _g393746_)
                    (let _g393749_ ((_g393751_ _g393748_) (_g393752_ #f))
                      (cond ((##not (##pair? _g393751_))
                             (##apply gxc#make-::find-proof-site__%
                                      #f
                                      absent-value
                                      _g393748_))
                            ((##keyword? (##car _g393751_))
                             (let _g393750_ ((_g393751_ _g393751_)
                                             (_g393744_ absent-value))
                               (if (##pair? _g393751_)
                                   (let ((_g393753_ (##car _g393751_))
                                         (_g393754_ (##cdr _g393751_)))
                                     (cond ((##not (##pair? _g393754_))
                                            (##apply keyword-dispatch
                                                     _g393746_
                                                     _g393745_
                                                     _g393748_))
                                           ((and (##eq? _g393753_ 'indexed:)
                                                 (##eq? _g393744_
                                                        absent-value))
                                            (_g393750_
                                             (##cdr _g393754_)
                                             (##car _g393754_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g393746_
                                                     _g393745_
                                                     _g393748_))))
                                   (if _g393752_
                                       (begin
                                         (##set-cdr! _g393752_ '())
                                         (##apply gxc#make-::find-proof-site__%
                                                  #f
                                                  _g393744_
                                                  _g393748_))
                                       (gxc#make-::find-proof-site__%
                                        #f
                                        _g393744_)))))
                            ((or (##eq? (##car _g393751_) '#!key)
                                 (##eq? (##car _g393751_) '#!rest))
                             (##apply keyword-dispatch
                                      _g393746_
                                      _g393745_
                                      _g393748_))
                            (else (_g393749_ (##cdr _g393751_) _g393751_))))
                    (##apply gxc#make-::find-proof-site__%
                             _g393746_
                             (symbolic-table-ref
                              _g393746_
                              'indexed:
                              absent-value)
                             (if (##eq? _g393748_ '#!missing-argument)
                                 _g393747_
                                 (##cons _g393748_ _g393747_)))))))
      _g393745_))
  (define gxc#make-::find-proof-site
    (lambda _%$%args389171389212%_
      (gxc#make-::find-proof-site__@ '#(indexed:) _%$%args389171389212%_)))
  (define gxc#__::find-proof-site-indexed-set!
    (lambda (_%$obj389144%_ _%indexed389145%_)
      (let* ((_%$obj389154%_ _%$obj389144%_)
             (_%indexed389159%_ _%indexed389145%_))
        (##unchecked-structure-set!
         _%$obj389154%_
         _%indexed389159%_
         '1
         '#f
         '#f))))
  (define gxc#::find-proof-site-indexed-set!
    (lambda (_%$obj389111%_ _%indexed389113%_)
      (let* ((_%$obj389126%_
              (let ((_%val389123%_ _%$obj389111%_))
                (if (##structure-direct-instance-of?
                     _%val389123%_
                     'gxc#::find-proof-site::t)
                    _%val389123%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::find-proof-site? val)
                         'value:
                         _%val389123%_))
                      '#!void))))
             (_%indexed389134%_
              (let ((_%val389131%_ _%indexed389113%_))
                (if (##structure-direct-instance-of?
                     _%val389131%_
                     'gxc#indexed-operations::t)
                    _%val389131%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val389131%_))
                      '#!void)))))
        (gxc#__::find-proof-site-indexed-set!
         _%$obj389126%_
         _%indexed389134%_))))
  (define gxc#::find-proof-site-bind-methods!
    (let ((__tmp393755
           (lambda ()
             (force gxc#::find-code-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-proof-site::t
                '%#ref
                gxc#find-indexed-operation-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-proof-site::t
                '%#begin-annotation
                gxc#find-proof-annotation%))
             (let () (##fast-call __seal-class! gxc#::find-proof-site::t)))))
      (##fast-call make-atomic-promise __tmp393755)))
  (define gxc#__apply-find-proof-site__%
    (lambda (_%@@keywords389052%_ _%$%indexed389049389053%_ _%stx389054%_)
      (let* ((_%indexed389056%_
              (if (eq? _%$%indexed389049389053%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed389049389053%_))
             (_%indexed389066%_ _%indexed389056%_))
        (force gxc#::find-proof-site-bind-methods!)
        (let* ((_%self389092%_
                (let* ((_%indexed389078%_ _%indexed389066%_)
                       (_%indexed389085%_
                        (let ((_%val389082%_ _%indexed389078%_))
                          _%val389082%_)))
                  (gxc#__make-::find-proof-site__% '#f _%indexed389085%_)))
               (__tmp393756
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self389092%_
                     _%stx389054%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp393756
           gxc#current-compile-method
           _%self389092%_)))))
  (define gxc#__apply-find-proof-site__@
    (letrec ((_g393758_
              (lambda (_g393759_
                       #!optional
                       (_g393761_ '#!missing-argument)
                       #!rest
                       _g393760_)
                (if (##vector? _g393759_)
                    (let _g393762_ ((_g393764_ _g393761_) (_g393765_ #f))
                      (cond ((##not (##pair? _g393764_))
                             (##apply gxc#__apply-find-proof-site__%
                                      #f
                                      absent-value
                                      _g393761_))
                            ((##keyword? (##car _g393764_))
                             (let _g393763_ ((_g393764_ _g393764_)
                                             (_g393757_ absent-value))
                               (if (##pair? _g393764_)
                                   (let ((_g393766_ (##car _g393764_))
                                         (_g393767_ (##cdr _g393764_)))
                                     (cond ((##not (##pair? _g393767_))
                                            (##apply keyword-dispatch
                                                     _g393759_
                                                     _g393758_
                                                     _g393761_))
                                           ((and (##eq? _g393766_ 'indexed:)
                                                 (##eq? _g393757_
                                                        absent-value))
                                            (_g393763_
                                             (##cdr _g393767_)
                                             (##car _g393767_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g393759_
                                                     _g393758_
                                                     _g393761_))))
                                   (if _g393765_
                                       (begin
                                         (##set-cdr! _g393765_ '())
                                         (##apply gxc#__apply-find-proof-site__%
                                                  #f
                                                  _g393757_
                                                  _g393761_))
                                       (gxc#__apply-find-proof-site__%
                                        #f
                                        _g393757_)))))
                            ((or (##eq? (##car _g393764_) '#!key)
                                 (##eq? (##car _g393764_) '#!rest))
                             (##apply keyword-dispatch
                                      _g393759_
                                      _g393758_
                                      _g393761_))
                            (else (_g393762_ (##cdr _g393764_) _g393764_))))
                    (##apply gxc#__apply-find-proof-site__%
                             _g393759_
                             (symbolic-table-ref
                              _g393759_
                              'indexed:
                              absent-value)
                             (if (##eq? _g393761_ '#!missing-argument)
                                 _g393760_
                                 (##cons _g393761_ _g393760_)))))))
      _g393758_))
  (define gxc#__apply-find-proof-site
    (lambda _%$%args389050389107%_
      (gxc#__apply-find-proof-site__@ '#(indexed:) _%$%args389050389107%_)))
  (define gxc#apply-find-proof-site__%
    (lambda (_%@@keywords389005%_ _%$%indexed389002389006%_ _%stx389007%_)
      (let* ((_%indexed389010%_
              (if (eq? _%$%indexed389002389006%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed389002389006%_))
             (_%indexed389023%_
              (let ((_%val389020%_ _%indexed389010%_))
                (if (##structure-direct-instance-of?
                     _%val389020%_
                     'gxc#indexed-operations::t)
                    _%val389020%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-proof.ss\"@129.52-129.59"
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val389020%_))
                      '#!void)))))
        (gxc#__apply-find-proof-site__% '#f _%indexed389023%_ _%stx389007%_))))
  (define gxc#apply-find-proof-site__@
    (letrec ((_g393769_
              (lambda (_g393770_
                       #!optional
                       (_g393772_ '#!missing-argument)
                       #!rest
                       _g393771_)
                (if (##vector? _g393770_)
                    (let _g393773_ ((_g393775_ _g393772_) (_g393776_ #f))
                      (cond ((##not (##pair? _g393775_))
                             (##apply gxc#apply-find-proof-site__%
                                      #f
                                      absent-value
                                      _g393772_))
                            ((##keyword? (##car _g393775_))
                             (let _g393774_ ((_g393775_ _g393775_)
                                             (_g393768_ absent-value))
                               (if (##pair? _g393775_)
                                   (let ((_g393777_ (##car _g393775_))
                                         (_g393778_ (##cdr _g393775_)))
                                     (cond ((##not (##pair? _g393778_))
                                            (##apply keyword-dispatch
                                                     _g393770_
                                                     _g393769_
                                                     _g393772_))
                                           ((and (##eq? _g393777_ 'indexed:)
                                                 (##eq? _g393768_
                                                        absent-value))
                                            (_g393774_
                                             (##cdr _g393778_)
                                             (##car _g393778_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g393770_
                                                     _g393769_
                                                     _g393772_))))
                                   (if _g393776_
                                       (begin
                                         (##set-cdr! _g393776_ '())
                                         (##apply gxc#apply-find-proof-site__%
                                                  #f
                                                  _g393768_
                                                  _g393772_))
                                       (gxc#apply-find-proof-site__%
                                        #f
                                        _g393768_)))))
                            ((or (##eq? (##car _g393775_) '#!key)
                                 (##eq? (##car _g393775_) '#!rest))
                             (##apply keyword-dispatch
                                      _g393770_
                                      _g393769_
                                      _g393772_))
                            (else (_g393773_ (##cdr _g393775_) _g393775_))))
                    (##apply gxc#apply-find-proof-site__%
                             _g393770_
                             (symbolic-table-ref
                              _g393770_
                              'indexed:
                              absent-value)
                             (if (##eq? _g393772_ '#!missing-argument)
                                 _g393771_
                                 (##cons _g393772_ _g393771_)))))))
      _g393769_))
  (define gxc#apply-find-proof-site
    (lambda _%$%args389003389045%_
      (gxc#apply-find-proof-site__@ '#(indexed:) _%$%args389003389045%_)))
  (define gxc#element-union-operation?
    (lambda (_%name388954%_)
      (let ((_%rules388956%_
             (##structure-ref
              (let ()
                (declare (not safe))
                (gxc#current-compile-optimizer-info))
              '9
              gxc#optimizer-info::t
              '#f)))
        (let ((__tmp393780
               (lambda (_%rule388960%_)
                 (let ((_%head388962%_ (cadr _%rule388960%_)))
                   (if (eq? (cadr _%head388962%_) 'call-result)
                       (memq 'element-union (cddr _%head388962%_))
                       '#f))))
              (__tmp393779
               (let* ((_%h388971%_ _%rules388956%_)
                      (_%key388974%_ _%name388954%_)
                      (_%default388977%_ '())
                      (_%key388999%_
                       (let ((_%owner388991%_ _%h388971%_)
                             (_%candidate388993%_ _%key388974%_))
                         _%candidate388993%_)))
                 (##fast-call
                  __hash-ref__case1
                  _%h388971%_
                  _%key388999%_
                  _%default388977%_))))
          (##fast-call ormap__0 __tmp393780 __tmp393779)))))
  (define gxc#__find-indexed-operation-ref%
    (lambda (_%self388718%_ _%stx388719%_)
      (let* ((_%self388728%_ _%self388718%_)
             (_%$%g388740388753%_
              (lambda (_%$%g388741388750%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g388741388750%_))))
             (_%$%g388739388951%_
              (lambda (_%$%g388741388756%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g388741388756%_))
                    (let ((_%$%e388743388758%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g388741388756%_))))
                      (let ((_%$%hd388744388761%_ (##car _%$%e388743388758%_))
                            (_%$%tl388745388763%_ (##cdr _%$%e388743388758%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl388745388763%_))
                            (let ((_%$%e388746388766%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl388745388763%_))))
                              (let ((_%$%hd388747388769%_
                                     (##car _%$%e388746388766%_))
                                    (_%$%tl388748388771%_
                                     (##cdr _%$%e388746388766%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl388748388771%_))
                                    (let ((_%ops388786%_
                                           (##unchecked-structure-ref
                                            _%self388728%_
                                            '1
                                            '#f
                                            '#f))
                                          (_%name388789%_
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%hd388747388769%_))))
                                      (let ((_%$e388791%_
                                             (eq? _%name388789%_ 'values)))
                                        (if _%$e388791%_
                                            _%$e388791%_
                                            (let ((_%$e388826%_
                                                   (let* ((_%h388800%_
                                                           (##unchecked-structure-ref
                                                            _%ops388786%_
                                                            '1
                                                            '#f
                                                            '#f))
                                                          (_%key388803%_
                                                           _%name388789%_)
                                                          (_%key388824%_
                                                           (let ((_%owner388816%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%h388800%_)
                         (_%candidate388818%_ _%key388803%_))
                     _%candidate388818%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      __hash-get
                                                      _%h388800%_
                                                      _%key388824%_))))
                                              (if _%$e388826%_
                                                  _%$e388826%_
                                                  (let ((_%$e388861%_
                                                         (let* ((_%h388835%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##unchecked-structure-ref _%ops388786%_ '6 '#f '#f))
                        (_%key388838%_ _%name388789%_)
                        (_%key388859%_
                         (let ((_%owner388851%_ _%h388835%_)
                               (_%candidate388853%_ _%key388838%_))
                           _%candidate388853%_)))
                   (##fast-call __hash-get _%h388835%_ _%key388859%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%$e388861%_
                                                        _%$e388861%_
                                                        (let ((_%$e388896%_
                                                               (let* ((_%h388870%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (##unchecked-structure-ref
                                _%ops388786%_
                                '5
                                '#f
                                '#f))
                              (_%key388873%_ _%name388789%_)
                              (_%key388894%_
                               (let ((_%owner388886%_ _%h388870%_)
                                     (_%candidate388888%_ _%key388873%_))
                                 _%candidate388888%_)))
                         (##fast-call __hash-get _%h388870%_ _%key388894%_))))
                  (if _%$e388896%_
                      _%$e388896%_
                      (let ((_%$e388899%_
                             (let ()
                               (##fast-call
                                gxc#structural-rule
                                _%name388789%_
                                '(element-arguments traversal-arguments)))))
                        (if _%$e388899%_
                            _%$e388899%_
                            (let ((_%$e388902%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-rule
                                      _%name388789%_
                                      'unchecked-entry))))
                              (if _%$e388902%_
                                  _%$e388902%_
                                  (let ((_%$e388905%_
                                         (let ()
                                           (##fast-call
                                            gxc#structural-rule
                                            _%name388789%_
                                            'lookup-entry))))
                                    (if _%$e388905%_
                                        _%$e388905%_
                                        (let ((_%$e388908%_
                                               (let ()
                                                 (##fast-call
                                                  gxc#structural-rule
                                                  _%name388789%_
                                                  'project-path))))
                                          (if _%$e388908%_
                                              _%$e388908%_
                                              (let ((_%$e388911%_
                                                     (gxc#element-union-operation?
                                                      _%name388789%_)))
                                                (if _%$e388911%_
                                                    _%$e388911%_
                                                    (let* ((_%h388925%_
                                                            (##structure-ref
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gxc#current-compile-optimizer-info))
                     '13
                     gxc#optimizer-info::t
                     '#f))
                   (_%key388928%_ _%name388789%_)
                   (_%key388949%_
                    (let ((_%owner388941%_ _%h388925%_)
                          (_%candidate388943%_ _%key388928%_))
                      _%candidate388943%_)))
              (##fast-call
               __hash-get
               _%h388925%_
               _%key388949%_)))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g388740388753%_
                                       _%$%g388741388756%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g388740388753%_ _%$%g388741388756%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g388740388753%_ _%$%g388741388756%_))))))
        (declare (not safe))
        (_%$%g388739388951%_ _%stx388719%_))))
  (define gxc#find-indexed-operation-ref%
    (lambda (_%self388696%_ _%stx388697%_)
      (let ((_%self388706%_ _%self388696%_))
        (gxc#__find-indexed-operation-ref% _%self388706%_ _%stx388697%_))))
  (define gxc#find-proof-annotation%
    (lambda (_%self388623%_ _%stx388624%_)
      (let* ((_%$%g388626388643%_
              (lambda (_%$%g388627388640%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g388627388640%_))))
             (_%$%g388625388693%_
              (lambda (_%$%g388627388646%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g388627388646%_))
                    (let ((_%$%e388630388648%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g388627388646%_))))
                      (let ((_%$%hd388631388651%_ (##car _%$%e388630388648%_))
                            (_%$%tl388632388653%_ (##cdr _%$%e388630388648%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl388632388653%_))
                            (let ((_%$%e388633388656%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl388632388653%_))))
                              (let ((_%$%hd388634388659%_
                                     (##car _%$%e388633388656%_))
                                    (_%$%tl388635388661%_
                                     (##cdr _%$%e388633388656%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl388635388661%_))
                                    (let ((_%$%e388636388664%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl388635388661%_))))
                                      (let ((_%$%hd388637388667%_
                                             (##car _%$%e388636388664%_))
                                            (_%$%tl388638388669%_
                                             (##cdr _%$%e388636388664%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl388638388669%_))
                                            (let* ((_%tag388688%_
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd388634388659%_))
                                                        (let ()
                                                          (##fast-call
                                                           gxc#stx-car-e
                                                           _%$%hd388634388659%_))
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd388634388659%_))))
                                                   (_%$e388690%_
                                                    (memq _%tag388688%_
                                                          '(@loop @assume-predicates
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          @result-check
                          @structural-check
                          @component-read
                          @procedure-result
                          @template-argument
                          @template-procedure-result
                          @template-membership))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if _%$e388690%_
                                                  _%$e388690%_
                                                  (let ()
                                                    (##fast-call
                                                     gxc#compile-e__1
                                                     _%self388623%_
                                                     _%$%hd388637388667%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g388626388643%_
                                               _%$%g388627388646%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g388626388643%_
                                       _%$%g388627388646%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g388626388643%_ _%$%g388627388646%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g388626388643%_ _%$%g388627388646%_))))))
        (declare (not safe))
        (_%$%g388625388693%_ _%stx388624%_))))
  (define gxc#::proof-context::t
    (let ((__tmp393781
           (list gxc#::basic-xform-expression::t
                 gxc#::identity-special-form::t)))
      (##fast-call
       make-class-type
       'gxc#::proof-context::t
       '::proof-context
       __tmp393781
       '(facts refinement
               projections
               rules
               rewrite?
               effects
               split
               indexed
               predicates
               operations
               nominal-predicates)
       '()
       '#f)))
  (define gxc#::proof-context?
    (let () (##fast-call __make-class-predicate gxc#::proof-context::t)))
  (define gxc#::proof-context-facts
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::proof-context::t 'facts)))
  (define gxc#::proof-context-refinement
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'refinement)))
  (define gxc#::proof-context-projections
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'projections)))
  (define gxc#::proof-context-rules
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::proof-context::t 'rules)))
  (define gxc#::proof-context-rewrite?
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'rewrite?)))
  (define gxc#::proof-context-effects
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'effects)))
  (define gxc#::proof-context-split
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::proof-context::t 'split)))
  (define gxc#::proof-context-indexed
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'indexed)))
  (define gxc#::proof-context-predicates
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'predicates)))
  (define gxc#::proof-context-operations
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'operations)))
  (define gxc#::proof-context-nominal-predicates
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-context::t
       'nominal-predicates)))
  (define gxc#::proof-context-facts-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'facts)))
  (define gxc#::proof-context-unchecked-refinement-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'refinement)))
  (define gxc#::proof-context-unchecked-projections-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'projections)))
  (define gxc#::proof-context-unchecked-rules-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'rules)))
  (define gxc#::proof-context-unchecked-rewrite?-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'rewrite?)))
  (define gxc#::proof-context-effects-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'effects)))
  (define gxc#::proof-context-unchecked-split-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'split)))
  (define gxc#::proof-context-unchecked-indexed-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-context::t 'indexed)))
  (define gxc#::proof-context-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'predicates)))
  (define gxc#::proof-context-unchecked-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'operations)))
  (define gxc#::proof-context-unchecked-nominal-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-context::t
       'nominal-predicates)))
  (define gxc#&::proof-context-facts
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'facts)))
  (define gxc#&::proof-context-refinement
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'refinement)))
  (define gxc#&::proof-context-projections
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'projections)))
  (define gxc#&::proof-context-rules
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'rules)))
  (define gxc#&::proof-context-rewrite?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'rewrite?)))
  (define gxc#&::proof-context-effects
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'effects)))
  (define gxc#&::proof-context-split
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'split)))
  (define gxc#&::proof-context-indexed
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'indexed)))
  (define gxc#&::proof-context-predicates
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'predicates)))
  (define gxc#&::proof-context-operations
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'operations)))
  (define gxc#&::proof-context-nominal-predicates
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-context::t
       'nominal-predicates)))
  (define gxc#&::proof-context-facts-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'facts)))
  (define gxc#&::proof-context-unchecked-refinement-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'refinement)))
  (define gxc#&::proof-context-unchecked-projections-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'projections)))
  (define gxc#&::proof-context-unchecked-rules-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'rules)))
  (define gxc#&::proof-context-unchecked-rewrite?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'rewrite?)))
  (define gxc#&::proof-context-effects-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'effects)))
  (define gxc#&::proof-context-unchecked-split-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'split)))
  (define gxc#&::proof-context-unchecked-indexed-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'indexed)))
  (define gxc#&::proof-context-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'predicates)))
  (define gxc#&::proof-context-unchecked-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'operations)))
  (define gxc#&::proof-context-unchecked-nominal-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-context::t
       'nominal-predicates)))
  (define gxc#__make-::proof-context__%
    (lambda (_%@@keywords388510%_
             _%$%facts388497388511%_
             _%$%refinement388498388513%_
             _%$%projections388499388515%_
             _%$%rules388500388517%_
             _%$%rewrite?388501388519%_
             _%$%effects388502388521%_
             _%$%split388503388523%_
             _%$%indexed388504388525%_
             _%$%predicates388505388527%_
             _%$%operations388506388529%_
             _%$%nominal-predicates388507388531%_)
      (let* ((_%facts388534%_
              (if (eq? _%$%facts388497388511%_ absent-value)
                  '#f
                  _%$%facts388497388511%_))
             (_%refinement388536%_
              (if (eq? _%$%refinement388498388513%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'refinement:))
                  _%$%refinement388498388513%_))
             (_%projections388538%_
              (if (eq? _%$%projections388499388515%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'projections:))
                  _%$%projections388499388515%_))
             (_%rules388540%_
              (if (eq? _%$%rules388500388517%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules388500388517%_))
             (_%rewrite?388542%_
              (if (eq? _%$%rewrite?388501388519%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rewrite?:))
                  _%$%rewrite?388501388519%_))
             (_%effects388544%_
              (if (eq? _%$%effects388502388521%_ absent-value)
                  '#f
                  _%$%effects388502388521%_))
             (_%split388546%_
              (if (eq? _%$%split388503388523%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'split:))
                  _%$%split388503388523%_))
             (_%indexed388548%_
              (if (eq? _%$%indexed388504388525%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed388504388525%_))
             (_%predicates388550%_
              (if (eq? _%$%predicates388505388527%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates388505388527%_))
             (_%operations388552%_
              (if (eq? _%$%operations388506388529%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'operations:))
                  _%$%operations388506388529%_))
             (_%nominal-predicates388554%_
              (if (eq? _%$%nominal-predicates388507388531%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'nominal-predicates:))
                  _%$%nominal-predicates388507388531%_))
             (_%refinement388574%_ _%refinement388536%_)
             (_%projections388579%_ _%projections388538%_)
             (_%rules388582%_ _%rules388540%_)
             (_%rewrite?388585%_ _%rewrite?388542%_)
             (_%split388588%_ _%split388546%_)
             (_%indexed388591%_ _%indexed388548%_)
             (_%predicates388594%_ _%predicates388550%_)
             (_%operations388597%_ _%operations388552%_)
             (_%nominal-predicates388600%_ _%nominal-predicates388554%_))
        (##structure
         gxc#::proof-context::t
         _%facts388534%_
         _%refinement388574%_
         _%projections388579%_
         _%rules388582%_
         _%rewrite?388585%_
         _%effects388544%_
         _%split388588%_
         _%indexed388591%_
         _%predicates388594%_
         _%operations388597%_
         _%nominal-predicates388600%_))))
  (define gxc#__make-::proof-context__@
    (letrec ((_g393793_
              (lambda (_g393794_
                       #!optional
                       (_g393796_ '#!missing-argument)
                       #!rest
                       _g393795_)
                (if (##vector? _g393794_)
                    (let _g393797_ ((_g393799_ _g393796_) (_g393800_ #f))
                      (cond ((##not (##pair? _g393799_))
                             (##apply gxc#__make-::proof-context__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g393796_))
                            ((##keyword? (##car _g393799_))
                             (let _g393798_ ((_g393799_ _g393799_)
                                             (_g393782_ absent-value)
                                             (_g393783_ absent-value)
                                             (_g393784_ absent-value)
                                             (_g393785_ absent-value)
                                             (_g393786_ absent-value)
                                             (_g393787_ absent-value)
                                             (_g393788_ absent-value)
                                             (_g393789_ absent-value)
                                             (_g393790_ absent-value)
                                             (_g393791_ absent-value)
                                             (_g393792_ absent-value))
                               (if (##pair? _g393799_)
                                   (let ((_g393801_ (##car _g393799_))
                                         (_g393802_ (##cdr _g393799_)))
                                     (cond ((##not (##pair? _g393802_))
                                            (##apply keyword-dispatch
                                                     _g393794_
                                                     _g393793_
                                                     _g393796_))
                                           ((and (##eq? _g393801_ 'facts:)
                                                 (##eq? _g393782_
                                                        absent-value))
                                            (_g393798_
                                             (##cdr _g393802_)
                                             (##car _g393802_)
                                             _g393783_
                                             _g393784_
                                             _g393785_
                                             _g393786_
                                             _g393787_
                                             _g393788_
                                             _g393789_
                                             _g393790_
                                             _g393791_
                                             _g393792_))
                                           ((and (##eq? _g393801_ 'refinement:)
                                                 (##eq? _g393783_
                                                        absent-value))
                                            (_g393798_
                                             (##cdr _g393802_)
                                             _g393782_
                                             (##car _g393802_)
                                             _g393784_
                                             _g393785_
                                             _g393786_
                                             _g393787_
                                             _g393788_
                                             _g393789_
                                             _g393790_
                                             _g393791_
                                             _g393792_))
                                           ((and (##eq? _g393801_
                                                        'projections:)
                                                 (##eq? _g393784_
                                                        absent-value))
                                            (_g393798_
                                             (##cdr _g393802_)
                                             _g393782_
                                             _g393783_
                                             (##car _g393802_)
                                             _g393785_
                                             _g393786_
                                             _g393787_
                                             _g393788_
                                             _g393789_
                                             _g393790_
                                             _g393791_
                                             _g393792_))
                                           ((and (##eq? _g393801_ 'rules:)
                                                 (##eq? _g393785_
                                                        absent-value))
                                            (_g393798_
                                             (##cdr _g393802_)
                                             _g393782_
                                             _g393783_
                                             _g393784_
                                             (##car _g393802_)
                                             _g393786_
                                             _g393787_
                                             _g393788_
                                             _g393789_
                                             _g393790_
                                             _g393791_
                                             _g393792_))
                                           ((and (##eq? _g393801_ 'rewrite?:)
                                                 (##eq? _g393786_
                                                        absent-value))
                                            (_g393798_
                                             (##cdr _g393802_)
                                             _g393782_
                                             _g393783_
                                             _g393784_
                                             _g393785_
                                             (##car _g393802_)
                                             _g393787_
                                             _g393788_
                                             _g393789_
                                             _g393790_
                                             _g393791_
                                             _g393792_))
                                           ((and (##eq? _g393801_ 'effects:)
                                                 (##eq? _g393787_
                                                        absent-value))
                                            (_g393798_
                                             (##cdr _g393802_)
                                             _g393782_
                                             _g393783_
                                             _g393784_
                                             _g393785_
                                             _g393786_
                                             (##car _g393802_)
                                             _g393788_
                                             _g393789_
                                             _g393790_
                                             _g393791_
                                             _g393792_))
                                           ((and (##eq? _g393801_ 'split:)
                                                 (##eq? _g393788_
                                                        absent-value))
                                            (_g393798_
                                             (##cdr _g393802_)
                                             _g393782_
                                             _g393783_
                                             _g393784_
                                             _g393785_
                                             _g393786_
                                             _g393787_
                                             (##car _g393802_)
                                             _g393789_
                                             _g393790_
                                             _g393791_
                                             _g393792_))
                                           ((and (##eq? _g393801_ 'indexed:)
                                                 (##eq? _g393789_
                                                        absent-value))
                                            (_g393798_
                                             (##cdr _g393802_)
                                             _g393782_
                                             _g393783_
                                             _g393784_
                                             _g393785_
                                             _g393786_
                                             _g393787_
                                             _g393788_
                                             (##car _g393802_)
                                             _g393790_
                                             _g393791_
                                             _g393792_))
                                           ((and (##eq? _g393801_ 'predicates:)
                                                 (##eq? _g393790_
                                                        absent-value))
                                            (_g393798_
                                             (##cdr _g393802_)
                                             _g393782_
                                             _g393783_
                                             _g393784_
                                             _g393785_
                                             _g393786_
                                             _g393787_
                                             _g393788_
                                             _g393789_
                                             (##car _g393802_)
                                             _g393791_
                                             _g393792_))
                                           ((and (##eq? _g393801_ 'operations:)
                                                 (##eq? _g393791_
                                                        absent-value))
                                            (_g393798_
                                             (##cdr _g393802_)
                                             _g393782_
                                             _g393783_
                                             _g393784_
                                             _g393785_
                                             _g393786_
                                             _g393787_
                                             _g393788_
                                             _g393789_
                                             _g393790_
                                             (##car _g393802_)
                                             _g393792_))
                                           ((and (##eq? _g393801_
                                                        'nominal-predicates:)
                                                 (##eq? _g393792_
                                                        absent-value))
                                            (_g393798_
                                             (##cdr _g393802_)
                                             _g393782_
                                             _g393783_
                                             _g393784_
                                             _g393785_
                                             _g393786_
                                             _g393787_
                                             _g393788_
                                             _g393789_
                                             _g393790_
                                             _g393791_
                                             (##car _g393802_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g393794_
                                                     _g393793_
                                                     _g393796_))))
                                   (if _g393800_
                                       (begin
                                         (##set-cdr! _g393800_ '())
                                         (##apply gxc#__make-::proof-context__%
                                                  #f
                                                  _g393782_
                                                  _g393783_
                                                  _g393784_
                                                  _g393785_
                                                  _g393786_
                                                  _g393787_
                                                  _g393788_
                                                  _g393789_
                                                  _g393790_
                                                  _g393791_
                                                  _g393792_
                                                  _g393796_))
                                       (gxc#__make-::proof-context__%
                                        #f
                                        _g393782_
                                        _g393783_
                                        _g393784_
                                        _g393785_
                                        _g393786_
                                        _g393787_
                                        _g393788_
                                        _g393789_
                                        _g393790_
                                        _g393791_
                                        _g393792_)))))
                            ((or (##eq? (##car _g393799_) '#!key)
                                 (##eq? (##car _g393799_) '#!rest))
                             (##apply keyword-dispatch
                                      _g393794_
                                      _g393793_
                                      _g393796_))
                            (else (_g393797_ (##cdr _g393799_) _g393799_))))
                    (##apply gxc#__make-::proof-context__%
                             _g393794_
                             (symbolic-table-ref
                              _g393794_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g393794_
                              'refinement:
                              absent-value)
                             (symbolic-table-ref
                              _g393794_
                              'projections:
                              absent-value)
                             (symbolic-table-ref
                              _g393794_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g393794_
                              'rewrite?:
                              absent-value)
                             (symbolic-table-ref
                              _g393794_
                              'effects:
                              absent-value)
                             (symbolic-table-ref
                              _g393794_
                              'split:
                              absent-value)
                             (symbolic-table-ref
                              _g393794_
                              'indexed:
                              absent-value)
                             (symbolic-table-ref
                              _g393794_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g393794_
                              'operations:
                              absent-value)
                             (symbolic-table-ref
                              _g393794_
                              'nominal-predicates:
                              absent-value)
                             (if (##eq? _g393796_ '#!missing-argument)
                                 _g393795_
                                 (##cons _g393796_ _g393795_)))))))
      _g393793_))
  (define gxc#__make-::proof-context
    (lambda _%$%args388508388620%_
      (gxc#__make-::proof-context__@
       '#(rewrite?:
          projections:
          #f
          #f
          nominal-predicates:
          #f
          #f
          #f
          #f
          effects:
          indexed:
          #f
          #f
          #f
          #f
          #f
          refinement:
          #f
          #f
          split:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          operations:
          rules:
          #f
          #f
          #f
          facts:
          #f
          #f
          predicates:)
       _%$%args388508388620%_)))
  (define gxc#make-::proof-context__%
    (lambda (_%@@keywords388363%_
             _%$%facts388350388364%_
             _%$%refinement388351388366%_
             _%$%projections388352388368%_
             _%$%rules388353388370%_
             _%$%rewrite?388354388372%_
             _%$%effects388355388374%_
             _%$%split388356388376%_
             _%$%indexed388357388378%_
             _%$%predicates388358388380%_
             _%$%operations388359388382%_
             _%$%nominal-predicates388360388384%_)
      (let* ((_%facts388387%_
              (if (eq? _%$%facts388350388364%_ absent-value)
                  '#f
                  _%$%facts388350388364%_))
             (_%refinement388390%_
              (if (eq? _%$%refinement388351388366%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'refinement:))
                  _%$%refinement388351388366%_))
             (_%projections388392%_
              (if (eq? _%$%projections388352388368%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'projections:))
                  _%$%projections388352388368%_))
             (_%rules388394%_
              (if (eq? _%$%rules388353388370%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules388353388370%_))
             (_%rewrite?388396%_
              (if (eq? _%$%rewrite?388354388372%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rewrite?:))
                  _%$%rewrite?388354388372%_))
             (_%effects388398%_
              (if (eq? _%$%effects388355388374%_ absent-value)
                  '#f
                  _%$%effects388355388374%_))
             (_%split388401%_
              (if (eq? _%$%split388356388376%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'split:))
                  _%$%split388356388376%_))
             (_%indexed388403%_
              (if (eq? _%$%indexed388357388378%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'indexed:))
                  _%$%indexed388357388378%_))
             (_%predicates388405%_
              (if (eq? _%$%predicates388358388380%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates388358388380%_))
             (_%operations388407%_
              (if (eq? _%$%operations388359388382%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'operations:))
                  _%$%operations388359388382%_))
             (_%nominal-predicates388409%_
              (if (eq? _%$%nominal-predicates388360388384%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'nominal-predicates:))
                  _%$%nominal-predicates388360388384%_))
             (_%refinement388432%_
              (let ((_%val388429%_ _%refinement388390%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::refine-type-info::t
                       _%val388429%_))
                    _%val388429%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::refine-type-info? val)
                         'value:
                         _%val388429%_))
                      '#!void))))
             (_%projections388437%_
              (let ((_g393698_ _%projections388392%_))
                (if (##structure-direct-instance-of? _g393698_ 'HashTable::t)
                    _g393698_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393698_)))))
             (_%rules388440%_
              (let ((_g393699_ _%rules388394%_))
                (if (##structure-direct-instance-of? _g393699_ 'HashTable::t)
                    _g393699_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393699_)))))
             (_%rewrite?388446%_
              (let ((_%val388443%_ _%rewrite?388396%_))
                (if (boolean? _%val388443%_)
                    _%val388443%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(boolean? val)
                         'value:
                         _%val388443%_))
                      '#!void))))
             (_%split388452%_
              (let ((_%val388449%_ _%split388401%_))
                (if (procedure? _%val388449%_)
                    _%val388449%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val388449%_))
                      '#!void))))
             (_%indexed388458%_
              (let ((_%val388455%_ _%indexed388403%_))
                (if (##structure-direct-instance-of?
                     _%val388455%_
                     'gxc#indexed-operations::t)
                    _%val388455%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val388455%_))
                      '#!void))))
             (_%predicates388464%_
              (let ((_%val388461%_ _%predicates388405%_))
                (if (procedure? _%val388461%_)
                    _%val388461%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val388461%_))
                      '#!void))))
             (_%operations388467%_
              (let ((_g393700_ _%operations388407%_))
                (if (##structure-direct-instance-of? _g393700_ 'HashTable::t)
                    _g393700_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393700_)))))
             (_%nominal-predicates388473%_
              (let ((_%val388470%_ _%nominal-predicates388409%_))
                (if (procedure? _%val388470%_)
                    _%val388470%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val388470%_))
                      '#!void)))))
        (gxc#__make-::proof-context__%
         '#f
         _%facts388387%_
         _%refinement388432%_
         _%projections388437%_
         _%rules388440%_
         _%rewrite?388446%_
         _%effects388398%_
         _%split388452%_
         _%indexed388458%_
         _%predicates388464%_
         _%operations388467%_
         _%nominal-predicates388473%_))))
  (define gxc#make-::proof-context__@
    (letrec ((_g393814_
              (lambda (_g393815_
                       #!optional
                       (_g393817_ '#!missing-argument)
                       #!rest
                       _g393816_)
                (if (##vector? _g393815_)
                    (let _g393818_ ((_g393820_ _g393817_) (_g393821_ #f))
                      (cond ((##not (##pair? _g393820_))
                             (##apply gxc#make-::proof-context__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g393817_))
                            ((##keyword? (##car _g393820_))
                             (let _g393819_ ((_g393820_ _g393820_)
                                             (_g393803_ absent-value)
                                             (_g393804_ absent-value)
                                             (_g393805_ absent-value)
                                             (_g393806_ absent-value)
                                             (_g393807_ absent-value)
                                             (_g393808_ absent-value)
                                             (_g393809_ absent-value)
                                             (_g393810_ absent-value)
                                             (_g393811_ absent-value)
                                             (_g393812_ absent-value)
                                             (_g393813_ absent-value))
                               (if (##pair? _g393820_)
                                   (let ((_g393822_ (##car _g393820_))
                                         (_g393823_ (##cdr _g393820_)))
                                     (cond ((##not (##pair? _g393823_))
                                            (##apply keyword-dispatch
                                                     _g393815_
                                                     _g393814_
                                                     _g393817_))
                                           ((and (##eq? _g393822_ 'facts:)
                                                 (##eq? _g393803_
                                                        absent-value))
                                            (_g393819_
                                             (##cdr _g393823_)
                                             (##car _g393823_)
                                             _g393804_
                                             _g393805_
                                             _g393806_
                                             _g393807_
                                             _g393808_
                                             _g393809_
                                             _g393810_
                                             _g393811_
                                             _g393812_
                                             _g393813_))
                                           ((and (##eq? _g393822_ 'refinement:)
                                                 (##eq? _g393804_
                                                        absent-value))
                                            (_g393819_
                                             (##cdr _g393823_)
                                             _g393803_
                                             (##car _g393823_)
                                             _g393805_
                                             _g393806_
                                             _g393807_
                                             _g393808_
                                             _g393809_
                                             _g393810_
                                             _g393811_
                                             _g393812_
                                             _g393813_))
                                           ((and (##eq? _g393822_
                                                        'projections:)
                                                 (##eq? _g393805_
                                                        absent-value))
                                            (_g393819_
                                             (##cdr _g393823_)
                                             _g393803_
                                             _g393804_
                                             (##car _g393823_)
                                             _g393806_
                                             _g393807_
                                             _g393808_
                                             _g393809_
                                             _g393810_
                                             _g393811_
                                             _g393812_
                                             _g393813_))
                                           ((and (##eq? _g393822_ 'rules:)
                                                 (##eq? _g393806_
                                                        absent-value))
                                            (_g393819_
                                             (##cdr _g393823_)
                                             _g393803_
                                             _g393804_
                                             _g393805_
                                             (##car _g393823_)
                                             _g393807_
                                             _g393808_
                                             _g393809_
                                             _g393810_
                                             _g393811_
                                             _g393812_
                                             _g393813_))
                                           ((and (##eq? _g393822_ 'rewrite?:)
                                                 (##eq? _g393807_
                                                        absent-value))
                                            (_g393819_
                                             (##cdr _g393823_)
                                             _g393803_
                                             _g393804_
                                             _g393805_
                                             _g393806_
                                             (##car _g393823_)
                                             _g393808_
                                             _g393809_
                                             _g393810_
                                             _g393811_
                                             _g393812_
                                             _g393813_))
                                           ((and (##eq? _g393822_ 'effects:)
                                                 (##eq? _g393808_
                                                        absent-value))
                                            (_g393819_
                                             (##cdr _g393823_)
                                             _g393803_
                                             _g393804_
                                             _g393805_
                                             _g393806_
                                             _g393807_
                                             (##car _g393823_)
                                             _g393809_
                                             _g393810_
                                             _g393811_
                                             _g393812_
                                             _g393813_))
                                           ((and (##eq? _g393822_ 'split:)
                                                 (##eq? _g393809_
                                                        absent-value))
                                            (_g393819_
                                             (##cdr _g393823_)
                                             _g393803_
                                             _g393804_
                                             _g393805_
                                             _g393806_
                                             _g393807_
                                             _g393808_
                                             (##car _g393823_)
                                             _g393810_
                                             _g393811_
                                             _g393812_
                                             _g393813_))
                                           ((and (##eq? _g393822_ 'indexed:)
                                                 (##eq? _g393810_
                                                        absent-value))
                                            (_g393819_
                                             (##cdr _g393823_)
                                             _g393803_
                                             _g393804_
                                             _g393805_
                                             _g393806_
                                             _g393807_
                                             _g393808_
                                             _g393809_
                                             (##car _g393823_)
                                             _g393811_
                                             _g393812_
                                             _g393813_))
                                           ((and (##eq? _g393822_ 'predicates:)
                                                 (##eq? _g393811_
                                                        absent-value))
                                            (_g393819_
                                             (##cdr _g393823_)
                                             _g393803_
                                             _g393804_
                                             _g393805_
                                             _g393806_
                                             _g393807_
                                             _g393808_
                                             _g393809_
                                             _g393810_
                                             (##car _g393823_)
                                             _g393812_
                                             _g393813_))
                                           ((and (##eq? _g393822_ 'operations:)
                                                 (##eq? _g393812_
                                                        absent-value))
                                            (_g393819_
                                             (##cdr _g393823_)
                                             _g393803_
                                             _g393804_
                                             _g393805_
                                             _g393806_
                                             _g393807_
                                             _g393808_
                                             _g393809_
                                             _g393810_
                                             _g393811_
                                             (##car _g393823_)
                                             _g393813_))
                                           ((and (##eq? _g393822_
                                                        'nominal-predicates:)
                                                 (##eq? _g393813_
                                                        absent-value))
                                            (_g393819_
                                             (##cdr _g393823_)
                                             _g393803_
                                             _g393804_
                                             _g393805_
                                             _g393806_
                                             _g393807_
                                             _g393808_
                                             _g393809_
                                             _g393810_
                                             _g393811_
                                             _g393812_
                                             (##car _g393823_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g393815_
                                                     _g393814_
                                                     _g393817_))))
                                   (if _g393821_
                                       (begin
                                         (##set-cdr! _g393821_ '())
                                         (##apply gxc#make-::proof-context__%
                                                  #f
                                                  _g393803_
                                                  _g393804_
                                                  _g393805_
                                                  _g393806_
                                                  _g393807_
                                                  _g393808_
                                                  _g393809_
                                                  _g393810_
                                                  _g393811_
                                                  _g393812_
                                                  _g393813_
                                                  _g393817_))
                                       (gxc#make-::proof-context__%
                                        #f
                                        _g393803_
                                        _g393804_
                                        _g393805_
                                        _g393806_
                                        _g393807_
                                        _g393808_
                                        _g393809_
                                        _g393810_
                                        _g393811_
                                        _g393812_
                                        _g393813_)))))
                            ((or (##eq? (##car _g393820_) '#!key)
                                 (##eq? (##car _g393820_) '#!rest))
                             (##apply keyword-dispatch
                                      _g393815_
                                      _g393814_
                                      _g393817_))
                            (else (_g393818_ (##cdr _g393820_) _g393820_))))
                    (##apply gxc#make-::proof-context__%
                             _g393815_
                             (symbolic-table-ref
                              _g393815_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g393815_
                              'refinement:
                              absent-value)
                             (symbolic-table-ref
                              _g393815_
                              'projections:
                              absent-value)
                             (symbolic-table-ref
                              _g393815_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g393815_
                              'rewrite?:
                              absent-value)
                             (symbolic-table-ref
                              _g393815_
                              'effects:
                              absent-value)
                             (symbolic-table-ref
                              _g393815_
                              'split:
                              absent-value)
                             (symbolic-table-ref
                              _g393815_
                              'indexed:
                              absent-value)
                             (symbolic-table-ref
                              _g393815_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g393815_
                              'operations:
                              absent-value)
                             (symbolic-table-ref
                              _g393815_
                              'nominal-predicates:
                              absent-value)
                             (if (##eq? _g393817_ '#!missing-argument)
                                 _g393816_
                                 (##cons _g393817_ _g393816_)))))))
      _g393814_))
  (define gxc#make-::proof-context
    (lambda _%$%args388361388493%_
      (gxc#make-::proof-context__@
       '#(rewrite?:
          projections:
          #f
          #f
          nominal-predicates:
          #f
          #f
          #f
          #f
          effects:
          indexed:
          #f
          #f
          #f
          #f
          #f
          refinement:
          #f
          #f
          split:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          operations:
          rules:
          #f
          #f
          #f
          facts:
          #f
          #f
          predicates:)
       _%$%args388361388493%_)))
  (define gxc#__::proof-context-refinement-set!
    (lambda (_%$obj388324%_ _%refinement388325%_)
      (let* ((_%$obj388334%_ _%$obj388324%_)
             (_%refinement388339%_ _%refinement388325%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj388334%_
         'refinement
         _%refinement388339%_))))
  (define gxc#::proof-context-refinement-set!
    (lambda (_%$obj388292%_ _%refinement388293%_)
      (let* ((_%$obj388306%_
              (let ((_%val388303%_ _%$obj388292%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val388303%_))
                    _%val388303%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val388303%_))
                      '#!void))))
             (_%refinement388314%_
              (let ((_%val388311%_ _%refinement388293%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::refine-type-info::t
                       _%val388311%_))
                    _%val388311%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::refine-type-info? val)
                         'value:
                         _%val388311%_))
                      '#!void)))))
        (gxc#__::proof-context-refinement-set!
         _%$obj388306%_
         _%refinement388314%_))))
  (define gxc#__::proof-context-projections-set!
    (lambda (_%$obj388267%_ _%projections388268%_)
      (let* ((_%$obj388277%_ _%$obj388267%_)
             (_%projections388282%_ _%projections388268%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj388277%_
         'projections
         _%projections388282%_))))
  (define gxc#::proof-context-projections-set!
    (lambda (_%$obj388238%_ _%projections388239%_)
      (let* ((_%$obj388252%_
              (let ((_%val388249%_ _%$obj388238%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val388249%_))
                    _%val388249%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val388249%_))
                      '#!void))))
             (_%projections388257%_
              (let ((_g393701_ _%projections388239%_))
                (if (##structure-direct-instance-of? _g393701_ 'HashTable::t)
                    _g393701_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393701_))))))
        (gxc#__::proof-context-projections-set!
         _%$obj388252%_
         _%projections388257%_))))
  (define gxc#__::proof-context-rules-set!
    (lambda (_%$obj388213%_ _%rules388214%_)
      (let* ((_%$obj388223%_ _%$obj388213%_) (_%rules388228%_ _%rules388214%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj388223%_
         'rules
         _%rules388228%_))))
  (define gxc#::proof-context-rules-set!
    (lambda (_%$obj388184%_ _%rules388185%_)
      (let* ((_%$obj388198%_
              (let ((_%val388195%_ _%$obj388184%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val388195%_))
                    _%val388195%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val388195%_))
                      '#!void))))
             (_%rules388203%_
              (let ((_g393702_ _%rules388185%_))
                (if (##structure-direct-instance-of? _g393702_ 'HashTable::t)
                    _g393702_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393702_))))))
        (gxc#__::proof-context-rules-set! _%$obj388198%_ _%rules388203%_))))
  (define gxc#__::proof-context-rewrite?-set!
    (lambda (_%$obj388159%_ _%rewrite?388160%_)
      (let* ((_%$obj388169%_ _%$obj388159%_)
             (_%rewrite?388174%_ _%rewrite?388160%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj388169%_
         'rewrite?
         _%rewrite?388174%_))))
  (define gxc#::proof-context-rewrite?-set!
    (lambda (_%$obj388127%_ _%rewrite?388128%_)
      (let* ((_%$obj388141%_
              (let ((_%val388138%_ _%$obj388127%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val388138%_))
                    _%val388138%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val388138%_))
                      '#!void))))
             (_%rewrite?388149%_
              (let ((_%val388146%_ _%rewrite?388128%_))
                (if (boolean? _%val388146%_)
                    _%val388146%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(boolean? val)
                         'value:
                         _%val388146%_))
                      '#!void)))))
        (gxc#__::proof-context-rewrite?-set!
         _%$obj388141%_
         _%rewrite?388149%_))))
  (define gxc#__::proof-context-split-set!
    (lambda (_%$obj388102%_ _%split388103%_)
      (let* ((_%$obj388112%_ _%$obj388102%_) (_%split388117%_ _%split388103%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj388112%_
         'split
         _%split388117%_))))
  (define gxc#::proof-context-split-set!
    (lambda (_%$obj388070%_ _%split388071%_)
      (let* ((_%$obj388084%_
              (let ((_%val388081%_ _%$obj388070%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val388081%_))
                    _%val388081%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val388081%_))
                      '#!void))))
             (_%split388092%_
              (let ((_%val388089%_ _%split388071%_))
                (if (procedure? _%val388089%_)
                    _%val388089%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val388089%_))
                      '#!void)))))
        (gxc#__::proof-context-split-set! _%$obj388084%_ _%split388092%_))))
  (define gxc#__::proof-context-indexed-set!
    (lambda (_%$obj388045%_ _%indexed388046%_)
      (let* ((_%$obj388055%_ _%$obj388045%_)
             (_%indexed388060%_ _%indexed388046%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj388055%_
         'indexed
         _%indexed388060%_))))
  (define gxc#::proof-context-indexed-set!
    (lambda (_%$obj388013%_ _%indexed388014%_)
      (let* ((_%$obj388027%_
              (let ((_%val388024%_ _%$obj388013%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val388024%_))
                    _%val388024%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val388024%_))
                      '#!void))))
             (_%indexed388035%_
              (let ((_%val388032%_ _%indexed388014%_))
                (if (##structure-direct-instance-of?
                     _%val388032%_
                     'gxc#indexed-operations::t)
                    _%val388032%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(indexed-operations? val)
                         'value:
                         _%val388032%_))
                      '#!void)))))
        (gxc#__::proof-context-indexed-set!
         _%$obj388027%_
         _%indexed388035%_))))
  (define gxc#__::proof-context-predicates-set!
    (lambda (_%$obj387988%_ _%predicates387989%_)
      (let* ((_%$obj387998%_ _%$obj387988%_)
             (_%predicates388003%_ _%predicates387989%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj387998%_
         'predicates
         _%predicates388003%_))))
  (define gxc#::proof-context-predicates-set!
    (lambda (_%$obj387956%_ _%predicates387957%_)
      (let* ((_%$obj387970%_
              (let ((_%val387967%_ _%$obj387956%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val387967%_))
                    _%val387967%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val387967%_))
                      '#!void))))
             (_%predicates387978%_
              (let ((_%val387975%_ _%predicates387957%_))
                (if (procedure? _%val387975%_)
                    _%val387975%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val387975%_))
                      '#!void)))))
        (gxc#__::proof-context-predicates-set!
         _%$obj387970%_
         _%predicates387978%_))))
  (define gxc#__::proof-context-operations-set!
    (lambda (_%$obj387931%_ _%operations387932%_)
      (let* ((_%$obj387941%_ _%$obj387931%_)
             (_%operations387946%_ _%operations387932%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj387941%_
         'operations
         _%operations387946%_))))
  (define gxc#::proof-context-operations-set!
    (lambda (_%$obj387902%_ _%operations387903%_)
      (let* ((_%$obj387916%_
              (let ((_%val387913%_ _%$obj387902%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val387913%_))
                    _%val387913%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val387913%_))
                      '#!void))))
             (_%operations387921%_
              (let ((_g393703_ _%operations387903%_))
                (if (##structure-direct-instance-of? _g393703_ 'HashTable::t)
                    _g393703_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393703_))))))
        (gxc#__::proof-context-operations-set!
         _%$obj387916%_
         _%operations387921%_))))
  (define gxc#__::proof-context-nominal-predicates-set!
    (lambda (_%$obj387877%_ _%nominal-predicates387878%_)
      (let* ((_%$obj387887%_ _%$obj387877%_)
             (_%nominal-predicates387892%_ _%nominal-predicates387878%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj387887%_
         'nominal-predicates
         _%nominal-predicates387892%_))))
  (define gxc#::proof-context-nominal-predicates-set!
    (lambda (_%$obj387844%_ _%nominal-predicates387846%_)
      (let* ((_%$obj387859%_
              (let ((_%val387856%_ _%$obj387844%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::proof-context::t
                       _%val387856%_))
                    _%val387856%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(::proof-context? val)
                         'value:
                         _%val387856%_))
                      '#!void))))
             (_%nominal-predicates387867%_
              (let ((_%val387864%_ _%nominal-predicates387846%_))
                (if (procedure? _%val387864%_)
                    _%val387864%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-proof
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val387864%_))
                      '#!void)))))
        (gxc#__::proof-context-nominal-predicates-set!
         _%$obj387859%_
         _%nominal-predicates387867%_))))
  (define gxc#::proof-context-bind-methods!
    (let ((__tmp393824
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (force gxc#::identity-special-form-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::proof-context::t)))))
      (##fast-call make-atomic-promise __tmp393824)))
  (define gxc#::proof-transfer::t
    (let ((__tmp393826 (list gxc#::void::t))
          (__tmp393825 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::proof-transfer::t
       '::proof-transfer
       __tmp393826
       '(facts context)
       __tmp393825
       '#f)))
  (define gxc#::proof-transfer?
    (let () (##fast-call __make-class-predicate gxc#::proof-transfer::t)))
  (define gxc#make-::proof-transfer
    (lambda _%$args387840%_
      (##apply make-instance gxc#::proof-transfer::t _%$args387840%_)))
  (define gxc#::proof-transfer-facts
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::proof-transfer::t 'facts)))
  (define gxc#::proof-transfer-context
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::proof-transfer::t
       'context)))
  (define gxc#::proof-transfer-facts-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::proof-transfer::t 'facts)))
  (define gxc#::proof-transfer-context-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::proof-transfer::t
       'context)))
  (define gxc#&::proof-transfer-facts
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-transfer::t
       'facts)))
  (define gxc#&::proof-transfer-context
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::proof-transfer::t
       'context)))
  (define gxc#&::proof-transfer-facts-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-transfer::t
       'facts)))
  (define gxc#&::proof-transfer-context-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::proof-transfer::t
       'context)))
  (define gxc#::proof-transfer-bind-methods!
    (let ((__tmp393827
           (lambda ()
             (force gxc#::void-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#ref
                gxc#preserve-proof-facts%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#quote
                gxc#preserve-proof-facts%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#lambda
                gxc#preserve-proof-facts%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#case-lambda
                gxc#preserve-proof-facts%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#if
                gxc#transfer-proof-branch%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#let-values
                gxc#transfer-proof-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#begin-annotation
                gxc#transfer-proof-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::proof-transfer::t
                '%#call
                gxc#transfer-proof-call%))
             (let () (##fast-call __seal-class! gxc#::proof-transfer::t)))))
      (##fast-call make-atomic-promise __tmp393827)))
  (define gxc#apply-proof-transfer__%
    (lambda (_%@@keywords387808%_
             _%$%facts387804387809%_
             _%$%context387805387810%_
             _%stx387811%_)
      (let* ((_%facts387814%_
              (if (eq? _%$%facts387804387809%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'facts:))
                  _%$%facts387804387809%_))
             (_%context387816%_
              (if (eq? _%$%context387805387810%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'context:))
                  _%$%context387805387810%_)))
        (force gxc#::proof-transfer-bind-methods!)
        (let* ((_%self387818%_
                (let ((__obj393705
                       (##structure gxc#::proof-transfer::t '#f '#f)))
                  (##unchecked-structure-set!
                   __obj393705
                   _%facts387814%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj393705
                   _%context387816%_
                   '2
                   '#f
                   '#f)
                  __obj393705))
               (__tmp393828
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self387818%_
                     _%stx387811%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp393828
           gxc#current-compile-method
           _%self387818%_)))))
  (define gxc#apply-proof-transfer__@
    (letrec ((_g393831_
              (lambda (_g393832_
                       #!optional
                       (_g393834_ '#!missing-argument)
                       #!rest
                       _g393833_)
                (if (##vector? _g393832_)
                    (let _g393835_ ((_g393837_ _g393834_) (_g393838_ #f))
                      (cond ((##not (##pair? _g393837_))
                             (##apply gxc#apply-proof-transfer__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g393834_))
                            ((##keyword? (##car _g393837_))
                             (let _g393836_ ((_g393837_ _g393837_)
                                             (_g393829_ absent-value)
                                             (_g393830_ absent-value))
                               (if (##pair? _g393837_)
                                   (let ((_g393839_ (##car _g393837_))
                                         (_g393840_ (##cdr _g393837_)))
                                     (cond ((##not (##pair? _g393840_))
                                            (##apply keyword-dispatch
                                                     _g393832_
                                                     _g393831_
                                                     _g393834_))
                                           ((and (##eq? _g393839_ 'facts:)
                                                 (##eq? _g393829_
                                                        absent-value))
                                            (_g393836_
                                             (##cdr _g393840_)
                                             (##car _g393840_)
                                             _g393830_))
                                           ((and (##eq? _g393839_ 'context:)
                                                 (##eq? _g393830_
                                                        absent-value))
                                            (_g393836_
                                             (##cdr _g393840_)
                                             _g393829_
                                             (##car _g393840_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g393832_
                                                     _g393831_
                                                     _g393834_))))
                                   (if _g393838_
                                       (begin
                                         (##set-cdr! _g393838_ '())
                                         (##apply gxc#apply-proof-transfer__%
                                                  #f
                                                  _g393829_
                                                  _g393830_
                                                  _g393834_))
                                       (gxc#apply-proof-transfer__%
                                        #f
                                        _g393829_
                                        _g393830_)))))
                            ((or (##eq? (##car _g393837_) '#!key)
                                 (##eq? (##car _g393837_) '#!rest))
                             (##apply keyword-dispatch
                                      _g393832_
                                      _g393831_
                                      _g393834_))
                            (else (_g393835_ (##cdr _g393837_) _g393837_))))
                    (##apply gxc#apply-proof-transfer__%
                             _g393832_
                             (symbolic-table-ref
                              _g393832_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g393832_
                              'context:
                              absent-value)
                             (if (##eq? _g393834_ '#!missing-argument)
                                 _g393833_
                                 (##cons _g393834_ _g393833_)))))))
      _g393831_))
  (define gxc#apply-proof-transfer
    (lambda _%$%args387806387836%_
      (gxc#apply-proof-transfer__@
       '#(#f #f context: #f #f facts: #f #f #f)
       _%$%args387806387836%_)))
  (define gxc#__preserve-proof-facts%
    (lambda (_%self387781%_ _%stx387782%_)
      (let ((_%self387791%_ _%self387781%_))
        (##unchecked-structure-ref _%self387791%_ '1 '#f '#f))))
  (define gxc#preserve-proof-facts%
    (lambda (_%self387759%_ _%stx387760%_)
      (let ((_%self387769%_ _%self387759%_))
        (gxc#__preserve-proof-facts% _%self387769%_ _%stx387760%_))))
  (define gxc#forget-store-facts
    (lambda (_%facts387750%_ _%relations387751%_)
      (letrec ((_%affected?387753%_
                (lambda (_%proof387757%_)
                  (memq (car (##direct-structure-ref
                              _%proof387757%_
                              '1
                              gxc#inference-proof::t
                              '#f))
                        _%relations387751%_))))
        (if (let () (##fast-call ormap__0 _%affected?387753%_ _%facts387750%_))
            (filter (lambda (_%proof387755%_)
                      (not (let ()
                             (declare (not safe))
                             (_%affected?387753%_ _%proof387755%_))))
                    _%facts387750%_)
            _%facts387750%_))))
  (define gxc#__before-opaque-operation
    (lambda (_%context387728%_ _%facts387729%_)
      (let ((_%context387738%_ _%context387728%_))
        (gxc#forget-store-facts
         _%facts387729%_
         (##unchecked-structure-ref
          (let () (##fast-call unchecked-slot-ref _%context387738%_ 'indexed))
          '7
          '#f
          '#f)))))
  (define gxc#before-opaque-operation
    (lambda (_%context387706%_ _%facts387707%_)
      (let ((_%context387716%_ _%context387706%_))
        (gxc#__before-opaque-operation _%context387716%_ _%facts387707%_))))
  (define gxc#guard-checks-predicate?
    (lambda (_%test387499%_ _%pred387500%_ _%v387501%_)
      (let* ((_%__stx392078392079%_ _%test387499%_)
             (_%$%g387505387549%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx392078392079%_)))))
        (let ((_%__kont392080392081%_
               (lambda (_%$%g387507387684%_ _%$%g387508387685%_)
                 (if (eq? (let ()
                            (##fast-call
                             gxc#proof-operator
                             _%$%g387508387685%_))
                          _%pred387500%_)
                     (eq? (let ()
                            (##fast-call
                             gxc#proof-operand
                             _%$%g387507387684%_))
                          _%v387501%_)
                     '#f)))
              (_%__kont392082392083%_
               (lambda (_%$%g387524387612%_ _%$%g387525387613%_)
                 (let ((_%$e387636%_
                        (gxc#guard-checks-predicate?
                         _%$%g387525387613%_
                         _%pred387500%_
                         _%v387501%_)))
                   (if _%$e387636%_
                       _%$e387636%_
                       (gxc#guard-checks-predicate?
                        _%$%g387524387612%_
                        _%pred387500%_
                        _%v387501%_)))))
              (_%__kont392084392085%_ (lambda () '#f)))
          (let ((_%__match392135392136%_
                 (lambda (_%$%e387526387561%_
                          _%$%hd387527387564%_
                          _%$%tl387528387566%_)
                   (if (let ()
                         (##fast-call gx#stx-eq? '%#if _%$%hd387527387564%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl387528387566%_))
                           (let ((_%$%e387529387569%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl387528387566%_))))
                             (let ((_%$%tl387531387574%_
                                    (##cdr _%$%e387529387569%_))
                                   (_%$%hd387530387572%_
                                    (##car _%$%e387529387569%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl387531387574%_))
                                   (let ((_%$%e387532387577%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl387531387574%_))))
                                     (let ((_%$%tl387534387582%_
                                            (##cdr _%$%e387532387577%_))
                                           (_%$%hd387533387580%_
                                            (##car _%$%e387532387577%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl387534387582%_))
                                           (let ((_%$%e387535387585%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl387534387582%_))))
                                             (let ((_%$%tl387537387590%_
                                                    (##cdr _%$%e387535387585%_))
                                                   (_%$%hd387536387588%_
                                                    (##car _%$%e387535387585%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd387536387588%_))
                                                   (let ((_%$%e387538387593%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%hd387536387588%_))))
                                                     (let ((_%$%tl387540387598%_
                                                            (##cdr _%$%e387538387593%_))
                                                           (_%$%hd387539387596%_
                                                            (##car _%$%e387538387593%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#identifier?
                                                              _%$%hd387539387596%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#stx-eq?
                          '%#quote
                          _%$%hd387539387596%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl387540387598%_))
                           (let ((_%$%e387541387601%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl387540387598%_))))
                             (let ((_%$%tl387543387606%_
                                    (##cdr _%$%e387541387601%_))
                                   (_%$%hd387542387604%_
                                    (##car _%$%e387541387601%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-datum?
                                      _%$%hd387542387604%_))
                                   (let ((_%$%e387544387609%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd387542387604%_))))
                                     (if (equal? _%$%e387544387609%_ '#f)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl387543387606%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl387537387590%_))
                                                 (_%__kont392082392083%_
                                                  _%$%hd387533387580%_
                                                  _%$%hd387530387572%_)
                                                 (_%__kont392084392085%_))
                                             (_%__kont392084392085%_))
                                         (_%__kont392084392085%_)))
                                   (_%__kont392084392085%_))))
                           (_%__kont392084392085%_))
                       (_%__kont392084392085%_))
                   (_%__kont392084392085%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont392084392085%_))))
                                           (_%__kont392084392085%_))))
                                   (_%__kont392084392085%_))))
                           (_%__kont392084392085%_))
                       (_%__kont392084392085%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx392078392079%_))
                (let ((_%$%e387509387644%_
                       (let () (##fast-call gx#stx-e _%__stx392078392079%_))))
                  (let ((_%$%tl387511387649%_ (##cdr _%$%e387509387644%_))
                        (_%$%hd387510387647%_ (##car _%$%e387509387644%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd387510387647%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd387510387647%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl387511387649%_))
                                (let ((_%$%e387512387652%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl387511387649%_))))
                                  (let ((_%$%tl387514387657%_
                                         (##cdr _%$%e387512387652%_))
                                        (_%$%hd387513387655%_
                                         (##car _%$%e387512387652%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd387513387655%_))
                                        (let ((_%$%e387515387660%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd387513387655%_))))
                                          (let ((_%$%tl387517387665%_
                                                 (##cdr _%$%e387515387660%_))
                                                (_%$%hd387516387663%_
                                                 (##car _%$%e387515387660%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd387516387663%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#ref
                                                       _%$%hd387516387663%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl387517387665%_))
                                                        (let ((_%$%e387518387668%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl387517387665%_))))
                  (let ((_%$%tl387520387673%_ (##cdr _%$%e387518387668%_))
                        (_%$%hd387519387671%_ (##car _%$%e387518387668%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl387520387673%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl387514387657%_))
                            (let ((_%$%e387521387676%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl387514387657%_))))
                              (let ((_%$%tl387523387681%_
                                     (##cdr _%$%e387521387676%_))
                                    (_%$%hd387522387679%_
                                     (##car _%$%e387521387676%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl387523387681%_))
                                    (_%__kont392080392081%_
                                     _%$%hd387522387679%_
                                     _%$%hd387519387671%_)
                                    (_%__kont392084392085%_))))
                            (_%__kont392084392085%_))
                        (_%__kont392084392085%_))))
                (_%__kont392084392085%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont392084392085%_))
                                                (_%__kont392084392085%_))))
                                        (_%__kont392084392085%_))))
                                (_%__kont392084392085%_))
                            (_%__match392135392136%_
                             _%$%e387509387644%_
                             _%$%hd387510387647%_
                             _%$%tl387511387649%_))
                        (_%__kont392084392085%_))))
                (_%__kont392084392085%_)))))))
  (define gxc#__transfer-proof-branch%
    (lambda (_%self386981%_ _%expr386982%_)
      (let ((_%self386991%_ _%self386981%_))
        (letrec* ((_%context387003%_
                   (##unchecked-structure-ref _%self386991%_ '2 '#f '#f))
                  (_%after387006%_
                   (let ((__tmp393843
                          (let* ((_%context387463%_ _%context387003%_)
                                 (_%facts387466%_
                                  (##unchecked-structure-ref
                                   _%self386991%_
                                   '1
                                   '#f
                                   '#f))
                                 (_%context387470%_ _%context387463%_))
                            (gxc#__before-opaque-operation
                             _%context387470%_
                             _%facts387466%_)))
                         (__tmp393842
                          (let ((__obj393706 _%context387003%_))
                            (if (##structure-direct-instance-of?
                                 __obj393706
                                 'gxc#::proof-context::t)
                                (##unchecked-structure-ref
                                 __obj393706
                                 '6
                                 '#f
                                 '#f)
                                (##fast-call
                                 unchecked-slot-ref
                                 __obj393706
                                 'effects))))
                         (__tmp393841
                          (lambda (_%$%g387476387478%_)
                            (let* ((_%stx387481%_ _%expr386982%_)
                                   (_%policy387484%_ _%$%g387476387478%_)
                                   (_%policy387491%_
                                    (let ((_%val387488%_ _%policy387484%_))
                                      (if (##structure-direct-instance-of?
                                           _%val387488%_
                                           'gxc#proof-effect::t)
                                          _%val387488%_
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (raise-contract-violation-error
                                               '"contract violation"
                                               'context:
                                               'gerbil/compiler/optimize-proof
                                               'contract:
                                               '(proof-effect? val)
                                               'value:
                                               _%val387488%_))
                                            '#!void)))))
                              (##fast-call
                               gxc#__apply-mentions-effect__%
                               '#f
                               _%policy387491%_
                               _%stx387481%_)))))
                     (##fast-call
                      gxc#invalidate-proof-facts
                      __tmp393843
                      __tmp393842
                      __tmp393841))))
          (let ((_%$e387460%_
                 (let* ((_%__stx392184392185%_ _%expr386982%_)
                        (_%$%g387009387083%_
                         (lambda ()
                           (let ()
                             (declare (not safe))
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%__stx392184392185%_)))))
                   (let ((_%__kont392186392187%_
                          (lambda (_%$%g387011387259%_
                                   _%$%g387012387260%_
                                   _%$%g387013387261%_
                                   _%$%g387014387262%_
                                   _%$%g387015387263%_)
                            (let ((_%$%op387312387314%_
                                   (let ()
                                     (##fast-call
                                      gxc#proof-operator
                                      _%$%g387012387260%_))))
                              (if _%$%op387312387314%_
                                  (let* ((_%op387316%_ _%$%op387312387314%_)
                                         (_%$%indexed387317387353%_
                                          (let* ((_%h387327%_
                                                  (##unchecked-structure-ref
                                                   (let ((__obj393707
                                                          _%context387003%_))
                                                     (if (##structure-direct-instance-of?
                                                          __obj393707
                                                          'gxc#::proof-context::t)
                                                         (##unchecked-structure-ref
                                                          __obj393707
                                                          '8
                                                          '#f
                                                          '#f)
                                                         (##fast-call
                                                          unchecked-slot-ref
                                                          __obj393707
                                                          'indexed)))
                                                   '1
                                                   '#f
                                                   '#f))
                                                 (_%key387330%_ _%op387316%_)
                                                 (_%key387351%_
                                                  (let ((_%owner387343%_
                                                         _%h387327%_)
                                                        (_%candidate387345%_
                                                         _%key387330%_))
                                                    _%candidate387345%_)))
                                            (##fast-call
                                             __hash-get
                                             _%h387327%_
                                             _%key387351%_))))
                                    (if _%$%indexed387317387353%_
                                        (let* ((_%indexed387356%_
                                                _%$%indexed387317387353%_)
                                               (_%$%_387358387360%_
                                                (##direct-structure-ref
                                                 _%indexed387356%_
                                                 '3
                                                 gxc#indexed-operation::t
                                                 '#f)))
                                          (if _%$%_387358387360%_
                                              (let* ((_%_387363%_
                                                      _%$%_387358387360%_)
                                                     (_%$%_387365387367%_
                                                      (eq? (let ()
                                                             (##fast-call
                                                              gxc#proof-operator
                                                              _%$%g387014387262%_))
                                                           (##direct-structure-ref
                                                            _%indexed387356%_
                                                            '1
                                                            gxc#indexed-operation::t
                                                            '#f))))
                                                (if _%$%_387365387367%_
                                                    (let* ((_%_387369%_
                                                            _%$%_387365387367%_)
                                                           (_%$%_387370387379%_
                                                            (##fx= (length (let ((__tmp393844
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                          (lambda (_%$%g387371387374%_
                                                   _%$%g387372387376%_)
                                            (cons _%$%g387371387374%_
                                                  _%$%g387372387376%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp393844
                                      '()
                                      _%$%g387011387259%_)))
                           '3)))
              (if _%$%_387370387379%_
                  (let* ((_%_387381%_ _%$%_387370387379%_)
                         (_%$%_387382387391%_
                          (##fx= (length (let ((__tmp393845
                                                (lambda (_%$%g387383387386%_
                                                         _%$%g387384387388%_)
                                                  (cons _%$%g387383387386%_
                                                        _%$%g387384387388%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp393845
                                            '()
                                            _%$%g387013387261%_)))
                                 '3)))
                    (if _%$%_387382387391%_
                        (let* ((_%_387393%_ _%$%_387382387391%_)
                               (_%$%v387394387403%_
                                (let ((__tmp393846
                                       (car (let ((__tmp393847
                                                   (lambda (_%$%g387395387398%_
                                                            _%$%g387396387400%_)
                                                     (cons _%$%g387395387398%_
                                                           _%$%g387396387400%_))))
                                              (##fast-call
                                               foldr__0
                                               __tmp393847
                                               '()
                                               _%$%g387011387259%_)))))
                                  (##fast-call
                                   gxc#proof-operand
                                   __tmp393846))))
                          (if _%$%v387394387403%_
                              (let* ((_%v387405%_ _%$%v387394387403%_)
                                     (_%$%_387406387415%_
                                      (eq? (let ((__tmp393848
                                                  (car (let ((__tmp393849
                                                              (lambda (_%$%g387407387410%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g387408387412%_)
                        (cons _%$%g387407387410%_ _%$%g387408387412%_))))
                 (##fast-call foldr__0 __tmp393849 '() _%$%g387013387261%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (##fast-call
                                              gxc#proof-operand
                                              __tmp393848))
                                           _%v387405%_)))
                                (if _%$%_387406387415%_
                                    (let* ((_%_387417%_ _%$%_387406387415%_)
                                           (_%$%_387418387420%_
                                            (gxc#guard-checks-predicate?
                                             _%$%g387015387263%_
                                             '##mutable?
                                             _%v387405%_)))
                                      (if _%$%_387418387420%_
                                          (let* ((_%_387422%_
                                                  _%$%_387418387420%_)
                                                 (_%family387425%_
                                                  (##direct-structure-ref
                                                   _%indexed387356%_
                                                   '2
                                                   gxc#indexed-operation::t
                                                   '#f))
                                                 (_%kind387441%_
                                                  (##unchecked-structure-ref
                                                   _%family387425%_
                                                   '2
                                                   '#f
                                                   '#f))
                                                 (_%pred387444%_
                                                  (##unchecked-structure-ref
                                                   _%family387425%_
                                                   '3
                                                   '#f
                                                   '#f))
                                                 (_%target387447%_
                                                  (let ()
                                                    (##fast-call
                                                     gxc#proof-alias
                                                     _%v387405%_
                                                     _%after387006%_)))
                                                 (_%fast-kind?387452%_
                                                  (let ((_%$e387449%_
                                                         (if _%pred387444%_
                                                             (gxc#guard-checks-predicate?
                                                              _%$%g387015387263%_
                                                              _%pred387444%_
                                                              _%v387405%_)
                                                             '#f)))
                                                    (if _%$e387449%_
                                                        _%$e387449%_
                                                        (eq? (##direct-structure-ref
                                                              (let ((__tmp393853
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (let ((__obj393708 _%context387003%_))
                               (if (##structure-direct-instance-of?
                                    __obj393708
                                    'gxc#::proof-context::t)
                                   (##unchecked-structure-ref
                                    __obj393708
                                    '4
                                    '#f
                                    '#f)
                                   (##fast-call
                                    unchecked-slot-ref
                                    __obj393708
                                    'rules))))
                            (__tmp393852
                             (##unchecked-structure-ref
                              _%self386991%_
                              '1
                              '#f
                              '#f))
                            (__tmp393850
                             (cons _%kind387441%_
                                   (cons (let ((__tmp393851
                                                (##unchecked-structure-ref
                                                 _%self386991%_
                                                 '1
                                                 '#f
                                                 '#f)))
                                           (##fast-call
                                            gxc#proof-alias
                                            _%v387405%_
                                            __tmp393851))
                                         '()))))
                        (##fast-call
                         gxc#inference-query__0
                         __tmp393853
                         __tmp393852
                         __tmp393850))
                      '1
                      gxc#inference-answer::t
                      '#f)
                     'proven))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%out387454%_
                                                  (let ((__tmp393854
                                                         (cons 'mutable
                                                               (cons _%target387447%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     gxc#observe
                                                     __tmp393854
                                                     _%expr386982%_
                                                     _%after387006%_))))
                                            (if _%fast-kind?387452%_
                                                (let ((__tmp393855
                                                       (cons _%kind387441%_
                                                             (cons _%target387447%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#observe
                                                   __tmp393855
                                                   _%expr386982%_
                                                   _%out387454%_))
                                                _%out387454%_))
                                          '#f))
                                    '#f))
                              '#f))
                        '#f))
                  '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f))
                                              '#f))
                                        '#f))
                                  '#f))))
                         (_%__kont392192392193%_ (lambda () '#f)))
                     (let ((_%__match392269392270%_
                            (lambda (_%$%e387016387095%_
                                     _%$%hd387017387098%_
                                     _%$%tl387018387100%_
                                     _%$%e387019387103%_
                                     _%$%hd387020387106%_
                                     _%$%tl387021387108%_
                                     _%$%e387022387111%_
                                     _%$%hd387023387114%_
                                     _%$%tl387024387116%_
                                     _%$%e387025387119%_
                                     _%$%hd387026387122%_
                                     _%$%tl387027387124%_
                                     _%$%e387028387127%_
                                     _%$%hd387029387130%_
                                     _%$%tl387030387132%_
                                     _%$%e387031387135%_
                                     _%$%hd387032387138%_
                                     _%$%tl387033387140%_
                                     _%$%e387034387143%_
                                     _%$%hd387035387146%_
                                     _%$%tl387036387148%_
                                     _%$%e387037387151%_
                                     _%$%hd387038387154%_
                                     _%$%tl387039387156%_
                                     _%$%e387040387159%_
                                     _%$%hd387041387162%_
                                     _%$%tl387042387164%_
                                     _%__splice392188392189%_
                                     _%$%target387043387167%_
                                     _%$%tl387045387169%_)
                              (letrec ((_%$%loop387046387172%_
                                        (lambda (_%$%hd387044387175%_
                                                 _%$%raw-arg387050387177%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd387044387175%_))
                                              (let ((_%$%e387047387179%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd387044387175%_))))
                                                (let ((_%$%lp-tl387049387184%_
                                                       (##cdr _%$%e387047387179%_))
                                                      (_%$%lp-hd387048387182%_
                                                       (##car _%$%e387047387179%_)))
                                                  (let ((__tmp393856
                                                         (cons _%$%lp-hd387048387182%_
                                                               _%$%raw-arg387050387177%_)))
                                                    (declare (not safe))
                                                    (_%$%loop387046387172%_
                                                     _%$%lp-tl387049387184%_
                                                     __tmp393856))))
                                              (let ((_%$%raw-arg387051387187%_
                                                     (reverse _%$%raw-arg387050387177%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl387030387132%_))
                                                    (let ((_%$%e387052387189%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl387030387132%_))))
                                                      (let ((_%$%tl387054387194%_
                                                             (##cdr _%$%e387052387189%_))
                                                            (_%$%hd387053387192%_
                                                             (##car _%$%e387052387189%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl387054387194%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl387024387116%_))
                        (let ((_%$%e387055387197%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl387024387116%_))))
                          (let ((_%$%tl387057387202%_
                                 (##cdr _%$%e387055387197%_))
                                (_%$%hd387056387200%_
                                 (##car _%$%e387055387197%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd387056387200%_))
                                (let ((_%$%e387058387205%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd387056387200%_))))
                                  (let ((_%$%tl387060387210%_
                                         (##cdr _%$%e387058387205%_))
                                        (_%$%hd387059387208%_
                                         (##car _%$%e387058387205%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd387059387208%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#call
                                               _%$%hd387059387208%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl387060387210%_))
                                                (let ((_%$%e387061387213%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl387060387210%_))))
                                                  (let ((_%$%tl387063387218%_
                                                         (##cdr _%$%e387061387213%_))
                                                        (_%$%hd387062387216%_
                                                         (##car _%$%e387061387213%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd387062387216%_))
                                                        (let ((_%$%e387064387221%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd387062387216%_))))
                  (let ((_%$%tl387066387226%_ (##cdr _%$%e387064387221%_))
                        (_%$%hd387065387224%_ (##car _%$%e387064387221%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd387065387224%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#ref
                               _%$%hd387065387224%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl387066387226%_))
                                (let ((_%$%e387067387229%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl387066387226%_))))
                                  (let ((_%$%tl387069387234%_
                                         (##cdr _%$%e387067387229%_))
                                        (_%$%hd387068387232%_
                                         (##car _%$%e387067387229%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl387069387234%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair/null?
                                               _%$%tl387063387218%_))
                                            (let ((_%__splice392190392191%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-split-splice->vector
                                                      _%$%tl387063387218%_
                                                      '0))))
                                              (let ((_%$%tl387072387239%_
                                                     (##vector-ref
                                                      _%__splice392190392191%_
                                                      '1))
                                                    (_%$%target387070387237%_
                                                     (##vector-ref
                                                      _%__splice392190392191%_
                                                      '0)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl387072387239%_))
                                                    (letrec ((_%$%loop387073387242%_
                                                              (lambda (_%$%hd387071387245%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%arg387077387247%_)
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd387071387245%_))
                            (let ((_%$%e387074387249%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd387071387245%_))))
                              (let ((_%$%lp-tl387076387254%_
                                     (##cdr _%$%e387074387249%_))
                                    (_%$%lp-hd387075387252%_
                                     (##car _%$%e387074387249%_)))
                                (let ((__tmp393857
                                       (cons _%$%lp-hd387075387252%_
                                             _%$%arg387077387247%_)))
                                  (declare (not safe))
                                  (_%$%loop387073387242%_
                                   _%$%lp-tl387076387254%_
                                   __tmp393857))))
                            (let ((_%$%arg387078387257%_
                                   (reverse _%$%arg387077387247%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl387057387202%_))
                                  (_%__kont392186392187%_
                                   _%$%arg387078387257%_
                                   _%$%hd387068387232%_
                                   _%$%raw-arg387051387187%_
                                   _%$%hd387041387162%_
                                   _%$%hd387020387106%_)
                                  (_%__kont392192392193%_)))))))
              (let ()
                (declare (not safe))
                (_%$%loop387073387242%_ _%$%target387070387237%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont392192392193%_))))
                                            (_%__kont392192392193%_))
                                        (_%__kont392192392193%_))))
                                (_%__kont392192392193%_))
                            (_%__kont392192392193%_))
                        (_%__kont392192392193%_))))
                (_%__kont392192392193%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont392192392193%_))
                                            (_%__kont392192392193%_))
                                        (_%__kont392192392193%_))))
                                (_%__kont392192392193%_))))
                        (_%__kont392192392193%_))
                    (_%__kont392192392193%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont392192392193%_)))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop387046387172%_
                                   _%$%target387043387167%_
                                   '()))))))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx392184392185%_))
                           (let ((_%$%e387016387095%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx392184392185%_))))
                             (let ((_%$%tl387018387100%_
                                    (##cdr _%$%e387016387095%_))
                                   (_%$%hd387017387098%_
                                    (##car _%$%e387016387095%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl387018387100%_))
                                   (let ((_%$%e387019387103%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl387018387100%_))))
                                     (let ((_%$%tl387021387108%_
                                            (##cdr _%$%e387019387103%_))
                                           (_%$%hd387020387106%_
                                            (##car _%$%e387019387103%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl387021387108%_))
                                           (let ((_%$%e387022387111%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl387021387108%_))))
                                             (let ((_%$%tl387024387116%_
                                                    (##cdr _%$%e387022387111%_))
                                                   (_%$%hd387023387114%_
                                                    (##car _%$%e387022387111%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd387023387114%_))
                                                   (let ((_%$%e387025387119%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%hd387023387114%_))))
                                                     (let ((_%$%tl387027387124%_
                                                            (##cdr _%$%e387025387119%_))
                                                           (_%$%hd387026387122%_
                                                            (##car _%$%e387025387119%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#identifier?
                                                              _%$%hd387026387122%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#stx-eq?
                          '%#begin
                          _%$%hd387026387122%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl387027387124%_))
                           (let ((_%$%e387028387127%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl387027387124%_))))
                             (let ((_%$%tl387030387132%_
                                    (##cdr _%$%e387028387127%_))
                                   (_%$%hd387029387130%_
                                    (##car _%$%e387028387127%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd387029387130%_))
                                   (let ((_%$%e387031387135%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd387029387130%_))))
                                     (let ((_%$%tl387033387140%_
                                            (##cdr _%$%e387031387135%_))
                                           (_%$%hd387032387138%_
                                            (##car _%$%e387031387135%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd387032387138%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#call
                                                  _%$%hd387032387138%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl387033387140%_))
                                                   (let ((_%$%e387034387143%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl387033387140%_))))
                                                     (let ((_%$%tl387036387148%_
                                                            (##cdr _%$%e387034387143%_))
                                                           (_%$%hd387035387146%_
                                                            (##car _%$%e387034387143%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd387035387146%_))
                                                           (let ((_%$%e387037387151%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd387035387146%_))))
                     (let ((_%$%tl387039387156%_ (##cdr _%$%e387037387151%_))
                           (_%$%hd387038387154%_ (##car _%$%e387037387151%_)))
                       (if (let ()
                             (##fast-call gx#identifier? _%$%hd387038387154%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-eq?
                                  '%#ref
                                  _%$%hd387038387154%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl387039387156%_))
                                   (let ((_%$%e387040387159%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl387039387156%_))))
                                     (let ((_%$%tl387042387164%_
                                            (##cdr _%$%e387040387159%_))
                                           (_%$%hd387041387162%_
                                            (##car _%$%e387040387159%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl387042387164%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair/null?
                                                  _%$%tl387036387148%_))
                                               (let ((_%__splice392188392189%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#syntax-split-splice->vector
                                                         _%$%tl387036387148%_
                                                         '0))))
                                                 (let ((_%$%tl387045387169%_
                                                        (##vector-ref
                                                         _%__splice392188392189%_
                                                         '1))
                                                       (_%$%target387043387167%_
                                                        (##vector-ref
                                                         _%__splice392188392189%_
                                                         '0)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl387045387169%_))
                                                       (_%__match392269392270%_
                                                        _%$%e387016387095%_
                                                        _%$%hd387017387098%_
                                                        _%$%tl387018387100%_
                                                        _%$%e387019387103%_
                                                        _%$%hd387020387106%_
                                                        _%$%tl387021387108%_
                                                        _%$%e387022387111%_
                                                        _%$%hd387023387114%_
                                                        _%$%tl387024387116%_
                                                        _%$%e387025387119%_
                                                        _%$%hd387026387122%_
                                                        _%$%tl387027387124%_
                                                        _%$%e387028387127%_
                                                        _%$%hd387029387130%_
                                                        _%$%tl387030387132%_
                                                        _%$%e387031387135%_
                                                        _%$%hd387032387138%_
                                                        _%$%tl387033387140%_
                                                        _%$%e387034387143%_
                                                        _%$%hd387035387146%_
                                                        _%$%tl387036387148%_
                                                        _%$%e387037387151%_
                                                        _%$%hd387038387154%_
                                                        _%$%tl387039387156%_
                                                        _%$%e387040387159%_
                                                        _%$%hd387041387162%_
                                                        _%$%tl387042387164%_
                                                        _%__splice392188392189%_
                                                        _%$%target387043387167%_
                                                        _%$%tl387045387169%_)
                                                       (_%__kont392192392193%_))))
                                               (_%__kont392192392193%_))
                                           (_%__kont392192392193%_))))
                                   (_%__kont392192392193%_))
                               (_%__kont392192392193%_))
                           (_%__kont392192392193%_))))
                   (_%__kont392192392193%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont392192392193%_))
                                               (_%__kont392192392193%_))
                                           (_%__kont392192392193%_))))
                                   (_%__kont392192392193%_))))
                           (_%__kont392192392193%_))
                       (_%__kont392192392193%_))
                   (_%__kont392192392193%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont392192392193%_))))
                                           (_%__kont392192392193%_))))
                                   (_%__kont392192392193%_))))
                           (_%__kont392192392193%_)))))))
            (if _%$e387460%_ _%$e387460%_ _%after387006%_))))))
  (define gxc#transfer-proof-branch%
    (lambda (_%self386959%_ _%expr386960%_)
      (let ((_%self386969%_ _%self386959%_))
        (gxc#__transfer-proof-branch% _%self386969%_ _%expr386960%_))))
  (define gxc#__transfer-proof-let%
    (lambda (_%self386665%_ _%expr386666%_)
      (let* ((_%self386675%_ _%self386665%_)
             (_%__stx392272392273%_ _%expr386666%_)
             (_%$%g386689386729%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx392272392273%_)))))
        (let ((_%__kont392274392275%_
               (lambda (_%$%g386691386924%_)
                 (let* ((_%expr386937%_ _%$%g386691386924%_)
                        (_%facts386940%_
                         (##unchecked-structure-ref _%self386675%_ '1 '#f '#f))
                        (_%context386943%_
                         (##unchecked-structure-ref _%self386675%_ '2 '#f '#f))
                        (_%context386947%_ _%context386943%_))
                   (gxc#__transfer-proofs
                    _%expr386937%_
                    _%facts386940%_
                    _%context386947%_))))
              (_%__kont392276392277%_
               (lambda (_%$%g386701386797%_
                        _%$%g386702386798%_
                        _%$%g386703386799%_)
                 (let ((_%$%out386823386844%_
                        (let* ((_%expr386825%_ _%$%g386702386798%_)
                               (_%facts386828%_
                                (##unchecked-structure-ref
                                 _%self386675%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context386831%_
                                (##unchecked-structure-ref
                                 _%self386675%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context386835%_ _%context386831%_))
                          (gxc#__transfer-proofs
                           _%expr386825%_
                           _%facts386828%_
                           _%context386835%_))))
                   (if _%$%out386823386844%_
                       (let* ((_%out386846%_ _%$%out386823386844%_)
                              (_%source386848%_
                               (if (let ()
                                     (##fast-call
                                      gxc#mutable-binding?
                                      _%$%g386703386799%_))
                                   '#f
                                   (let ()
                                     (##fast-call
                                      gxc#proof-result-reference
                                      _%$%g386702386798%_)))))
                         (if _%source386848%_
                             (let* ((_%alias386850%_
                                     (##structure
                                      gxc#inference-proof::t
                                      (cons 'alias
                                            (cons (let ()
                                                    (##fast-call
                                                     gxc#identifier-symbol
                                                     _%$%g386703386799%_))
                                                  (cons (let ()
                                                          (##fast-call
                                                           gxc#proof-alias
                                                           _%source386848%_
                                                           _%out386846%_))
                                                        '())))
                                      _%expr386666%_
                                      '()))
                                    (_%result386874%_
                                     (let* ((_%expr386856%_
                                             _%$%g386701386797%_)
                                            (_%facts386859%_
                                             (cons _%alias386850%_
                                                   _%out386846%_))
                                            (_%context386862%_
                                             (##unchecked-structure-ref
                                              _%self386675%_
                                              '2
                                              '#f
                                              '#f))
                                            (_%context386866%_
                                             _%context386862%_))
                                       (gxc#__transfer-proofs
                                        _%expr386856%_
                                        _%facts386859%_
                                        _%context386866%_))))
                               (if _%result386874%_
                                   (remq _%alias386850%_ _%result386874%_)
                                   '#f))
                             (let* ((_%expr386877%_ _%$%g386701386797%_)
                                    (_%facts386880%_ _%out386846%_)
                                    (_%context386883%_
                                     (##unchecked-structure-ref
                                      _%self386675%_
                                      '2
                                      '#f
                                      '#f))
                                    (_%context386887%_ _%context386883%_))
                               (gxc#__transfer-proofs
                                _%expr386877%_
                                _%facts386880%_
                                _%context386887%_))))
                       '#f))))
              (_%__kont392278392279%_ (lambda () '#!void)))
          (let* ((_%__match392351392352%_
                  (lambda (_%$%e386704386741%_
                           _%$%hd386705386744%_
                           _%$%tl386706386746%_
                           _%$%e386707386749%_
                           _%$%hd386708386752%_
                           _%$%tl386709386754%_
                           _%$%e386710386757%_
                           _%$%hd386711386760%_
                           _%$%tl386712386762%_
                           _%$%e386713386765%_
                           _%$%hd386714386768%_
                           _%$%tl386715386770%_
                           _%$%e386716386773%_
                           _%$%hd386717386776%_
                           _%$%tl386718386778%_
                           _%$%e386719386781%_
                           _%$%hd386720386784%_
                           _%$%tl386721386786%_
                           _%$%e386722386789%_
                           _%$%hd386723386792%_
                           _%$%tl386724386794%_)
                    (let ((_%$%g386701386797%_ _%$%hd386723386792%_)
                          (_%$%g386702386798%_ _%$%hd386720386784%_)
                          (_%$%g386703386799%_ _%$%hd386717386776%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g386703386799%_))
                          (_%__kont392276392277%_
                           _%$%g386701386797%_
                           _%$%g386702386798%_
                           _%$%g386703386799%_)
                          (_%__kont392278392279%_)))))
                 (_%__match392313392314%_
                  (lambda (_%$%e386704386741%_
                           _%$%hd386705386744%_
                           _%$%tl386706386746%_
                           _%$%e386707386749%_
                           _%$%hd386708386752%_
                           _%$%tl386709386754%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd386708386752%_))
                        (let ((_%$%e386710386757%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd386708386752%_))))
                          (let ((_%$%tl386712386762%_
                                 (##cdr _%$%e386710386757%_))
                                (_%$%hd386711386760%_
                                 (##car _%$%e386710386757%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd386711386760%_))
                                (let ((_%$%e386713386765%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd386711386760%_))))
                                  (let ((_%$%tl386715386770%_
                                         (##cdr _%$%e386713386765%_))
                                        (_%$%hd386714386768%_
                                         (##car _%$%e386713386765%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd386714386768%_))
                                        (let ((_%$%e386716386773%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd386714386768%_))))
                                          (let ((_%$%tl386718386778%_
                                                 (##cdr _%$%e386716386773%_))
                                                (_%$%hd386717386776%_
                                                 (##car _%$%e386716386773%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl386718386778%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl386715386770%_))
                                                    (let ((_%$%e386719386781%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl386715386770%_))))
                                                      (let ((_%$%tl386721386786%_
                                                             (##cdr _%$%e386719386781%_))
                                                            (_%$%hd386720386784%_
                                                             (##car _%$%e386719386781%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl386721386786%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl386712386762%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl386709386754%_))
                            (let ((_%$%e386722386789%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl386709386754%_))))
                              (let ((_%$%tl386724386794%_
                                     (##cdr _%$%e386722386789%_))
                                    (_%$%hd386723386792%_
                                     (##car _%$%e386722386789%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl386724386794%_))
                                    (_%__match392351392352%_
                                     _%$%e386704386741%_
                                     _%$%hd386705386744%_
                                     _%$%tl386706386746%_
                                     _%$%e386707386749%_
                                     _%$%hd386708386752%_
                                     _%$%tl386709386754%_
                                     _%$%e386710386757%_
                                     _%$%hd386711386760%_
                                     _%$%tl386712386762%_
                                     _%$%e386713386765%_
                                     _%$%hd386714386768%_
                                     _%$%tl386715386770%_
                                     _%$%e386716386773%_
                                     _%$%hd386717386776%_
                                     _%$%tl386718386778%_
                                     _%$%e386719386781%_
                                     _%$%hd386720386784%_
                                     _%$%tl386721386786%_
                                     _%$%e386722386789%_
                                     _%$%hd386723386792%_
                                     _%$%tl386724386794%_)
                                    (_%__kont392278392279%_))))
                            (_%__kont392278392279%_))
                        (_%__kont392278392279%_))
                    (_%__kont392278392279%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont392278392279%_))
                                                (_%__kont392278392279%_))))
                                        (_%__kont392278392279%_))))
                                (_%__kont392278392279%_))))
                        (_%__kont392278392279%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx392272392273%_))
                (let ((_%$%e386692386900%_
                       (let () (##fast-call gx#stx-e _%__stx392272392273%_))))
                  (let ((_%$%tl386694386905%_ (##cdr _%$%e386692386900%_))
                        (_%$%hd386693386903%_ (##car _%$%e386692386900%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl386694386905%_))
                        (let ((_%$%e386695386908%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl386694386905%_))))
                          (let ((_%$%tl386697386913%_
                                 (##cdr _%$%e386695386908%_))
                                (_%$%hd386696386911%_
                                 (##car _%$%e386695386908%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%hd386696386911%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl386697386913%_))
                                    (let ((_%$%e386698386916%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl386697386913%_))))
                                      (let ((_%$%tl386700386921%_
                                             (##cdr _%$%e386698386916%_))
                                            (_%$%hd386699386919%_
                                             (##car _%$%e386698386916%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl386700386921%_))
                                            (_%__kont392274392275%_
                                             _%$%hd386699386919%_)
                                            (_%__kont392278392279%_))))
                                    (_%__kont392278392279%_))
                                (_%__match392313392314%_
                                 _%$%e386692386900%_
                                 _%$%hd386693386903%_
                                 _%$%tl386694386905%_
                                 _%$%e386695386908%_
                                 _%$%hd386696386911%_
                                 _%$%tl386697386913%_))))
                        (_%__kont392278392279%_))))
                (_%__kont392278392279%_)))))))
  (define gxc#transfer-proof-let%
    (lambda (_%self386643%_ _%expr386644%_)
      (let ((_%self386653%_ _%self386643%_))
        (gxc#__transfer-proof-let% _%self386653%_ _%expr386644%_))))
  (define gxc#__transfer-component-write
    (lambda (_%self386396%_
             _%expr386397%_
             _%body386398%_
             _%receiver386399%_
             _%meta386400%_)
      (let* ((_%self386409%_ _%self386396%_)
             (_%out386440%_
              (let* ((_%expr386421%_ _%body386398%_)
                     (_%facts386424%_
                      (##unchecked-structure-ref _%self386409%_ '1 '#f '#f))
                     (_%context386427%_
                      (##unchecked-structure-ref _%self386409%_ '2 '#f '#f))
                     (_%context386431%_ _%context386427%_))
                (gxc#__transfer-proofs
                 _%expr386421%_
                 _%facts386424%_
                 _%context386431%_))))
        (if _%out386440%_
            (let ((_%$e386640%_
                   (let* ((_%$%g386442386473%_
                           (lambda (_%$%g386443386470%_)
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g386443386470%_))))
                          (_%$%g386441386637%_
                           (lambda (_%$%g386443386476%_)
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%g386443386476%_))
                                 (let ((_%$%e386445386478%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g386443386476%_))))
                                   (let ((_%$%hd386446386481%_
                                          (##car _%$%e386445386478%_))
                                         (_%$%tl386447386483%_
                                          (##cdr _%$%e386445386478%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl386447386483%_))
                                         (let ((_%$%e386448386486%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl386447386483%_))))
                                           (let ((_%$%hd386449386489%_
                                                  (##car _%$%e386448386486%_))
                                                 (_%$%tl386450386491%_
                                                  (##cdr _%$%e386448386486%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd386449386489%_))
                                                 (let ((_g393858_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice
                                                           _%$%hd386449386489%_
                                                           '0))))
                                                   (begin
                                                     #!void
                                                     (let ((_%$%target386451386494%_
                                                            (##values-ref
                                                             _g393858_
                                                             0))
                                                           (_%$%tl386453386496%_
                                                            (##values-ref
                                                             _g393858_
                                                             1)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl386453386496%_))
                                                           (letrec ((_%$%loop386454386499%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda (_%$%hd386452386502%_
                                      _%$%arg386458386504%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd386452386502%_))
                                   (let ((_%$%e386455386506%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd386452386502%_))))
                                     (let ((_%$%lp-hd386456386509%_
                                            (##car _%$%e386455386506%_))
                                           (_%$%lp-tl386457386511%_
                                            (##cdr _%$%e386455386506%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%lp-hd386456386509%_))
                                           (let ((_%$%e386460386514%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%lp-hd386456386509%_))))
                                             (let ((_%$%hd386461386517%_
                                                    (##car _%$%e386460386514%_))
                                                   (_%$%tl386462386519%_
                                                    (##cdr _%$%e386460386514%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl386462386519%_))
                                                   (let ((_%$%e386463386522%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl386462386519%_))))
                                                     (let ((_%$%hd386464386525%_
                                                            (##car _%$%e386463386522%_))
                                                           (_%$%tl386465386527%_
                                                            (##cdr _%$%e386463386522%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl386465386527%_))
                                                           (let ((__tmp393859
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd386464386525%_ _%$%arg386458386504%_)))
                     (declare (not safe))
                     (_%$%loop386454386499%_
                      _%$%lp-tl386457386511%_
                      __tmp393859))
                   (let ()
                     (declare (not safe))
                     (_%$%g386442386473%_ _%$%g386443386476%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g386442386473%_
                                                      _%$%g386443386476%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g386442386473%_
                                              _%$%g386443386476%_)))))
                                   (let ((_%$%arg386459386530%_
                                          (reverse _%$%arg386458386504%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl386450386491%_))
                                         (let ((_%$%e386466386532%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl386450386491%_))))
                                           (let ((_%$%hd386467386535%_
                                                  (##car _%$%e386466386532%_))
                                                 (_%$%tl386468386537%_
                                                  (##cdr _%$%e386466386532%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl386468386537%_))
                                                 (let* ((_%args386565%_
                                                         (let ((__tmp393860
                                                                (lambda (_%$%g386557386560%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g386558386562%_)
                          (cons _%$%g386557386560%_ _%$%g386558386562%_))))
                   (##fast-call
                    foldr__0
                    __tmp393860
                    '()
                    _%$%arg386459386530%_)))
                (_%target386567%_ (list-ref _%args386565%_ _%receiver386399%_))
                (_%$%name386569386571%_
                 (let ()
                   (##fast-call gxc#proof-result-reference _%target386567%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if _%$%name386569386571%_
                                                       (let* ((_%name386573%_
                                                               _%$%name386569386571%_)
                                                              (_%$%before386574386610%_
                                                               (let ((__obj393709
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (let* ((_%self386596%_
                                      (let* ((_%self386576%_
                                              (##unchecked-structure-ref
                                               _%self386409%_
                                               '2
                                               '#f
                                               '#f))
                                             (_%facts386579%_
                                              (##unchecked-structure-ref
                                               _%self386409%_
                                               '1
                                               '#f
                                               '#f))
                                             (_%self386583%_ _%self386576%_))
                                        (gxc#__with-proof-facts
                                         _%self386583%_
                                         _%facts386579%_)))
                                     (_%operands386599%_ _%args386565%_)
                                     (_%self386603%_ _%self386596%_))
                                (gxc#__proof-operand-context
                                 _%self386603%_
                                 _%operands386599%_))))
                         (if (##structure-direct-instance-of?
                              __obj393709
                              'gxc#::proof-context::t)
                             (##unchecked-structure-ref __obj393709 '1 '#f '#f)
                             (##fast-call
                              unchecked-slot-ref
                              __obj393709
                              'facts)))))
                 (if _%$%before386574386610%_
                     (let* ((_%before386613%_ _%$%before386574386610%_)
                            (_%$%actual386615386617%_
                             (gxc#path-operand-type
                              (##unchecked-structure-ref
                               _%self386409%_
                               '2
                               '#f
                               '#f)
                              _%target386567%_
                              _%before386613%_)))
                       (if _%$%actual386615386617%_
                           (let* ((_%actual386619%_ _%$%actual386615386617%_)
                                  (_%$%_386620386622%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-type?
                                      _%actual386619%_))))
                             (if _%$%_386620386622%_
                                 (let* ((_%_386624%_ _%$%_386620386622%_)
                                        (_%$%type386625386627%_
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-admit-type
                                            _%expr386397%_
                                            _%meta386400%_))))
                                   (if _%$%type386625386627%_
                                       (let* ((_%type386629%_
                                               _%$%type386625386627%_)
                                              (_%$%_386630386632%_
                                               (let ()
                                                 (##fast-call
                                                  gxc#!invariant-argument=?
                                                  _%actual386619%_
                                                  _%type386629%_))))
                                         (if _%$%_386630386632%_
                                             (let* ((_%_386634%_
                                                     _%$%_386630386632%_)
                                                    (__tmp393861
                                                     (cons 'product-shape
                                                           (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gxc#proof-alias
                            _%name386573%_
                            _%before386613%_))
                         (cons _%type386629%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (##fast-call
                                                gxc#observe
                                                __tmp393861
                                                _%expr386397%_
                                                _%out386440%_))
                                             '#f))
                                       '#f))
                                 '#f))
                           '#f))
                     '#f))
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g386442386473%_
                                                    _%$%g386443386476%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g386442386473%_
                                            _%$%g386443386476%_))))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop386454386499%_ _%$%target386451386494%_ '())))
                   (let ()
                     (declare (not safe))
                     (_%$%g386442386473%_ _%$%g386443386476%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g386442386473%_
                                                    _%$%g386443386476%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g386442386473%_
                                            _%$%g386443386476%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g386442386473%_
                                    _%$%g386443386476%_))))))
                     (declare (not safe))
                     (_%$%g386441386637%_ _%body386398%_))))
              (if _%$e386640%_ _%$e386640%_ _%out386440%_))
            '#f))))
  (define gxc#transfer-component-write
    (lambda (_%self386371%_
             _%expr386372%_
             _%body386373%_
             _%receiver386374%_
             _%meta386375%_)
      (let ((_%self386384%_ _%self386371%_))
        (gxc#__transfer-component-write
         _%self386384%_
         _%expr386372%_
         _%body386373%_
         _%receiver386374%_
         _%meta386375%_))))
  (define gxc#__transfer-proof-annotation%
    (lambda (_%self385912%_ _%expr385913%_)
      (let* ((_%self385922%_ _%self385912%_)
             (_%__stx392354392355%_ _%expr385913%_)
             (_%$%g385938386016%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx392354392355%_)))))
        (let ((_%__kont392356392357%_ (lambda () '#f))
              (_%__kont392358392359%_
               (lambda ()
                 (##unchecked-structure-ref _%self385922%_ '1 '#f '#f)))
              (_%__kont392360392361%_
               (lambda (_%$%g385967386232%_
                        _%$%g385968386233%_
                        _%$%g385969386234%_)
                 (let* ((_%self386255%_ _%self385922%_)
                        (_%expr386258%_ _%expr385913%_)
                        (_%body386261%_ _%$%g385967386232%_)
                        (_%receiver386264%_
                         (let () (##fast-call gx#stx-e _%$%g385969386234%_)))
                        (_%meta386267%_
                         (let () (##fast-call gx#stx-e _%$%g385968386233%_)))
                        (_%self386271%_ _%self386255%_))
                   (gxc#__transfer-component-write
                    _%self386271%_
                    _%expr386258%_
                    _%body386261%_
                    _%receiver386264%_
                    _%meta386267%_))))
              (_%__kont392362392363%_
               (lambda (_%$%g385988386121%_)
                 (let ((_%$%out386135386156%_
                        (let* ((_%expr386137%_ _%$%g385988386121%_)
                               (_%facts386140%_
                                (##unchecked-structure-ref
                                 _%self385922%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context386143%_
                                (##unchecked-structure-ref
                                 _%self385922%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context386147%_ _%context386143%_))
                          (gxc#__transfer-proofs
                           _%expr386137%_
                           _%facts386140%_
                           _%context386147%_))))
                   (if _%$%out386135386156%_
                       (let* ((_%out386158%_ _%$%out386135386156%_)
                              (_%$e386176%_
                               (let ((_%$%name386159386161%_
                                      (let ()
                                        (##fast-call
                                         gxc#proof-result-reference
                                         _%$%g385988386121%_))))
                                 (if _%$%name386159386161%_
                                     (let* ((_%name386163%_
                                             _%$%name386159386161%_)
                                            (_%$%type386164386166%_
                                             (gxc#apply-result-ascription__%
                                              '#f
                                              (##unchecked-structure-ref
                                               _%self385922%_
                                               '2
                                               '#f
                                               '#f)
                                              _%$%g385988386121%_)))
                                       (if _%$%type386164386166%_
                                           (let* ((_%type386168%_
                                                   _%$%type386164386166%_)
                                                  (_%$%_386169386171%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#structural-type?
                                                      _%type386168%_))))
                                             (if _%$%_386169386171%_
                                                 (let* ((_%_386173%_
                                                         _%$%_386169386171%_)
                                                        (__tmp393862
                                                         (cons 'product-shape
                                                               (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (##fast-call
                                gxc#proof-alias
                                _%name386163%_
                                _%out386158%_))
                             (cons _%type386168%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#observe
                                                    __tmp393862
                                                    _%expr385913%_
                                                    _%out386158%_))
                                                 '#f))
                                           '#f))
                                     '#f))))
                         (if _%$e386176%_ _%$e386176%_ _%out386158%_))
                       '#f))))
              (_%__kont392364392365%_
               (lambda (_%$%g386001386045%_ _%$%g386002386046%_)
                 (let ((_%out386080%_
                        (let* ((_%expr386061%_ _%$%g386001386045%_)
                               (_%facts386064%_
                                (##unchecked-structure-ref
                                 _%self385922%_
                                 '1
                                 '#f
                                 '#f))
                               (_%context386067%_
                                (##unchecked-structure-ref
                                 _%self385922%_
                                 '2
                                 '#f
                                 '#f))
                               (_%context386071%_ _%context386067%_))
                          (gxc#__transfer-proofs
                           _%expr386061%_
                           _%facts386064%_
                           _%context386071%_))))
                   (if _%out386080%_
                       (let ((__tmp393864
                              (let ((__tmp393865
                                     (##unchecked-structure-ref
                                      _%self385922%_
                                      '2
                                      '#f
                                      '#f)))
                                (##fast-call
                                 unchecked-slot-ref
                                 __tmp393865
                                 'effects)))
                             (__tmp393863
                              (lambda (_%p386082%_)
                                (memq (##direct-structure-ref
                                       _%p386082%_
                                       '1
                                       gxc#proof-effect::t
                                       '#f)
                                      (let ()
                                        (##fast-call
                                         gxc#annotation-effects
                                         _%$%g386002386046%_))))))
                         (##fast-call
                          gxc#invalidate-proof-facts
                          _%out386080%_
                          __tmp393864
                          __tmp393863))
                       '#f)))))
          (let* ((_%__match392527392528%_
                  (lambda (_%$%e386003386021%_
                           _%$%hd386004386024%_
                           _%$%tl386005386026%_
                           _%$%e386006386029%_
                           _%$%hd386007386032%_
                           _%$%tl386008386034%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl386008386034%_))
                        (let ((_%$%e386009386037%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl386008386034%_))))
                          (let ((_%$%tl386011386042%_
                                 (##cdr _%$%e386009386037%_))
                                (_%$%hd386010386040%_
                                 (##car _%$%e386009386037%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl386011386042%_))
                                (_%__kont392364392365%_
                                 _%$%hd386010386040%_
                                 _%$%hd386007386032%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g385938386016%_)))))
                        (let () (declare (not safe)) (_%$%g385938386016%_)))))
                 (_%__match392503392504%_
                  (lambda (_%$%e385989386089%_
                           _%$%hd385990386092%_
                           _%$%tl385991386094%_
                           _%$%e385992386097%_
                           _%$%hd385993386100%_
                           _%$%tl385994386102%_
                           _%$%e385995386105%_
                           _%$%hd385996386108%_
                           _%$%tl385997386110%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@structural-check
                           _%$%hd385996386108%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl385997386110%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl385994386102%_))
                                (let ((_%$%e385998386113%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl385994386102%_))))
                                  (let ((_%$%tl386000386118%_
                                         (##cdr _%$%e385998386113%_))
                                        (_%$%hd385999386116%_
                                         (##car _%$%e385998386113%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl386000386118%_))
                                        (_%__kont392362392363%_
                                         _%$%hd385999386116%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g385938386016%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g385938386016%_)))
                            (_%__match392527392528%_
                             _%$%e385989386089%_
                             _%$%hd385990386092%_
                             _%$%tl385991386094%_
                             _%$%e385992386097%_
                             _%$%hd385993386100%_
                             _%$%tl385994386102%_))
                        (_%__match392527392528%_
                         _%$%e385989386089%_
                         _%$%hd385990386092%_
                         _%$%tl385991386094%_
                         _%$%e385992386097%_
                         _%$%hd385993386100%_
                         _%$%tl385994386102%_))))
                 (_%__match392459392460%_
                  (lambda (_%$%e385970386184%_
                           _%$%hd385971386187%_
                           _%$%tl385972386189%_
                           _%$%e385973386192%_
                           _%$%hd385974386195%_
                           _%$%tl385975386197%_
                           _%$%e385976386200%_
                           _%$%hd385977386203%_
                           _%$%tl385978386205%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@component-write
                           _%$%hd385977386203%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl385978386205%_))
                            (let ((_%$%e385979386208%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl385978386205%_))))
                              (let ((_%$%tl385981386213%_
                                     (##cdr _%$%e385979386208%_))
                                    (_%$%hd385980386211%_
                                     (##car _%$%e385979386208%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl385981386213%_))
                                    (let ((_%$%e385982386216%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl385981386213%_))))
                                      (let ((_%$%tl385984386221%_
                                             (##cdr _%$%e385982386216%_))
                                            (_%$%hd385983386219%_
                                             (##car _%$%e385982386216%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl385984386221%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl385975386197%_))
                                                (let ((_%$%e385985386224%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl385975386197%_))))
                                                  (let ((_%$%tl385987386229%_
                                                         (##cdr _%$%e385985386224%_))
                                                        (_%$%hd385986386227%_
                                                         (##car _%$%e385985386224%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl385987386229%_))
                                                        (_%__kont392360392361%_
                                                         _%$%hd385986386227%_
                                                         _%$%hd385983386219%_
                                                         _%$%hd385980386211%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g385938386016%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g385938386016%_)))
                                            (_%__match392527392528%_
                                             _%$%e385970386184%_
                                             _%$%hd385971386187%_
                                             _%$%tl385972386189%_
                                             _%$%e385973386192%_
                                             _%$%hd385974386195%_
                                             _%$%tl385975386197%_))))
                                    (_%__match392527392528%_
                                     _%$%e385970386184%_
                                     _%$%hd385971386187%_
                                     _%$%tl385972386189%_
                                     _%$%e385973386192%_
                                     _%$%hd385974386195%_
                                     _%$%tl385975386197%_))))
                            (_%__match392527392528%_
                             _%$%e385970386184%_
                             _%$%hd385971386187%_
                             _%$%tl385972386189%_
                             _%$%e385973386192%_
                             _%$%hd385974386195%_
                             _%$%tl385975386197%_))
                        (_%__match392503392504%_
                         _%$%e385970386184%_
                         _%$%hd385971386187%_
                         _%$%tl385972386189%_
                         _%$%e385973386192%_
                         _%$%hd385974386195%_
                         _%$%tl385975386197%_
                         _%$%e385976386200%_
                         _%$%hd385977386203%_
                         _%$%tl385978386205%_))))
                 (_%__match392417392418%_
                  (lambda (_%$%e385952386287%_
                           _%$%hd385953386290%_
                           _%$%tl385954386292%_
                           _%$%e385955386295%_
                           _%$%hd385956386298%_
                           _%$%tl385957386300%_
                           _%$%e385958386303%_
                           _%$%hd385959386306%_
                           _%$%tl385960386308%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@effect
                           _%$%hd385959386306%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl385960386308%_))
                            (let ((_%$%e385961386311%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl385960386308%_))))
                              (let ((_%$%tl385963386316%_
                                     (##cdr _%$%e385961386311%_))
                                    (_%$%hd385962386314%_
                                     (##car _%$%e385961386311%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd385962386314%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           'pure
                                           _%$%hd385962386314%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl385963386316%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl385957386300%_))
                                                (let ((_%$%e385964386319%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl385957386300%_))))
                                                  (let ((_%$%tl385966386324%_
                                                         (##cdr _%$%e385964386319%_))
                                                        (_%$%hd385965386322%_
                                                         (##car _%$%e385964386319%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl385966386324%_))
                                                        (_%__kont392358392359%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g385938386016%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g385938386016%_)))
                                            (_%__match392527392528%_
                                             _%$%e385952386287%_
                                             _%$%hd385953386290%_
                                             _%$%tl385954386292%_
                                             _%$%e385955386295%_
                                             _%$%hd385956386298%_
                                             _%$%tl385957386300%_))
                                        (_%__match392527392528%_
                                         _%$%e385952386287%_
                                         _%$%hd385953386290%_
                                         _%$%tl385954386292%_
                                         _%$%e385955386295%_
                                         _%$%hd385956386298%_
                                         _%$%tl385957386300%_))
                                    (_%__match392527392528%_
                                     _%$%e385952386287%_
                                     _%$%hd385953386290%_
                                     _%$%tl385954386292%_
                                     _%$%e385955386295%_
                                     _%$%hd385956386298%_
                                     _%$%tl385957386300%_))))
                            (_%__match392527392528%_
                             _%$%e385952386287%_
                             _%$%hd385953386290%_
                             _%$%tl385954386292%_
                             _%$%e385955386295%_
                             _%$%hd385956386298%_
                             _%$%tl385957386300%_))
                        (_%__match392459392460%_
                         _%$%e385952386287%_
                         _%$%hd385953386290%_
                         _%$%tl385954386292%_
                         _%$%e385955386295%_
                         _%$%hd385956386298%_
                         _%$%tl385957386300%_
                         _%$%e385958386303%_
                         _%$%hd385959386306%_
                         _%$%tl385960386308%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx392354392355%_))
                (let ((_%$%e385940386334%_
                       (let () (##fast-call gx#stx-e _%__stx392354392355%_))))
                  (let ((_%$%tl385942386339%_ (##cdr _%$%e385940386334%_))
                        (_%$%hd385941386337%_ (##car _%$%e385940386334%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl385942386339%_))
                        (let ((_%$%e385943386342%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl385942386339%_))))
                          (let ((_%$%tl385945386347%_
                                 (##cdr _%$%e385943386342%_))
                                (_%$%hd385944386345%_
                                 (##car _%$%e385943386342%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd385944386345%_))
                                (let ((_%$%e385946386350%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd385944386345%_))))
                                  (let ((_%$%tl385948386355%_
                                         (##cdr _%$%e385946386350%_))
                                        (_%$%hd385947386353%_
                                         (##car _%$%e385946386350%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd385947386353%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@abort
                                               _%$%hd385947386353%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl385948386355%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl385945386347%_))
                                                    (let ((_%$%e385949386358%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl385945386347%_))))
                                                      (let ((_%$%tl385951386363%_
                                                             (##cdr _%$%e385949386358%_))
                                                            (_%$%hd385950386361%_
                                                             (##car _%$%e385949386358%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl385951386363%_))
                                                            (_%__kont392356392357%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g385938386016%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g385938386016%_)))
                                                (_%__match392527392528%_
                                                 _%$%e385940386334%_
                                                 _%$%hd385941386337%_
                                                 _%$%tl385942386339%_
                                                 _%$%e385943386342%_
                                                 _%$%hd385944386345%_
                                                 _%$%tl385945386347%_))
                                            (_%__match392417392418%_
                                             _%$%e385940386334%_
                                             _%$%hd385941386337%_
                                             _%$%tl385942386339%_
                                             _%$%e385943386342%_
                                             _%$%hd385944386345%_
                                             _%$%tl385945386347%_
                                             _%$%e385946386350%_
                                             _%$%hd385947386353%_
                                             _%$%tl385948386355%_))
                                        (_%__match392527392528%_
                                         _%$%e385940386334%_
                                         _%$%hd385941386337%_
                                         _%$%tl385942386339%_
                                         _%$%e385943386342%_
                                         _%$%hd385944386345%_
                                         _%$%tl385945386347%_))))
                                (_%__match392527392528%_
                                 _%$%e385940386334%_
                                 _%$%hd385941386337%_
                                 _%$%tl385942386339%_
                                 _%$%e385943386342%_
                                 _%$%hd385944386345%_
                                 _%$%tl385945386347%_))))
                        (let () (declare (not safe)) (_%$%g385938386016%_)))))
                (let () (declare (not safe)) (_%$%g385938386016%_))))))))
  (define gxc#transfer-proof-annotation%
    (lambda (_%self385890%_ _%expr385891%_)
      (let ((_%self385900%_ _%self385890%_))
        (gxc#__transfer-proof-annotation% _%self385900%_ _%expr385891%_))))
  (define gxc#__opaque-expression-facts
    (lambda (_%expr385830%_ _%facts385831%_ _%context385832%_)
      (let ((_%context385841%_ _%context385832%_))
        (let ((__tmp393868
               (let* ((_%context385853%_ _%context385841%_)
                      (_%facts385856%_ _%facts385831%_)
                      (_%context385860%_ _%context385853%_))
                 (gxc#__before-opaque-operation
                  _%context385860%_
                  _%facts385856%_)))
              (__tmp393867
               (let ()
                 (##fast-call unchecked-slot-ref _%context385841%_ 'effects)))
              (__tmp393866
               (lambda (_%$%g385867385869%_)
                 (let* ((_%stx385872%_ _%expr385830%_)
                        (_%policy385875%_ _%$%g385867385869%_)
                        (_%policy385882%_
                         (let ((_%val385879%_ _%policy385875%_))
                           (if (##structure-direct-instance-of?
                                _%val385879%_
                                'gxc#proof-effect::t)
                               _%val385879%_
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (raise-contract-violation-error
                                    '"contract violation"
                                    'context:
                                    'gerbil/compiler/optimize-proof
                                    'contract:
                                    '(proof-effect? val)
                                    'value:
                                    _%val385879%_))
                                 '#!void)))))
                   (##fast-call
                    gxc#__apply-mentions-effect__%
                    '#f
                    _%policy385882%_
                    _%stx385872%_)))))
          (##fast-call
           gxc#invalidate-proof-facts
           __tmp393868
           __tmp393867
           __tmp393866)))))
  (define gxc#opaque-expression-facts
    (lambda (_%expr385807%_ _%facts385808%_ _%context385809%_)
      (let ((_%context385818%_ _%context385809%_))
        (gxc#__opaque-expression-facts
         _%expr385807%_
         _%facts385808%_
         _%context385818%_))))
  (define gxc#__transfer-field-store
    (lambda (_%self385701%_
             _%expr385702%_
             _%op385703%_
             _%store385704%_
             _%receiver385705%_
             _%value385706%_)
      (let* ((_%self385715%_ _%self385701%_)
             (_%$%store385726385733%_ _%store385704%_)
             (_%$%E385728385736%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"No clause matching"
                         _%$%store385726385733%_
                         '([field . klass])))
                '#!void))
             (_%$%K385729385795%_
              (lambda (_%klass385739%_ _%field385740%_)
                (let* ((_%facts385742%_
                        (##unchecked-structure-ref _%self385715%_ '1 '#f '#f))
                       (_%target385744%_
                        (let ()
                          (##fast-call
                           gxc#proof-alias
                           _%receiver385705%_
                           _%facts385742%_)))
                       (_%term385746%_
                        (let ()
                          (##fast-call gxc#proof-operand _%value385706%_)))
                       (_%out385792%_
                        (if _%term385746%_
                            (let ((__tmp393874
                                   (cons _%field385740%_
                                         (cons _%target385744%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gxc#proof-alias
                                                        _%term385746%_
                                                        _%facts385742%_))
                                                     '()))))
                                  (__tmp393869
                                   (let ((__tmp393873
                                          (gxc#forget-store-facts
                                           _%facts385742%_
                                           (cons _%field385740%_ '())))
                                         (__tmp393871
                                          (let ((__tmp393872
                                                 (##unchecked-structure-ref
                                                  _%self385715%_
                                                  '2
                                                  '#f
                                                  '#f)))
                                            (##fast-call
                                             unchecked-slot-ref
                                             __tmp393872
                                             'effects)))
                                         (__tmp393870
                                          (lambda (_%$%g385747385749%_)
                                            (let* ((_%policy385752%_
                                                    _%$%g385747385749%_)
                                                   (_%name385755%_
                                                    _%op385703%_)
                                                   (_%policy385759%_
                                                    _%policy385752%_))
                                              (##fast-call
                                               gxc#__procedure-has-effect?
                                               _%policy385759%_
                                               _%name385755%_)))))
                                     (##fast-call
                                      gxc#invalidate-proof-facts
                                      __tmp393873
                                      __tmp393871
                                      __tmp393870))))
                              (##fast-call
                               gxc#observe
                               __tmp393874
                               _%expr385702%_
                               __tmp393869))
                            (let* ((_%expr385774%_ _%expr385702%_)
                                   (_%facts385777%_ _%facts385742%_)
                                   (_%context385780%_
                                    (##unchecked-structure-ref
                                     _%self385715%_
                                     '2
                                     '#f
                                     '#f))
                                   (_%context385784%_ _%context385780%_))
                              (gxc#__opaque-expression-facts
                               _%expr385774%_
                               _%facts385777%_
                               _%context385784%_)))))
                  (if _%klass385739%_
                      (let ((__tmp393875
                             (cons 'nominal-type
                                   (cons _%target385744%_
                                         (cons _%klass385739%_ '())))))
                        (##fast-call
                         gxc#observe
                         __tmp393875
                         _%expr385702%_
                         _%out385792%_))
                      _%out385792%_)))))
        (if (pair? _%$%store385726385733%_)
            (let ((_%$%hd385730385798%_ (##car _%$%store385726385733%_))
                  (_%$%tl385731385800%_ (##cdr _%$%store385726385733%_)))
              (let* ((_%field385803%_ _%$%hd385730385798%_)
                     (_%klass385805%_ _%$%tl385731385800%_))
                (declare (not safe))
                (_%$%K385729385795%_ _%klass385805%_ _%field385803%_)))
            (let () (declare (not safe)) (_%$%E385728385736%_))))))
  (define gxc#transfer-field-store
    (lambda (_%self385675%_
             _%expr385676%_
             _%op385677%_
             _%store385678%_
             _%receiver385679%_
             _%value385680%_)
      (let ((_%self385689%_ _%self385675%_))
        (gxc#__transfer-field-store
         _%self385689%_
         _%expr385676%_
         _%op385677%_
         _%store385678%_
         _%receiver385679%_
         _%value385680%_))))
  (define gxc#__transfer-proof-call%
    (lambda (_%self385253%_ _%expr385254%_)
      (let ((_%self385263%_ _%self385253%_))
        (letrec* ((_%context385275%_
                   (##unchecked-structure-ref _%self385263%_ '2 '#f '#f)))
          (let* ((_%__stx392538392539%_ _%expr385254%_)
                 (_%$%g385280385309%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx392538392539%_)))))
            (let ((_%__kont392540392541%_
                   (lambda (_%$%g385282385375%_ _%$%g385283385376%_)
                     (let ((_%op385404%_
                            (let ()
                              (##fast-call
                               gxc#proof-operator
                               _%$%g385283385376%_)))
                           (_%args385405%_
                            (let ((__tmp393876
                                   (lambda (_%$%g385396385399%_
                                            _%$%g385397385401%_)
                                     (cons _%$%g385396385399%_
                                           _%$%g385397385401%_))))
                              (##fast-call
                               foldr__0
                               __tmp393876
                               '()
                               _%$%g385282385375%_))))
                       (if _%op385404%_
                           (let ((_%$e385494%_
                                  (let ((_%$%store385407385442%_
                                         (let* ((_%h385416%_
                                                 (##unchecked-structure-ref
                                                  (let ((__obj393710
                                                         _%context385275%_))
                                                    (if (##structure-direct-instance-of?
                                                         __obj393710
                                                         'gxc#::proof-context::t)
                                                        (##unchecked-structure-ref
                                                         __obj393710
                                                         '8
                                                         '#f
                                                         '#f)
                                                        (##fast-call
                                                         unchecked-slot-ref
                                                         __obj393710
                                                         'indexed)))
                                                  '6
                                                  '#f
                                                  '#f))
                                                (_%key385419%_ _%op385404%_)
                                                (_%key385440%_
                                                 (let ((_%owner385432%_
                                                        _%h385416%_)
                                                       (_%candidate385434%_
                                                        _%key385419%_))
                                                   _%candidate385434%_)))
                                           (##fast-call
                                            __hash-get
                                            _%h385416%_
                                            _%key385440%_))))
                                    (if _%$%store385407385442%_
                                        (let* ((_%store385445%_
                                                _%$%store385407385442%_)
                                               (_%$%_385447385449%_
                                                (##fx= (length _%args385405%_)
                                                       '2)))
                                          (if _%$%_385447385449%_
                                              (let* ((_%_385451%_
                                                      _%$%_385447385449%_)
                                                     (_%$%receiver385452385454%_
                                                      (let ((__tmp393877
                                                             (car _%args385405%_)))
                                                        (##fast-call
                                                         gxc#proof-operand
                                                         __tmp393877))))
                                                (if _%$%receiver385452385454%_
                                                    (let* ((_%receiver385456%_
                                                            _%$%receiver385452385454%_)
                                                           (_%self385459%_
                                                            _%self385263%_)
                                                           (_%expr385462%_
                                                            _%expr385254%_)
                                                           (_%op385465%_
                                                            _%op385404%_)
                                                           (_%store385468%_
                                                            _%store385445%_)
                                                           (_%receiver385471%_
                                                            _%receiver385456%_)
                                                           (_%value385474%_
                                                            (cadr _%args385405%_))
                                                           (_%self385478%_
                                                            _%self385459%_))
                                                      (gxc#__transfer-field-store
                                                       _%self385478%_
                                                       _%expr385462%_
                                                       _%op385465%_
                                                       _%store385468%_
                                                       _%receiver385471%_
                                                       _%value385474%_))
                                                    '#f))
                                              '#f))
                                        '#f))))
                             (if _%$e385494%_
                                 _%$e385494%_
                                 (let ((_%$e385550%_
                                        (if (let* ((_%h385503%_
                                                    (##unchecked-structure-ref
                                                     (let ((__obj393711
                                                            _%context385275%_))
                                                       (if (##structure-direct-instance-of?
                                                            __obj393711
                                                            'gxc#::proof-context::t)
                                                           (##unchecked-structure-ref
                                                            __obj393711
                                                            '8
                                                            '#f
                                                            '#f)
                                                           (##fast-call
                                                            unchecked-slot-ref
                                                            __obj393711
                                                            'indexed)))
                                                     '1
                                                     '#f
                                                     '#f))
                                                   (_%key385506%_ _%op385404%_)
                                                   (_%key385527%_
                                                    (let ((_%owner385519%_
                                                           _%h385503%_)
                                                          (_%candidate385521%_
                                                           _%key385506%_))
                                                      _%candidate385521%_)))
                                              (##fast-call
                                               __hash-get
                                               _%h385503%_
                                               _%key385527%_))
                                            (let ((_%$%call385528385530%_
                                                   (let ((__tmp393878
                                                          (##unchecked-structure-ref
                                                           _%self385263%_
                                                           '1
                                                           '#f
                                                           '#f)))
                                                     (##fast-call
                                                      gxc#proof-call__%
                                                      _%expr385254%_
                                                      __tmp393878))))
                                              (if _%$%call385528385530%_
                                                  (let* ((_%call385532%_
                                                          _%$%call385528385530%_)
                                                         (_%rules385534%_
                                                          (let ((__obj393712
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%context385275%_))
                    (if (##structure-direct-instance-of?
                         __obj393712
                         'gxc#::proof-context::t)
                        (##unchecked-structure-ref __obj393712 '4 '#f '#f)
                        (##fast-call unchecked-slot-ref __obj393712 'rules))))
                 (_%goal385537%_ (cons 'public-call _%call385532%_))
                 (_%rules385541%_ _%rules385534%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     gxc#__inference-obligations
                                                     _%rules385541%_
                                                     _%goal385537%_))
                                                  '#f))
                                            '#f)))
                                   (if _%$e385550%_
                                       (let ((_%checks385553%_ _%$e385550%_))
                                         (let ((__tmp393883
                                                (lambda (_%goal385555%_
                                                         _%out385556%_)
                                                  (let ()
                                                    (##fast-call
                                                     gxc#observe
                                                     _%goal385555%_
                                                     _%expr385254%_
                                                     _%out385556%_))))
                                               (__tmp393879
                                                (let ((__tmp393882
                                                       (##unchecked-structure-ref
                                                        _%self385263%_
                                                        '1
                                                        '#f
                                                        '#f))
                                                      (__tmp393881
                                                       (let ((__obj393714
                                                              _%context385275%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj393714
                                                              'gxc#::proof-context::t)
                                                             (##unchecked-structure-ref
                                                              __obj393714
                                                              '6
                                                              '#f
                                                              '#f)
                                                             (##fast-call
                                                              unchecked-slot-ref
                                                              __obj393714
                                                              'effects))))
                                                      (__tmp393880
                                                       (lambda (_%$%g385557385559%_)
                                                         (let* ((_%policy385562%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g385557385559%_)
                        (_%name385565%_ _%op385404%_)
                        (_%policy385569%_ _%policy385562%_))
                   (##fast-call
                    gxc#__procedure-has-effect?
                    _%policy385569%_
                    _%name385565%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#invalidate-proof-facts
                                                   __tmp393882
                                                   __tmp393881
                                                   __tmp393880))))
                                           (##fast-call
                                            foldl__0
                                            __tmp393883
                                            __tmp393879
                                            _%checks385553%_)))
                                       (let ((_%$e385668%_
                                              (let ((_%$%indexed385578385611%_
                                                     (let* ((_%h385585%_
                                                             (##unchecked-structure-ref
                                                              (let ((__obj393713
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%context385275%_))
                        (if (##structure-direct-instance-of?
                             __obj393713
                             'gxc#::proof-context::t)
                            (##unchecked-structure-ref __obj393713 '8 '#f '#f)
                            (##fast-call
                             unchecked-slot-ref
                             __obj393713
                             'indexed)))
                      '1
                      '#f
                      '#f))
                    (_%key385588%_ _%op385404%_)
                    (_%key385609%_
                     (let ((_%owner385601%_ _%h385585%_)
                           (_%candidate385603%_ _%key385588%_))
                       _%candidate385603%_)))
               (##fast-call __hash-get _%h385585%_ _%key385609%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if _%$%indexed385578385611%_
                                                    (let* ((_%indexed385614%_
                                                            _%$%indexed385578385611%_)
                                                           (_%$%_385616385618%_
                                                            (##direct-structure-ref
                                                             _%indexed385614%_
                                                             '3
                                                             gxc#indexed-operation::t
                                                             '#f)))
                                                      (if _%$%_385616385618%_
                                                          (let* ((_%_385621%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%_385616385618%_)
                         (_%$%_385623385625%_
                          (##fx= (length _%args385405%_) '3)))
                    (if _%$%_385623385625%_
                        (let* ((_%_385627%_ _%$%_385623385625%_)
                               (_%$%v385628385630%_
                                (let ((__tmp393884 (car _%args385405%_)))
                                  (##fast-call
                                   gxc#proof-operand
                                   __tmp393884))))
                          (if _%$%v385628385630%_
                              (let* ((_%v385632%_ _%$%v385628385630%_)
                                     (_%after385658%_
                                      (let* ((_%expr385635%_ _%expr385254%_)
                                             (_%facts385638%_
                                              (##unchecked-structure-ref
                                               _%self385263%_
                                               '1
                                               '#f
                                               '#f))
                                             (_%context385641%_
                                              _%context385275%_)
                                             (_%context385645%_
                                              _%context385641%_))
                                        (gxc#__opaque-expression-facts
                                         _%expr385635%_
                                         _%facts385638%_
                                         _%context385645%_)))
                                     (_%target385660%_
                                      (let ()
                                        (##fast-call
                                         gxc#proof-alias
                                         _%v385632%_
                                         _%after385658%_)))
                                     (_%family385662%_
                                      (##direct-structure-ref
                                       _%indexed385614%_
                                       '2
                                       gxc#indexed-operation::t
                                       '#f)))
                                (let ((__tmp393887
                                       (cons 'mutable
                                             (cons _%target385660%_ '())))
                                      (__tmp393885
                                       (let ((__tmp393886
                                              (cons (##unchecked-structure-ref
                                                     _%family385662%_
                                                     '2
                                                     '#f
                                                     '#f)
                                                    (cons _%target385660%_
                                                          '()))))
                                         (##fast-call
                                          gxc#observe
                                          __tmp393886
                                          _%expr385254%_
                                          _%after385658%_))))
                                  (##fast-call
                                   gxc#observe
                                   __tmp393887
                                   _%expr385254%_
                                   __tmp393885)))
                              '#f))
                        '#f))
                  '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f))))
                                         (if _%$e385668%_
                                             _%$e385668%_
                                             '#!void))))))
                           '#!void))))
                  (_%__kont392544392545%_ (lambda () '#!void)))
              (let ((_%__match392583392584%_
                     (lambda (_%$%e385284385321%_
                              _%$%hd385285385324%_
                              _%$%tl385286385326%_
                              _%$%e385287385329%_
                              _%$%hd385288385332%_
                              _%$%tl385289385334%_
                              _%$%e385290385337%_
                              _%$%hd385291385340%_
                              _%$%tl385292385342%_
                              _%$%e385293385345%_
                              _%$%hd385294385348%_
                              _%$%tl385295385350%_
                              _%__splice392542392543%_
                              _%$%target385296385353%_
                              _%$%tl385298385355%_)
                       (letrec ((_%$%loop385299385358%_
                                 (lambda (_%$%hd385297385361%_
                                          _%$%arg385303385363%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd385297385361%_))
                                       (let ((_%$%e385300385365%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd385297385361%_))))
                                         (let ((_%$%lp-tl385302385370%_
                                                (##cdr _%$%e385300385365%_))
                                               (_%$%lp-hd385301385368%_
                                                (##car _%$%e385300385365%_)))
                                           (let ((__tmp393888
                                                  (cons _%$%lp-hd385301385368%_
                                                        _%$%arg385303385363%_)))
                                             (declare (not safe))
                                             (_%$%loop385299385358%_
                                              _%$%lp-tl385302385370%_
                                              __tmp393888))))
                                       (let ((_%$%arg385304385373%_
                                              (reverse _%$%arg385303385363%_)))
                                         (_%__kont392540392541%_
                                          _%$%arg385304385373%_
                                          _%$%hd385294385348%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop385299385358%_
                            _%$%target385296385353%_
                            '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx392538392539%_))
                    (let ((_%$%e385284385321%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx392538392539%_))))
                      (let ((_%$%tl385286385326%_ (##cdr _%$%e385284385321%_))
                            (_%$%hd385285385324%_ (##car _%$%e385284385321%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl385286385326%_))
                            (let ((_%$%e385287385329%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl385286385326%_))))
                              (let ((_%$%tl385289385334%_
                                     (##cdr _%$%e385287385329%_))
                                    (_%$%hd385288385332%_
                                     (##car _%$%e385287385329%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd385288385332%_))
                                    (let ((_%$%e385290385337%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd385288385332%_))))
                                      (let ((_%$%tl385292385342%_
                                             (##cdr _%$%e385290385337%_))
                                            (_%$%hd385291385340%_
                                             (##car _%$%e385290385337%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd385291385340%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd385291385340%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl385292385342%_))
                                                    (let ((_%$%e385293385345%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl385292385342%_))))
                                                      (let ((_%$%tl385295385350%_
                                                             (##cdr _%$%e385293385345%_))
                                                            (_%$%hd385294385348%_
                                                             (##car _%$%e385293385345%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl385295385350%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair/null? _%$%tl385289385334%_))
                        (let ((_%__splice392542392543%_
                               (let ()
                                 (##fast-call
                                  gx#syntax-split-splice->vector
                                  _%$%tl385289385334%_
                                  '0))))
                          (let ((_%$%tl385298385355%_
                                 (##vector-ref _%__splice392542392543%_ '1))
                                (_%$%target385296385353%_
                                 (##vector-ref _%__splice392542392543%_ '0)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl385298385355%_))
                                (_%__match392583392584%_
                                 _%$%e385284385321%_
                                 _%$%hd385285385324%_
                                 _%$%tl385286385326%_
                                 _%$%e385287385329%_
                                 _%$%hd385288385332%_
                                 _%$%tl385289385334%_
                                 _%$%e385290385337%_
                                 _%$%hd385291385340%_
                                 _%$%tl385292385342%_
                                 _%$%e385293385345%_
                                 _%$%hd385294385348%_
                                 _%$%tl385295385350%_
                                 _%__splice392542392543%_
                                 _%$%target385296385353%_
                                 _%$%tl385298385355%_)
                                (_%__kont392544392545%_))))
                        (_%__kont392544392545%_))
                    (_%__kont392544392545%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont392544392545%_))
                                                (_%__kont392544392545%_))
                                            (_%__kont392544392545%_))))
                                    (_%__kont392544392545%_))))
                            (_%__kont392544392545%_))))
                    (_%__kont392544392545%_)))))))))
  (define gxc#transfer-proof-call%
    (lambda (_%self385231%_ _%expr385232%_)
      (let ((_%self385241%_ _%self385231%_))
        (gxc#__transfer-proof-call% _%self385241%_ _%expr385232%_))))
  (define gxc#__transfer-proofs
    (lambda (_%expr385182%_ _%facts385183%_ _%context385184%_)
      (let* ((_%context385193%_ _%context385184%_)
             (_%out385205%_
              (gxc#apply-proof-transfer__%
               '#f
               _%facts385183%_
               _%context385193%_
               _%expr385182%_)))
        (if (eq? _%out385205%_ '#!void)
            (if (##structure-instance-of?
                 (let ()
                   (##fast-call
                    gxc#apply-basic-expression-type
                    _%expr385182%_))
                 'gxc#!abort::t)
                '#f
                (let* ((_%expr385210%_ _%expr385182%_)
                       (_%facts385213%_ _%facts385183%_)
                       (_%context385216%_ _%context385193%_)
                       (_%context385220%_ _%context385216%_))
                  (gxc#__opaque-expression-facts
                   _%expr385210%_
                   _%facts385213%_
                   _%context385220%_)))
            _%out385205%_))))
  (define gxc#transfer-proofs
    (lambda (_%expr385159%_ _%facts385160%_ _%context385161%_)
      (let ((_%context385170%_ _%context385161%_))
        (gxc#__transfer-proofs
         _%expr385159%_
         _%facts385160%_
         _%context385170%_))))
  (define gxc#__observe-predicate
    (lambda (_%self385128%_
             _%pred385129%_
             _%name385130%_
             _%source385131%_
             _%facts385132%_)
      (let ((_%self385141%_ _%self385128%_))
        (let ((__tmp393892
               (lambda (_%call385153%_ _%f385154%_)
                 (let ((__tmp393893 (cons 'true _%call385153%_)))
                   (##fast-call
                    gxc#observe
                    __tmp393893
                    _%source385131%_
                    _%f385154%_))))
              (__tmp393889
               (let ((_%$e385156%_
                      (let ((__tmp393891
                             (let ()
                               (##fast-call
                                unchecked-slot-ref
                                _%self385141%_
                                'predicates)))
                            (__tmp393890
                             (cons _%pred385129%_ (cons _%name385130%_ '()))))
                        (declare (not safe))
                        (__tmp393891 __tmp393890))))
                 (if _%$e385156%_ _%$e385156%_ '()))))
          (##fast-call foldl__0 __tmp393892 _%facts385132%_ __tmp393889)))))
  (define gxc#observe-predicate
    (lambda (_%self385103%_
             _%pred385104%_
             _%name385105%_
             _%source385106%_
             _%facts385107%_)
      (let ((_%self385116%_ _%self385103%_))
        (gxc#__observe-predicate
         _%self385116%_
         _%pred385104%_
         _%name385105%_
         _%source385106%_
         _%facts385107%_))))
  (define gxc#__observe-call-result
    (lambda (_%self384823%_ _%name384824%_ _%rhs384825%_ _%facts384826%_)
      (let* ((_%self384835%_ _%self384823%_)
             (_%__stx392586392587%_ _%rhs384825%_)
             (_%$%g384848384877%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx392586392587%_)))))
        (let ((_%__kont392588392589%_
               (lambda (_%$%g384850384943%_ _%$%g384851384944%_)
                 (let ((_%$e385005%_
                        (if (pair? (let ((__tmp393894
                                          (lambda (_%$%g384965384968%_
                                                   _%$%g384966384970%_)
                                            (cons _%$%g384965384968%_
                                                  _%$%g384966384970%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp393894
                                      '()
                                      _%$%g384850384943%_)))
                            (let* ((_%h384979%_
                                    (##unchecked-structure-ref
                                     (let ()
                                       (##fast-call
                                        unchecked-slot-ref
                                        _%self384835%_
                                        'indexed))
                                     '3
                                     '#f
                                     '#f))
                                   (_%key384982%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-operator
                                       _%$%g384851384944%_)))
                                   (_%key385003%_
                                    (let ((_%owner384995%_ _%h384979%_)
                                          (_%candidate384997%_ _%key384982%_))
                                      _%candidate384997%_)))
                              (##fast-call
                               __hash-get
                               _%h384979%_
                               _%key385003%_))
                            '#f)))
                   (if _%$e385005%_
                       (let* ((_%kind385008%_ _%$e385005%_)
                              (_%out385010%_
                               (let ((__tmp393897
                                      (cons _%kind385008%_
                                            (cons _%name384824%_ '())))
                                     (__tmp393895
                                      (let ((__tmp393896
                                             (cons 'mutable
                                                   (cons _%name384824%_ '()))))
                                        (##fast-call
                                         gxc#observe
                                         __tmp393896
                                         _%rhs384825%_
                                         _%facts384826%_))))
                                 (##fast-call
                                  gxc#observe
                                  __tmp393897
                                  _%rhs384825%_
                                  __tmp393895)))
                              (_%$e385019%_
                               (let ((__tmp393898
                                      (car (let ((__tmp393899
                                                  (lambda (_%$%g385011385014%_
                                                           _%$%g385012385016%_)
                                                    (cons _%$%g385011385014%_
                                                          _%$%g385012385016%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp393899
                                              '()
                                              _%$%g384850384943%_)))))
                                 (##fast-call gxc#proof-operand __tmp393898))))
                         (if _%$e385019%_
                             (let* ((_%n385022%_ _%$e385019%_)
                                    (__tmp393900
                                     (cons 'extent
                                           (cons _%name384824%_
                                                 (cons (let ()
                                                         (##fast-call
                                                          gxc#proof-alias
                                                          _%n385022%_
                                                          _%facts384826%_))
                                                       '())))))
                               (##fast-call
                                gxc#observe
                                __tmp393900
                                _%rhs384825%_
                                _%out385010%_))
                             _%out385010%_))
                       (let ((_%$e385057%_
                              (let* ((_%h385031%_
                                      (##unchecked-structure-ref
                                       (let ()
                                         (##fast-call
                                          unchecked-slot-ref
                                          _%self384835%_
                                          'indexed))
                                       '9
                                       '#f
                                       '#f))
                                     (_%key385034%_
                                      (let ()
                                        (##fast-call
                                         gxc#proof-operator
                                         _%$%g384851384944%_)))
                                     (_%key385055%_
                                      (let ((_%owner385047%_ _%h385031%_)
                                            (_%candidate385049%_
                                             _%key385034%_))
                                        _%candidate385049%_)))
                                (##fast-call
                                 __hash-get
                                 _%h385031%_
                                 _%key385055%_))))
                         (if _%$e385057%_
                             (let ((_%relation385061%_ _%$e385057%_))
                               (let _%loop385064%_ ((_%args385066%_
                                                     (let ((__tmp393910
                                                            (lambda (_%$%g385091385094%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g385092385096%_)
                      (cons _%$%g385091385094%_ _%$%g385092385096%_))))
               (##fast-call foldr__0 __tmp393910 '() _%$%g384850384943%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%pos385067%_ '0)
                                                    (_%terms385068%_ '())
                                                    (_%facts385069%_
                                                     _%facts384826%_))
                                 (if (null? _%args385066%_)
                                     (let ((__tmp393901
                                            (cons _%relation385061%_
                                                  (cons _%name384824%_
                                                        (reverse _%terms385068%_)))))
                                       (##fast-call
                                        gxc#observe
                                        __tmp393901
                                        _%rhs384825%_
                                        _%facts385069%_))
                                     (let* ((_%arg385071%_
                                             (car _%args385066%_))
                                            (_%term385081%_
                                             (let ((_%$e385073%_
                                                    (let ()
                                                      (##fast-call
                                                       gxc#proof-operand
                                                       _%arg385071%_))))
                                               (if _%$e385073%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#proof-alias
                                                      _%$e385073%_
                                                      _%facts385069%_))
                                                   (cons 'argument
                                                         (cons _%name384824%_
                                                               (cons _%pos385067%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%preds385083%_
                                             (let ((__tmp393902
                                                    (let ()
                                                      (##fast-call
                                                       unchecked-slot-ref
                                                       _%self384835%_
                                                       'nominal-predicates))))
                                               (declare (not safe))
                                               (__tmp393902 _%arg385071%_))))
                                       (let ((__tmp393909 (cdr _%args385066%_))
                                             (__tmp393908 (+ _%pos385067%_ '1))
                                             (__tmp393907
                                              (cons _%term385081%_
                                                    _%terms385068%_))
                                             (__tmp393903
                                              (let ((__tmp393905
                                                     (lambda (_%p385086%_
                                                              _%out385087%_)
                                                       (let ((__tmp393906
                                                              (cons 'true
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%p385086%_ (cons _%term385081%_ '())))))
                 (##fast-call
                  gxc#observe
                  __tmp393906
                  _%arg385071%_
                  _%out385087%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp393904
                                                     (let ((_%$e385089%_
                                                            _%preds385083%_))
                                                       (if _%$e385089%_
                                                           _%$e385089%_
                                                           '()))))
                                                (##fast-call
                                                 foldl__0
                                                 __tmp393905
                                                 _%facts385069%_
                                                 __tmp393904))))
                                         (declare (not safe))
                                         (_%loop385064%_
                                          __tmp393909
                                          __tmp393908
                                          __tmp393907
                                          __tmp393903))))))
                             _%facts384826%_))))))
              (_%__kont392592392593%_ (lambda () _%facts384826%_)))
          (let ((_%__match392635392636%_
                 (lambda (_%$%e384852384889%_
                          _%$%hd384853384892%_
                          _%$%tl384854384894%_
                          _%$%e384855384897%_
                          _%$%hd384856384900%_
                          _%$%tl384857384902%_
                          _%$%e384858384905%_
                          _%$%hd384859384908%_
                          _%$%tl384860384910%_
                          _%$%e384861384913%_
                          _%$%hd384862384916%_
                          _%$%tl384863384918%_
                          _%__splice392590392591%_
                          _%$%target384864384921%_
                          _%$%tl384866384923%_)
                   (letrec ((_%$%loop384867384926%_
                             (lambda (_%$%hd384865384929%_
                                      _%$%arg384871384931%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd384865384929%_))
                                   (let ((_%$%e384868384933%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd384865384929%_))))
                                     (let ((_%$%lp-tl384870384938%_
                                            (##cdr _%$%e384868384933%_))
                                           (_%$%lp-hd384869384936%_
                                            (##car _%$%e384868384933%_)))
                                       (let ((__tmp393911
                                              (cons _%$%lp-hd384869384936%_
                                                    _%$%arg384871384931%_)))
                                         (declare (not safe))
                                         (_%$%loop384867384926%_
                                          _%$%lp-tl384870384938%_
                                          __tmp393911))))
                                   (let ((_%$%arg384872384941%_
                                          (reverse _%$%arg384871384931%_)))
                                     (_%__kont392588392589%_
                                      _%$%arg384872384941%_
                                      _%$%hd384862384916%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop384867384926%_
                        _%$%target384864384921%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx392586392587%_))
                (let ((_%$%e384852384889%_
                       (let () (##fast-call gx#stx-e _%__stx392586392587%_))))
                  (let ((_%$%tl384854384894%_ (##cdr _%$%e384852384889%_))
                        (_%$%hd384853384892%_ (##car _%$%e384852384889%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd384853384892%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd384853384892%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl384854384894%_))
                                (let ((_%$%e384855384897%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl384854384894%_))))
                                  (let ((_%$%tl384857384902%_
                                         (##cdr _%$%e384855384897%_))
                                        (_%$%hd384856384900%_
                                         (##car _%$%e384855384897%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd384856384900%_))
                                        (let ((_%$%e384858384905%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd384856384900%_))))
                                          (let ((_%$%tl384860384910%_
                                                 (##cdr _%$%e384858384905%_))
                                                (_%$%hd384859384908%_
                                                 (##car _%$%e384858384905%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd384859384908%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#ref
                                                       _%$%hd384859384908%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl384860384910%_))
                                                        (let ((_%$%e384861384913%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl384860384910%_))))
                  (let ((_%$%tl384863384918%_ (##cdr _%$%e384861384913%_))
                        (_%$%hd384862384916%_ (##car _%$%e384861384913%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl384863384918%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl384857384902%_))
                            (let ((_%__splice392590392591%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%tl384857384902%_
                                      '0))))
                              (let ((_%$%tl384866384923%_
                                     (##vector-ref
                                      _%__splice392590392591%_
                                      '1))
                                    (_%$%target384864384921%_
                                     (##vector-ref
                                      _%__splice392590392591%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl384866384923%_))
                                    (_%__match392635392636%_
                                     _%$%e384852384889%_
                                     _%$%hd384853384892%_
                                     _%$%tl384854384894%_
                                     _%$%e384855384897%_
                                     _%$%hd384856384900%_
                                     _%$%tl384857384902%_
                                     _%$%e384858384905%_
                                     _%$%hd384859384908%_
                                     _%$%tl384860384910%_
                                     _%$%e384861384913%_
                                     _%$%hd384862384916%_
                                     _%$%tl384863384918%_
                                     _%__splice392590392591%_
                                     _%$%target384864384921%_
                                     _%$%tl384866384923%_)
                                    (_%__kont392592392593%_))))
                            (_%__kont392592392593%_))
                        (_%__kont392592392593%_))))
                (_%__kont392592392593%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont392592392593%_))
                                                (_%__kont392592392593%_))))
                                        (_%__kont392592392593%_))))
                                (_%__kont392592392593%_))
                            (_%__kont392592392593%_))
                        (_%__kont392592392593%_))))
                (_%__kont392592392593%_)))))))
  (define gxc#observe-call-result
    (lambda (_%self384799%_ _%name384800%_ _%rhs384801%_ _%facts384802%_)
      (let ((_%self384811%_ _%self384799%_))
        (gxc#__observe-call-result
         _%self384811%_
         _%name384800%_
         _%rhs384801%_
         _%facts384802%_))))
  (define gxc#::template-shape::t
    (let ((__tmp393913 (list gxc#::false::t))
          (__tmp393912 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::template-shape::t
       '::template-shape
       __tmp393913
       '(facts)
       __tmp393912
       '#f)))
  (define gxc#::template-shape?
    (let () (##fast-call __make-class-predicate gxc#::template-shape::t)))
  (define gxc#make-::template-shape
    (lambda _%$args384796%_
      (##apply make-instance gxc#::template-shape::t _%$args384796%_)))
  (define gxc#::template-shape-facts
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::template-shape::t 'facts)))
  (define gxc#::template-shape-facts-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::template-shape::t 'facts)))
  (define gxc#&::template-shape-facts
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::template-shape::t
       'facts)))
  (define gxc#&::template-shape-facts-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::template-shape::t
       'facts)))
  (define gxc#::template-shape-bind-methods!
    (let ((__tmp393914
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::template-shape::t
                '%#ref
                gxc#template-shape-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::template-shape::t
                '%#begin-annotation
                gxc#template-shape-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::template-shape::t
                '%#call
                gxc#template-shape-call%))
             (let () (##fast-call __seal-class! gxc#::template-shape::t)))))
      (##fast-call make-atomic-promise __tmp393914)))
  (define gxc#apply-template-shape__%
    (lambda (_%@@keywords384768%_ _%$%facts384765384769%_ _%stx384770%_)
      (let ((_%facts384773%_
             (if (eq? _%$%facts384765384769%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'facts:))
                 _%$%facts384765384769%_)))
        (force gxc#::template-shape-bind-methods!)
        (let* ((_%self384775%_
                (let ((__obj393716 (##structure gxc#::template-shape::t '#f)))
                  (##unchecked-structure-set!
                   __obj393716
                   _%facts384773%_
                   '1
                   '#f
                   '#f)
                  __obj393716))
               (__tmp393915
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self384775%_
                     _%stx384770%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp393915
           gxc#current-compile-method
           _%self384775%_)))))
  (define gxc#apply-template-shape__@
    (letrec ((_g393917_
              (lambda (_g393918_
                       #!optional
                       (_g393920_ '#!missing-argument)
                       #!rest
                       _g393919_)
                (if (##vector? _g393918_)
                    (let _g393921_ ((_g393923_ _g393920_) (_g393924_ #f))
                      (cond ((##not (##pair? _g393923_))
                             (##apply gxc#apply-template-shape__%
                                      #f
                                      absent-value
                                      _g393920_))
                            ((##keyword? (##car _g393923_))
                             (let _g393922_ ((_g393923_ _g393923_)
                                             (_g393916_ absent-value))
                               (if (##pair? _g393923_)
                                   (let ((_g393925_ (##car _g393923_))
                                         (_g393926_ (##cdr _g393923_)))
                                     (cond ((##not (##pair? _g393926_))
                                            (##apply keyword-dispatch
                                                     _g393918_
                                                     _g393917_
                                                     _g393920_))
                                           ((and (##eq? _g393925_ 'facts:)
                                                 (##eq? _g393916_
                                                        absent-value))
                                            (_g393922_
                                             (##cdr _g393926_)
                                             (##car _g393926_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g393918_
                                                     _g393917_
                                                     _g393920_))))
                                   (if _g393924_
                                       (begin
                                         (##set-cdr! _g393924_ '())
                                         (##apply gxc#apply-template-shape__%
                                                  #f
                                                  _g393916_
                                                  _g393920_))
                                       (gxc#apply-template-shape__%
                                        #f
                                        _g393916_)))))
                            ((or (##eq? (##car _g393923_) '#!key)
                                 (##eq? (##car _g393923_) '#!rest))
                             (##apply keyword-dispatch
                                      _g393918_
                                      _g393917_
                                      _g393920_))
                            (else (_g393921_ (##cdr _g393923_) _g393923_))))
                    (##apply gxc#apply-template-shape__%
                             _g393918_
                             (symbolic-table-ref
                              _g393918_
                              'facts:
                              absent-value)
                             (if (##eq? _g393920_ '#!missing-argument)
                                 _g393919_
                                 (##cons _g393920_ _g393919_)))))))
      _g393917_))
  (define gxc#apply-template-shape
    (lambda _%$%args384766384792%_
      (gxc#apply-template-shape__@ '#(facts:) _%$%args384766384792%_)))
  (define gxc#__template-shape-ref%
    (lambda (_%self384640%_ _%stx384641%_)
      (let* ((_%self384650%_ _%self384640%_)
             (_%$%g384662384675%_
              (lambda (_%$%g384663384672%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g384663384672%_))))
             (_%$%g384661384761%_
              (lambda (_%$%g384663384678%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g384663384678%_))
                    (let ((_%$%e384665384680%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g384663384678%_))))
                      (let ((_%$%hd384666384683%_ (##car _%$%e384665384680%_))
                            (_%$%tl384667384685%_ (##cdr _%$%e384665384680%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl384667384685%_))
                            (let ((_%$%e384668384688%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl384667384685%_))))
                              (let ((_%$%hd384669384691%_
                                     (##car _%$%e384668384688%_))
                                    (_%$%tl384670384693%_
                                     (##cdr _%$%e384668384688%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl384670384693%_))
                                    (let ((_%$%name384707384709%_
                                           (let ()
                                             (##fast-call
                                              gxc#proof-reference
                                              _%$%hd384669384691%_))))
                                      (if _%$%name384707384709%_
                                          (let* ((_%name384711%_
                                                  _%$%name384707384709%_)
                                                 (_%$%source384712384714%_
                                                  (let ((__tmp393927
                                                         (##unchecked-structure-ref
                                                          _%self384650%_
                                                          '1
                                                          '#f
                                                          '#f)))
                                                    (##fast-call
                                                     gxc#proof-alias
                                                     _%name384711%_
                                                     __tmp393927))))
                                            (if _%$%source384712384714%_
                                                (let ((_%source384716%_
                                                       _%$%source384712384714%_))
                                                  (let ((__tmp393929
                                                         (lambda (_%p384719%_)
                                                           (let* ((_%$%g384720384730%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##direct-structure-ref
                            _%p384719%_
                            '1
                            gxc#inference-proof::t
                            '#f))
                          (_%$%else384722384738%_ (lambda () '#f))
                          (_%$%K384724384744%_
                           (lambda (_%shape384741%_ _%id384742%_)
                             (if (eq? _%id384742%_ _%source384716%_)
                                 _%shape384741%_
                                 '#f))))
                     (if (pair? _%$%g384720384730%_)
                         (let ((_%$%hd384725384747%_
                                (##car _%$%g384720384730%_))
                               (_%$%tl384726384749%_
                                (##cdr _%$%g384720384730%_)))
                           (if (##eq? _%$%hd384725384747%_ 'template-shape)
                               (if (pair? _%$%tl384726384749%_)
                                   (let ((_%$%hd384727384752%_
                                          (##car _%$%tl384726384749%_))
                                         (_%$%tl384728384754%_
                                          (##cdr _%$%tl384726384749%_)))
                                     (let* ((_%id384757%_ _%$%hd384727384752%_)
                                            (_%shape384759%_
                                             _%$%tl384728384754%_))
                                       (declare (not safe))
                                       (_%$%K384724384744%_
                                        _%shape384759%_
                                        _%id384757%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else384722384738%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else384722384738%_))))
                         (let ()
                           (declare (not safe))
                           (_%$%else384722384738%_))))))
                (__tmp393928
                 (##unchecked-structure-ref _%self384650%_ '1 '#f '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     ormap__0
                                                     __tmp393929
                                                     __tmp393928)))
                                                '#f))
                                          '#f))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g384662384675%_
                                       _%$%g384663384678%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g384662384675%_ _%$%g384663384678%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g384662384675%_ _%$%g384663384678%_))))))
        (declare (not safe))
        (_%$%g384661384761%_ _%stx384641%_))))
  (define gxc#template-shape-ref%
    (lambda (_%self384618%_ _%stx384619%_)
      (let ((_%self384628%_ _%self384618%_))
        (gxc#__template-shape-ref% _%self384628%_ _%stx384619%_))))
  (define gxc#__template-shape-annotation%
    (lambda (_%self384402%_ _%stx384403%_)
      (let* ((_%self384412%_ _%self384402%_)
             (_%__stx392638392639%_ _%stx384403%_)
             (_%$%g384425384469%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx392638392639%_)))))
        (let ((_%__kont392640392641%_
               (lambda (_%$%g384427384581%_
                        _%$%g384428384582%_
                        _%$%g384429384583%_
                        _%$%g384430384584%_)
                 (let ((_%$%name384609384611%_
                        (let ()
                          (##fast-call
                           gxc#proof-reference
                           _%$%g384430384584%_))))
                   (if _%$%name384609384611%_
                       (let ((_%name384613%_ _%$%name384609384611%_))
                         (cons (let ((__tmp393930
                                      (##unchecked-structure-ref
                                       _%self384412%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#proof-alias
                                  _%name384613%_
                                  __tmp393930))
                               (cons (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g384429384583%_))
                                     (cons (let ((__tmp393931
                                                  (cons (let ()
                                                          (##fast-call
                                                           gx#datum->syntax__0
                                                           '#f
                                                           '@type))
                                                        (cons _%$%g384427384581%_
                                                              '()))))
                                             (##fast-call
                                              gxc#basic-expression-type-annotation-typedecl
                                              _%stx384403%_
                                              __tmp393931))
                                           '()))))
                       '#f))))
              (_%__kont392642392643%_
               (lambda (_%$%g384455384498%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self384412%_
                    _%$%g384455384498%_)))))
          (let ((_%__match392711392712%_
                 (lambda (_%$%e384456384474%_
                          _%$%hd384457384477%_
                          _%$%tl384458384479%_
                          _%$%e384459384482%_
                          _%$%hd384460384485%_
                          _%$%tl384461384487%_)
                   (if (let () (##fast-call gx#stx-pair? _%$%tl384461384487%_))
                       (let ((_%$%e384462384490%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl384461384487%_))))
                         (let ((_%$%tl384464384495%_
                                (##cdr _%$%e384462384490%_))
                               (_%$%hd384463384493%_
                                (##car _%$%e384462384490%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl384464384495%_))
                               (_%__kont392642392643%_ _%$%hd384463384493%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g384425384469%_)))))
                       (let () (declare (not safe)) (_%$%g384425384469%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx392638392639%_))
                (let ((_%$%e384431384517%_
                       (let () (##fast-call gx#stx-e _%__stx392638392639%_))))
                  (let ((_%$%tl384433384522%_ (##cdr _%$%e384431384517%_))
                        (_%$%hd384432384520%_ (##car _%$%e384431384517%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl384433384522%_))
                        (let ((_%$%e384434384525%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl384433384522%_))))
                          (let ((_%$%tl384436384530%_
                                 (##cdr _%$%e384434384525%_))
                                (_%$%hd384435384528%_
                                 (##car _%$%e384434384525%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd384435384528%_))
                                (let ((_%$%e384437384533%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd384435384528%_))))
                                  (let ((_%$%tl384439384538%_
                                         (##cdr _%$%e384437384533%_))
                                        (_%$%hd384438384536%_
                                         (##car _%$%e384437384533%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd384438384536%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@template-result
                                               _%$%hd384438384536%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl384439384538%_))
                                                (let ((_%$%e384440384541%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl384439384538%_))))
                                                  (let ((_%$%tl384442384546%_
                                                         (##cdr _%$%e384440384541%_))
                                                        (_%$%hd384441384544%_
                                                         (##car _%$%e384440384541%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl384442384546%_))
                                                        (let ((_%$%e384443384549%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl384442384546%_))))
                  (let ((_%$%tl384445384554%_ (##cdr _%$%e384443384549%_))
                        (_%$%hd384444384552%_ (##car _%$%e384443384549%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl384445384554%_))
                        (let ((_%$%e384446384557%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl384445384554%_))))
                          (let ((_%$%tl384448384562%_
                                 (##cdr _%$%e384446384557%_))
                                (_%$%hd384447384560%_
                                 (##car _%$%e384446384557%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl384448384562%_))
                                (let ((_%$%e384449384565%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl384448384562%_))))
                                  (let ((_%$%tl384451384570%_
                                         (##cdr _%$%e384449384565%_))
                                        (_%$%hd384450384568%_
                                         (##car _%$%e384449384565%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl384451384570%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl384436384530%_))
                                            (let ((_%$%e384452384573%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl384436384530%_))))
                                              (let ((_%$%tl384454384578%_
                                                     (##cdr _%$%e384452384573%_))
                                                    (_%$%hd384453384576%_
                                                     (##car _%$%e384452384573%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl384454384578%_))
                                                    (_%__kont392640392641%_
                                                     _%$%hd384450384568%_
                                                     _%$%hd384447384560%_
                                                     _%$%hd384444384552%_
                                                     _%$%hd384441384544%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g384425384469%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g384425384469%_)))
                                        (_%__match392711392712%_
                                         _%$%e384431384517%_
                                         _%$%hd384432384520%_
                                         _%$%tl384433384522%_
                                         _%$%e384434384525%_
                                         _%$%hd384435384528%_
                                         _%$%tl384436384530%_))))
                                (_%__match392711392712%_
                                 _%$%e384431384517%_
                                 _%$%hd384432384520%_
                                 _%$%tl384433384522%_
                                 _%$%e384434384525%_
                                 _%$%hd384435384528%_
                                 _%$%tl384436384530%_))))
                        (_%__match392711392712%_
                         _%$%e384431384517%_
                         _%$%hd384432384520%_
                         _%$%tl384433384522%_
                         _%$%e384434384525%_
                         _%$%hd384435384528%_
                         _%$%tl384436384530%_))))
                (_%__match392711392712%_
                 _%$%e384431384517%_
                 _%$%hd384432384520%_
                 _%$%tl384433384522%_
                 _%$%e384434384525%_
                 _%$%hd384435384528%_
                 _%$%tl384436384530%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match392711392712%_
                                                 _%$%e384431384517%_
                                                 _%$%hd384432384520%_
                                                 _%$%tl384433384522%_
                                                 _%$%e384434384525%_
                                                 _%$%hd384435384528%_
                                                 _%$%tl384436384530%_))
                                            (_%__match392711392712%_
                                             _%$%e384431384517%_
                                             _%$%hd384432384520%_
                                             _%$%tl384433384522%_
                                             _%$%e384434384525%_
                                             _%$%hd384435384528%_
                                             _%$%tl384436384530%_))
                                        (_%__match392711392712%_
                                         _%$%e384431384517%_
                                         _%$%hd384432384520%_
                                         _%$%tl384433384522%_
                                         _%$%e384434384525%_
                                         _%$%hd384435384528%_
                                         _%$%tl384436384530%_))))
                                (_%__match392711392712%_
                                 _%$%e384431384517%_
                                 _%$%hd384432384520%_
                                 _%$%tl384433384522%_
                                 _%$%e384434384525%_
                                 _%$%hd384435384528%_
                                 _%$%tl384436384530%_))))
                        (let () (declare (not safe)) (_%$%g384425384469%_)))))
                (let () (declare (not safe)) (_%$%g384425384469%_))))))))
  (define gxc#template-shape-annotation%
    (lambda (_%self384380%_ _%stx384381%_)
      (let ((_%self384390%_ _%self384380%_))
        (gxc#__template-shape-annotation% _%self384390%_ _%stx384381%_))))
  (define gxc#template-shape-call%
    (lambda (_%self384140%_ _%stx384141%_)
      (let* ((_%__stx392748392749%_ _%stx384141%_)
             (_%$%g384144384164%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx392748392749%_)))))
        (let ((_%__kont392750392751%_
               (lambda (_%$%g384146384208%_ _%$%g384147384209%_)
                 (let* ((_%name384227%_
                         (let ()
                           (##fast-call
                            gxc#proof-operator
                            _%$%g384147384209%_)))
                        (_%projection384229%_
                         (let ()
                           (##fast-call
                            gxc#product-declaration
                            'product-projection
                            _%name384227%_))))
                   (if (or _%projection384229%_
                           (let ()
                             (##fast-call
                              gxc#product-declaration
                              'product-builder
                              _%name384227%_)))
                       (let* ((_%args384235%_ _%$%g384146384208%_)
                              (_%shapes384241%_
                               (map (lambda (_%$%g384236384238%_)
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__1
                                         _%self384140%_
                                         _%$%g384236384238%_)))
                                    _%args384235%_))
                              (_%source384243%_
                               (let ()
                                 (##fast-call
                                  find
                                  identity
                                  _%shapes384241%_))))
                         (letrec ((_%same-source?384246%_
                                   (lambda (_%shape384372%_)
                                     (let ((_%$e384374%_
                                            (not _%shape384372%_)))
                                       (if _%$e384374%_
                                           _%$e384374%_
                                           (if (eq? (car _%shape384372%_)
                                                    (car _%source384243%_))
                                               (eq? (cadr _%shape384372%_)
                                                    (cadr _%source384243%_))
                                               '#f))))))
                           (if _%source384243%_
                               (if (let ()
                                     (##fast-call
                                      andmap__0
                                      _%same-source?384246%_
                                      _%shapes384241%_))
                                   (let ((_%types384297%_
                                          (map (lambda (_%arg384248%_
                                                        _%shape384249%_)
                                                 (cons _%arg384248%_
                                                       (if _%shape384249%_
                                                           (caddr _%shape384249%_)
                                                           (let* ((_%__stx392722392723%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%arg384248%_)
                          (_%$%g384252384264%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx392722392723%_)))))
                     (let ((_%__kont392724392725%_
                            (lambda ()
                              (let ()
                                (##fast-call
                                 gxc#apply-basic-expression-type
                                 _%arg384248%_))))
                           (_%__kont392726392727%_ (lambda () '#f)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx392722392723%_))
                           (let ((_%$%e384254384276%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx392722392723%_))))
                             (let ((_%$%tl384256384281%_
                                    (##cdr _%$%e384254384276%_))
                                   (_%$%hd384255384279%_
                                    (##car _%$%e384254384276%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#identifier?
                                      _%$%hd384255384279%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-eq?
                                          '%#quote
                                          _%$%hd384255384279%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl384256384281%_))
                                           (let ((_%$%e384257384284%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl384256384281%_))))
                                             (let ((_%$%tl384259384289%_
                                                    (##cdr _%$%e384257384284%_))
                                                   (_%$%hd384258384287%_
                                                    (##car _%$%e384257384284%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl384259384289%_))
                                                   (_%__kont392724392725%_)
                                                   (_%__kont392726392727%_))))
                                           (_%__kont392726392727%_))
                                       (_%__kont392726392727%_))
                                   (_%__kont392726392727%_))))
                           (_%__kont392726392727%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%args384235%_
                                               _%shapes384241%_)))
                                     (letrec ((_%operand384299%_
                                               (lambda (_%arg384370%_)
                                                 (let ()
                                                   (##fast-call
                                                    agetq__0
                                                    _%arg384370%_
                                                    _%types384297%_)))))
                                       (let ((_%$%type384300384366%_
                                              (let ((_%$e384302%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#fresh-product-type__%
                                                        _%$%g384147384209%_
                                                        _%args384235%_
                                                        _%operand384299%_))))
                                                (if _%$e384302%_
                                                    _%$e384302%_
                                                    (let ((_%$%_384304384306%_
                                                           _%projection384229%_))
                                                      (if _%$%_384304384306%_
                                                          (let* ((_%_384308%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%_384304384306%_)
                         (_%$%_384309384311%_
                          (##fx= (length _%args384235%_) '1)))
                    (if _%$%_384309384311%_
                        (let* ((_%_384313%_ _%$%_384309384311%_)
                               (_%$%from384314384316%_
                                (let ((__tmp393932 (car _%args384235%_)))
                                  (declare (not safe))
                                  (_%operand384299%_ __tmp393932))))
                          (if _%$%from384314384316%_
                              (let* ((_%from384318%_ _%$%from384314384316%_)
                                     (_%$%product384319384324%_
                                      (let ((_%$e384321%_
                                             (let ()
                                               (##fast-call
                                                gxc#nonempty-spine-type
                                                _%stx384141%_
                                                _%from384318%_))))
                                        (if _%$e384321%_
                                            _%$e384321%_
                                            _%from384318%_))))
                                (if _%$%product384319384324%_
                                    (let* ((_%product384326%_
                                            _%$%product384319384324%_)
                                           (_%$%_384327384329%_
                                            (##structure-instance-of?
                                             _%product384326%_
                                             'gxc#!application::t)))
                                      (if _%$%_384327384329%_
                                          (let* ((_%_384352%_
                                                  _%$%_384327384329%_)
                                                 (_%$%builder384354384356%_
                                                  (let ((__tmp393933
                                                         (car _%projection384229%_)))
                                                    (##fast-call
                                                     gxc#product-declaration
                                                     'product-builder
                                                     __tmp393933))))
                                            (if _%$%builder384354384356%_
                                                (let* ((_%builder384358%_
                                                        _%$%builder384354384356%_)
                                                       (_%$%_384359384361%_
                                                        (eq? (car _%builder384358%_)
                                                             (##structure-ref
                                                              _%product384326%_
                                                              '2
                                                              gxc#!application::t
                                                              '#f))))
                                                  (if _%$%_384359384361%_
                                                      (let ((_%_384363%_
                                                             _%$%_384359384361%_))
                                                        (list-ref
                                                         (##structure-ref
                                                          _%product384326%_
                                                          '4
                                                          gxc#!application::t
                                                          '#f)
                                                         (caddr _%projection384229%_)))
                                                      '#f))
                                                '#f))
                                          '#f))
                                    '#f))
                              '#f))
                        '#f))
                  '#f))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (if _%$%type384300384366%_
                                             (let ((_%type384368%_
                                                    _%$%type384300384366%_))
                                               (cons (car _%source384243%_)
                                                     (cons (cadr _%source384243%_)
                                                           (cons _%type384368%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '#f))))
                                   '#f)
                               '#f)))
                       '#f))))
              (_%__kont392752392753%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx392748392749%_))
              (let ((_%$%e384148384176%_
                     (let () (##fast-call gx#stx-e _%__stx392748392749%_))))
                (let ((_%$%tl384150384181%_ (##cdr _%$%e384148384176%_))
                      (_%$%hd384149384179%_ (##car _%$%e384148384176%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl384150384181%_))
                      (let ((_%$%e384151384184%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl384150384181%_))))
                        (let ((_%$%tl384153384189%_
                               (##cdr _%$%e384151384184%_))
                              (_%$%hd384152384187%_
                               (##car _%$%e384151384184%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd384152384187%_))
                              (let ((_%$%e384154384192%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd384152384187%_))))
                                (let ((_%$%tl384156384197%_
                                       (##cdr _%$%e384154384192%_))
                                      (_%$%hd384155384195%_
                                       (##car _%$%e384154384192%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd384155384195%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd384155384195%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl384156384197%_))
                                              (let ((_%$%e384157384200%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl384156384197%_))))
                                                (let ((_%$%tl384159384205%_
                                                       (##cdr _%$%e384157384200%_))
                                                      (_%$%hd384158384203%_
                                                       (##car _%$%e384157384200%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl384159384205%_))
                                                      (_%__kont392750392751%_
                                                       _%$%tl384153384189%_
                                                       _%$%hd384158384203%_)
                                                      (_%__kont392752392753%_))))
                                              (_%__kont392752392753%_))
                                          (_%__kont392752392753%_))
                                      (_%__kont392752392753%_))))
                              (_%__kont392752392753%_))))
                      (_%__kont392752392753%_))))
              (_%__kont392752392753%_))))))
  (define gxc#structural-value-matches?
    (lambda (_%expr384100%_ _%actual384101%_ _%target384102%_)
      (if (eq? (##structure-ref _%target384102%_ '1 gxc#!type::t '#f) 't)
          '#t
          (if (let ()
                (##fast-call
                 gxc#!invariant-argument=?
                 _%actual384101%_
                 _%target384102%_))
              '#t
              (if (##structure-instance-of? _%actual384101%_ 'gxc#!union::t)
                  (let ((__tmp393935
                         (lambda (_%$%g384106384108%_)
                           (gxc#structural-value-matches?
                            _%expr384100%_
                            _%$%g384106384108%_
                            _%target384102%_)))
                        (__tmp393934
                         (##unchecked-structure-ref
                          _%actual384101%_
                          '2
                          '#f
                          '#f)))
                    (##fast-call andmap__0 __tmp393935 __tmp393934))
                  (if (##structure-instance-of?
                       _%target384102%_
                       'gxc#!nullable::t)
                      (let ((_%$e384112%_
                             (if (##structure-instance-of?
                                  _%actual384101%_
                                  'gxc#!class::t)
                                 (eq? (##unchecked-structure-ref
                                       _%actual384101%_
                                       '1
                                       '#f
                                       '#f)
                                      'false)
                                 '#f)))
                        (if _%$e384112%_
                            _%$e384112%_
                            (gxc#structural-value-matches?
                             _%expr384100%_
                             _%actual384101%_
                             (##unchecked-structure-ref
                              _%target384102%_
                              '2
                              '#f
                              '#f))))
                      (if (##structure-instance-of?
                           _%target384102%_
                           'gxc#!application::t)
                          (let* ((_%family384116%_
                                  (##unchecked-structure-ref
                                   _%target384102%_
                                   '2
                                   '#f
                                   '#f))
                                 (_%$e384118%_
                                  (let ()
                                    (##fast-call
                                     gxc#!application-view
                                     _%actual384101%_
                                     _%family384116%_))))
                            (if _%$e384118%_
                                (let ((_%view384121%_ _%$e384118%_))
                                  (let ((__tmp393938
                                         (lambda (_%$%g384122384125%_
                                                  _%$%g384123384127%_)
                                           (gxc#structural-value-matches?
                                            _%expr384100%_
                                            _%$%g384122384125%_
                                            _%$%g384123384127%_)))
                                        (__tmp393937
                                         (##unchecked-structure-ref
                                          _%view384121%_
                                          '4
                                          '#f
                                          '#f))
                                        (__tmp393936
                                         (##unchecked-structure-ref
                                          _%target384102%_
                                          '4
                                          '#f
                                          '#f)))
                                    (##fast-call
                                     andmap__1
                                     __tmp393938
                                     __tmp393937
                                     __tmp393936)))
                                (let ((_%$e384130%_
                                       (let ()
                                         (##fast-call
                                          gxc#structural-rule
                                          _%family384116%_
                                          'spine-shape))))
                                  (if _%$e384130%_
                                      (let* ((_%shape384133%_ _%$e384130%_)
                                             (_%$e384135%_
                                              (if (##structure-instance-of?
                                                   _%actual384101%_
                                                   'gxc#!class::t)
                                                  (let ((__tmp393939
                                                         (let ((__tmp393940
                                                                (caddr _%shape384133%_)))
                                                           (##fast-call
                                                            gxc#optimizer-resolve-class
                                                            _%expr384100%_
                                                            __tmp393940))))
                                                    (##fast-call
                                                     gxc#!type-subtype?
                                                     _%actual384101%_
                                                     __tmp393939))
                                                  '#f)))
                                        (if _%$e384135%_
                                            _%$e384135%_
                                            (if (##structure-instance-of?
                                                 _%actual384101%_
                                                 'gxc#!application::t)
                                                (if (eq? (##unchecked-structure-ref
                                                          _%actual384101%_
                                                          '2
                                                          '#f
                                                          '#f)
                                                         (car _%shape384133%_))
                                                    (gxc#structural-value-matches?
                                                     _%expr384100%_
                                                     _%actual384101%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#nonempty-spine-type
                                                        _%expr384100%_
                                                        _%target384102%_)))
                                                    '#f)
                                                '#f)))
                                      '#f))))
                          '#f)))))))
  (define gxc#__bind-rhs
    (lambda (_%self383036%_ _%id383037%_ _%rhs383038%_ _%facts383039%_)
      (let ((_%self383048%_ _%self383036%_))
        (letrec ((_%bind-length383060%_
                  (lambda (_%family384095%_
                           _%container384096%_
                           _%result384097%_
                           _%facts384098%_)
                    (let ((__tmp393943
                           (cons 'extent
                                 (cons _%container384096%_
                                       (cons _%result384097%_ '()))))
                          (__tmp393941
                           (let ((__tmp393942
                                  (cons (##direct-structure-ref
                                         _%family384095%_
                                         '2
                                         gxc#indexed-family::t
                                         '#f)
                                        (cons _%container384096%_ '()))))
                             (##fast-call
                              gxc#observe
                              __tmp393942
                              _%rhs383038%_
                              _%facts384098%_))))
                      (##fast-call
                       gxc#observe
                       __tmp393943
                       _%rhs383038%_
                       __tmp393941)))))
          (if (let () (##fast-call gxc#mutable-binding? _%id383037%_))
              _%facts383039%_
              (let ((_%name383062%_
                     (let ()
                       (##fast-call gxc#identifier-symbol _%id383037%_))))
                (let _%loop383064%_ ((_%expr383066%_ _%rhs383038%_))
                  (let* ((_%__stx392786392787%_ _%expr383066%_)
                         (_%$%g383071383125%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx392786392787%_)))))
                    (let ((_%__kont392788392789%_
                           (lambda (_%$%g383073383385%_
                                    _%$%g383074383386%_
                                    _%$%g383075383387%_)
                             (let ((_%$%owner383409383411%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-reference
                                       _%$%g383075383387%_))))
                               (if _%$%owner383409383411%_
                                   (let ((_%owner383413%_
                                          _%$%owner383409383411%_))
                                     (set! _%facts383039%_
                                           (let ((__tmp393944
                                                  (cons 'template-input
                                                        (cons (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#proof-alias
                         _%owner383413%_
                         _%facts383039%_))
                      (cons (let () (##fast-call gx#stx-e _%$%g383074383386%_))
                            (cons (let ()
                                    (##fast-call gx#stx-e _%$%g383073383385%_))
                                  (cons _%name383062%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (##fast-call
                                              gxc#observe
                                              __tmp393944
                                              _%rhs383038%_
                                              _%facts383039%_))))
                                   '#f))))
                          (_%__kont392790392791%_
                           (lambda (_%$%g383097383311%_)
                             (let ()
                               (declare (not safe))
                               (_%loop383064%_ _%$%g383097383311%_))))
                          (_%__kont392792392793%_
                           (lambda (_%$%g383107383169%_ _%$%g383108383170%_)
                             (let ((_%$%op383191383193%_
                                    (let ()
                                      (##fast-call
                                       gxc#proof-reference
                                       _%$%g383107383169%_))))
                               (if _%$%op383191383193%_
                                   (let* ((_%op383195%_ _%$%op383191383193%_)
                                          (_%source383197%_
                                           (let ()
                                             (##fast-call
                                              gxc#proof-alias
                                              _%op383195%_
                                              _%facts383039%_))))
                                     (for-each
                                      (lambda (_%p383199%_)
                                        (let* ((_%$%g383200383220%_
                                                (##direct-structure-ref
                                                 _%p383199%_
                                                 '1
                                                 gxc#inference-proof::t
                                                 '#f))
                                               (_%$%else383202383228%_
                                                (lambda () '#!void))
                                               (_%$%K383204383236%_
                                                (lambda (_%id383231%_
                                                         _%index383232%_
                                                         _%family383233%_
                                                         _%owner383234%_)
                                                  (if (eq? _%id383231%_
                                                           _%source383197%_)
                                                      (set! _%facts383039%_
                                                            (let ((__tmp393945
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons 'template-input
                                 (cons _%owner383234%_
                                       (cons _%family383233%_
                                             (cons _%index383232%_
                                                   (cons _%name383062%_
                                                         '())))))))
                      (##fast-call
                       gxc#observe
                       __tmp393945
                       _%rhs383038%_
                       _%facts383039%_)))
              '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (if (pair? _%$%g383200383220%_)
                                              (let ((_%$%hd383205383239%_
                                                     (##car _%$%g383200383220%_))
                                                    (_%$%tl383206383241%_
                                                     (##cdr _%$%g383200383220%_)))
                                                (if (##eq? _%$%hd383205383239%_
                                                           'template-input)
                                                    (if (pair? _%$%tl383206383241%_)
                                                        (let ((_%$%hd383207383244%_
                                                               (##car _%$%tl383206383241%_))
                                                              (_%$%tl383208383246%_
                                                               (##cdr _%$%tl383206383241%_)))
                                                          (let ((_%owner383249%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd383207383244%_))
                    (if (pair? _%$%tl383208383246%_)
                        (let ((_%$%hd383209383251%_
                               (##car _%$%tl383208383246%_))
                              (_%$%tl383210383253%_
                               (##cdr _%$%tl383208383246%_)))
                          (let ((_%family383256%_ _%$%hd383209383251%_))
                            (if (pair? _%$%tl383210383253%_)
                                (let ((_%$%hd383211383258%_
                                       (##car _%$%tl383210383253%_))
                                      (_%$%tl383212383260%_
                                       (##cdr _%$%tl383210383253%_)))
                                  (if (pair? _%$%hd383211383258%_)
                                      (let ((_%$%hd383215383263%_
                                             (##car _%$%hd383211383258%_))
                                            (_%$%tl383216383265%_
                                             (##cdr _%$%hd383211383258%_)))
                                        (if (##eq? _%$%hd383215383263%_
                                                   'result:)
                                            (if (pair? _%$%tl383216383265%_)
                                                (let ((_%$%hd383217383268%_
                                                       (##car _%$%tl383216383265%_))
                                                      (_%$%tl383218383270%_
                                                       (##cdr _%$%tl383216383265%_)))
                                                  (let ((_%index383273%_
                                                         _%$%hd383217383268%_))
                                                    (if (null? _%$%tl383218383270%_)
                                                        (if (pair? _%$%tl383212383260%_)
                                                            (let ((_%$%hd383213383275%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##car _%$%tl383212383260%_))
                          (_%$%tl383214383277%_ (##cdr _%$%tl383212383260%_)))
                      (let ((_%id383280%_ _%$%hd383213383275%_))
                        (if (null? _%$%tl383214383277%_)
                            (let ()
                              (declare (not safe))
                              (_%$%K383204383236%_
                               _%id383280%_
                               _%index383273%_
                               _%family383256%_
                               _%owner383249%_))
                            '#!void)))
                    '#!void)
                '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#!void)
                                            '#!void))
                                      '#!void))
                                '#!void)))
                        '#!void)))
                '#!void)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void))
                                              '#!void)))
                                      _%facts383039%_))
                                   '#f))))
                          (_%__kont392794392795%_ (lambda () '#!void)))
                      (let* ((_%__match392901392902%_
                              (lambda (_%$%e383109383137%_
                                       _%$%hd383110383140%_
                                       _%$%tl383111383142%_
                                       _%$%e383112383145%_
                                       _%$%hd383113383148%_
                                       _%$%tl383114383150%_
                                       _%$%e383115383153%_
                                       _%$%hd383116383156%_
                                       _%$%tl383117383158%_
                                       _%$%e383118383161%_
                                       _%$%hd383119383164%_
                                       _%$%tl383120383166%_)
                                (let ((_%$%g383107383169%_
                                       _%$%hd383119383164%_)
                                      (_%$%g383108383170%_
                                       _%$%hd383110383140%_))
                                  (if (and (pair? _%facts383039%_)
                                           (memq (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%g383108383170%_))
                                                 '(%#call %#call-unchecked)))
                                      (_%__kont392792392793%_
                                       _%$%g383107383169%_
                                       _%$%g383108383170%_)
                                      (_%__kont392794392795%_)))))
                             (_%__match392883392884%_
                              (lambda (_%$%e383109383137%_
                                       _%$%hd383110383140%_
                                       _%$%tl383111383142%_
                                       _%$%e383112383145%_
                                       _%$%hd383113383148%_
                                       _%$%tl383114383150%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd383113383148%_))
                                    (let ((_%$%e383115383153%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd383113383148%_))))
                                      (let ((_%$%tl383117383158%_
                                             (##cdr _%$%e383115383153%_))
                                            (_%$%hd383116383156%_
                                             (##car _%$%e383115383153%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd383116383156%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd383116383156%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl383117383158%_))
                                                    (let ((_%$%e383118383161%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl383117383158%_))))
                                                      (let ((_%$%tl383120383166%_
                                                             (##cdr _%$%e383118383161%_))
                                                            (_%$%hd383119383164%_
                                                             (##car _%$%e383118383161%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl383120383166%_))
                                                            (_%__match392901392902%_
                                                             _%$%e383109383137%_
                                                             _%$%hd383110383140%_
                                                             _%$%tl383111383142%_
                                                             _%$%e383112383145%_
                                                             _%$%hd383113383148%_
                                                             _%$%tl383114383150%_
                                                             _%$%e383115383153%_
                                                             _%$%hd383116383156%_
                                                             _%$%tl383117383158%_
                                                             _%$%e383118383161%_
                                                             _%$%hd383119383164%_
                                                             _%$%tl383120383166%_)
                                                            (_%__kont392794392795%_))))
                                                    (_%__kont392794392795%_))
                                                (_%__kont392794392795%_))
                                            (_%__kont392794392795%_))))
                                    (_%__kont392794392795%_))))
                             (_%__match392877392878%_
                              (lambda (_%$%e383109383137%_
                                       _%$%hd383110383140%_
                                       _%$%tl383111383142%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl383111383142%_))
                                    (let ((_%$%e383112383145%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl383111383142%_))))
                                      (let ((_%$%tl383114383150%_
                                             (##cdr _%$%e383112383145%_))
                                            (_%$%hd383113383148%_
                                             (##car _%$%e383112383145%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd383113383148%_))
                                            (let ((_%$%e383115383153%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd383113383148%_))))
                                              (let ((_%$%tl383117383158%_
                                                     (##cdr _%$%e383115383153%_))
                                                    (_%$%hd383116383156%_
                                                     (##car _%$%e383115383153%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd383116383156%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#ref
                                                           _%$%hd383116383156%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl383117383158%_))
                                                            (let ((_%$%e383118383161%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl383117383158%_))))
                      (let ((_%$%tl383120383166%_ (##cdr _%$%e383118383161%_))
                            (_%$%hd383119383164%_ (##car _%$%e383118383161%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl383120383166%_))
                            (_%__match392901392902%_
                             _%$%e383109383137%_
                             _%$%hd383110383140%_
                             _%$%tl383111383142%_
                             _%$%e383112383145%_
                             _%$%hd383113383148%_
                             _%$%tl383114383150%_
                             _%$%e383115383153%_
                             _%$%hd383116383156%_
                             _%$%tl383117383158%_
                             _%$%e383118383161%_
                             _%$%hd383119383164%_
                             _%$%tl383120383166%_)
                            (_%__kont392794392795%_))))
                    (_%__kont392794392795%_))
                (_%__kont392794392795%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont392794392795%_))))
                                            (_%__kont392794392795%_))))
                                    (_%__kont392794392795%_))))
                             (_%__match392863392864%_
                              (lambda (_%$%e383098383287%_
                                       _%$%hd383099383290%_
                                       _%$%tl383100383292%_
                                       _%$%e383101383295%_
                                       _%$%hd383102383298%_
                                       _%$%tl383103383300%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl383103383300%_))
                                    (let ((_%$%e383104383303%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl383103383300%_))))
                                      (let ((_%$%tl383106383308%_
                                             (##cdr _%$%e383104383303%_))
                                            (_%$%hd383105383306%_
                                             (##car _%$%e383104383303%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl383106383308%_))
                                            (_%__kont392790392791%_
                                             _%$%hd383105383306%_)
                                            (_%__match392883392884%_
                                             _%$%e383098383287%_
                                             _%$%hd383099383290%_
                                             _%$%tl383100383292%_
                                             _%$%e383101383295%_
                                             _%$%hd383102383298%_
                                             _%$%tl383103383300%_))))
                                    (_%__match392883392884%_
                                     _%$%e383098383287%_
                                     _%$%hd383099383290%_
                                     _%$%tl383100383292%_
                                     _%$%e383101383295%_
                                     _%$%hd383102383298%_
                                     _%$%tl383103383300%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx392786392787%_))
                            (let ((_%$%e383076383329%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx392786392787%_))))
                              (let ((_%$%tl383078383334%_
                                     (##cdr _%$%e383076383329%_))
                                    (_%$%hd383077383332%_
                                     (##car _%$%e383076383329%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd383077383332%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#begin-annotation
                                           _%$%hd383077383332%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl383078383334%_))
                                            (let ((_%$%e383079383337%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl383078383334%_))))
                                              (let ((_%$%tl383081383342%_
                                                     (##cdr _%$%e383079383337%_))
                                                    (_%$%hd383080383340%_
                                                     (##car _%$%e383079383337%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd383080383340%_))
                                                    (let ((_%$%e383082383345%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd383080383340%_))))
                                                      (let ((_%$%tl383084383350%_
                                                             (##cdr _%$%e383082383345%_))
                                                            (_%$%hd383083383348%_
                                                             (##car _%$%e383082383345%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd383083383348%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '@template-result
                           _%$%hd383083383348%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl383084383350%_))
                            (let ((_%$%e383085383353%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl383084383350%_))))
                              (let ((_%$%tl383087383358%_
                                     (##cdr _%$%e383085383353%_))
                                    (_%$%hd383086383356%_
                                     (##car _%$%e383085383353%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl383087383358%_))
                                    (let ((_%$%e383088383361%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl383087383358%_))))
                                      (let ((_%$%tl383090383366%_
                                             (##cdr _%$%e383088383361%_))
                                            (_%$%hd383089383364%_
                                             (##car _%$%e383088383361%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl383090383366%_))
                                            (let ((_%$%e383091383369%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl383090383366%_))))
                                              (let ((_%$%tl383093383374%_
                                                     (##cdr _%$%e383091383369%_))
                                                    (_%$%hd383092383372%_
                                                     (##car _%$%e383091383369%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl383081383342%_))
                                                    (let ((_%$%e383094383377%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl383081383342%_))))
                                                      (let ((_%$%tl383096383382%_
                                                             (##cdr _%$%e383094383377%_))
                                                            (_%$%hd383095383380%_
                                                             (##car _%$%e383094383377%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl383096383382%_))
                                                            (_%__kont392788392789%_
                                                             _%$%hd383092383372%_
                                                             _%$%hd383089383364%_
                                                             _%$%hd383086383356%_)
                                                            (_%__kont392794392795%_))))
                                                    (_%__kont392794392795%_))))
                                            (_%__match392863392864%_
                                             _%$%e383076383329%_
                                             _%$%hd383077383332%_
                                             _%$%tl383078383334%_
                                             _%$%e383079383337%_
                                             _%$%hd383080383340%_
                                             _%$%tl383081383342%_))))
                                    (_%__match392863392864%_
                                     _%$%e383076383329%_
                                     _%$%hd383077383332%_
                                     _%$%tl383078383334%_
                                     _%$%e383079383337%_
                                     _%$%hd383080383340%_
                                     _%$%tl383081383342%_))))
                            (_%__match392863392864%_
                             _%$%e383076383329%_
                             _%$%hd383077383332%_
                             _%$%tl383078383334%_
                             _%$%e383079383337%_
                             _%$%hd383080383340%_
                             _%$%tl383081383342%_))
                        (_%__match392863392864%_
                         _%$%e383076383329%_
                         _%$%hd383077383332%_
                         _%$%tl383078383334%_
                         _%$%e383079383337%_
                         _%$%hd383080383340%_
                         _%$%tl383081383342%_))
                    (_%__match392863392864%_
                     _%$%e383076383329%_
                     _%$%hd383077383332%_
                     _%$%tl383078383334%_
                     _%$%e383079383337%_
                     _%$%hd383080383340%_
                     _%$%tl383081383342%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match392863392864%_
                                                     _%$%e383076383329%_
                                                     _%$%hd383077383332%_
                                                     _%$%tl383078383334%_
                                                     _%$%e383079383337%_
                                                     _%$%hd383080383340%_
                                                     _%$%tl383081383342%_))))
                                            (_%__kont392794392795%_))
                                        (_%__match392877392878%_
                                         _%$%e383076383329%_
                                         _%$%hd383077383332%_
                                         _%$%tl383078383334%_))
                                    (_%__match392877392878%_
                                     _%$%e383076383329%_
                                     _%$%hd383077383332%_
                                     _%$%tl383078383334%_))))
                            (_%__kont392794392795%_))))))
                (let ((_%$%shape383417383419%_
                       (gxc#apply-template-shape__%
                        '#f
                        _%facts383039%_
                        _%rhs383038%_)))
                  (if _%$%shape383417383419%_
                      (let ((_%shape383421%_ _%$%shape383417383419%_))
                        (set! _%facts383039%_
                              (let ((__tmp393946
                                     (cons 'template-shape
                                           (cons _%name383062%_
                                                 _%shape383421%_))))
                                (##fast-call
                                 gxc#observe
                                 __tmp393946
                                 _%rhs383038%_
                                 _%facts383039%_))))
                      '#f))
                (let* ((_%__stx392904392905%_ _%rhs383038%_)
                       (_%$%g383424383437%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx392904392905%_)))))
                  (let ((_%__kont392906392907%_
                         (lambda (_%$%g383426383465%_)
                           (let ((_%n383477%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%g383426383465%_))))
                             (set! _%facts383039%_
                                   (let ((__tmp393953
                                          (cons 'integer-literal
                                                (cons _%name383062%_
                                                      (cons _%n383477%_ '()))))
                                         (__tmp393947
                                          (let ((__tmp393952
                                                 (cons 'exact-integer
                                                       (cons _%name383062%_
                                                             '())))
                                                (__tmp393948
                                                 (let ((__tmp393951
                                                        (cons 'at-most
                                                              (cons _%name383062%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%n383477%_ '()))))
               (__tmp393949
                (let ((__tmp393950
                       (cons 'at-most
                             (cons _%n383477%_ (cons _%name383062%_ '())))))
                  (##fast-call
                   gxc#observe
                   __tmp393950
                   _%rhs383038%_
                   _%facts383039%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#observe
                                                    __tmp393951
                                                    _%rhs383038%_
                                                    __tmp393949))))
                                            (##fast-call
                                             gxc#observe
                                             __tmp393952
                                             _%rhs383038%_
                                             __tmp393948))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp393953
                                      _%rhs383038%_
                                      __tmp393947))))))
                        (_%__kont392908392909%_ (lambda () '#!void)))
                    (let ((_%__match392927392928%_
                           (lambda (_%$%e383427383449%_
                                    _%$%hd383428383452%_
                                    _%$%tl383429383454%_
                                    _%$%e383430383457%_
                                    _%$%hd383431383460%_
                                    _%$%tl383432383462%_)
                             (let ((_%$%g383426383465%_ _%$%hd383431383460%_))
                               (if (exact-integer?
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g383426383465%_)))
                                   (_%__kont392906392907%_ _%$%g383426383465%_)
                                   (_%__kont392908392909%_))))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx392904392905%_))
                          (let ((_%$%e383427383449%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx392904392905%_))))
                            (let ((_%$%tl383429383454%_
                                   (##cdr _%$%e383427383449%_))
                                  (_%$%hd383428383452%_
                                   (##car _%$%e383427383449%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd383428383452%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#quote
                                         _%$%hd383428383452%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl383429383454%_))
                                          (let ((_%$%e383430383457%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl383429383454%_))))
                                            (let ((_%$%tl383432383462%_
                                                   (##cdr _%$%e383430383457%_))
                                                  (_%$%hd383431383460%_
                                                   (##car _%$%e383430383457%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl383432383462%_))
                                                  (_%__match392927392928%_
                                                   _%$%e383427383449%_
                                                   _%$%hd383428383452%_
                                                   _%$%tl383429383454%_
                                                   _%$%e383430383457%_
                                                   _%$%hd383431383460%_
                                                   _%$%tl383432383462%_)
                                                  (_%__kont392908392909%_))))
                                          (_%__kont392908392909%_))
                                      (_%__kont392908392909%_))
                                  (_%__kont392908392909%_))))
                          (_%__kont392908392909%_)))))
                (for-each
                 (lambda (_%pred383482%_)
                   (set! _%facts383039%_
                         (let ((__tmp393954
                                (cons 'true
                                      (cons _%pred383482%_
                                            (cons _%name383062%_ '())))))
                           (##fast-call
                            gxc#observe
                            __tmp393954
                            _%rhs383038%_
                            _%facts383039%_))))
                 (let ((_%$e383484%_
                        (let ((__tmp393955
                               (let ()
                                 (##fast-call
                                  unchecked-slot-ref
                                  _%self383048%_
                                  'nominal-predicates))))
                          (declare (not safe))
                          (__tmp393955 _%rhs383038%_))))
                   (if _%$e383484%_ _%$e383484%_ '())))
                (let ((_%$%pred383486383502%_
                       (let* ((_%stx383488%_ _%rhs383038%_)
                              (_%results383491%_
                               (##unchecked-structure-ref
                                (let ()
                                  (##fast-call
                                   unchecked-slot-ref
                                   _%self383048%_
                                   'indexed))
                                '4
                                '#f
                                '#f))
                              (_%results383495%_ _%results383491%_))
                         (##fast-call
                          gxc#__apply-result-predicate__%
                          '#f
                          _%results383495%_
                          _%stx383488%_))))
                  (if _%$%pred383486383502%_
                      (let ((_%pred383504%_ _%$%pred383486383502%_))
                        (set! _%facts383039%_
                              (let* ((_%self383506%_ _%self383048%_)
                                     (_%pred383509%_ _%pred383504%_)
                                     (_%name383512%_ _%name383062%_)
                                     (_%source383515%_ _%rhs383038%_)
                                     (_%facts383518%_ _%facts383039%_)
                                     (_%self383522%_ _%self383506%_))
                                (gxc#__observe-predicate
                                 _%self383522%_
                                 _%pred383509%_
                                 _%name383512%_
                                 _%source383515%_
                                 _%facts383518%_))))
                      '#f))
                (set! _%facts383039%_
                      (let* ((_%self383534%_ _%self383048%_)
                             (_%name383537%_ _%name383062%_)
                             (_%rhs383540%_ _%rhs383038%_)
                             (_%facts383543%_ _%facts383039%_)
                             (_%self383547%_ _%self383534%_))
                        (gxc#__observe-call-result
                         _%self383547%_
                         _%name383537%_
                         _%rhs383540%_
                         _%facts383543%_)))
                (if (pair? _%facts383039%_)
                    (let ((_%$%source383555383557%_
                           (let ()
                             (##fast-call
                              gxc#proof-result-reference
                              _%rhs383038%_))))
                      (if _%$%source383555383557%_
                          (let ((_%source383559%_ _%$%source383555383557%_))
                            (set! _%facts383039%_
                                  (let ((__tmp393956
                                         (cons 'alias
                                               (cons _%name383062%_
                                                     (cons (let ()
                                                             (##fast-call
                                                              gxc#proof-alias
                                                              _%source383559%_
                                                              _%facts383039%_))
                                                           '())))))
                                    (##fast-call
                                     gxc#observe
                                     __tmp393956
                                     _%rhs383038%_
                                     _%facts383039%_))))
                          '#f))
                    '#!void)
                (let* ((_%__stx392930392931%_ _%rhs383038%_)
                       (_%$%g383562383583%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx392930392931%_)))))
                  (let ((_%__kont392932392933%_
                         (lambda ()
                           (let ((_%$%binding383636383638%_
                                  (let ()
                                    (##fast-call
                                     gxc#compile-resolve-identifier
                                     _%id383037%_))))
                             (if _%$%binding383636383638%_
                                 (let* ((_%binding383656%_
                                         _%$%binding383636383638%_)
                                        (_%$%props383658383660%_
                                         (##unchecked-structure-ref
                                          _%binding383656%_
                                          '4
                                          '#f
                                          '#f)))
                                   (if _%$%props383658383660%_
                                       (let* ((_%props383662%_
                                               _%$%props383658383660%_)
                                              (_%$%meta383663383665%_
                                               (let ()
                                                 (##fast-call
                                                  pgetq__0
                                                  'erased-type:
                                                  _%props383662%_))))
                                         (if _%$%meta383663383665%_
                                             (let* ((_%meta383667%_
                                                     _%$%meta383663383665%_)
                                                    (_%$%_383668383670%_
                                                     (not (let ()
                                                            (##fast-call
                                                             pgetq__0
                                                             'volatile:
                                                             _%props383662%_)))))
                                               (if _%$%_383668383670%_
                                                   (let* ((_%_383672%_
                                                           _%$%_383668383670%_)
                                                          (_%$%shape383673383675%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#optimizer-admit-type
                                                              _%id383037%_
                                                              _%meta383667%_))))
                                                     (if _%$%shape383673383675%_
                                                         (let ((_%shape383677%_
                                                                _%$%shape383673383675%_))
                                                           (set! _%facts383039%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ((__tmp393957
                                (cons 'product-shape
                                      (cons (let ()
                                              (##fast-call
                                               gxc#proof-alias
                                               _%name383062%_
                                               _%facts383039%_))
                                            (cons _%shape383677%_
                                                  (cons 'erased: '()))))))
                           (##fast-call
                            gxc#observe
                            __tmp393957
                            _%rhs383038%_
                            _%facts383039%_))))
                 '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f))
                                             '#f))
                                       '#f))
                                 '#f))))
                        (_%__kont392934392935%_ (lambda () '#!void)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%__stx392930392931%_))
                        (let ((_%$%e383564383595%_
                               (let ()
                                 (##fast-call
                                  gx#stx-e
                                  _%__stx392930392931%_))))
                          (let ((_%$%tl383566383600%_
                                 (##cdr _%$%e383564383595%_))
                                (_%$%hd383565383598%_
                                 (##car _%$%e383564383595%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd383565383598%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#begin-annotation
                                       _%$%hd383565383598%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl383566383600%_))
                                        (let ((_%$%e383567383603%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl383566383600%_))))
                                          (let ((_%$%tl383569383608%_
                                                 (##cdr _%$%e383567383603%_))
                                                (_%$%hd383568383606%_
                                                 (##car _%$%e383567383603%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd383568383606%_))
                                                (let ((_%$%e383570383611%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd383568383606%_))))
                                                  (let ((_%$%tl383572383616%_
                                                         (##cdr _%$%e383570383611%_))
                                                        (_%$%hd383571383614%_
                                                         (##car _%$%e383570383611%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd383571383614%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '@type
                                                               _%$%hd383571383614%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl383572383616%_))
                        (let ((_%$%e383573383619%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl383572383616%_))))
                          (let ((_%$%tl383575383624%_
                                 (##cdr _%$%e383573383619%_))
                                (_%$%hd383574383622%_
                                 (##car _%$%e383573383619%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl383575383624%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl383569383608%_))
                                    (let ((_%$%e383576383627%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl383569383608%_))))
                                      (let ((_%$%tl383578383632%_
                                             (##cdr _%$%e383576383627%_))
                                            (_%$%hd383577383630%_
                                             (##car _%$%e383576383627%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl383578383632%_))
                                            (_%__kont392932392933%_)
                                            (_%__kont392934392935%_))))
                                    (_%__kont392934392935%_))
                                (_%__kont392934392935%_))))
                        (_%__kont392934392935%_))
                    (_%__kont392934392935%_))
                (_%__kont392934392935%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont392934392935%_))))
                                        (_%__kont392934392935%_))
                                    (_%__kont392934392935%_))
                                (_%__kont392934392935%_))))
                        (_%__kont392934392935%_))))
                (let ((_%$%type383682383684%_
                       (let ()
                         (##fast-call
                          gxc#optimizer-lookup-type
                          _%name383062%_))))
                  (if _%$%type383682383684%_
                      (let* ((_%type383686%_ _%$%type383682383684%_)
                             (_%$%_383687383727%_
                              (let ((_%$e383689%_
                                     (let ()
                                       (##fast-call
                                        gxc#structural-type?
                                        _%type383686%_))))
                                (if _%$e383689%_
                                    _%$e383689%_
                                    (let* ((_%__stx392980392981%_
                                            _%rhs383038%_)
                                           (_%$%g383693383702%_
                                            (lambda ()
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%__stx392980392981%_)))))
                                      (let ((_%__kont392982392983%_
                                             (lambda () '#t))
                                            (_%__kont392984392985%_
                                             (lambda () '#f)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%__stx392980392981%_))
                                            (let ((_%$%e383695383714%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%__stx392980392981%_))))
                                              (let ((_%$%tl383697383719%_
                                                     (##cdr _%$%e383695383714%_))
                                                    (_%$%hd383696383717%_
                                                     (##car _%$%e383695383714%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd383696383717%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#if
                                                           _%$%hd383696383717%_))
                                                        (_%__kont392982392983%_)
                                                        (_%__kont392984392985%_))
                                                    (_%__kont392984392985%_))))
                                            (_%__kont392984392985%_))))))))
                        (if _%$%_383687383727%_
                            (let* ((_%_383729%_ _%$%_383687383727%_)
                                   (_%$%binding383730383732%_
                                    (let ()
                                      (##fast-call
                                       gxc#compile-resolve-identifier
                                       _%id383037%_))))
                              (if _%$%binding383730383732%_
                                  (let* ((_%binding383739%_
                                          _%$%binding383730383732%_)
                                         (_%$%props383741383746%_
                                          (let ((_%$e383743%_
                                                 (##unchecked-structure-ref
                                                  _%binding383739%_
                                                  '4
                                                  '#f
                                                  '#f)))
                                            (if _%$e383743%_
                                                _%$e383743%_
                                                '()))))
                                    (if _%$%props383741383746%_
                                        (let* ((_%props383748%_
                                                _%$%props383741383746%_)
                                               (_%$%_383749383751%_
                                                (not (let ()
                                                       (##fast-call
                                                        pgetq__0
                                                        'volatile:
                                                        _%props383748%_)))))
                                          (if _%$%_383749383751%_
                                              (let* ((_%_383753%_
                                                      _%$%_383749383751%_)
                                                     (_%$%shape383754383822%_
                                                      (if (let ()
                                                            (##fast-call
                                                             pgetq__0
                                                             'formal:
                                                             _%props383748%_))
                                                          _%type383686%_
                                                          (let* ((_%__stx392998392999%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%rhs383038%_)
                         (_%$%g383757383771%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx392998392999%_)))))
                    (let ((_%__kont393000393001%_
                           (lambda (_%$%g383759383808%_) '#f))
                          (_%__kont393002393003%_
                           (lambda (_%$%g383766383776%_)
                             (gxc#path-operand-type
                              _%self383048%_
                              _%rhs383038%_
                              _%facts383039%_))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx392998392999%_))
                          (let ((_%$%e383760383792%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx392998392999%_))))
                            (let ((_%$%tl383762383797%_
                                   (##cdr _%$%e383760383792%_))
                                  (_%$%hd383761383795%_
                                   (##car _%$%e383760383792%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd383761383795%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd383761383795%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl383762383797%_))
                                          (let ((_%$%e383763383800%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl383762383797%_))))
                                            (let ((_%$%tl383765383805%_
                                                   (##cdr _%$%e383763383800%_))
                                                  (_%$%hd383764383803%_
                                                   (##car _%$%e383763383800%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl383765383805%_))
                                                  (_%__kont393000393001%_
                                                   _%$%hd383764383803%_)
                                                  (_%__kont393002393003%_
                                                   _%__stx392998392999%_))))
                                          (_%__kont393002393003%_
                                           _%__stx392998392999%_))
                                      (_%__kont393002393003%_
                                       _%__stx392998392999%_))
                                  (_%__kont393002393003%_
                                   _%__stx392998392999%_))))
                          (_%__kont393002393003%_ _%__stx392998392999%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if _%$%shape383754383822%_
                                                    (let* ((_%shape383824%_
                                                            _%$%shape383754383822%_)
                                                           (_%$%_383825383827%_
                                                            (let ()
                                                              (##fast-call
                                                               gxc#structural-type?
                                                               _%shape383824%_))))
                                                      (if _%$%_383825383827%_
                                                          (let ((_%_383829%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%_383825383827%_))
                    (set! _%facts383039%_
                          (let ((__tmp393958
                                 (cons 'product-shape
                                       (cons (let ()
                                               (##fast-call
                                                gxc#proof-alias
                                                _%name383062%_
                                                _%facts383039%_))
                                             (cons _%shape383824%_ '())))))
                            (##fast-call
                             gxc#observe
                             __tmp393958
                             _%rhs383038%_
                             _%facts383039%_))))
                  '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f))
                                              '#f))
                                        '#f))
                                  '#f))
                            '#f))
                      '#f))
                (set! _%facts383039%_
                      (gxc#bind-projection
                       _%id383037%_
                       _%rhs383038%_
                       _%facts383039%_))
                (let* ((_%$%g383831383849%_
                        (let ()
                          (##fast-call
                           gxc#proof-call__%
                           _%rhs383038%_
                           _%facts383039%_)))
                       (_%$%else383834383950%_
                        (lambda ()
                          (let* ((_%__stx393024393025%_ _%rhs383038%_)
                                 (_%$%g383858383871%_
                                  (lambda ()
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%__stx393024393025%_)))))
                            (let ((_%__kont393026393027%_
                                   (lambda (_%$%g383860383899%_)
                                     (let ((_%$e383944%_
                                            (let ((__tmp393960
                                                   (lambda (_%family383914%_)
                                                     (let ((_%$%folder383915383917%_
                                                            (##direct-structure-ref
                                                             _%family383914%_
                                                             '5
                                                             gxc#indexed-family::t
                                                             '#f)))
                                                       (if _%$%folder383915383917%_
                                                           (let* ((_%folder383922%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%folder383915383917%_)
                          (_%value383925%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g383860383899%_))))
                     (if ((car _%folder383922%_) _%value383925%_)
                         (let ((__tmp393961
                                ((cadr _%folder383922%_) _%value383925%_)))
                           (declare (not safe))
                           (_%bind-length383060%_
                            _%family383914%_
                            _%name383062%_
                            __tmp393961
                            _%facts383039%_))
                         '#f))
                   '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp393959
                                                   (let ((_%h383932%_
                                                          (##unchecked-structure-ref
                                                           (let ()
                                                             (##fast-call
                                                              unchecked-slot-ref
                                                              _%self383048%_
                                                              'indexed))
                                                           '2
                                                           '#f
                                                           '#f)))
                                                     (##fast-call
                                                      __hash-values
                                                      _%h383932%_))))
                                              (##fast-call
                                               ormap__0
                                               __tmp393960
                                               __tmp393959))))
                                       (if _%$e383944%_
                                           _%$e383944%_
                                           _%facts383039%_))))
                                  (_%__kont393028393029%_
                                   (lambda () _%facts383039%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%__stx393024393025%_))
                                  (let ((_%$%e383861383883%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%__stx393024393025%_))))
                                    (let ((_%$%tl383863383888%_
                                           (##cdr _%$%e383861383883%_))
                                          (_%$%hd383862383886%_
                                           (##car _%$%e383861383883%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd383862383886%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#quote
                                                 _%$%hd383862383886%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl383863383888%_))
                                                  (let ((_%$%e383864383891%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl383863383888%_))))
                                                    (let ((_%$%tl383866383896%_
                                                           (##cdr _%$%e383864383891%_))
                                                          (_%$%hd383865383894%_
                                                           (##car _%$%e383864383891%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl383866383896%_))
                                                          (_%__kont393026393027%_
                                                           _%$%hd383865383894%_)
                                                          (_%__kont393028393029%_))))
                                                  (_%__kont393028393029%_))
                                              (_%__kont393028393029%_))
                                          (_%__kont393028393029%_))))
                                  (_%__kont393028393029%_)))))))
                  (let ((_%$%K383841384079%_
                         (lambda (_%get384019%_)
                           (let ((_%$e384076%_
                                  (let ((_%$%op384020384055%_
                                         (let* ((_%h384029%_
                                                 (##unchecked-structure-ref
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self383048%_
                                                     'indexed))
                                                  '1
                                                  '#f
                                                  '#f))
                                                (_%key384032%_ _%get384019%_)
                                                (_%key384053%_
                                                 (let ((_%owner384045%_
                                                        _%h384029%_)
                                                       (_%candidate384047%_
                                                        _%key384032%_))
                                                   _%candidate384047%_)))
                                           (##fast-call
                                            __hash-get
                                            _%h384029%_
                                            _%key384053%_))))
                                    (if _%$%op384020384055%_
                                        (let* ((_%op384058%_
                                                _%$%op384020384055%_)
                                               (_%$%_384060384062%_
                                                (not (##direct-structure-ref
                                                      _%op384058%_
                                                      '3
                                                      gxc#indexed-operation::t
                                                      '#f))))
                                          (if _%$%_384060384062%_
                                              (let* ((_%_384064%_
                                                      _%$%_384060384062%_)
                                                     (_%$%element384065384067%_
                                                      (##unchecked-structure-ref
                                                       (##direct-structure-ref
                                                        _%op384058%_
                                                        '2
                                                        gxc#indexed-operation::t
                                                        '#f)
                                                       '4
                                                       '#f
                                                       '#f)))
                                                (if _%$%element384065384067%_
                                                    (let* ((_%element384072%_
                                                            _%$%element384065384067%_)
                                                           (__tmp393962
                                                            (cons _%element384072%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%name383062%_ '()))))
              (##fast-call
               gxc#observe
               __tmp393962
               _%rhs383038%_
               _%facts383039%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f))
                                              '#f))
                                        '#f))))
                             (if _%$e384076%_ _%$e384076%_ _%facts383039%_))))
                        (_%$%K383836383999%_
                         (lambda (_%container383954%_ _%op383955%_)
                           (let ((_%$e383991%_
                                  (let* ((_%h383965%_
                                          (##unchecked-structure-ref
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self383048%_
                                              'indexed))
                                           '2
                                           '#f
                                           '#f))
                                         (_%key383968%_ _%op383955%_)
                                         (_%key383989%_
                                          (let ((_%owner383981%_ _%h383965%_)
                                                (_%candidate383983%_
                                                 _%key383968%_))
                                            _%candidate383983%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h383965%_
                                     _%key383989%_))))
                             (if _%$e383991%_
                                 (let* ((_%family383995%_ _%$e383991%_)
                                        (__tmp393963
                                         (let ((__tmp393964
                                                (cons 'fixnum
                                                      (cons _%name383062%_
                                                            '()))))
                                           (##fast-call
                                            gxc#observe
                                            __tmp393964
                                            _%rhs383038%_
                                            _%facts383039%_))))
                                   (declare (not safe))
                                   (_%bind-length383060%_
                                    _%family383995%_
                                    _%container383954%_
                                    _%name383062%_
                                    __tmp393963))
                                 _%facts383039%_)))))
                    (if (pair? _%$%g383831383849%_)
                        (let ((_%$%tl383843384084%_
                               (##cdr _%$%g383831383849%_))
                              (_%$%hd383842384082%_
                               (##car _%$%g383831383849%_)))
                          (if (pair? _%$%tl383843384084%_)
                              (let ((_%$%tl383845384089%_
                                     (##cdr _%$%tl383843384084%_)))
                                (if (pair? _%$%tl383845384089%_)
                                    (let ((_%$%tl383847384092%_
                                           (##cdr _%$%tl383845384089%_)))
                                      (if (null? _%$%tl383847384092%_)
                                          (let ((_%get384087%_
                                                 _%$%hd383842384082%_))
                                            (declare (not safe))
                                            (_%$%K383841384079%_
                                             _%get384087%_))
                                          (let ((_%$%hd383839384009%_
                                                 (##car _%$%tl383843384084%_)))
                                            (declare (not safe))
                                            (_%$%else383834383950%_))))
                                    (let ((_%$%hd383839384009%_
                                           (##car _%$%tl383843384084%_)))
                                      (if (null? _%$%tl383845384089%_)
                                          (let ((_%op384007%_
                                                 _%$%hd383842384082%_)
                                                (_%container384014%_
                                                 _%$%hd383839384009%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K383836383999%_
                                               _%container384014%_
                                               _%op384007%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else383834383950%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%else383834383950%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else383834383950%_)))))))))))
  (define gxc#bind-rhs
    (lambda (_%self383012%_ _%id383013%_ _%rhs383014%_ _%facts383015%_)
      (let ((_%self383024%_ _%self383012%_))
        (gxc#__bind-rhs
         _%self383024%_
         _%id383013%_
         _%rhs383014%_
         _%facts383015%_))))
  (define gxc#__residual-indexed-call
    (lambda (_%expr382968%_
             _%raw382969%_
             _%family382970%_
             _%v382971%_
             _%i382972%_
             _%v-expr382973%_
             _%i-expr382974%_
             _%remaining382975%_)
      (let ((_%family382984%_ _%family382970%_))
        (letrec* ((_%guards382996%_ '())
                  (_%guard!382999%_
                   (lambda (_%goal383009%_ _%test383010%_)
                     (if (member _%goal383009%_ _%remaining382975%_)
                         (begin
                           (set! _%remaining382975%_
                                 (let ()
                                   (##fast-call
                                    remove1
                                    _%goal383009%_
                                    _%remaining382975%_)))
                           (set! _%guards382996%_
                                 (cons _%test383010%_ _%guards382996%_)))
                         '#!void))))
          (if (##unchecked-structure-ref _%family382984%_ '3 '#f '#f)
              (let ((__tmp393966
                     (cons (##unchecked-structure-ref
                            _%family382984%_
                            '2
                            '#f
                            '#f)
                           (cons _%v382971%_ '())))
                    (__tmp393965
                     (cons '%#call
                           (cons (cons '%#ref
                                       (cons (##unchecked-structure-ref
                                              _%family382984%_
                                              '3
                                              '#f
                                              '#f)
                                             '()))
                                 (cons _%v-expr382973%_ '())))))
                (declare (not safe))
                (_%guard!382999%_ __tmp393966 __tmp393965))
              '#!void)
          (let ((__tmp393968 (cons 'mutable (cons _%v382971%_ '())))
                (__tmp393967
                 (cons '%#call
                       (cons (cons '%#ref (cons '##mutable? '()))
                             (cons _%v-expr382973%_ '())))))
            (declare (not safe))
            (_%guard!382999%_ __tmp393968 __tmp393967))
          (let ((__tmp393970 (cons 'fixnum (cons _%i382972%_ '())))
                (__tmp393969
                 (cons '%#call
                       (cons (cons '%#ref (cons 'fixnum? '()))
                             (cons _%i-expr382974%_ '())))))
            (declare (not safe))
            (_%guard!382999%_ __tmp393970 __tmp393969))
          (let ((__tmp393972 (cons 'nonnegative (cons _%i382972%_ '())))
                (__tmp393971
                 (cons '%#call
                       (cons (cons '%#ref (cons '##fx<= '()))
                             (cons (cons '%#quote (cons '0 '()))
                                   (cons _%i-expr382974%_ '()))))))
            (declare (not safe))
            (_%guard!382999%_ __tmp393972 __tmp393971))
          (let ((__tmp393974
                 (cons 'before-end (cons _%v382971%_ (cons _%i382972%_ '()))))
                (__tmp393973
                 (cons '%#call
                       (cons (cons '%#ref (cons '##fx< '()))
                             (cons _%i-expr382974%_
                                   (cons (cons '%#call
                                               (cons (cons '%#ref
                                                           (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%family382984%_
                          '1
                          '#f
                          '#f)
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%v-expr382973%_
                                                           '())))
                                         '()))))))
            (declare (not safe))
            (_%guard!382999%_ __tmp393974 __tmp393973))
          (if (or (pair? _%remaining382975%_) (null? _%guards382996%_))
              _%expr382968%_
              (let* ((_%test383007%_
                      (let ((__tmp393977
                             (lambda (_%guard383004%_ _%success383005%_)
                               (cons '%#if
                                     (cons _%guard383004%_
                                           (cons _%success383005%_
                                                 (cons (cons '%#quote
                                                             (cons '#f '()))
                                                       '()))))))
                            (__tmp393976 (car _%guards382996%_))
                            (__tmp393975 (cdr _%guards382996%_)))
                        (##fast-call
                         foldl__0
                         __tmp393977
                         __tmp393976
                         __tmp393975)))
                     (__tmp393978
                      (cons '%#if
                            (cons _%test383007%_
                                  (cons _%raw382969%_
                                        (cons _%expr382968%_ '()))))))
                (##fast-call
                 gxc#xform-wrap-source
                 __tmp393978
                 _%expr382968%_)))))))
  (define gxc#residual-indexed-call
    (lambda (_%expr382940%_
             _%raw382941%_
             _%family382942%_
             _%v382943%_
             _%i382944%_
             _%v-expr382945%_
             _%i-expr382946%_
             _%remaining382947%_)
      (let ((_%family382956%_ _%family382942%_))
        (gxc#__residual-indexed-call
         _%expr382940%_
         _%raw382941%_
         _%family382956%_
         _%v382943%_
         _%i382944%_
         _%v-expr382945%_
         _%i-expr382946%_
         _%remaining382947%_))))
  (define gxc#__lower-indexed-call
    (lambda (_%expr382712%_
             _%operands382713%_
             _%call382714%_
             _%op382715%_
             _%facts382716%_
             _%rules382717%_
             _%rewrite?382718%_)
      (let* ((_%op382727%_ _%op382715%_) (_%rules382732%_ _%rules382717%_))
        (letrec* ((_%name382742%_ (car _%call382714%_))
                  (_%args382745%_ (cdr _%call382714%_))
                  (_%v382746%_ (car _%args382745%_))
                  (_%i382747%_ (cadr _%args382745%_))
                  (_%v-expr382748%_ (car _%operands382713%_))
                  (_%i-expr382749%_ (cadr _%operands382713%_)))
          (if (let () (##fast-call gxc#compile-target-fixnum? _%i382747%_))
              (begin
                (set! _%facts382716%_
                      (let ((__tmp393979
                             (cons 'fixnum (cons _%i382747%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp393979
                         _%expr382712%_
                         _%facts382716%_)))
                (set! _%facts382716%_
                      (let ((__tmp393980
                             (cons (if (negative? _%i382747%_)
                                       'negative
                                       'nonnegative)
                                   (cons _%i382747%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp393980
                         _%expr382712%_
                         _%facts382716%_)))
                (for-each
                 (lambda (_%p382751%_)
                   (let* ((_%$%g382752382764%_
                           (##direct-structure-ref
                            _%p382751%_
                            '1
                            gxc#inference-proof::t
                            '#f))
                          (_%$%else382754382772%_ (lambda () '#!void))
                          (_%$%K382756382777%_
                           (lambda (_%n382775%_)
                             (set! _%facts382716%_
                                   (let ((__tmp393981
                                          (cons (if (< _%i382747%_ _%n382775%_)
                                                    'less
                                                    'at-least)
                                                (cons _%i382747%_
                                                      (cons _%n382775%_
                                                            '())))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp393981
                                      _%expr382712%_
                                      _%facts382716%_))))))
                     (if (pair? _%$%g382752382764%_)
                         (let ((_%$%hd382757382780%_
                                (##car _%$%g382752382764%_))
                               (_%$%tl382758382782%_
                                (##cdr _%$%g382752382764%_)))
                           (if (##eq? _%$%hd382757382780%_ 'extent)
                               (if (pair? _%$%tl382758382782%_)
                                   (let ((_%$%tl382760382785%_
                                          (##cdr _%$%tl382758382782%_)))
                                     (if (pair? _%$%tl382760382785%_)
                                         (let ((_%$%hd382761382788%_
                                                (##car _%$%tl382760382785%_))
                                               (_%$%tl382762382790%_
                                                (##cdr _%$%tl382760382785%_)))
                                           (if (fixnum? _%$%hd382761382788%_)
                                               (let ((_%n382793%_
                                                      _%$%hd382761382788%_))
                                                 (if (null? _%$%tl382762382790%_)
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%K382756382777%_
                                                        _%n382793%_))
                                                     '#!void))
                                               '#!void))
                                         '#!void))
                                   '#!void)
                               '#!void))
                         '#!void)))
                 _%facts382716%_))
              '#!void)
          (if (##unchecked-structure-ref _%op382727%_ '3 '#f '#f)
              (let ((_%value382795%_ (caddr _%args382745%_)))
                (set! _%facts382716%_
                      (let ((__tmp393982
                             (cons 'operand (cons _%value382795%_ '()))))
                        (##fast-call
                         gxc#observe
                         __tmp393982
                         _%expr382712%_
                         _%facts382716%_)))
                (if (exact-integer? _%value382795%_)
                    (set! _%facts382716%_
                          (let ((__tmp393985
                                 (cons 'exact-integer
                                       (cons _%value382795%_ '())))
                                (__tmp393983
                                 (let ((__tmp393984
                                        (cons 'at-most
                                              (cons _%value382795%_
                                                    (cons _%value382795%_
                                                          '())))))
                                   (##fast-call
                                    gxc#observe
                                    __tmp393984
                                    _%expr382712%_
                                    _%facts382716%_))))
                            (##fast-call
                             gxc#observe
                             __tmp393985
                             _%expr382712%_
                             __tmp393983)))
                    (if (flonum? _%value382795%_)
                        (set! _%facts382716%_
                              (let ((__tmp393986
                                     (cons 'flonum
                                           (cons _%value382795%_ '()))))
                                (##fast-call
                                 gxc#observe
                                 __tmp393986
                                 _%expr382712%_
                                 _%facts382716%_)))
                        '#!void)))
              '#!void)
          (let* ((_%public382799%_ (cons 'public-call _%call382714%_))
                 (_%requires382816%_
                  (let* ((_%rules382801%_ _%rules382732%_)
                         (_%goal382804%_ _%public382799%_)
                         (_%rules382808%_ _%rules382801%_))
                    (##fast-call
                     gxc#__inference-obligations
                     _%rules382808%_
                     _%goal382804%_)))
                 (_%lowering382833%_
                  (let* ((_%rules382818%_ _%rules382732%_)
                         (_%goal382821%_
                          (cons 'can-lower
                                (cons _%name382742%_
                                      (cons (##unchecked-structure-ref
                                             _%op382727%_
                                             '1
                                             '#f
                                             '#f)
                                            _%args382745%_))))
                         (_%rules382825%_ _%rules382818%_))
                    (##fast-call
                     gxc#__inference-obligations
                     _%rules382825%_
                     _%goal382821%_)))
                 (_%remaining382852%_
                  (filter (lambda (_%goal382835%_)
                            (let* ((_%answer382837%_
                                    (let ()
                                      (##fast-call
                                       gxc#inference-query__0
                                       _%rules382732%_
                                       _%facts382716%_
                                       _%goal382835%_)))
                                   (_%$e382839%_
                                    (##direct-structure-ref
                                     _%answer382837%_
                                     '1
                                     gxc#inference-answer::t
                                     '#f)))
                              (if (eq? 'proven _%$e382839%_)
                                  '#f
                                  (if (eq? 'refuted _%$e382839%_)
                                      (let ((_%p382842%_
                                             (##direct-structure-ref
                                              _%answer382837%_
                                              '2
                                              gxc#inference-answer::t
                                              '#f)))
                                        (let ((__tmp393989
                                               (##string-append
                                                (symbol->string _%name382742%_)
                                                '" precondition is provably false"))
                                              (__tmp393988
                                               (##direct-structure-ref
                                                _%p382842%_
                                                '2
                                                gxc#inference-proof::t
                                                '#f))
                                              (__tmp393987
                                               (map gxc#inference-proof-goal
                                                    (##direct-structure-ref
                                                     _%p382842%_
                                                     '3
                                                     gxc#inference-proof::t
                                                     '#f))))
                                          (declare (not safe))
                                          (gxc#raise-compile-error
                                           __tmp393989
                                           _%expr382712%_
                                           _%goal382835%_
                                           __tmp393988
                                           __tmp393987)))
                                      '#t))))
                          (let ((_%$e382849%_ _%requires382816%_))
                            (if _%$e382849%_ _%$e382849%_ '())))))
            (if (or (not _%rewrite?382718%_)
                    (not _%requires382816%_)
                    (not _%lowering382833%_))
                _%expr382712%_
                (if (let ((__tmp393990
                           (lambda (_%goal382862%_)
                             (or (equal? _%goal382862%_ _%public382799%_)
                                 (eq? (##direct-structure-ref
                                       (let ()
                                         (##fast-call
                                          gxc#inference-query__0
                                          _%rules382732%_
                                          _%facts382716%_
                                          _%goal382862%_))
                                       '1
                                       gxc#inference-answer::t
                                       '#f)
                                      'proven)))))
                      (##fast-call andmap__0 __tmp393990 _%lowering382833%_))
                    (let* ((_%invoke382869%_
                            (cons '%#call
                                  (cons (cons '%#ref
                                              (cons (##unchecked-structure-ref
                                                     _%op382727%_
                                                     '1
                                                     '#f
                                                     '#f)
                                                    '()))
                                        _%operands382713%_)))
                           (_%raw382871%_
                            (if (##unchecked-structure-ref
                                 _%op382727%_
                                 '3
                                 '#f
                                 '#f)
                                (cons '%#begin
                                      (cons _%invoke382869%_
                                            (cons (cons '%#quote
                                                        (cons '#!void '()))
                                                  '())))
                                _%invoke382869%_)))
                      (if (null? _%remaining382852%_)
                          (let ()
                            (##fast-call
                             gxc#xform-wrap-source
                             _%raw382871%_
                             _%expr382712%_))
                          (if (or (let ((__tmp393991
                                         (lambda (_%g382875%_)
                                           (or (equal? _%g382875%_
                                                       (cons 'nonnegative
                                                             (cons _%i382747%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (equal? _%g382875%_
                                                       (cons 'before-end
                                                             (cons _%v382746%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%i382747%_ '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (##fast-call
                                     andmap__0
                                     __tmp393991
                                     _%remaining382852%_))
                                  (and (##unchecked-structure-ref
                                        _%op382727%_
                                        '3
                                        '#f
                                        '#f)
                                       (let ((_%$%domain382882382884%_
                                              (##unchecked-structure-ref
                                               (##unchecked-structure-ref
                                                _%op382727%_
                                                '2
                                                '#f
                                                '#f)
                                               '4
                                               '#f
                                               '#f)))
                                         (and _%$%domain382882382884%_
                                              (let ((_%domain382894%_
                                                     _%$%domain382882382884%_))
                                                (if (eq? _%domain382894%_
                                                         'operand)
                                                    '#f
                                                    (let ((_%payload382897%_
                                                           (cons _%domain382894%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (caddr _%args382745%_) '()))))
              (and (member _%payload382897%_ _%requires382816%_)
                   (not (member _%payload382897%_ _%remaining382852%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let* ((_%expr382900%_ _%expr382712%_)
                                     (_%raw382903%_ _%raw382871%_)
                                     (_%family382906%_
                                      (##unchecked-structure-ref
                                       _%op382727%_
                                       '2
                                       '#f
                                       '#f))
                                     (_%v382909%_ _%v382746%_)
                                     (_%i382912%_ _%i382747%_)
                                     (_%v-expr382915%_ _%v-expr382748%_)
                                     (_%i-expr382918%_ _%i-expr382749%_)
                                     (_%remaining382921%_ _%remaining382852%_)
                                     (_%family382925%_ _%family382906%_))
                                (gxc#__residual-indexed-call
                                 _%expr382900%_
                                 _%raw382903%_
                                 _%family382925%_
                                 _%v382909%_
                                 _%i382912%_
                                 _%v-expr382915%_
                                 _%i-expr382918%_
                                 _%remaining382921%_))
                              _%expr382712%_)))
                    _%expr382712%_)))))))
  (define gxc#lower-indexed-call
    (lambda (_%expr382682%_
             _%operands382683%_
             _%call382684%_
             _%op382685%_
             _%facts382686%_
             _%rules382687%_
             _%rewrite?382688%_)
      (let* ((_%op382697%_ _%op382685%_)
             (_%rules382702%_
              (let ((_g393717_ _%rules382687%_))
                (if (##structure-direct-instance-of? _g393717_ 'HashTable::t)
                    _g393717_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g393717_))))))
        (gxc#__lower-indexed-call
         _%expr382682%_
         _%operands382683%_
         _%call382684%_
         _%op382697%_
         _%facts382686%_
         _%rules382702%_
         _%rewrite?382688%_))))
  (define gxc#__with-proof-facts
    (lambda (_%self382656%_ _%facts382657%_)
      (let ((_%self382666%_ _%self382656%_))
        (if (eq? (let ()
                   (##fast-call unchecked-slot-ref _%self382666%_ 'facts))
                 _%facts382657%_)
            _%self382666%_
            (let ((_%next382678%_
                   (let () (##fast-call __struct-copy _%self382666%_))))
              (let ((__obj393718 _%next382678%_))
                (if (##structure-direct-instance-of?
                     __obj393718
                     'gxc#::proof-context::t)
                    (##unchecked-structure-set!
                     __obj393718
                     _%facts382657%_
                     '1
                     '#f
                     '#f)
                    (##fast-call
                     unchecked-slot-set!
                     __obj393718
                     'facts
                     _%facts382657%_)))
              _%next382678%_)))))
  (define gxc#with-proof-facts
    (lambda (_%self382634%_ _%facts382635%_)
      (let ((_%self382644%_ _%self382634%_))
        (gxc#__with-proof-facts _%self382644%_ _%facts382635%_))))
  (define gxc#__loop-preserves-shape?
    (lambda (_%self382590%_ _%expr382591%_ _%type382592%_)
      (let ((_%self382601%_ _%self382590%_))
        (not (let ((__tmp393993
                    (lambda (_%policy382613%_)
                      (if (let ((__tmp393994
                                 (##direct-structure-ref
                                  _%policy382613%_
                                  '1
                                  gxc#proof-effect::t
                                  '#f)))
                            (##fast-call
                             gxc#shape-affected?
                             _%type382592%_
                             __tmp393994))
                          (let* ((_%stx382615%_ _%expr382591%_)
                                 (_%policy382618%_ _%policy382613%_)
                                 (_%policy382625%_
                                  (let ((_%val382622%_ _%policy382618%_))
                                    (if (##structure-direct-instance-of?
                                         _%val382622%_
                                         'gxc#proof-effect::t)
                                        _%val382622%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (raise-contract-violation-error
                                             '"contract violation"
                                             'context:
                                             'gerbil/compiler/optimize-proof
                                             'contract:
                                             '(proof-effect? val)
                                             'value:
                                             _%val382622%_))
                                          '#!void)))))
                            (##fast-call
                             gxc#__apply-mentions-effect__%
                             '#f
                             _%policy382625%_
                             _%stx382615%_))
                          '#f)))
                   (__tmp393992
                    (let ()
                      (##fast-call
                       unchecked-slot-ref
                       _%self382601%_
                       'effects))))
               (##fast-call ormap__0 __tmp393993 __tmp393992))))))
  (define gxc#loop-preserves-shape?
    (lambda (_%self382567%_ _%expr382568%_ _%type382569%_)
      (let ((_%self382578%_ _%self382567%_))
        (gxc#__loop-preserves-shape?
         _%self382578%_
         _%expr382568%_
         _%type382569%_))))
  (define gxc#loop-construction-type__%
    (lambda (_%self382433%_ _%expr382434%_ _%family382435%_)
      (letrec ((_%element-type382437%_
                (lambda (_%field382439%_)
                  (let ((_%$e382530%_
                         (let* ((_%__stx393075393076%_ _%field382439%_)
                                (_%$%g382442382462%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%__stx393075393076%_)))))
                           (let ((_%__kont393077393078%_
                                  (lambda (_%$%g382444382506%_
                                           _%$%g382445382507%_)
                                    (let ()
                                      (##fast-call
                                       gxc#fresh-operand-type
                                       _%$%g382445382507%_
                                       _%$%g382444382506%_
                                       _%element-type382437%_))))
                                 (_%__kont393079393080%_ (lambda () '#f)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%__stx393075393076%_))
                                 (let ((_%$%e382446382474%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%__stx393075393076%_))))
                                   (let ((_%$%tl382448382479%_
                                          (##cdr _%$%e382446382474%_))
                                         (_%$%hd382447382477%_
                                          (##car _%$%e382446382474%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd382447382477%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#call
                                                _%$%hd382447382477%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl382448382479%_))
                                                 (let ((_%$%e382449382482%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl382448382479%_))))
                                                   (let ((_%$%tl382451382487%_
                                                          (##cdr _%$%e382449382482%_))
                                                         (_%$%hd382450382485%_
                                                          (##car _%$%e382449382482%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd382450382485%_))
                                                         (let ((_%$%e382452382490%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd382450382485%_))))
                   (let ((_%$%tl382454382495%_ (##cdr _%$%e382452382490%_))
                         (_%$%hd382453382493%_ (##car _%$%e382452382490%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd382453382493%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd382453382493%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl382454382495%_))
                                 (let ((_%$%e382455382498%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl382454382495%_))))
                                   (let ((_%$%tl382457382503%_
                                          (##cdr _%$%e382455382498%_))
                                         (_%$%hd382456382501%_
                                          (##car _%$%e382455382498%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl382457382503%_))
                                         (_%__kont393077393078%_
                                          _%$%tl382451382487%_
                                          _%$%hd382456382501%_)
                                         (_%__kont393079393080%_))))
                                 (_%__kont393079393080%_))
                             (_%__kont393079393080%_))
                         (_%__kont393079393080%_))))
                 (_%__kont393079393080%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont393079393080%_))
                                             (_%__kont393079393080%_))
                                         (_%__kont393079393080%_))))
                                 (_%__kont393079393080%_))))))
                    (if _%$e382530%_
                        _%$e382530%_
                        (let ((_%type382533%_
                               (let ()
                                 (##fast-call
                                  gxc#soft-operand-type__0
                                  _%field382439%_))))
                          (if (and (let ()
                                     (##fast-call
                                      gxc#structural-type?
                                      _%type382533%_))
                                   (not (let* ((_%self382535%_ _%self382433%_)
                                               (_%expr382538%_ _%expr382434%_)
                                               (_%type382541%_ _%type382533%_)
                                               (_%self382545%_ _%self382535%_))
                                          (gxc#__loop-preserves-shape?
                                           _%self382545%_
                                           _%expr382538%_
                                           _%type382541%_))))
                              (let ()
                                (##fast-call
                                 gxc#without-structure
                                 _%type382533%_))
                              _%type382533%_)))))))
        (let ()
          (##fast-call
           gxc#loop-spine-result
           _%expr382434%_
           _%family382435%_
           _%element-type382437%_)))))
  (define gxc#loop-construction-type__0
    (lambda (_%self382558%_ _%expr382559%_)
      (let ((_%family382561%_ '#f))
        (gxc#loop-construction-type__%
         _%self382558%_
         _%expr382559%_
         _%family382561%_))))
  (define gxc#loop-construction-type
    (lambda (_g393995_ _g393996_ #!optional (_g393997_ '#!missing-argument))
      (cond ((##eq? _g393997_ '#!missing-argument)
             (gxc#loop-construction-type__0 _g393995_ _g393996_))
            (else
             (gxc#loop-construction-type__% _g393995_ _g393996_ _g393997_)))))
  (define gxc#result-expression
    (lambda (_%rhs382359%_)
      (let* ((_%__stx393117393118%_ _%rhs382359%_)
             (_%$%g382362382378%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx393117393118%_)))))
        (let ((_%__kont393119393120%_
               (lambda (_%$%g382364382414%_)
                 (gxc#result-expression _%$%g382364382414%_)))
              (_%__kont393121393122%_ (lambda () _%rhs382359%_)))
          (if (let () (##fast-call gx#stx-pair? _%__stx393117393118%_))
              (let ((_%$%e382365382390%_
                     (let () (##fast-call gx#stx-e _%__stx393117393118%_))))
                (let ((_%$%tl382367382395%_ (##cdr _%$%e382365382390%_))
                      (_%$%hd382366382393%_ (##car _%$%e382365382390%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd382366382393%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#let-values
                             _%$%hd382366382393%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl382367382395%_))
                              (let ((_%$%e382368382398%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl382367382395%_))))
                                (let ((_%$%tl382370382403%_
                                       (##cdr _%$%e382368382398%_))
                                      (_%$%hd382369382401%_
                                       (##car _%$%e382368382398%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%hd382369382401%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl382370382403%_))
                                          (let ((_%$%e382371382406%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl382370382403%_))))
                                            (let ((_%$%tl382373382411%_
                                                   (##cdr _%$%e382371382406%_))
                                                  (_%$%hd382372382409%_
                                                   (##car _%$%e382371382406%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl382373382411%_))
                                                  (_%__kont393119393120%_
                                                   _%$%hd382372382409%_)
                                                  (_%__kont393121393122%_))))
                                          (_%__kont393121393122%_))
                                      (_%__kont393121393122%_))))
                              (_%__kont393121393122%_))
                          (_%__kont393121393122%_))
                      (_%__kont393121393122%_))))
              (_%__kont393121393122%_))))))
  (define gxc#::result-ascription::t
    (let ((__tmp393999 (list gxc#::false::t))
          (__tmp393998 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::result-ascription::t
       '::result-ascription
       __tmp393999
       '(context)
       __tmp393998
       '#f)))
  (define gxc#::result-ascription?
    (let () (##fast-call __make-class-predicate gxc#::result-ascription::t)))
  (define gxc#make-::result-ascription
    (lambda _%$args382356%_
      (##apply make-instance gxc#::result-ascription::t _%$args382356%_)))
  (define gxc#::result-ascription-context
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::result-ascription::t
       'context)))
  (define gxc#::result-ascription-context-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::result-ascription::t
       'context)))
  (define gxc#&::result-ascription-context
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::result-ascription::t
       'context)))
  (define gxc#&::result-ascription-context-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::result-ascription::t
       'context)))
  (define gxc#::result-ascription-bind-methods!
    (let ((__tmp394000
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#begin
                gxc#apply-last-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#let-values
                gxc#result-ascription-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#letrec-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#letrec*-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#if
                gxc#result-ascription-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#quote
                gxc#basic-expression-type-quote%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#begin-annotation
                gxc#result-ascription-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::result-ascription::t
                '%#call
                gxc#result-ascription-call%))
             (let () (##fast-call __seal-class! gxc#::result-ascription::t)))))
      (##fast-call make-atomic-promise __tmp394000)))
  (define gxc#apply-result-ascription__%
    (lambda (_%@@keywords382328%_ _%$%context382325382329%_ _%stx382330%_)
      (let ((_%context382333%_
             (if (eq? _%$%context382325382329%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'context:))
                 _%$%context382325382329%_)))
        (force gxc#::result-ascription-bind-methods!)
        (let* ((_%self382335%_
                (let ((__obj393720
                       (##structure gxc#::result-ascription::t '#f)))
                  (##unchecked-structure-set!
                   __obj393720
                   _%context382333%_
                   '1
                   '#f
                   '#f)
                  __obj393720))
               (__tmp394001
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self382335%_
                     _%stx382330%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp394001
           gxc#current-compile-method
           _%self382335%_)))))
  (define gxc#apply-result-ascription__@
    (letrec ((_g394003_
              (lambda (_g394004_
                       #!optional
                       (_g394006_ '#!missing-argument)
                       #!rest
                       _g394005_)
                (if (##vector? _g394004_)
                    (let _g394007_ ((_g394009_ _g394006_) (_g394010_ #f))
                      (cond ((##not (##pair? _g394009_))
                             (##apply gxc#apply-result-ascription__%
                                      #f
                                      absent-value
                                      _g394006_))
                            ((##keyword? (##car _g394009_))
                             (let _g394008_ ((_g394009_ _g394009_)
                                             (_g394002_ absent-value))
                               (if (##pair? _g394009_)
                                   (let ((_g394011_ (##car _g394009_))
                                         (_g394012_ (##cdr _g394009_)))
                                     (cond ((##not (##pair? _g394012_))
                                            (##apply keyword-dispatch
                                                     _g394004_
                                                     _g394003_
                                                     _g394006_))
                                           ((and (##eq? _g394011_ 'context:)
                                                 (##eq? _g394002_
                                                        absent-value))
                                            (_g394008_
                                             (##cdr _g394012_)
                                             (##car _g394012_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g394004_
                                                     _g394003_
                                                     _g394006_))))
                                   (if _g394010_
                                       (begin
                                         (##set-cdr! _g394010_ '())
                                         (##apply gxc#apply-result-ascription__%
                                                  #f
                                                  _g394002_
                                                  _g394006_))
                                       (gxc#apply-result-ascription__%
                                        #f
                                        _g394002_)))))
                            ((or (##eq? (##car _g394009_) '#!key)
                                 (##eq? (##car _g394009_) '#!rest))
                             (##apply keyword-dispatch
                                      _g394004_
                                      _g394003_
                                      _g394006_))
                            (else (_g394007_ (##cdr _g394009_) _g394009_))))
                    (##apply gxc#apply-result-ascription__%
                             _g394004_
                             (symbolic-table-ref
                              _g394004_
                              'context:
                              absent-value)
                             (if (##eq? _g394006_ '#!missing-argument)
                                 _g394005_
                                 (##cons _g394006_ _g394005_)))))))
      _g394003_))
  (define gxc#apply-result-ascription
    (lambda _%$%args382326382352%_
      (gxc#apply-result-ascription__@ '#(context:) _%$%args382326382352%_)))
  (define gxc#result-lambda-type
    (lambda (_%context382257%_ _%proc382258%_ _%body382259%_)
      (let ((_%$%_382260382262%_
             (##structure-instance-of? _%proc382258%_ 'gxc#!lambda::t)))
        (if _%$%_382260382262%_
            (let* ((_%_382266%_ _%$%_382260382262%_)
                   (_%$%sig382268382270%_
                    (##structure-ref _%proc382258%_ '2 gxc#!procedure::t '#f)))
              (if _%$%sig382268382270%_
                  (let* ((_%sig382273%_ _%$%sig382268382270%_)
                         (_%$%_382275382277%_
                          (not (##unchecked-structure-ref
                                _%sig382273%_
                                '6
                                '#f
                                '#f))))
                    (if _%$%_382275382277%_
                        (let* ((_%_382279%_ _%$%_382275382277%_)
                               (_%$%inferred382280382306%_
                                (let* ((_%where382282%_ _%body382259%_)
                                       (_%signature382285%_ _%sig382273%_)
                                       (_%signature382297%_
                                        _%signature382285%_))
                                  (##fast-call
                                   gxc#__optimizer-signature-return-type
                                   _%where382282%_
                                   _%signature382297%_))))
                          (if _%$%inferred382280382306%_
                              (let* ((_%inferred382308%_
                                      _%$%inferred382280382306%_)
                                     (_%shape382311%_
                                      (gxc#apply-result-ascription__%
                                       '#f
                                       _%context382257%_
                                       _%body382259%_))
                                     (_%type382313%_
                                      (if (let ()
                                            (##fast-call
                                             gxc#structural-type?
                                             _%shape382311%_))
                                          _%shape382311%_
                                          (let ()
                                            (##fast-call
                                             gxc#without-structure
                                             _%inferred382308%_))))
                                     (_%local382315%_
                                      (let ()
                                        (##fast-call
                                         __struct-copy
                                         _%sig382273%_))))
                                (##unchecked-structure-set!
                                 _%local382315%_
                                 (if _%type382313%_
                                     (let ()
                                       (##fast-call
                                        gxc#optimizer-result-type-expression
                                        _%type382313%_))
                                     '#f)
                                 '1
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 _%local382315%_
                                 (let ()
                                   (##fast-call
                                    gxc#structural-type?
                                    _%shape382311%_))
                                 '6
                                 '#f
                                 '#f)
                                (let ((__obj393721
                                       (##structure
                                        gxc#!lambda::t
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f)))
                                  (let ((__tmp394013
                                         (##structure-ref
                                          _%proc382258%_
                                          '3
                                          gxc#!lambda::t
                                          '#f)))
                                    (##fast-call
                                     gxc#!lambda:::init!__%
                                     '#f
                                     _%local382315%_
                                     __obj393721
                                     __tmp394013
                                     '#f))
                                  __obj393721))
                              '#f))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__result-ascription-let%
    (lambda (_%self381850%_ _%stx381851%_)
      (let* ((_%self381860%_ _%self381850%_)
             (_%__stx393151393152%_ _%stx381851%_)
             (_%$%g381874381937%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx393151393152%_)))))
        (let ((_%__kont393153393154%_
               (lambda (_%$%g381876382209%_
                        _%$%g381877382210%_
                        _%$%g381878382211%_)
                 (let ((_%path382240%_
                        (let ()
                          (declare (not safe))
                          (gxc#current-compile-path-type))))
                   (let ((_%$%name382241382243%_
                          (let ()
                            (##fast-call
                             gxc#proof-reference
                             _%$%g381878382211%_))))
                     (if _%$%name382241382243%_
                         (let* ((_%name382245%_ _%$%name382241382243%_)
                                (_%$%type382246382248%_
                                 (gxc#result-lambda-type
                                  (##unchecked-structure-ref
                                   _%self381860%_
                                   '1
                                   '#f
                                   '#f)
                                  (let ()
                                    (##fast-call
                                     gxc#optimizer-lookup-type
                                     _%name382245%_))
                                  _%$%g381877382210%_)))
                           (if _%$%type382246382248%_
                               (let ((_%type382250%_ _%$%type382246382248%_))
                                 (set! _%path382240%_
                                       (cons (cons _%name382245%_
                                                   _%type382250%_)
                                             _%path382240%_)))
                               '#f))
                         '#f))
                   (let ((__tmp394014
                          (lambda ()
                            (let ()
                              (##fast-call
                               gxc#compile-e__1
                               _%self381860%_
                               _%$%g381876382209%_)))))
                     (##fast-call
                      call-with-parameters__1
                      __tmp394014
                      gxc#current-compile-path-type
                      _%path382240%_)))))
              (_%__kont393155393156%_
               (lambda (_%$%g381909382005%_
                        _%$%g381910382006%_
                        _%$%g381911382007%_)
                 (let ((_%$e382061%_
                        (let ((_%facts382055%_
                               (let* ((_%self382032%_
                                       (##unchecked-structure-ref
                                        _%self381860%_
                                        '1
                                        '#f
                                        '#f))
                                      (_%id382035%_ _%$%g381911382007%_)
                                      (_%rhs382038%_ _%$%g381910382006%_)
                                      (_%facts382041%_ '())
                                      (_%self382045%_ _%self382032%_))
                                 (gxc#__bind-rhs
                                  _%self382045%_
                                  _%id382035%_
                                  _%rhs382038%_
                                  _%facts382041%_)))
                              (_%result382056%_
                               (gxc#result-expression _%$%g381909382005%_)))
                          (let ((_%$e382058%_
                                 (gxc#projected-shape
                                  _%result382056%_
                                  _%facts382055%_)))
                            (if _%$e382058%_
                                _%$e382058%_
                                (gxc#path-operand-type
                                 (##unchecked-structure-ref
                                  _%self381860%_
                                  '1
                                  '#f
                                  '#f)
                                 _%result382056%_
                                 _%facts382055%_))))))
                   (if _%$e382061%_
                       _%$e382061%_
                       (let ((_%$%name382063382065%_
                              (let ()
                                (##fast-call
                                 gxc#proof-reference
                                 _%$%g381911382007%_))))
                         (if _%$%name382063382065%_
                             (let* ((_%name382067%_ _%$%name382063382065%_)
                                    (_%$%_382068382070%_
                                     (eq? _%name382067%_
                                          (let ()
                                            (##fast-call
                                             gxc#proof-result-reference
                                             _%$%g381909382005%_)))))
                               (if _%$%_382068382070%_
                                   (let* ((_%_382072%_ _%$%_382068382070%_)
                                          (_%$%type382073382075%_
                                           (let ()
                                             (##fast-call
                                              gxc#compile-e__1
                                              _%self381860%_
                                              _%$%g381910382006%_))))
                                     (if _%$%type382073382075%_
                                         (let* ((_%type382077%_
                                                 _%$%type382073382075%_)
                                                (_%$%_382078382080%_
                                                 (let ()
                                                   (##fast-call
                                                    gxc#structural-type?
                                                    _%type382077%_))))
                                           (if _%$%_382078382080%_
                                               (let* ((_%_382082%_
                                                       _%$%_382078382080%_)
                                                      (_%$%proof382083382085%_
                                                       (##structure
                                                        gxc#inference-proof::t
                                                        (cons 'product-shape
                                                              (cons _%name382067%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%type382077%_ '())))
                _%$%g381910382006%_
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if _%$%proof382083382085%_
                                                     (let* ((_%proof382097%_
                                                             _%$%proof382083382085%_)
                                                            (_%$%out382099382119%_
                                                             (let* ((_%expr382101%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g381909382005%_)
                            (_%facts382104%_ (cons _%proof382097%_ '()))
                            (_%context382107%_
                             (##unchecked-structure-ref
                              _%self381860%_
                              '1
                              '#f
                              '#f))
                            (_%context382111%_ _%context382107%_))
                       (gxc#__transfer-proofs
                        _%expr382101%_
                        _%facts382104%_
                        _%context382111%_))))
               (if _%$%out382099382119%_
                   (let ((_%out382121%_ _%$%out382099382119%_))
                     (if (memq _%proof382097%_ _%out382121%_)
                         _%type382077%_
                         '#f))
                   '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f))
                                               '#f))
                                         '#f))
                                   '#f))
                             '#f))))))
              (_%__kont393157393158%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#apply-body-last-let-values%
                    _%self381860%_
                    _%stx381851%_)))))
          (let* ((_%__match393282393283%_
                  (lambda (_%$%e381912381949%_
                           _%$%hd381913381952%_
                           _%$%tl381914381954%_
                           _%$%e381915381957%_
                           _%$%hd381916381960%_
                           _%$%tl381917381962%_
                           _%$%e381918381965%_
                           _%$%hd381919381968%_
                           _%$%tl381920381970%_
                           _%$%e381921381973%_
                           _%$%hd381922381976%_
                           _%$%tl381923381978%_
                           _%$%e381924381981%_
                           _%$%hd381925381984%_
                           _%$%tl381926381986%_
                           _%$%e381927381989%_
                           _%$%hd381928381992%_
                           _%$%tl381929381994%_
                           _%$%e381930381997%_
                           _%$%hd381931382000%_
                           _%$%tl381932382002%_)
                    (let ((_%$%g381909382005%_ _%$%hd381931382000%_)
                          (_%$%g381910382006%_ _%$%hd381928381992%_)
                          (_%$%g381911382007%_ _%$%hd381925381984%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g381911382007%_))
                          (_%__kont393155393156%_
                           _%$%g381909382005%_
                           _%$%g381910382006%_
                           _%$%g381911382007%_)
                          (_%__kont393157393158%_)))))
                 (_%__match393270393271%_
                  (lambda (_%$%e381912381949%_
                           _%$%hd381913381952%_
                           _%$%tl381914381954%_
                           _%$%e381915381957%_
                           _%$%hd381916381960%_
                           _%$%tl381917381962%_
                           _%$%e381918381965%_
                           _%$%hd381919381968%_
                           _%$%tl381920381970%_
                           _%$%e381921381973%_
                           _%$%hd381922381976%_
                           _%$%tl381923381978%_
                           _%$%e381924381981%_
                           _%$%hd381925381984%_
                           _%$%tl381926381986%_
                           _%$%e381927381989%_
                           _%$%hd381928381992%_
                           _%$%tl381929381994%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl381929381994%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl381920381970%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl381917381962%_))
                                (let ((_%$%e381930381997%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl381917381962%_))))
                                  (let ((_%$%tl381932382002%_
                                         (##cdr _%$%e381930381997%_))
                                        (_%$%hd381931382000%_
                                         (##car _%$%e381930381997%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl381932382002%_))
                                        (_%__match393282393283%_
                                         _%$%e381912381949%_
                                         _%$%hd381913381952%_
                                         _%$%tl381914381954%_
                                         _%$%e381915381957%_
                                         _%$%hd381916381960%_
                                         _%$%tl381917381962%_
                                         _%$%e381918381965%_
                                         _%$%hd381919381968%_
                                         _%$%tl381920381970%_
                                         _%$%e381921381973%_
                                         _%$%hd381922381976%_
                                         _%$%tl381923381978%_
                                         _%$%e381924381981%_
                                         _%$%hd381925381984%_
                                         _%$%tl381926381986%_
                                         _%$%e381927381989%_
                                         _%$%hd381928381992%_
                                         _%$%tl381929381994%_
                                         _%$%e381930381997%_
                                         _%$%hd381931382000%_
                                         _%$%tl381932382002%_)
                                        (_%__kont393157393158%_))))
                                (_%__kont393157393158%_))
                            (_%__kont393157393158%_))
                        (_%__kont393157393158%_))))
                 (_%__match393232393233%_
                  (lambda (_%$%e381879382129%_
                           _%$%hd381880382132%_
                           _%$%tl381881382134%_
                           _%$%e381882382137%_
                           _%$%hd381883382140%_
                           _%$%tl381884382142%_
                           _%$%e381885382145%_
                           _%$%hd381886382148%_
                           _%$%tl381887382150%_
                           _%$%e381888382153%_
                           _%$%hd381889382156%_
                           _%$%tl381890382158%_
                           _%$%e381891382161%_
                           _%$%hd381892382164%_
                           _%$%tl381893382166%_
                           _%$%e381894382169%_
                           _%$%hd381895382172%_
                           _%$%tl381896382174%_
                           _%$%e381897382177%_
                           _%$%hd381898382180%_
                           _%$%tl381899382182%_
                           _%$%e381900382185%_
                           _%$%hd381901382188%_
                           _%$%tl381902382190%_
                           _%$%e381903382193%_
                           _%$%hd381904382196%_
                           _%$%tl381905382198%_
                           _%$%e381906382201%_
                           _%$%hd381907382204%_
                           _%$%tl381908382206%_)
                    (let ((_%$%g381876382209%_ _%$%hd381907382204%_)
                          (_%$%g381877382210%_ _%$%hd381904382196%_)
                          (_%$%g381878382211%_ _%$%hd381892382164%_))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%g381878382211%_))
                          (_%__kont393153393154%_
                           _%$%g381876382209%_
                           _%$%g381877382210%_
                           _%$%g381878382211%_)
                          (_%__match393282393283%_
                           _%$%e381879382129%_
                           _%$%hd381880382132%_
                           _%$%tl381881382134%_
                           _%$%e381882382137%_
                           _%$%hd381883382140%_
                           _%$%tl381884382142%_
                           _%$%e381885382145%_
                           _%$%hd381886382148%_
                           _%$%tl381887382150%_
                           _%$%e381888382153%_
                           _%$%hd381889382156%_
                           _%$%tl381890382158%_
                           _%$%e381891382161%_
                           _%$%hd381892382164%_
                           _%$%tl381893382166%_
                           _%$%e381894382169%_
                           _%$%hd381895382172%_
                           _%$%tl381896382174%_
                           _%$%e381906382201%_
                           _%$%hd381907382204%_
                           _%$%tl381908382206%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx393151393152%_))
                (let ((_%$%e381879382129%_
                       (let () (##fast-call gx#stx-e _%__stx393151393152%_))))
                  (let ((_%$%tl381881382134%_ (##cdr _%$%e381879382129%_))
                        (_%$%hd381880382132%_ (##car _%$%e381879382129%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl381881382134%_))
                        (let ((_%$%e381882382137%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl381881382134%_))))
                          (let ((_%$%tl381884382142%_
                                 (##cdr _%$%e381882382137%_))
                                (_%$%hd381883382140%_
                                 (##car _%$%e381882382137%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd381883382140%_))
                                (let ((_%$%e381885382145%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd381883382140%_))))
                                  (let ((_%$%tl381887382150%_
                                         (##cdr _%$%e381885382145%_))
                                        (_%$%hd381886382148%_
                                         (##car _%$%e381885382145%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd381886382148%_))
                                        (let ((_%$%e381888382153%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd381886382148%_))))
                                          (let ((_%$%tl381890382158%_
                                                 (##cdr _%$%e381888382153%_))
                                                (_%$%hd381889382156%_
                                                 (##car _%$%e381888382153%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd381889382156%_))
                                                (let ((_%$%e381891382161%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd381889382156%_))))
                                                  (let ((_%$%tl381893382166%_
                                                         (##cdr _%$%e381891382161%_))
                                                        (_%$%hd381892382164%_
                                                         (##car _%$%e381891382161%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl381893382166%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl381890382158%_))
                                                            (let ((_%$%e381894382169%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl381890382158%_))))
                      (let ((_%$%tl381896382174%_ (##cdr _%$%e381894382169%_))
                            (_%$%hd381895382172%_ (##car _%$%e381894382169%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd381895382172%_))
                            (let ((_%$%e381897382177%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd381895382172%_))))
                              (let ((_%$%tl381899382182%_
                                     (##cdr _%$%e381897382177%_))
                                    (_%$%hd381898382180%_
                                     (##car _%$%e381897382177%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd381898382180%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#lambda
                                           _%$%hd381898382180%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl381899382182%_))
                                            (let ((_%$%e381900382185%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl381899382182%_))))
                                              (let ((_%$%tl381902382190%_
                                                     (##cdr _%$%e381900382185%_))
                                                    (_%$%hd381901382188%_
                                                     (##car _%$%e381900382185%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl381902382190%_))
                                                    (let ((_%$%e381903382193%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl381902382190%_))))
                                                      (let ((_%$%tl381905382198%_
                                                             (##cdr _%$%e381903382193%_))
                                                            (_%$%hd381904382196%_
                                                             (##car _%$%e381903382193%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl381905382198%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl381896382174%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl381887382150%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl381884382142%_))
                                (let ((_%$%e381906382201%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl381884382142%_))))
                                  (let ((_%$%tl381908382206%_
                                         (##cdr _%$%e381906382201%_))
                                        (_%$%hd381907382204%_
                                         (##car _%$%e381906382201%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl381908382206%_))
                                        (_%__match393232393233%_
                                         _%$%e381879382129%_
                                         _%$%hd381880382132%_
                                         _%$%tl381881382134%_
                                         _%$%e381882382137%_
                                         _%$%hd381883382140%_
                                         _%$%tl381884382142%_
                                         _%$%e381885382145%_
                                         _%$%hd381886382148%_
                                         _%$%tl381887382150%_
                                         _%$%e381888382153%_
                                         _%$%hd381889382156%_
                                         _%$%tl381890382158%_
                                         _%$%e381891382161%_
                                         _%$%hd381892382164%_
                                         _%$%tl381893382166%_
                                         _%$%e381894382169%_
                                         _%$%hd381895382172%_
                                         _%$%tl381896382174%_
                                         _%$%e381897382177%_
                                         _%$%hd381898382180%_
                                         _%$%tl381899382182%_
                                         _%$%e381900382185%_
                                         _%$%hd381901382188%_
                                         _%$%tl381902382190%_
                                         _%$%e381903382193%_
                                         _%$%hd381904382196%_
                                         _%$%tl381905382198%_
                                         _%$%e381906382201%_
                                         _%$%hd381907382204%_
                                         _%$%tl381908382206%_)
                                        (_%__kont393157393158%_))))
                                (_%__kont393157393158%_))
                            (_%__kont393157393158%_))
                        (_%__kont393157393158%_))
                    (_%__match393270393271%_
                     _%$%e381879382129%_
                     _%$%hd381880382132%_
                     _%$%tl381881382134%_
                     _%$%e381882382137%_
                     _%$%hd381883382140%_
                     _%$%tl381884382142%_
                     _%$%e381885382145%_
                     _%$%hd381886382148%_
                     _%$%tl381887382150%_
                     _%$%e381888382153%_
                     _%$%hd381889382156%_
                     _%$%tl381890382158%_
                     _%$%e381891382161%_
                     _%$%hd381892382164%_
                     _%$%tl381893382166%_
                     _%$%e381894382169%_
                     _%$%hd381895382172%_
                     _%$%tl381896382174%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match393270393271%_
                                                     _%$%e381879382129%_
                                                     _%$%hd381880382132%_
                                                     _%$%tl381881382134%_
                                                     _%$%e381882382137%_
                                                     _%$%hd381883382140%_
                                                     _%$%tl381884382142%_
                                                     _%$%e381885382145%_
                                                     _%$%hd381886382148%_
                                                     _%$%tl381887382150%_
                                                     _%$%e381888382153%_
                                                     _%$%hd381889382156%_
                                                     _%$%tl381890382158%_
                                                     _%$%e381891382161%_
                                                     _%$%hd381892382164%_
                                                     _%$%tl381893382166%_
                                                     _%$%e381894382169%_
                                                     _%$%hd381895382172%_
                                                     _%$%tl381896382174%_))))
                                            (_%__match393270393271%_
                                             _%$%e381879382129%_
                                             _%$%hd381880382132%_
                                             _%$%tl381881382134%_
                                             _%$%e381882382137%_
                                             _%$%hd381883382140%_
                                             _%$%tl381884382142%_
                                             _%$%e381885382145%_
                                             _%$%hd381886382148%_
                                             _%$%tl381887382150%_
                                             _%$%e381888382153%_
                                             _%$%hd381889382156%_
                                             _%$%tl381890382158%_
                                             _%$%e381891382161%_
                                             _%$%hd381892382164%_
                                             _%$%tl381893382166%_
                                             _%$%e381894382169%_
                                             _%$%hd381895382172%_
                                             _%$%tl381896382174%_))
                                        (_%__match393270393271%_
                                         _%$%e381879382129%_
                                         _%$%hd381880382132%_
                                         _%$%tl381881382134%_
                                         _%$%e381882382137%_
                                         _%$%hd381883382140%_
                                         _%$%tl381884382142%_
                                         _%$%e381885382145%_
                                         _%$%hd381886382148%_
                                         _%$%tl381887382150%_
                                         _%$%e381888382153%_
                                         _%$%hd381889382156%_
                                         _%$%tl381890382158%_
                                         _%$%e381891382161%_
                                         _%$%hd381892382164%_
                                         _%$%tl381893382166%_
                                         _%$%e381894382169%_
                                         _%$%hd381895382172%_
                                         _%$%tl381896382174%_))
                                    (_%__match393270393271%_
                                     _%$%e381879382129%_
                                     _%$%hd381880382132%_
                                     _%$%tl381881382134%_
                                     _%$%e381882382137%_
                                     _%$%hd381883382140%_
                                     _%$%tl381884382142%_
                                     _%$%e381885382145%_
                                     _%$%hd381886382148%_
                                     _%$%tl381887382150%_
                                     _%$%e381888382153%_
                                     _%$%hd381889382156%_
                                     _%$%tl381890382158%_
                                     _%$%e381891382161%_
                                     _%$%hd381892382164%_
                                     _%$%tl381893382166%_
                                     _%$%e381894382169%_
                                     _%$%hd381895382172%_
                                     _%$%tl381896382174%_))))
                            (_%__match393270393271%_
                             _%$%e381879382129%_
                             _%$%hd381880382132%_
                             _%$%tl381881382134%_
                             _%$%e381882382137%_
                             _%$%hd381883382140%_
                             _%$%tl381884382142%_
                             _%$%e381885382145%_
                             _%$%hd381886382148%_
                             _%$%tl381887382150%_
                             _%$%e381888382153%_
                             _%$%hd381889382156%_
                             _%$%tl381890382158%_
                             _%$%e381891382161%_
                             _%$%hd381892382164%_
                             _%$%tl381893382166%_
                             _%$%e381894382169%_
                             _%$%hd381895382172%_
                             _%$%tl381896382174%_))))
                    (_%__kont393157393158%_))
                (_%__kont393157393158%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont393157393158%_))))
                                        (_%__kont393157393158%_))))
                                (_%__kont393157393158%_))))
                        (_%__kont393157393158%_))))
                (_%__kont393157393158%_)))))))
  (define gxc#result-ascription-let%
    (lambda (_%self381828%_ _%stx381829%_)
      (let ((_%self381838%_ _%self381828%_))
        (gxc#__result-ascription-let% _%self381838%_ _%stx381829%_))))
  (define gxc#__result-ascription-if%
    (lambda (_%self381787%_ _%stx381788%_)
      (let* ((_%self381797%_ _%self381787%_)
             (_%self381809%_
              (##unchecked-structure-ref _%self381797%_ '1 '#f '#f))
             (_%stx381812%_ _%stx381788%_)
             (_%facts381815%_ '())
             (_%self381819%_ _%self381809%_))
        (gxc#__conditional-operand-type
         _%self381819%_
         _%stx381812%_
         _%facts381815%_))))
  (define gxc#result-ascription-if%
    (lambda (_%self381765%_ _%stx381766%_)
      (let ((_%self381775%_ _%self381765%_))
        (gxc#__result-ascription-if% _%self381775%_ _%stx381766%_))))
  (define gxc#optional-spine
    (lambda (_%stx381742%_ _%longer381743%_ _%shorter381744%_)
      (let ((_%$%_381745381747%_
             (##structure-instance-of? _%longer381743%_ 'gxc#!application::t)))
        (if _%$%_381745381747%_
            (let* ((_%_381751%_ _%$%_381745381747%_)
                   (_%$%rule381753381755%_
                    (let ((__tmp394015
                           (##structure-ref
                            _%longer381743%_
                            '2
                            gxc#!application::t
                            '#f)))
                      (##fast-call
                       gxc#structural-rule
                       __tmp394015
                       'spine-extension))))
              (if _%$%rule381753381755%_
                  (let* ((_%rule381757%_ _%$%rule381753381755%_)
                         (_%$%_381758381760%_
                          (eq? (cadr (##structure-ref
                                      _%longer381743%_
                                      '4
                                      gxc#!application::t
                                      '#f))
                               _%shorter381744%_)))
                    (if _%$%_381758381760%_
                        (let* ((_%_381762%_ _%$%_381758381760%_)
                               (__tmp394016 (car _%rule381757%_)))
                          (##fast-call
                           gxc#structural-view
                           _%stx381742%_
                           _%longer381743%_
                           __tmp394016))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__conditional-operand-type
    (lambda (_%self381604%_ _%stx381605%_ _%facts381606%_)
      (let* ((_%self381615%_ _%self381604%_)
             (_%$%g381627381648%_
              (lambda (_%$%g381628381645%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g381628381645%_))))
             (_%$%g381626381739%_
              (lambda (_%$%g381628381651%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g381628381651%_))
                    (let ((_%$%e381632381653%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g381628381651%_))))
                      (let ((_%$%hd381633381656%_ (##car _%$%e381632381653%_))
                            (_%$%tl381634381658%_ (##cdr _%$%e381632381653%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl381634381658%_))
                            (let ((_%$%e381635381661%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl381634381658%_))))
                              (let ((_%$%hd381636381664%_
                                     (##car _%$%e381635381661%_))
                                    (_%$%tl381637381666%_
                                     (##cdr _%$%e381635381661%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl381637381666%_))
                                    (let ((_%$%e381638381669%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl381637381666%_))))
                                      (let ((_%$%hd381639381672%_
                                             (##car _%$%e381638381669%_))
                                            (_%$%tl381640381674%_
                                             (##cdr _%$%e381638381669%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl381640381674%_))
                                            (let ((_%$%e381641381677%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl381640381674%_))))
                                              (let ((_%$%hd381642381680%_
                                                     (##car _%$%e381641381677%_))
                                                    (_%$%tl381643381682%_
                                                     (##cdr _%$%e381641381677%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl381643381682%_))
                                                    (let ((_g394017_
                                                           (let ((_%val381705%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp394018
                                 (let ()
                                   (##fast-call
                                    unchecked-slot-ref
                                    _%self381615%_
                                    'split))))
                            (declare (not safe))
                            (__tmp394018
                             _%$%hd381636381664%_
                             _%facts381606%_))))
                     (if (and (##fx= (if (##values? _%val381705%_)
                                         (##values-length _%val381705%_)
                                         '1)
                                     '2)
                              (let ((_%val381710%_
                                     (let ()
                                       (##fast-call
                                        values-ref
                                        _%val381705%_
                                        '0))))
                                (or (not _%val381710%_)
                                    (let ()
                                      (##fast-call
                                       list-of?__1
                                       gxc#inference-proof?
                                       _%val381710%_))))
                              (let ((_%val381717%_
                                     (let ()
                                       (##fast-call
                                        values-ref
                                        _%val381705%_
                                        '1))))
                                (or (not _%val381717%_)
                                    (let ()
                                      (##fast-call
                                       list-of?__1
                                       gxc#inference-proof?
                                       _%val381717%_)))))
                         _%val381705%_
                         (begin
                           (let ()
                             (declare (not safe))
                             (raise-contract-violation-error
                              '"contract violation"
                              'context:
                              'gerbil/compiler/optimize-proof
                              'contract:
                              '((lambda (val)
                                  (and (fx= (values-count val) 2)
                                       ((lambda (val)
                                          (or (not val)
                                              ((lambda (val)
                                                 (and (true val)
                                                      (list-of?
                                                       inference-proof?
                                                       val)))
                                               val)))
                                        (values-ref val 0))
                                       ((lambda (val)
                                          (or (not val)
                                              ((lambda (val)
                                                 (and (true val)
                                                      (list-of?
                                                       inference-proof?
                                                       val)))
                                               val)))
                                        (values-ref val 1))))
                                val)
                              'value:
                              _%val381705%_))
                           '#!void)))))
              (begin
                #!void
                (let ((_%then381724%_ (##values-ref _g394017_ 0))
                      (_%else381725%_ (##values-ref _g394017_ 1)))
                  (let ((_%a381727%_
                         (if _%then381724%_
                             (gxc#path-operand-type
                              _%self381615%_
                              _%$%hd381639381672%_
                              _%then381724%_)
                             (let ((__obj393722
                                    (##structure gxc#!abort::t '#f)))
                               (let ()
                                 (##fast-call gxc#!abort:::init! __obj393722))
                               __obj393722)))
                        (_%b381728%_
                         (if _%else381725%_
                             (gxc#path-operand-type
                              _%self381615%_
                              _%$%hd381642381680%_
                              _%else381725%_)
                             (let ((__obj393723
                                    (##structure gxc#!abort::t '#f)))
                               (let ()
                                 (##fast-call gxc#!abort:::init! __obj393723))
                               __obj393723))))
                    (if _%a381727%_
                        (if _%b381728%_
                            (if (or (let ()
                                      (##fast-call
                                       gxc#structural-type?
                                       _%a381727%_))
                                    (let ()
                                      (##fast-call
                                       gxc#structural-type?
                                       _%b381728%_)))
                                (let ((_%$e381733%_
                                       (gxc#optional-spine
                                        _%stx381605%_
                                        _%a381727%_
                                        _%b381728%_)))
                                  (if _%$e381733%_
                                      _%$e381733%_
                                      (let ((_%$e381736%_
                                             (gxc#optional-spine
                                              _%stx381605%_
                                              _%b381728%_
                                              _%a381727%_)))
                                        (if _%$e381736%_
                                            _%$e381736%_
                                            (let ((__tmp394019
                                                   (cons _%a381727%_
                                                         (cons _%b381728%_
                                                               '()))))
                                              (##fast-call
                                               gxc#union-type
                                               __tmp394019))))))
                                (let ()
                                  (##fast-call
                                   gxc#greatest-common-type
                                   _%stx381605%_
                                   _%a381727%_
                                   _%b381728%_)))
                            '#f)
                        '#f)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g381627381648%_
                                                       _%$%g381628381651%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g381627381648%_
                                               _%$%g381628381651%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g381627381648%_
                                       _%$%g381628381651%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g381627381648%_ _%$%g381628381651%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g381627381648%_ _%$%g381628381651%_))))))
        (declare (not safe))
        (_%$%g381626381739%_ _%stx381605%_))))
  (define gxc#conditional-operand-type
    (lambda (_%self381581%_ _%stx381582%_ _%facts381583%_)
      (let ((_%self381592%_ _%self381581%_))
        (gxc#__conditional-operand-type
         _%self381592%_
         _%stx381582%_
         _%facts381583%_))))
  (define gxc#result-operand-type
    (lambda (_%context381501%_ _%expr381502%_)
      (let* ((_%type381504%_
              (let ()
                (##fast-call gxc#apply-basic-expression-type _%expr381502%_)))
             (_%__stx393285393286%_ _%expr381502%_)
             (_%$%g381507381523%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx393285393286%_)))))
        (let ((_%__kont393287393288%_
               (lambda (_%$%g381509381559%_)
                 (let ((_%$e381575%_
                        (gxc#result-lambda-type
                         _%context381501%_
                         (let ()
                           (##fast-call
                            gxc#procedure-operand-type
                            _%expr381502%_
                            _%type381504%_))
                         _%$%g381509381559%_)))
                   (if _%$e381575%_ _%$e381575%_ _%type381504%_))))
              (_%__kont393289393290%_ (lambda () _%type381504%_)))
          (if (let () (##fast-call gx#stx-pair? _%__stx393285393286%_))
              (let ((_%$%e381510381535%_
                     (let () (##fast-call gx#stx-e _%__stx393285393286%_))))
                (let ((_%$%tl381512381540%_ (##cdr _%$%e381510381535%_))
                      (_%$%hd381511381538%_ (##car _%$%e381510381535%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd381511381538%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#lambda
                             _%$%hd381511381538%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl381512381540%_))
                              (let ((_%$%e381513381543%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl381512381540%_))))
                                (let ((_%$%tl381515381548%_
                                       (##cdr _%$%e381513381543%_))
                                      (_%$%hd381514381546%_
                                       (##car _%$%e381513381543%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl381515381548%_))
                                      (let ((_%$%e381516381551%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl381515381548%_))))
                                        (let ((_%$%tl381518381556%_
                                               (##cdr _%$%e381516381551%_))
                                              (_%$%hd381517381554%_
                                               (##car _%$%e381516381551%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl381518381556%_))
                                              (_%__kont393287393288%_
                                               _%$%hd381517381554%_)
                                              (_%__kont393289393290%_))))
                                      (_%__kont393289393290%_))))
                              (_%__kont393289393290%_))
                          (_%__kont393289393290%_))
                      (_%__kont393289393290%_))))
              (_%__kont393289393290%_))))))
  (define gxc#__result-ascription-call%
    (lambda (_%self381378%_ _%stx381379%_)
      (let* ((_%self381388%_ _%self381378%_)
             (_%__stx393317393318%_ _%stx381379%_)
             (_%$%g381401381421%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx393317393318%_)))))
        (let ((_%__kont393319393320%_
               (lambda (_%$%g381403381465%_ _%$%g381404381466%_)
                 (let ((_%$e381488%_
                        (let ((__tmp394020
                               (lambda (_%$%g381483381485%_)
                                 (gxc#result-operand-type
                                  (##unchecked-structure-ref
                                   _%self381388%_
                                   '1
                                   '#f
                                   '#f)
                                  _%$%g381483381485%_))))
                          (##fast-call
                           gxc#declared-call-result__%
                           _%$%g381404381466%_
                           _%$%g381403381465%_
                           __tmp394020))))
                   (if _%$e381488%_
                       _%$e381488%_
                       (let ((_%$e381495%_
                              (if (let ()
                                    (##fast-call
                                     gxc#mutable-binding?
                                     _%$%g381404381466%_))
                                  '#f
                                  (let ((__tmp394021
                                         (lambda (_%$%g381490381492%_)
                                           (gxc#path-operand-type
                                            (##unchecked-structure-ref
                                             _%self381388%_
                                             '1
                                             '#f
                                             '#f)
                                            _%$%g381490381492%_
                                            '()))))
                                    (##fast-call
                                     gxc#apply-call-result-rule__%
                                     _%stx381379%_
                                     _%$%g381404381466%_
                                     _%$%g381403381465%_
                                     __tmp394021)))))
                         (if _%$e381495%_
                             _%$e381495%_
                             (let ()
                               (##fast-call
                                gxc#fresh-operand-type
                                _%$%g381404381466%_
                                _%$%g381403381465%_
                                gxc#soft-operand-type))))))))
              (_%__kont393321393322%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx393317393318%_))
              (let ((_%$%e381405381433%_
                     (let () (##fast-call gx#stx-e _%__stx393317393318%_))))
                (let ((_%$%tl381407381438%_ (##cdr _%$%e381405381433%_))
                      (_%$%hd381406381436%_ (##car _%$%e381405381433%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl381407381438%_))
                      (let ((_%$%e381408381441%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl381407381438%_))))
                        (let ((_%$%tl381410381446%_
                               (##cdr _%$%e381408381441%_))
                              (_%$%hd381409381444%_
                               (##car _%$%e381408381441%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd381409381444%_))
                              (let ((_%$%e381411381449%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd381409381444%_))))
                                (let ((_%$%tl381413381454%_
                                       (##cdr _%$%e381411381449%_))
                                      (_%$%hd381412381452%_
                                       (##car _%$%e381411381449%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd381412381452%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd381412381452%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl381413381454%_))
                                              (let ((_%$%e381414381457%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl381413381454%_))))
                                                (let ((_%$%tl381416381462%_
                                                       (##cdr _%$%e381414381457%_))
                                                      (_%$%hd381415381460%_
                                                       (##car _%$%e381414381457%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl381416381462%_))
                                                      (_%__kont393319393320%_
                                                       _%$%tl381410381446%_
                                                       _%$%hd381415381460%_)
                                                      (_%__kont393321393322%_))))
                                              (_%__kont393321393322%_))
                                          (_%__kont393321393322%_))
                                      (_%__kont393321393322%_))))
                              (_%__kont393321393322%_))))
                      (_%__kont393321393322%_))))
              (_%__kont393321393322%_))))))
  (define gxc#result-ascription-call%
    (lambda (_%self381356%_ _%stx381357%_)
      (let ((_%self381366%_ _%self381356%_))
        (gxc#__result-ascription-call% _%self381366%_ _%stx381357%_))))
  (define gxc#__result-ascription-annotation%
    (lambda (_%self381140%_ _%stx381141%_)
      (let* ((_%self381150%_ _%self381140%_)
             (_%__stx393355393356%_ _%stx381141%_)
             (_%$%g381164381206%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx393355393356%_)))))
        (let ((_%__kont393357393358%_
               (lambda (_%$%g381166381340%_)
                 (gxc#loop-construction-type__0
                  (##unchecked-structure-ref _%self381150%_ '1 '#f '#f)
                  _%$%g381166381340%_)))
              (_%__kont393359393360%_
               (lambda (_%$%g381176381294%_)
                 (let ((__tmp394022
                        (cons (let ()
                                (##fast-call gx#datum->syntax__0 '#f '@type))
                              (cons _%$%g381176381294%_ '()))))
                   (##fast-call
                    gxc#basic-expression-type-annotation-typedecl
                    _%stx381141%_
                    __tmp394022))))
              (_%__kont393361393362%_
               (lambda (_%$%g381192381235%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self381150%_
                    _%$%g381192381235%_)))))
          (let* ((_%__match393436393437%_
                  (lambda (_%$%e381193381211%_
                           _%$%hd381194381214%_
                           _%$%tl381195381216%_
                           _%$%e381196381219%_
                           _%$%hd381197381222%_
                           _%$%tl381198381224%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl381198381224%_))
                        (let ((_%$%e381199381227%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl381198381224%_))))
                          (let ((_%$%tl381201381232%_
                                 (##cdr _%$%e381199381227%_))
                                (_%$%hd381200381230%_
                                 (##car _%$%e381199381227%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl381201381232%_))
                                (_%__kont393361393362%_ _%$%hd381200381230%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g381164381206%_)))))
                        (let () (declare (not safe)) (_%$%g381164381206%_)))))
                 (_%__match393398393399%_
                  (lambda (_%$%e381177381254%_
                           _%$%hd381178381257%_
                           _%$%tl381179381259%_
                           _%$%e381180381262%_
                           _%$%hd381181381265%_
                           _%$%tl381182381267%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd381181381265%_))
                        (let ((_%$%e381183381270%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd381181381265%_))))
                          (let ((_%$%tl381185381275%_
                                 (##cdr _%$%e381183381270%_))
                                (_%$%hd381184381273%_
                                 (##car _%$%e381183381270%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd381184381273%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '@type
                                       _%$%hd381184381273%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl381185381275%_))
                                        (let ((_%$%e381186381278%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl381185381275%_))))
                                          (let ((_%$%tl381188381283%_
                                                 (##cdr _%$%e381186381278%_))
                                                (_%$%hd381187381281%_
                                                 (##car _%$%e381186381278%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl381188381283%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl381182381267%_))
                                                    (let ((_%$%e381189381286%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl381182381267%_))))
                                                      (let ((_%$%tl381191381291%_
                                                             (##cdr _%$%e381189381286%_))
                                                            (_%$%hd381190381289%_
                                                             (##car _%$%e381189381286%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl381191381291%_))
                                                            (_%__kont393359393360%_
                                                             _%$%hd381187381281%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g381164381206%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g381164381206%_)))
                                                (_%__match393436393437%_
                                                 _%$%e381177381254%_
                                                 _%$%hd381178381257%_
                                                 _%$%tl381179381259%_
                                                 _%$%e381180381262%_
                                                 _%$%hd381181381265%_
                                                 _%$%tl381182381267%_))))
                                        (_%__match393436393437%_
                                         _%$%e381177381254%_
                                         _%$%hd381178381257%_
                                         _%$%tl381179381259%_
                                         _%$%e381180381262%_
                                         _%$%hd381181381265%_
                                         _%$%tl381182381267%_))
                                    (_%__match393436393437%_
                                     _%$%e381177381254%_
                                     _%$%hd381178381257%_
                                     _%$%tl381179381259%_
                                     _%$%e381180381262%_
                                     _%$%hd381181381265%_
                                     _%$%tl381182381267%_))
                                (_%__match393436393437%_
                                 _%$%e381177381254%_
                                 _%$%hd381178381257%_
                                 _%$%tl381179381259%_
                                 _%$%e381180381262%_
                                 _%$%hd381181381265%_
                                 _%$%tl381182381267%_))))
                        (_%__match393436393437%_
                         _%$%e381177381254%_
                         _%$%hd381178381257%_
                         _%$%tl381179381259%_
                         _%$%e381180381262%_
                         _%$%hd381181381265%_
                         _%$%tl381182381267%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx393355393356%_))
                (let ((_%$%e381167381316%_
                       (let () (##fast-call gx#stx-e _%__stx393355393356%_))))
                  (let ((_%$%tl381169381321%_ (##cdr _%$%e381167381316%_))
                        (_%$%hd381168381319%_ (##car _%$%e381167381316%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl381169381321%_))
                        (let ((_%$%e381170381324%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl381169381321%_))))
                          (let ((_%$%tl381172381329%_
                                 (##cdr _%$%e381170381324%_))
                                (_%$%hd381171381327%_
                                 (##car _%$%e381170381324%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd381171381327%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '@loop
                                       _%$%hd381171381327%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl381172381329%_))
                                        (let ((_%$%e381173381332%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl381172381329%_))))
                                          (let ((_%$%tl381175381337%_
                                                 (##cdr _%$%e381173381332%_))
                                                (_%$%hd381174381335%_
                                                 (##car _%$%e381173381332%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl381175381337%_))
                                                (_%__kont393357393358%_
                                                 _%$%hd381174381335%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g381164381206%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g381164381206%_)))
                                    (_%__match393436393437%_
                                     _%$%e381167381316%_
                                     _%$%hd381168381319%_
                                     _%$%tl381169381321%_
                                     _%$%e381170381324%_
                                     _%$%hd381171381327%_
                                     _%$%tl381172381329%_))
                                (_%__match393398393399%_
                                 _%$%e381167381316%_
                                 _%$%hd381168381319%_
                                 _%$%tl381169381321%_
                                 _%$%e381170381324%_
                                 _%$%hd381171381327%_
                                 _%$%tl381172381329%_))))
                        (let () (declare (not safe)) (_%$%g381164381206%_)))))
                (let () (declare (not safe)) (_%$%g381164381206%_))))))))
  (define gxc#result-ascription-annotation%
    (lambda (_%self381118%_ _%stx381119%_)
      (let ((_%self381128%_ _%self381118%_))
        (gxc#__result-ascription-annotation% _%self381128%_ _%stx381119%_))))
  (define gxc#__proof-operand-context
    (lambda (_%self381031%_ _%operands381032%_)
      (let* ((_%self381041%_ _%self381031%_)
             (_%entry381056%_
              (let ((_%$e381053%_
                     (let ()
                       (##fast-call
                        unchecked-slot-ref
                        _%self381041%_
                        'facts))))
                (if _%$e381053%_ _%$e381053%_ '())))
             (_%facts381074%_
              (if (let ()
                    (##fast-call
                     andmap__0
                     gxc#atomic-operand?
                     _%operands381032%_))
                  _%entry381056%_
                  (let* ((_%context381058%_ _%self381041%_)
                         (_%facts381061%_ _%entry381056%_)
                         (_%context381065%_ _%context381058%_))
                    (gxc#__before-opaque-operation
                     _%context381065%_
                     _%facts381061%_))))
             (_%self381077%_ _%self381041%_)
             (_%facts381108%_
              (let ((__tmp394025
                     (let ()
                       (##fast-call
                        unchecked-slot-ref
                        _%self381041%_
                        'effects)))
                    (__tmp394023
                     (lambda (_%policy381080%_)
                       (let ((__tmp394024
                              (lambda (_%$%g381081381083%_)
                                (let* ((_%stx381086%_ _%$%g381081381083%_)
                                       (_%policy381089%_ _%policy381080%_)
                                       (_%policy381096%_
                                        (let ((_%val381093%_ _%policy381089%_))
                                          (if (##structure-direct-instance-of?
                                               _%val381093%_
                                               'gxc#proof-effect::t)
                                              _%val381093%_
                                              (begin
                                                (let ()
                                                  (declare (not safe))
                                                  (raise-contract-violation-error
                                                   '"contract violation"
                                                   'context:
                                                   'gerbil/compiler/optimize-proof
                                                   'contract:
                                                   '(proof-effect? val)
                                                   'value:
                                                   _%val381093%_))
                                                '#!void)))))
                                  (##fast-call
                                   gxc#__apply-mentions-effect__%
                                   '#f
                                   _%policy381096%_
                                   _%stx381086%_)))))
                         (##fast-call
                          ormap__0
                          __tmp394024
                          _%operands381032%_)))))
                (##fast-call
                 gxc#invalidate-proof-facts
                 _%facts381074%_
                 __tmp394025
                 __tmp394023)))
             (_%self381112%_ _%self381077%_))
        (gxc#__with-proof-facts _%self381112%_ _%facts381108%_))))
  (define gxc#proof-operand-context
    (lambda (_%self381009%_ _%operands381010%_)
      (let ((_%self381019%_ _%self381009%_))
        (gxc#__proof-operand-context _%self381019%_ _%operands381010%_))))
  (define gxc#path-reference-type
    (lambda (_%id380912%_ _%facts380913%_ _%nominal?380914%_)
      (let ((_%$%name380915380917%_
             (let () (##fast-call gxc#proof-reference _%id380912%_))))
        (if _%$%name380915380917%_
            (let* ((_%name380919%_ _%$%name380915380917%_)
                   (_%source380921%_
                    (let ()
                      (##fast-call
                       gxc#proof-alias
                       _%name380919%_
                       _%facts380913%_)))
                   (__tmp394026
                    (lambda (_%p380923%_)
                      (let* ((_%$%g380924380944%_
                              (##direct-structure-ref
                               _%p380923%_
                               '1
                               gxc#inference-proof::t
                               '#f))
                             (_%$%else380927380952%_ (lambda () '#f)))
                        (let ((_%$%K380936380987%_
                               (lambda (_%type380984%_ _%id380985%_)
                                 (if (eq? _%id380985%_ _%source380921%_)
                                     _%type380984%_
                                     '#f)))
                              (_%$%K380929380959%_
                               (lambda (_%type380956%_ _%id380957%_)
                                 (if _%nominal?380914%_
                                     (if (eq? _%id380957%_ _%source380921%_)
                                         _%type380956%_
                                         '#f)
                                     '#f))))
                          (if (pair? _%$%g380924380944%_)
                              (let ((_%$%tl380938380992%_
                                     (##cdr _%$%g380924380944%_))
                                    (_%$%hd380937380990%_
                                     (##car _%$%g380924380944%_)))
                                (if (##eq? _%$%hd380937380990%_ 'product-shape)
                                    (if (pair? _%$%tl380938380992%_)
                                        (let ((_%$%tl380940380997%_
                                               (##cdr _%$%tl380938380992%_))
                                              (_%$%hd380939380995%_
                                               (##car _%$%tl380938380992%_)))
                                          (if (pair? _%$%tl380940380997%_)
                                              (let ((_%$%tl380942381004%_
                                                     (##cdr _%$%tl380940380997%_))
                                                    (_%$%hd380941381002%_
                                                     (##car _%$%tl380940380997%_)))
                                                (if (null? _%$%tl380942381004%_)
                                                    (let ((_%id381000%_
                                                           _%$%hd380939380995%_)
                                                          (_%type381007%_
                                                           _%$%hd380941381002%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K380936380987%_
                                                         _%type381007%_
                                                         _%id381000%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else380927380952%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else380927380952%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else380927380952%_)))
                                    (if (##eq? _%$%hd380937380990%_
                                               'nominal-type)
                                        (if (pair? _%$%tl380938380992%_)
                                            (let ((_%$%tl380933380969%_
                                                   (##cdr _%$%tl380938380992%_))
                                                  (_%$%hd380932380967%_
                                                   (##car _%$%tl380938380992%_)))
                                              (if (pair? _%$%tl380933380969%_)
                                                  (let ((_%$%tl380935380976%_
                                                         (##cdr _%$%tl380933380969%_))
                                                        (_%$%hd380934380974%_
                                                         (##car _%$%tl380933380969%_)))
                                                    (if (null? _%$%tl380935380976%_)
                                                        (let ((_%id380972%_
                                                               _%$%hd380932380967%_)
                                                              (_%type380979%_
                                                               _%$%hd380934380974%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K380929380959%_
                                                             _%type380979%_
                                                             _%id380972%_)))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else380927380952%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else380927380952%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else380927380952%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else380927380952%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%else380927380952%_))))))))
              (##fast-call ormap__0 __tmp394026 _%facts380913%_))
            '#f))))
  (define gxc#projected-shape
    (lambda (_%expr380728%_ _%facts380729%_)
      (let* ((_%__stx393506393507%_ _%expr380728%_)
             (_%$%g380732380755%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx393506393507%_)))))
        (let ((_%__kont393508393509%_
               (lambda (_%$%g380734380807%_ _%$%g380735380808%_)
                 (let ((_%$%name380827380829%_
                        (let ()
                          (##fast-call
                           gxc#proof-operator
                           _%$%g380735380808%_))))
                   (if _%$%name380827380829%_
                       (let* ((_%name380831%_ _%$%name380827380829%_)
                              (_%$%decl380832380834%_
                               (let ()
                                 (##fast-call
                                  gxc#structural-rule
                                  _%name380831%_
                                  'project-path))))
                         (if _%$%decl380832380834%_
                             (let* ((_%decl380836%_ _%$%decl380832380834%_)
                                    (_%$%source380837380901%_
                                     (let* ((_%__stx393480393481%_
                                             _%$%g380734380807%_)
                                            (_%$%g380840380853%_
                                             (lambda ()
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%__stx393480393481%_)))))
                                       (let ((_%__kont393482393483%_
                                              (lambda (_%$%g380842380881%_)
                                                (gxc#path-reference-type
                                                 _%$%g380842380881%_
                                                 _%facts380729%_
                                                 '#f)))
                                             (_%__kont393484393485%_
                                              (lambda ()
                                                (gxc#projected-shape
                                                 _%$%g380734380807%_
                                                 _%facts380729%_))))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%__stx393480393481%_))
                                             (let ((_%$%e380843380865%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%__stx393480393481%_))))
                                               (let ((_%$%tl380845380870%_
                                                      (##cdr _%$%e380843380865%_))
                                                     (_%$%hd380844380868%_
                                                      (##car _%$%e380843380865%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd380844380868%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#ref
                                                            _%$%hd380844380868%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl380845380870%_))
                                                             (let ((_%$%e380846380873%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl380845380870%_))))
                       (let ((_%$%tl380848380878%_ (##cdr _%$%e380846380873%_))
                             (_%$%hd380847380876%_
                              (##car _%$%e380846380873%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl380848380878%_))
                             (_%__kont393482393483%_ _%$%hd380847380876%_)
                             (_%__kont393484393485%_))))
                     (_%__kont393484393485%_))
                 (_%__kont393484393485%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont393484393485%_))))
                                             (_%__kont393484393485%_))))))
                               (if _%$%source380837380901%_
                                   (let* ((_%source380903%_
                                           _%$%source380837380901%_)
                                          (__tmp394027
                                           (lambda (_%result380906%_
                                                    _%_380907%_)
                                             _%result380906%_)))
                                     (##fast-call
                                      gxc#project-path
                                      _%$%g380735380808%_
                                      _%decl380836%_
                                      _%source380903%_
                                      __tmp394027))
                                   '#f))
                             '#f))
                       '#f))))
              (_%__kont393510393511%_ (lambda () '#f)))
          (if (let () (##fast-call gx#stx-pair? _%__stx393506393507%_))
              (let ((_%$%e380736380767%_
                     (let () (##fast-call gx#stx-e _%__stx393506393507%_))))
                (let ((_%$%tl380738380772%_ (##cdr _%$%e380736380767%_))
                      (_%$%hd380737380770%_ (##car _%$%e380736380767%_)))
                  (if (let ()
                        (##fast-call gx#identifier? _%$%hd380737380770%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#call
                             _%$%hd380737380770%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl380738380772%_))
                              (let ((_%$%e380739380775%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl380738380772%_))))
                                (let ((_%$%tl380741380780%_
                                       (##cdr _%$%e380739380775%_))
                                      (_%$%hd380740380778%_
                                       (##car _%$%e380739380775%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%hd380740380778%_))
                                      (let ((_%$%e380742380783%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%hd380740380778%_))))
                                        (let ((_%$%tl380744380788%_
                                               (##cdr _%$%e380742380783%_))
                                              (_%$%hd380743380786%_
                                               (##car _%$%e380742380783%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd380743380786%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#ref
                                                     _%$%hd380743380786%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl380744380788%_))
                                                      (let ((_%$%e380745380791%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl380744380788%_))))
                                                        (let ((_%$%tl380747380796%_
                                                               (##cdr _%$%e380745380791%_))
                                                              (_%$%hd380746380794%_
                                                               (##car _%$%e380745380791%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl380747380796%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl380741380780%_))
                          (let ((_%$%e380748380799%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl380741380780%_))))
                            (let ((_%$%tl380750380804%_
                                   (##cdr _%$%e380748380799%_))
                                  (_%$%hd380749380802%_
                                   (##car _%$%e380748380799%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl380750380804%_))
                                  (_%__kont393508393509%_
                                   _%$%hd380749380802%_
                                   _%$%hd380746380794%_)
                                  (_%__kont393510393511%_))))
                          (_%__kont393510393511%_))
                      (_%__kont393510393511%_))))
              (_%__kont393510393511%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont393510393511%_))
                                              (_%__kont393510393511%_))))
                                      (_%__kont393510393511%_))))
                              (_%__kont393510393511%_))
                          (_%__kont393510393511%_))
                      (_%__kont393510393511%_))))
              (_%__kont393510393511%_))))))
  (define gxc#bind-projection
    (lambda (_%id380700%_ _%rhs380701%_ _%facts380702%_)
      (let ((_%$e380725%_
             (let ((_%$%_380703380705%_ (pair? _%facts380702%_)))
               (if _%$%_380703380705%_
                   (let* ((_%_380707%_ _%$%_380703380705%_)
                          (_%$%shape380708380710%_
                           (gxc#projected-shape
                            _%rhs380701%_
                            _%facts380702%_)))
                     (if _%$%shape380708380710%_
                         (let* ((_%shape380712%_ _%$%shape380708380710%_)
                                (_%$%_380713380715%_
                                 (let ()
                                   (##fast-call
                                    gxc#structural-type?
                                    _%shape380712%_))))
                           (if _%$%_380713380715%_
                               (let* ((_%_380717%_ _%$%_380713380715%_)
                                      (_%$%name380718380720%_
                                       (let ()
                                         (##fast-call
                                          gxc#proof-reference
                                          _%id380700%_))))
                                 (if _%$%name380718380720%_
                                     (let* ((_%name380722%_
                                             _%$%name380718380720%_)
                                            (__tmp394028
                                             (cons 'product-shape
                                                   (cons _%name380722%_
                                                         (cons _%shape380712%_
                                                               '())))))
                                       (##fast-call
                                        gxc#observe
                                        __tmp394028
                                        _%rhs380701%_
                                        _%facts380702%_))
                                     '#f))
                               '#f))
                         '#f))
                   '#f))))
        (if _%$e380725%_ _%$e380725%_ _%facts380702%_))))
  (define gxc#projection-operand-type
    (lambda (_%self380621%_ _%expr380622%_ _%facts380623%_)
      (let* ((_%type380625%_
              (gxc#path-operand-type
               _%self380621%_
               _%expr380622%_
               _%facts380623%_))
             (_%$e380697%_
              (if (##structure-instance-of? _%type380625%_ 'gxc#!class::t)
                  (let* ((_%__stx393556393557%_ _%expr380622%_)
                         (_%$%g380628380641%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx393556393557%_)))))
                    (let ((_%__kont393558393559%_
                           (lambda (_%$%g380630380669%_)
                             (let ((_%$%shape380682380684%_
                                    (gxc#path-reference-type
                                     _%$%g380630380669%_
                                     _%facts380623%_
                                     '#f)))
                               (if _%$%shape380682380684%_
                                   (let* ((_%shape380686%_
                                           _%$%shape380682380684%_)
                                          (_%$%group380687380689%_
                                           (let ()
                                             (##fast-call
                                              gxc#nonempty-spine-type
                                              _%expr380622%_
                                              _%shape380686%_))))
                                     (if _%$%group380687380689%_
                                         (let ((_%group380691%_
                                                _%$%group380687380689%_))
                                           (if (let ((__tmp394029
                                                      (##unchecked-structure-ref
                                                       _%group380691%_
                                                       '3
                                                       '#f
                                                       '#f)))
                                                 (##fast-call
                                                  gxc#!type-subtype?
                                                  _%type380625%_
                                                  __tmp394029))
                                               _%group380691%_
                                               '#f))
                                         '#f))
                                   '#f))))
                          (_%__kont393560393561%_ (lambda () '#f)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx393556393557%_))
                          (let ((_%$%e380631380653%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx393556393557%_))))
                            (let ((_%$%tl380633380658%_
                                   (##cdr _%$%e380631380653%_))
                                  (_%$%hd380632380656%_
                                   (##car _%$%e380631380653%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd380632380656%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd380632380656%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl380633380658%_))
                                          (let ((_%$%e380634380661%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl380633380658%_))))
                                            (let ((_%$%tl380636380666%_
                                                   (##cdr _%$%e380634380661%_))
                                                  (_%$%hd380635380664%_
                                                   (##car _%$%e380634380661%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl380636380666%_))
                                                  (_%__kont393558393559%_
                                                   _%$%hd380635380664%_)
                                                  (_%__kont393560393561%_))))
                                          (_%__kont393560393561%_))
                                      (_%__kont393560393561%_))
                                  (_%__kont393560393561%_))))
                          (_%__kont393560393561%_))))
                  '#f)))
        (if _%$e380697%_ _%$e380697%_ _%type380625%_))))
  (define gxc#path-operand-type
    (lambda (_%self380402%_ _%expr380403%_ _%facts380404%_)
      (let* ((_%__stx393582393583%_ _%expr380403%_)
             (_%$%g380410380445%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx393582393583%_)))))
        (let ((_%__kont393584393585%_
               (lambda ()
                 (let ((_%$e380615%_
                        (gxc#apply-result-ascription__%
                         '#f
                         _%self380402%_
                         _%expr380403%_)))
                   (if _%$e380615%_
                       _%$e380615%_
                       (let ()
                         (##fast-call
                          gxc#soft-operand-type__0
                          _%expr380403%_))))))
              (_%__kont393586393587%_
               (lambda (_%$%g380421380568%_)
                 (let ((_%$e380581%_
                        (gxc#loop-construction-type__0
                         _%self380402%_
                         _%$%g380421380568%_)))
                   (if _%$e380581%_
                       _%$e380581%_
                       (let ()
                         (##fast-call
                          gxc#soft-operand-type__0
                          _%expr380403%_))))))
              (_%__kont393588393589%_
               (lambda ()
                 (let* ((_%self380515%_ _%self380402%_)
                        (_%stx380518%_ _%expr380403%_)
                        (_%facts380521%_ _%facts380404%_)
                        (_%self380525%_ _%self380515%_))
                   (gxc#__conditional-operand-type
                    _%self380525%_
                    _%stx380518%_
                    _%facts380521%_))))
              (_%__kont393590393591%_
               (lambda (_%$%g380434380484%_)
                 (let ((_%$e380497%_
                        (gxc#path-reference-type
                         _%$%g380434380484%_
                         _%facts380404%_
                         '#t)))
                   (if _%$e380497%_
                       _%$e380497%_
                       (let ()
                         (##fast-call
                          gxc#soft-operand-type__0
                          _%expr380403%_))))))
              (_%__kont393592393593%_
               (lambda ()
                 (let ((_%$e380460%_
                        (let ((__tmp394031
                               (lambda (_%$%g380451380453%_)
                                 (gxc#path-operand-type
                                  _%self380402%_
                                  _%$%g380451380453%_
                                  _%facts380404%_)))
                              (__tmp394030
                               (lambda (_%$%g380455380457%_)
                                 (gxc#result-operand-type
                                  _%self380402%_
                                  _%$%g380455380457%_))))
                          (##fast-call
                           gxc#soft-operand-type__%
                           _%expr380403%_
                           __tmp394031
                           __tmp394030))))
                   (if _%$e380460%_
                       _%$e380460%_
                       (gxc#apply-result-ascription__%
                        '#f
                        _%self380402%_
                        _%expr380403%_))))))
          (let* ((_%__match393663393664%_
                  (lambda (_%$%e380435380468%_
                           _%$%hd380436380471%_
                           _%$%tl380437380473%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd380436380471%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl380437380473%_))
                            (let ((_%$%e380438380476%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl380437380473%_))))
                              (let ((_%$%tl380440380481%_
                                     (##cdr _%$%e380438380476%_))
                                    (_%$%hd380439380479%_
                                     (##car _%$%e380438380476%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl380440380481%_))
                                    (_%__kont393590393591%_
                                     _%$%hd380439380479%_)
                                    (_%__kont393592393593%_))))
                            (_%__kont393592393593%_))
                        (_%__kont393592393593%_))))
                 (_%__match393653393654%_
                  (lambda (_%$%e380431380505%_
                           _%$%hd380432380508%_
                           _%$%tl380433380510%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#if _%$%hd380432380508%_))
                        (_%__kont393588393589%_)
                        (_%__match393663393664%_
                         _%$%e380431380505%_
                         _%$%hd380432380508%_
                         _%$%tl380433380510%_))))
                 (_%__match393625393626%_
                  (lambda (_%$%e380422380544%_
                           _%$%hd380423380547%_
                           _%$%tl380424380549%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '%#begin-annotation
                           _%$%hd380423380547%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl380424380549%_))
                            (let ((_%$%e380425380552%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl380424380549%_))))
                              (let ((_%$%tl380427380557%_
                                     (##cdr _%$%e380425380552%_))
                                    (_%$%hd380426380555%_
                                     (##car _%$%e380425380552%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd380426380555%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '@loop
                                           _%$%hd380426380555%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl380427380557%_))
                                            (let ((_%$%e380428380560%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl380427380557%_))))
                                              (let ((_%$%tl380430380565%_
                                                     (##cdr _%$%e380428380560%_))
                                                    (_%$%hd380429380563%_
                                                     (##car _%$%e380428380560%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl380430380565%_))
                                                    (_%__kont393586393587%_
                                                     _%$%hd380429380563%_)
                                                    (_%__kont393592393593%_))))
                                            (_%__kont393592393593%_))
                                        (_%__kont393592393593%_))
                                    (_%__kont393592393593%_))))
                            (_%__kont393592393593%_))
                        (_%__match393653393654%_
                         _%$%e380422380544%_
                         _%$%hd380423380547%_
                         _%$%tl380424380549%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx393582393583%_))
                (let ((_%$%e380412380589%_
                       (let () (##fast-call gx#stx-e _%__stx393582393583%_))))
                  (let ((_%$%tl380414380594%_ (##cdr _%$%e380412380589%_))
                        (_%$%hd380413380592%_ (##car _%$%e380412380589%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd380413380592%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#let-values
                               _%$%hd380413380592%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl380414380594%_))
                                (let ((_%$%e380415380597%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl380414380594%_))))
                                  (let ((_%$%tl380417380602%_
                                         (##cdr _%$%e380415380597%_))
                                        (_%$%hd380416380600%_
                                         (##car _%$%e380415380597%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl380417380602%_))
                                        (let ((_%$%e380418380605%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl380417380602%_))))
                                          (let ((_%$%tl380420380610%_
                                                 (##cdr _%$%e380418380605%_))
                                                (_%$%hd380419380608%_
                                                 (##car _%$%e380418380605%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl380420380610%_))
                                                (_%__kont393584393585%_)
                                                (_%__kont393592393593%_))))
                                        (_%__kont393592393593%_))))
                                (_%__kont393592393593%_))
                            (_%__match393625393626%_
                             _%$%e380412380589%_
                             _%$%hd380413380592%_
                             _%$%tl380414380594%_))
                        (_%__kont393592393593%_))))
                (_%__kont393592393593%_))))))))
