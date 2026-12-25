(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gx#syntax-pattern::t
    (let ((__tmp253361 (list gx#expander::t))
          (__tmp253360 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gx#syntax-pattern::t
       'syntax-pattern
       __tmp253361
       '(id depth)
       __tmp253360
       '#f)))
  (define gx#syntax-pattern?
    (let () (##fast-call __make-class-predicate gx#syntax-pattern::t)))
  (define gx#make-syntax-pattern
    (lambda _%$args253355%_
      (##apply make-instance gx#syntax-pattern::t _%$args253355%_)))
  (define gx#syntax-pattern-id
    (let () (##fast-call __make-class-slot-accessor gx#syntax-pattern::t 'id)))
  (define gx#syntax-pattern-depth
    (let ()
      (##fast-call __make-class-slot-accessor gx#syntax-pattern::t 'depth)))
  (define gx#syntax-pattern-e
    (let () (##fast-call __make-class-slot-accessor gx#syntax-pattern::t 'e)))
  (define gx#syntax-pattern-id-set!
    (let () (##fast-call __make-class-slot-mutator gx#syntax-pattern::t 'id)))
  (define gx#syntax-pattern-depth-set!
    (let ()
      (##fast-call __make-class-slot-mutator gx#syntax-pattern::t 'depth)))
  (define gx#syntax-pattern-e-set!
    (let () (##fast-call __make-class-slot-mutator gx#syntax-pattern::t 'e)))
  (define gx#&syntax-pattern-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gx#syntax-pattern::t
       'id)))
  (define gx#&syntax-pattern-depth
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gx#syntax-pattern::t
       'depth)))
  (define gx#&syntax-pattern-e
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gx#syntax-pattern::t
       'e)))
  (define gx#&syntax-pattern-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gx#syntax-pattern::t
       'id)))
  (define gx#&syntax-pattern-depth-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gx#syntax-pattern::t
       'depth)))
  (define gx#&syntax-pattern-e-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gx#syntax-pattern::t
       'e)))
  (define gx#syntax-pattern::apply-macro-expander
    (lambda (_%self253332%_ _%stx253333%_)
      (let ((_%self253343%_ _%self253332%_))
        (declare (not safe))
        (gx#raise-syntax-error
         '#f
         '"Identifier used out of context"
         _%stx253333%_))))
  (let ()
    (##fast-call
     bind-method!__%
     gx#syntax-pattern::t
     'apply-macro-expander
     gx#syntax-pattern::apply-macro-expander
     '#f))
  (define gx#macro-expand-syntax
    (lambda (_%stx252798%_)
      (letrec ((_%generate252800%_
                (lambda (_%e253040%_)
                  (letrec ((_%BUG253042%_
                            (lambda (_%q253208%_)
                              (let ()
                                (declare (not safe))
                                (error '"BUG: syntax; generate"
                                       _%stx252798%_
                                       _%e253040%_
                                       _%q253208%_))))
                           (_%local-pattern-e253043%_
                            (lambda (_%pat253206%_)
                              (let ((__tmp253362
                                     (##structure-ref
                                      _%pat253206%_
                                      '2
                                      gx#syntax-pattern::t
                                      '#f)))
                                (##fast-call
                                 gx#syntax-local-rewrap
                                 __tmp253362))))
                           (_%getvar253044%_
                            (lambda (_%q253202%_ _%vars253203%_)
                              (let ((__tmp253363
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (_%BUG253042%_ _%q253202%_)))))
                                (##fast-call
                                 agetq/else
                                 _%q253202%_
                                 _%vars253203%_
                                 __tmp253363))))
                           (_%getarg253045%_
                            (lambda (_%arg253168%_ _%vars253169%_)
                              (let* ((_%$%arg253170253177%_ _%arg253168%_)
                                     (_%$%E253172253181%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (error '"No clause matching"
                                                 _%$%arg253170253177%_
                                                 '([tag . e])))
                                        '#!void))
                                     (_%$%K253173253190%_
                                      (lambda (_%e253184%_ _%tag253185%_)
                                        (let ((_%$e253187%_ _%tag253185%_))
                                          (if (eq? 'ref _%$e253187%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%getvar253044%_
                                                 _%e253184%_
                                                 _%vars253169%_))
                                              (if (eq? 'pattern _%$e253187%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%local-pattern-e253043%_
                                                     _%e253184%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%BUG253042%_
                                                     _%arg253168%_))))))))
                                (if (pair? _%$%arg253170253177%_)
                                    (let ((_%$%hd253174253193%_
                                           (##car _%$%arg253170253177%_))
                                          (_%$%tl253175253195%_
                                           (##cdr _%$%arg253170253177%_)))
                                      (let* ((_%tag253198%_
                                              _%$%hd253174253193%_)
                                             (_%e253200%_
                                              _%$%tl253175253195%_))
                                        (declare (not safe))
                                        (_%$%K253173253190%_
                                         _%e253200%_
                                         _%tag253198%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E253172253181%_)))))))
                    (let _%recur253047%_ ((_%e253049%_ _%e253040%_)
                                          (_%vars253050%_ '()))
                      (let* ((_%$%e253051253058%_ _%e253049%_)
                             (_%$%E253053253062%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (error '"No clause matching"
                                         _%$%e253051253058%_
                                         '([tag . body])))
                                '#!void))
                             (_%$%K253054253156%_
                              (lambda (_%body253065%_ _%tag253066%_)
                                (let ((_%$e253068%_ _%tag253066%_))
                                  (if (eq? 'datum _%$e253068%_)
                                      (let ()
                                        (declare (not safe))
                                        (gx#core-list 'quote _%body253065%_))
                                      (if (eq? 'term _%$e253068%_)
                                          (let ((_%id253071%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#syntax-local-unwrap
                                                    _%body253065%_))))
                                            (if (##structure-direct-instance-of?
                                                 _%id253071%_
                                                 'gx#identifier-wrap::t)
                                                (let ((_%marks253074%_
                                                       (##unchecked-structure-ref
                                                        _%id253071%_
                                                        '3
                                                        '#f
                                                        '#f)))
                                                  (if (null? _%marks253074%_)
                                                      (let ((__tmp253364
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#core-list 'quote _%body253065%_))))
                (declare (not safe))
                (gx#core-list 'datum->syntax '#f __tmp253364))
              (let ((__tmp253366
                     (let ()
                       (declare (not safe))
                       (gx#core-list 'quote-syntax _%body253065%_)))
                    (__tmp253365
                     (let ()
                       (declare (not safe))
                       (gx#core-list 'quote _%body253065%_))))
                (declare (not safe))
                (gx#core-list
                 'datum->syntax
                 __tmp253366
                 __tmp253365
                 '#f
                 '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (##structure-direct-instance-of?
                                                     _%id253071%_
                                                     'gx#syntax-quote::t)
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#core-list
                                                       'quote-syntax
                                                       _%body253065%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%BUG253042%_
                                                       _%e253049%_)))))
                                          (if (eq? 'pattern _%$e253068%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%local-pattern-e253043%_
                                                 _%body253065%_))
                                              (if (eq? 'ref _%$e253068%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%getvar253044%_
                                                     _%body253065%_
                                                     _%vars253050%_))
                                                  (if (eq? 'cons _%$e253068%_)
                                                      (let ((__tmp253369
                                                             (let ((__tmp253370
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (car _%body253065%_)))
                       (declare (not safe))
                       (_%recur253047%_ __tmp253370 _%vars253050%_)))
                    (__tmp253367
                     (let ((__tmp253368 (cdr _%body253065%_)))
                       (declare (not safe))
                       (_%recur253047%_ __tmp253368 _%vars253050%_))))
                (declare (not safe))
                (gx#core-list 'cons __tmp253369 __tmp253367))
              (if (eq? 'vector _%$e253068%_)
                  (let ((__tmp253371
                         (let ()
                           (declare (not safe))
                           (_%recur253047%_ _%body253065%_ _%vars253050%_))))
                    (declare (not safe))
                    (gx#core-list 'list->vector __tmp253371))
                  (if (eq? 'box _%$e253068%_)
                      (let ((__tmp253372
                             (let ()
                               (declare (not safe))
                               (_%recur253047%_
                                _%body253065%_
                                _%vars253050%_))))
                        (declare (not safe))
                        (gx#core-list 'box __tmp253372))
                      (if (eq? 'splice _%$e253068%_)
                          (let* ((_%$%body253077253088%_ _%body253065%_)
                                 (_%$%E253079253092%_
                                  (lambda ()
                                    (let ()
                                      (declare (not safe))
                                      (error '"No clause matching"
                                             _%$%body253077253088%_
                                             '([depth hd iv . args])))
                                    '#!void))
                                 (_%$%K253080253130%_
                                  (lambda (_%args253095%_
                                           _%iv253096%_
                                           _%hd253097%_
                                           _%depth253098%_)
                                    (let* ((_%targets253104%_
                                            (map (lambda (_%$%g253099253101%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%getarg253045%_
                                                      _%$%g253099253101%_
                                                      _%vars253050%_)))
                                                 _%args253095%_))
                                           (_%fold-in253106%_
                                            (let ()
                                              (##fast-call
                                               gx#gentemps
                                               _%args253095%_)))
                                           (_%fold-out253108%_
                                            (let ()
                                              (##fast-call gx#genident__0)))
                                           (_%lambda-args253110%_
                                            (append _%fold-in253106%_
                                                    (cons _%fold-out253108%_
                                                          '())))
                                           (_%lambda-body253127%_
                                            (if (fx> _%depth253098%_ '1)
                                                (let ((_%r-args253118%_
                                                       (map (lambda (_%arg253112%_)
                                                              (cons 'ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cdr _%arg253112%_)))
                    _%args253095%_))
              (_%r-vars253119%_
               (let ((__tmp253373
                      (lambda (_%arg253114%_ _%var253115%_ _%r253116%_)
                        (cons (cons (cdr _%arg253114%_) _%var253115%_)
                              _%r253116%_))))
                 (##fast-call
                  foldr__1
                  __tmp253373
                  _%vars253050%_
                  _%args253095%_
                  _%fold-in253106%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((__tmp253374
                                                         (cons 'splice
                                                               (cons (fx- _%depth253098%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '1)
                             (cons _%hd253097%_
                                   (cons (cons 'var _%fold-out253108%_)
                                         _%r-args253118%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%recur253047%_
                                                     __tmp253374
                                                     _%r-vars253119%_)))
                                                (let* ((_%hd-vars253125%_
                                                        (let ((__tmp253375
                                                               (lambda (_%arg253121%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%var253122%_
                                _%r253123%_)
                         (cons (cons (cdr _%arg253121%_) _%var253122%_)
                               _%r253123%_))))
                  (##fast-call
                   foldr__1
                   __tmp253375
                   _%vars253050%_
                   _%args253095%_
                   _%fold-in253106%_)))
               (__tmp253376
                (let ()
                  (declare (not safe))
                  (_%recur253047%_ _%hd253097%_ _%hd-vars253125%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (gx#core-list
                                                   'cons
                                                   __tmp253376
                                                   _%fold-out253108%_)))))
                                      (let ((__tmp253380
                                             (if (##fx> (##length
                                                         _%targets253104%_)
                                                        '1)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#core-cons*
                                                    'syntax-check-splice-targets
                                                    _%targets253104%_))
                                                 '#!void))
                                            (__tmp253377
                                             (let ((__tmp253379
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#core-list
                                                       'lambda%
                                                       _%lambda-args253110%_
                                                       _%lambda-body253127%_)))
                                                   (__tmp253378
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%recur253047%_
                                                       _%iv253096%_
                                                       _%vars253050%_))))
                                               (declare (not safe))
                                               (gx#core-cons*
                                                'foldr
                                                __tmp253379
                                                __tmp253378
                                                _%targets253104%_))))
                                        (declare (not safe))
                                        (gx#core-list
                                         'begin
                                         __tmp253380
                                         __tmp253377))))))
                            (if (pair? _%$%body253077253088%_)
                                (let ((_%$%hd253081253133%_
                                       (##car _%$%body253077253088%_))
                                      (_%$%tl253082253135%_
                                       (##cdr _%$%body253077253088%_)))
                                  (let ((_%depth253138%_ _%$%hd253081253133%_))
                                    (if (pair? _%$%tl253082253135%_)
                                        (let ((_%$%hd253083253140%_
                                               (##car _%$%tl253082253135%_))
                                              (_%$%tl253084253142%_
                                               (##cdr _%$%tl253082253135%_)))
                                          (let ((_%hd253145%_
                                                 _%$%hd253083253140%_))
                                            (if (pair? _%$%tl253084253142%_)
                                                (let ((_%$%hd253085253147%_
                                                       (##car _%$%tl253084253142%_))
                                                      (_%$%tl253086253149%_
                                                       (##cdr _%$%tl253084253142%_)))
                                                  (let* ((_%iv253152%_
                                                          _%$%hd253085253147%_)
                                                         (_%args253154%_
                                                          _%$%tl253086253149%_))
                                                    (declare (not safe))
                                                    (_%$%K253080253130%_
                                                     _%args253154%_
                                                     _%iv253152%_
                                                     _%hd253145%_
                                                     _%depth253138%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%E253079253092%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E253079253092%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E253079253092%_))))
                          (if (eq? 'var _%$e253068%_)
                              _%body253065%_
                              (let ()
                                (declare (not safe))
                                (_%BUG253042%_ _%e253049%_)))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                        (if (pair? _%$%e253051253058%_)
                            (let ((_%$%hd253055253159%_
                                   (##car _%$%e253051253058%_))
                                  (_%$%tl253056253161%_
                                   (##cdr _%$%e253051253058%_)))
                              (let* ((_%tag253164%_ _%$%hd253055253159%_)
                                     (_%body253166%_ _%$%tl253056253161%_))
                                (declare (not safe))
                                (_%$%K253054253156%_
                                 _%body253166%_
                                 _%tag253164%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%E253053253062%_))))))))
               (_%parse252801%_
                (lambda (_%e252842%_)
                  (letrec ((_%make-cons252844%_
                            (lambda (_%hd253032%_ _%tl253033%_)
                              (let ((_g253381_ _%hd253032%_)
                                    (_g253383_ _%tl253033%_))
                                (begin
                                  (let ((_g253382_
                                         (if (##values? _g253381_)
                                             (##values-length _g253381_)
                                             1)))
                                    (if (not (##fx= _g253382_ 2))
                                        (error "Context expects 2 values"
                                               _g253382_)))
                                  (let ((_g253384_
                                         (if (##values? _g253383_)
                                             (##values-length _g253383_)
                                             1)))
                                    (if (not (##fx= _g253384_ 2))
                                        (error "Context expects 2 values"
                                               _g253384_)))
                                  (let ((_%hd-e253035%_
                                         (##values-ref _g253381_ 0))
                                        (_%hd-vars253036%_
                                         (##values-ref _g253381_ 1)))
                                    (let ((_%tl-e253037%_
                                           (##values-ref _g253383_ 0))
                                          (_%tl-vars253038%_
                                           (##values-ref _g253383_ 1)))
                                      (values (cons 'cons
                                                    (cons _%hd-e253035%_
                                                          _%tl-e253037%_))
                                              (append _%hd-vars253036%_
                                                      _%tl-vars253038%_))))))))
                           (_%make-splice252845%_
                            (lambda (_%where252968%_
                                     _%depth252969%_
                                     _%hd252970%_
                                     _%tl252971%_)
                              (let ((_g253385_ _%hd252970%_)
                                    (_g253387_ _%tl252971%_))
                                (begin
                                  (let ((_g253386_
                                         (if (##values? _g253385_)
                                             (##values-length _g253385_)
                                             1)))
                                    (if (not (##fx= _g253386_ 2))
                                        (error "Context expects 2 values"
                                               _g253386_)))
                                  (let ((_g253388_
                                         (if (##values? _g253387_)
                                             (##values-length _g253387_)
                                             1)))
                                    (if (not (##fx= _g253388_ 2))
                                        (error "Context expects 2 values"
                                               _g253388_)))
                                  (let ((_%hd-e252973%_
                                         (##values-ref _g253385_ 0))
                                        (_%hd-vars252974%_
                                         (##values-ref _g253385_ 1)))
                                    (let ((_%tl-e252975%_
                                           (##values-ref _g253387_ 0))
                                          (_%tl-vars252976%_
                                           (##values-ref _g253387_ 1)))
                                      (let _%lp252978%_ ((_%rest252980%_
                                                          _%hd-vars252974%_)
                                                         (_%targets252981%_
                                                          '())
                                                         (_%vars252982%_
                                                          _%tl-vars252976%_))
                                        (let* ((_%$%rest252983252993%_
                                                _%rest252980%_)
                                               (_%$%else252985253001%_
                                                (lambda ()
                                                  (if (null? _%targets252981%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Misplaced ellipsis"
                                                         _%stx252798%_
                                                         _%where252968%_))
                                                      (values (cons 'splice
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%depth252969%_
                                  (cons _%hd-e252973%_
                                        (cons _%tl-e252975%_
                                              _%targets252981%_))))
                      _%vars252982%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%$%K252987253013%_
                                                (lambda (_%rest253004%_
                                                         _%hd-pat253005%_
                                                         _%hd-depth*253006%_)
                                                  (let ((_%hd-depth253008%_
                                                         (fx- _%hd-depth*253006%_
                                                              _%depth252969%_)))
                                                    (if (##fxpositive?
                                                         _%hd-depth253008%_)
                                                        (let ((__tmp253390
                                                               (cons (cons 'ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%hd-pat253005%_)
                             _%targets252981%_))
                      (__tmp253389
                       (cons (cons _%hd-depth253008%_ _%hd-pat253005%_)
                             _%vars252982%_)))
                  (declare (not safe))
                  (_%lp252978%_ _%rest253004%_ __tmp253390 __tmp253389))
                (if (##fxzero? _%hd-depth253008%_)
                    (let ((__tmp253391
                           (cons (cons 'pattern _%hd-pat253005%_)
                                 _%targets252981%_)))
                      (declare (not safe))
                      (_%lp252978%_ _%rest253004%_ __tmp253391 _%vars252982%_))
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Too many ellipses"
                       _%stx252798%_
                       _%where252968%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (if (pair? _%$%rest252983252993%_)
                                              (let ((_%$%hd252988253016%_
                                                     (##car _%$%rest252983252993%_))
                                                    (_%$%tl252989253018%_
                                                     (##cdr _%$%rest252983252993%_)))
                                                (if (pair? _%$%hd252988253016%_)
                                                    (let ((_%$%hd252990253021%_
                                                           (##car _%$%hd252988253016%_))
                                                          (_%$%tl252991253023%_
                                                           (##cdr _%$%hd252988253016%_)))
                                                      (let* ((_%hd-depth*253026%_
                                                              _%$%hd252990253021%_)
                                                             (_%hd-pat253028%_
                                                              _%$%tl252991253023%_)
                                                             (_%rest253030%_
                                                              _%$%tl252989253018%_))
                                                        (declare (not safe))
                                                        (_%$%K252987253013%_
                                                         _%rest253030%_
                                                         _%hd-pat253028%_
                                                         _%hd-depth*253026%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else252985253001%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else252985253001%_)))))))))))
                           (_%recur252846%_
                            (lambda (_%e252851%_ _%is-e?252852%_)
                              (if (_%is-e?252852%_ _%e252851%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Mislpaced ellipsis"
                                     _%stx252798%_))
                                  (if (gx#syntax-local-pattern? _%e252851%_)
                                      (let* ((_%pat252856%_
                                              (let ()
                                                (##fast-call
                                                 gx#syntax-local-e__0
                                                 _%e252851%_)))
                                             (_%depth252858%_
                                              (##structure-ref
                                               _%pat252856%_
                                               '3
                                               gx#syntax-pattern::t
                                               '#f)))
                                        (if (fxpositive? _%depth252858%_)
                                            (values (cons 'ref _%pat252856%_)
                                                    (cons (cons _%depth252858%_
                                                                _%pat252856%_)
                                                          '()))
                                            (values (cons 'pattern
                                                          _%pat252856%_)
                                                    '())))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%e252851%_))
                                          (values (cons 'term _%e252851%_) '())
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%e252851%_))
                                              (let* ((_%$%e252862252869%_
                                                      _%e252851%_)
                                                     (_%$%E252864252873%_
                                                      (lambda ()
                                                        (let ()
                                                          (declare (not safe))
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid syntax-case clause"
                                                           _%$%e252862252869%_))))
                                                     (_%$%E252863252955%_
                                                      (lambda ()
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%e252862252869%_))
                                                            (let ((_%$%e252865252877%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#syntax-e _%$%e252862252869%_))))
                      (let ((_%$%hd252866252880%_ (##car _%$%e252865252877%_))
                            (_%$%tl252867252882%_ (##cdr _%$%e252865252877%_)))
                        (let* ((_%hd252885%_ _%$%hd252866252880%_)
                               (_%rest252887%_ _%$%tl252867252882%_))
                          (if (_%is-e?252852%_ _%hd252885%_)
                              (let* ((_%$%e252888252895%_ _%rest252887%_)
                                     (_%$%E252890252899%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad ellipsis syntax"
                                           _%stx252798%_
                                           _%e252851%_))))
                                     (_%$%E252889252913%_
                                      (lambda ()
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%e252888252895%_))
                                            (let ((_%$%e252891252903%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%e252888252895%_))))
                                              (let ((_%$%hd252892252906%_
                                                     (##car _%$%e252891252903%_))
                                                    (_%$%tl252893252908%_
                                                     (##cdr _%$%e252891252903%_)))
                                                (let ((_%rest252911%_
                                                       _%$%hd252892252906%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl252893252908%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%recur252846%_
                                                         _%rest252911%_
                                                         false))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%E252890252899%_))))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E252890252899%_))))))
                                (declare (not safe))
                                (_%$%E252889252913%_))
                              (let _%lp252917%_ ((_%rest252919%_
                                                  _%rest252887%_)
                                                 (_%depth252920%_ '0))
                                (let* ((_%$%e252921252928%_ _%rest252919%_)
                                       (_%$%E252923252932%_
                                        (lambda ()
                                          (if (##fxpositive? _%depth252920%_)
                                              (let ((__tmp253393
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur252846%_
                                                        _%hd252885%_
                                                        _%is-e?252852%_)))
                                                    (__tmp253392
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur252846%_
                                                        _%rest252919%_
                                                        _%is-e?252852%_))))
                                                (declare (not safe))
                                                (_%make-splice252845%_
                                                 _%e252851%_
                                                 _%depth252920%_
                                                 __tmp253393
                                                 __tmp253392))
                                              (let ((__tmp253395
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur252846%_
                                                        _%hd252885%_
                                                        _%is-e?252852%_)))
                                                    (__tmp253394
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%recur252846%_
                                                        _%rest252919%_
                                                        _%is-e?252852%_))))
                                                (declare (not safe))
                                                (_%make-cons252844%_
                                                 __tmp253395
                                                 __tmp253394)))))
                                       (_%$%E252922252951%_
                                        (lambda ()
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%e252921252928%_))
                                              (let ((_%$%e252924252936%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%e252921252928%_))))
                                                (let ((_%$%hd252925252939%_
                                                       (##car _%$%e252924252936%_))
                                                      (_%$%tl252926252941%_
                                                       (##cdr _%$%e252924252936%_)))
                                                  (let* ((_%rest-hd252944%_
                                                          _%$%hd252925252939%_)
                                                         (_%rest-tl252946%_
                                                          _%$%tl252926252941%_))
                                                    (if (_%is-e?252852%_
                                                         _%rest-hd252944%_)
                                                        (let ((__tmp253396
                                                               (fx+ _%depth252920%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '1)))
                  (declare (not safe))
                  (_%lp252917%_ _%rest-tl252946%_ __tmp253396))
                (if (##fxpositive? _%depth252920%_)
                    (let ((__tmp253398
                           (let ()
                             (declare (not safe))
                             (_%recur252846%_ _%hd252885%_ _%is-e?252852%_)))
                          (__tmp253397
                           (let ()
                             (declare (not safe))
                             (_%recur252846%_
                              _%rest252919%_
                              _%is-e?252852%_))))
                      (declare (not safe))
                      (_%make-splice252845%_
                       _%e252851%_
                       _%depth252920%_
                       __tmp253398
                       __tmp253397))
                    (let ((__tmp253400
                           (let ()
                             (declare (not safe))
                             (_%recur252846%_ _%hd252885%_ _%is-e?252852%_)))
                          (__tmp253399
                           (let ()
                             (declare (not safe))
                             (_%recur252846%_
                              _%rest252919%_
                              _%is-e?252852%_))))
                      (declare (not safe))
                      (_%make-cons252844%_ __tmp253400 __tmp253399)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E252923252932%_))))))
                                  (declare (not safe))
                                  (_%$%E252922252951%_)))))))
                    (let () (declare (not safe)) (_%$%E252864252873%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%E252863252955%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-vector?
                                                     _%e252851%_))
                                                  (let ((_g253401_
                                                         (let ((__tmp253402
                                                                (vector->list
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-unwrap__0 _%e252851%_)))))
                   (declare (not safe))
                   (_%recur252846%_ __tmp253402 _%is-e?252852%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (begin
                                                      #!void
                                                      (let ((_%e252960%_
                                                             (##values-ref
                                                              _g253401_
                                                              0))
                                                            (_%vars252961%_
                                                             (##values-ref
                                                              _g253401_
                                                              1)))
                                                        (values (cons 'vector
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%e252960%_)
                        _%vars252961%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-box?
                                                         _%e252851%_))
                                                      (let ((_g253403_
                                                             (let ((__tmp253404
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (unbox (let ()
                                     (##fast-call
                                      gx#stx-unwrap__0
                                      _%e252851%_)))))
                       (declare (not safe))
                       (_%recur252846%_ __tmp253404 _%is-e?252852%_))))
                (begin
                  #!void
                  (let ((_%e252964%_ (##values-ref _g253403_ 0))
                        (_%vars252965%_ (##values-ref _g253403_ 1)))
                    (values (cons 'box _%e252964%_) _%vars252965%_))))
              (values (cons 'datum _%e252851%_) '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    (let ((_g253405_
                           (let ()
                             (declare (not safe))
                             (_%recur252846%_ _%e252842%_ gx#ellipsis?))))
                      (begin
                        #!void
                        (let ((_%tree252848%_ (##values-ref _g253405_ 0))
                              (_%vars252849%_ (##values-ref _g253405_ 1)))
                          (if (null? _%vars252849%_)
                              _%tree252848%_
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Missing ellipsis"
                                 _%stx252798%_
                                 _%vars252849%_))))))))))
        (let* ((_%$%e252802252812%_ _%stx252798%_)
               (_%$%E252804252816%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; expand-syntax expects a single argument"
                     _%stx252798%_))))
               (_%$%E252803252838%_
                (lambda ()
                  (if (let () (##fast-call gx#stx-pair? _%$%e252802252812%_))
                      (let ((_%$%e252805252820%_
                             (let ()
                               (##fast-call gx#syntax-e _%$%e252802252812%_))))
                        (let ((_%$%hd252806252823%_
                               (##car _%$%e252805252820%_))
                              (_%$%tl252807252825%_
                               (##cdr _%$%e252805252820%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl252807252825%_))
                              (let ((_%$%e252808252828%_
                                     (let ()
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl252807252825%_))))
                                (let ((_%$%hd252809252831%_
                                       (##car _%$%e252808252828%_))
                                      (_%$%tl252810252833%_
                                       (##cdr _%$%e252808252828%_)))
                                  (let ((_%form252836%_ _%$%hd252809252831%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl252810252833%_))
                                        (let ((__tmp253407
                                               (let ((__tmp253408
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%parse252801%_
                                                         _%form252836%_))))
                                                 (declare (not safe))
                                                 (_%generate252800%_
                                                  __tmp253408)))
                                              (__tmp253406
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-source
                                                  _%stx252798%_))))
                                          (##fast-call
                                           gx#stx-wrap-source
                                           __tmp253407
                                           __tmp253406))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E252804252816%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%E252804252816%_)))))
                      (let () (declare (not safe)) (_%$%E252804252816%_))))))
          (declare (not safe))
          (_%$%E252803252838%_)))))
  (define gx#macro-expand-syntax-case__%
    (lambda (_%stx252043%_
             _%identifier=?252044%_
             _%unwrap-e252045%_
             _%wrap-e252046%_)
      (letrec ((_%generate-bindings252048%_
                (lambda (_%target252662%_
                         _%ids252663%_
                         _%clauses252664%_
                         _%clause-ids252665%_
                         _%E252666%_)
                  (letrec ((_%generate1252668%_
                            (lambda (_%clause252765%_
                                     _%clause-id252766%_
                                     _%E252767%_)
                              (cons (cons _%clause-id252766%_ '())
                                    (cons (let ((__tmp253410
                                                 (cons _%target252662%_ '()))
                                                (__tmp253409
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%generate-clause252050%_
                                                    _%target252662%_
                                                    _%ids252663%_
                                                    _%clause252765%_
                                                    _%E252767%_))))
                                            (declare (not safe))
                                            (gx#core-list
                                             'lambda%
                                             __tmp253410
                                             __tmp253409))
                                          '())))))
                    (let _%lp252670%_ ((_%rest252672%_ _%clauses252664%_)
                                       (_%rest-ids252673%_
                                        _%clause-ids252665%_)
                                       (_%bindings252674%_ '()))
                      (let* ((_%$%rest252675252683%_ _%rest252672%_)
                             (_%$%else252677252691%_
                              (lambda () _%bindings252674%_))
                             (_%$%K252679252753%_
                              (lambda (_%rest252694%_ _%clause252695%_)
                                (let* ((_%$%rest-ids252696252703%_
                                        _%rest-ids252673%_)
                                       (_%$%E252698252707%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%rest-ids252696252703%_
                                                   '([clause-id . rest-ids])))
                                          '#!void))
                                       (_%$%K252699252741%_
                                        (lambda (_%rest-ids252710%_
                                                 _%clause-id252711%_)
                                          (let* ((_%$%rest-ids252712252720%_
                                                  _%rest-ids252710%_)
                                                 (_%$%else252714252728%_
                                                  (lambda ()
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%generate1252668%_
                                                             _%clause252695%_
                                                             _%clause-id252711%_
                                                             _%E252666%_))
                                                          _%bindings252674%_)))
                                                 (_%$%K252716252733%_
                                                  (lambda (_%next-clause-id252731%_)
                                                    (let ((__tmp253411
                                                           (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (declare (not safe))
                           (_%generate1252668%_
                            _%clause252695%_
                            _%clause-id252711%_
                            _%next-clause-id252731%_))
                         _%bindings252674%_)))
              (declare (not safe))
              (_%lp252670%_ _%rest252694%_ _%rest-ids252710%_ __tmp253411)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (pair? _%$%rest-ids252712252720%_)
                                                (let* ((_%$%hd252717252736%_
                                                        (##car _%$%rest-ids252712252720%_))
                                                       (_%next-clause-id252739%_
                                                        _%$%hd252717252736%_))
                                                  (declare (not safe))
                                                  (_%$%K252716252733%_
                                                   _%next-clause-id252739%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else252714252728%_)))))))
                                  (if (pair? _%$%rest-ids252696252703%_)
                                      (let ((_%$%hd252700252744%_
                                             (##car _%$%rest-ids252696252703%_))
                                            (_%$%tl252701252746%_
                                             (##cdr _%$%rest-ids252696252703%_)))
                                        (let* ((_%clause-id252749%_
                                                _%$%hd252700252744%_)
                                               (_%rest-ids252751%_
                                                _%$%tl252701252746%_))
                                          (declare (not safe))
                                          (_%$%K252699252741%_
                                           _%rest-ids252751%_
                                           _%clause-id252749%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E252698252707%_)))))))
                        (if (pair? _%$%rest252675252683%_)
                            (let ((_%$%hd252680252756%_
                                   (##car _%$%rest252675252683%_))
                                  (_%$%tl252681252758%_
                                   (##cdr _%$%rest252675252683%_)))
                              (let* ((_%clause252761%_ _%$%hd252680252756%_)
                                     (_%rest252763%_ _%$%tl252681252758%_))
                                (declare (not safe))
                                (_%$%K252679252753%_
                                 _%rest252763%_
                                 _%clause252761%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else252677252691%_))))))))
               (_%generate-body252049%_
                (lambda (_%bindings252622%_ _%body252623%_)
                  (let _%recur252625%_ ((_%rest252627%_ _%bindings252622%_))
                    (let* ((_%$%rest252628252636%_ _%rest252627%_)
                           (_%$%else252630252644%_ (lambda () _%body252623%_))
                           (_%$%K252632252650%_
                            (lambda (_%rest252647%_ _%hd252648%_)
                              (let ((__tmp253413 (cons _%hd252648%_ '()))
                                    (__tmp253412
                                     (let ()
                                       (declare (not safe))
                                       (_%recur252625%_ _%rest252647%_))))
                                (declare (not safe))
                                (gx#core-list
                                 'let-values
                                 __tmp253413
                                 __tmp253412)))))
                      (if (pair? _%$%rest252628252636%_)
                          (let ((_%$%hd252633252653%_
                                 (##car _%$%rest252628252636%_))
                                (_%$%tl252634252655%_
                                 (##cdr _%$%rest252628252636%_)))
                            (let* ((_%hd252658%_ _%$%hd252633252653%_)
                                   (_%rest252660%_ _%$%tl252634252655%_))
                              (declare (not safe))
                              (_%$%K252632252650%_
                               _%rest252660%_
                               _%hd252658%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else252630252644%_)))))))
               (_%generate-clause252050%_
                (lambda (_%target252485%_
                         _%ids252486%_
                         _%clause252487%_
                         _%E252488%_)
                  (letrec ((_%generate1252490%_
                            (lambda (_%hd252577%_
                                     _%fender252578%_
                                     _%body252579%_)
                              (let ((_g253414_
                                     (let ()
                                       (declare (not safe))
                                       (_%parse-clause252052%_
                                        _%hd252577%_
                                        _%ids252486%_))))
                                (begin
                                  #!void
                                  (let ((_%e252581%_
                                         (##values-ref _g253414_ 0))
                                        (_%mvars252582%_
                                         (##values-ref _g253414_ 1)))
                                    (let* ((_%pvars252584%_
                                            (map gx#syntax-local-rewrap
                                                 (let ()
                                                   (##fast-call
                                                    gx#gentemps
                                                    _%mvars252582%_))))
                                           (_%E252586%_
                                            (cons _%E252488%_
                                                  (cons _%target252485%_ '())))
                                           (_%K252619%_
                                            (let ((__tmp253415
                                                   (let ((__tmp253417
                                                          (map (lambda (_%mvar252588%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%pvar252589%_)
                         (let* ((_%$%mvar252590252597%_ _%mvar252588%_)
                                (_%$%E252592252601%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (error '"No clause matching"
                                            _%$%mvar252590252597%_
                                            '([id . depth])))
                                   '#!void))
                                (_%$%K252593252607%_
                                 (lambda (_%depth252604%_ _%id252605%_)
                                   (cons _%id252605%_
                                         (cons (let ((__tmp253419
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#core-list
                                                         'quote
                                                         _%id252605%_)))
                                                     (__tmp253418
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#core-list
                                                         'quote
                                                         _%pvar252589%_))))
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'make-syntax-pattern
                                                  __tmp253419
                                                  __tmp253418
                                                  _%depth252604%_))
                                               '())))))
                           (if (pair? _%$%mvar252590252597%_)
                               (let ((_%$%hd252594252610%_
                                      (##car _%$%mvar252590252597%_))
                                     (_%$%tl252595252612%_
                                      (##cdr _%$%mvar252590252597%_)))
                                 (let* ((_%id252615%_ _%$%hd252594252610%_)
                                        (_%depth252617%_ _%$%tl252595252612%_))
                                   (declare (not safe))
                                   (_%$%K252593252607%_
                                    _%depth252617%_
                                    _%id252615%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%E252592252601%_)))))
                       _%mvars252582%_
                       _%pvars252584%_))
                 (__tmp253416
                  (if (eq? _%fender252578%_ '#t)
                      _%body252579%_
                      (let ()
                        (declare (not safe))
                        (gx#core-list
                         'if
                         _%fender252578%_
                         _%body252579%_
                         _%E252586%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (gx#core-list
                                                      'let-syntax
                                                      __tmp253417
                                                      __tmp253416))))
                                              (declare (not safe))
                                              (gx#core-list
                                               'lambda%
                                               _%pvars252584%_
                                               __tmp253415))))
                                      (declare (not safe))
                                      (_%generate-match252051%_
                                       _%hd252577%_
                                       _%target252485%_
                                       _%e252581%_
                                       _%mvars252582%_
                                       _%K252619%_
                                       _%E252586%_))))))))
                    (let* ((_%$%e252491252511%_ _%clause252487%_)
                           (_%$%E252500252515%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid syntax-case clause"
                                 _%$%e252491252511%_))))
                           (_%$%E252493252549%_
                            (lambda ()
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%e252491252511%_))
                                  (let ((_%$%e252501252519%_
                                         (let ()
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%e252491252511%_))))
                                    (let ((_%$%hd252502252522%_
                                           (##car _%$%e252501252519%_))
                                          (_%$%tl252503252524%_
                                           (##cdr _%$%e252501252519%_)))
                                      (let ((_%hd252527%_
                                             _%$%hd252502252522%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl252503252524%_))
                                            (let ((_%$%e252504252529%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl252503252524%_))))
                                              (let ((_%$%hd252505252532%_
                                                     (##car _%$%e252504252529%_))
                                                    (_%$%tl252506252534%_
                                                     (##cdr _%$%e252504252529%_)))
                                                (let ((_%fender252537%_
                                                       _%$%hd252505252532%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl252506252534%_))
                                                      (let ((_%$%e252507252539%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#syntax-e
                                                                _%$%tl252506252534%_))))
                                                        (let ((_%$%hd252508252542%_
                                                               (##car _%$%e252507252539%_))
                                                              (_%$%tl252509252544%_
                                                               (##cdr _%$%e252507252539%_)))
                                                          (let ((_%body252547%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd252508252542%_))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl252509252544%_))
                        (let ()
                          (declare (not safe))
                          (_%generate1252490%_
                           _%hd252527%_
                           _%fender252537%_
                           _%body252547%_))
                        (let () (declare (not safe)) (_%$%E252500252515%_))))))
              (let () (declare (not safe)) (_%$%E252500252515%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E252500252515%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E252500252515%_)))))
                           (_%$%E252492252573%_
                            (lambda ()
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%e252491252511%_))
                                  (let ((_%$%e252494252553%_
                                         (let ()
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%e252491252511%_))))
                                    (let ((_%$%hd252495252556%_
                                           (##car _%$%e252494252553%_))
                                          (_%$%tl252496252558%_
                                           (##cdr _%$%e252494252553%_)))
                                      (let ((_%hd252561%_
                                             _%$%hd252495252556%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl252496252558%_))
                                            (let ((_%$%e252497252563%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl252496252558%_))))
                                              (let ((_%$%hd252498252566%_
                                                     (##car _%$%e252497252563%_))
                                                    (_%$%tl252499252568%_
                                                     (##cdr _%$%e252497252563%_)))
                                                (let ((_%body252571%_
                                                       _%$%hd252498252566%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl252499252568%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%generate1252490%_
                                                         _%hd252561%_
                                                         '#t
                                                         _%body252571%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%E252493252549%_))))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E252493252549%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E252493252549%_))))))
                      (declare (not safe))
                      (_%$%E252492252573%_)))))
               (_%generate-match252051%_
                (lambda (_%where252230%_
                         _%target252231%_
                         _%hd252232%_
                         _%mvars252233%_
                         _%K252234%_
                         _%E252235%_)
                  (letrec ((_%BUG252237%_
                            (lambda (_%q252483%_)
                              (let ()
                                (declare (not safe))
                                (error '"BUG: syntax-case; generate"
                                       _%stx252043%_
                                       _%hd252232%_
                                       _%q252483%_))))
                           (_%recur252238%_
                            (lambda (_%e252332%_
                                     _%vars252333%_
                                     _%target252334%_
                                     _%E252335%_
                                     _%k252336%_)
                              (let* ((_%$%e252337252344%_ _%e252332%_)
                                     (_%$%E252339252348%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (error '"No clause matching"
                                                 _%$%e252337252344%_
                                                 '([tag . body])))
                                        '#!void))
                                     (_%$%K252340252471%_
                                      (lambda (_%body252351%_ _%tag252352%_)
                                        (let ((_%$e252354%_ _%tag252352%_))
                                          (if (eq? 'any _%$e252354%_)
                                              (_%k252336%_ _%vars252333%_)
                                              (if (eq? 'id _%$e252354%_)
                                                  (let ((__tmp253424
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#core-list
                                                            'identifier?
                                                            _%target252334%_)))
                                                        (__tmp253420
                                                         (let ((__tmp253422
                                                                (let ((__tmp253423
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (gx#core-list
                                  _%wrap-e252046%_
                                  _%body252351%_))))
                          (declare (not safe))
                          (gx#core-list
                           _%identifier=?252044%_
                           __tmp253423
                           _%target252334%_)))
                       (__tmp253421 (_%k252336%_ _%vars252333%_)))
                   (declare (not safe))
                   (gx#core-list 'if __tmp253422 __tmp253421 _%E252335%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (gx#core-list
                                                     'if
                                                     __tmp253424
                                                     __tmp253420
                                                     _%E252335%_))
                                                  (if (eq? 'var _%$e252354%_)
                                                      (_%k252336%_
                                                       (cons (cons _%body252351%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%target252334%_)
                     _%vars252333%_))
              (if (eq? 'cons _%$e252354%_)
                  (let ((_%$e252357%_ (let () (##fast-call gx#genident__1 'e)))
                        (_%$hd252358%_
                         (let () (##fast-call gx#genident__1 'hd)))
                        (_%$tl252359%_
                         (let () (##fast-call gx#genident__1 'tl))))
                    (let ((__tmp253431
                           (let ()
                             (declare (not safe))
                             (gx#core-list 'stx-pair? _%target252334%_)))
                          (__tmp253425
                           (let ((__tmp253430
                                  (cons (cons (cons _%$e252357%_ '())
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#core-list
                                                       _%unwrap-e252045%_
                                                       _%target252334%_))
                                                    '()))
                                        '()))
                                 (__tmp253426
                                  (let ((__tmp253429
                                         (cons (cons (cons _%$hd252358%_ '())
                                                     (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#core-list
                                                              '##car
                                                              _%$e252357%_))
                                                           '()))
                                               (cons (cons (cons _%$tl252359%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())
                   (cons (let ()
                           (declare (not safe))
                           (gx#core-list '##cdr _%$e252357%_))
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                        (__tmp253427
                                         (let* ((_%$%body252360252367%_
                                                 _%body252351%_)
                                                (_%$%E252362252371%_
                                                 (lambda ()
                                                   (let ()
                                                     (declare (not safe))
                                                     (error '"No clause matching"
                                                            _%$%body252360252367%_
                                                            '([hd . tl])))
                                                   '#!void))
                                                (_%$%K252363252379%_
                                                 (lambda (_%tl252374%_
                                                          _%hd252375%_)
                                                   (let ((__tmp253428
                                                          (lambda (_%vars252377%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%recur252238%_
                                                               _%tl252374%_
                                                               _%vars252377%_
                                                               _%$tl252359%_
                                                               _%E252335%_
                                                               _%k252336%_)))))
                                                     (declare (not safe))
                                                     (_%recur252238%_
                                                      _%hd252375%_
                                                      _%vars252333%_
                                                      _%$hd252358%_
                                                      _%E252335%_
                                                      __tmp253428)))))
                                           (if (pair? _%$%body252360252367%_)
                                               (let ((_%$%hd252364252382%_
                                                      (##car _%$%body252360252367%_))
                                                     (_%$%tl252365252384%_
                                                      (##cdr _%$%body252360252367%_)))
                                                 (let* ((_%hd252387%_
                                                         _%$%hd252364252382%_)
                                                        (_%tl252389%_
                                                         _%$%tl252365252384%_))
                                                   (declare (not safe))
                                                   (_%$%K252363252379%_
                                                    _%tl252389%_
                                                    _%hd252387%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%E252362252371%_))))))
                                    (declare (not safe))
                                    (gx#core-list
                                     'let-values
                                     __tmp253429
                                     __tmp253427))))
                             (declare (not safe))
                             (gx#core-list
                              'let-values
                              __tmp253430
                              __tmp253426))))
                      (declare (not safe))
                      (gx#core-list 'if __tmp253431 __tmp253425 _%E252335%_)))
                  (if (eq? 'splice _%$e252354%_)
                      (let* ((_%$%body252390252397%_ _%body252351%_)
                             (_%$%E252392252401%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (error '"No clause matching"
                                         _%$%body252390252397%_
                                         '([hd . tl])))
                                '#!void))
                             (_%$%K252393252453%_
                              (lambda (_%tl252404%_ _%hd252405%_)
                                (let* ((_%rlen252407%_
                                        (let ()
                                          (declare (not safe))
                                          (_%splice-rlen252239%_
                                           _%tl252404%_)))
                                       (_%$target252409%_
                                        (let ()
                                          (##fast-call
                                           gx#genident__1
                                           'target)))
                                       (_%$hd252411%_
                                        (let ()
                                          (##fast-call gx#genident__1 'hd)))
                                       (_%$tl252413%_
                                        (let ()
                                          (##fast-call gx#genident__1 'tl)))
                                       (_%$lp252415%_
                                        (let ()
                                          (##fast-call gx#genident__1 'loop)))
                                       (_%$lp-e252417%_
                                        (let ()
                                          (##fast-call gx#genident__1 'e)))
                                       (_%$lp-hd252419%_
                                        (let ()
                                          (##fast-call gx#genident__1 'lp-hd)))
                                       (_%$lp-tl252421%_
                                        (let ()
                                          (##fast-call gx#genident__1 'lp-tl)))
                                       (_%svars252423%_
                                        (let ()
                                          (declare (not safe))
                                          (_%splice-vars252240%_
                                           _%hd252405%_)))
                                       (_%lvars252425%_
                                        (let ()
                                          (##fast-call
                                           gx#gentemps
                                           _%svars252423%_)))
                                       (_%tlvars252427%_
                                        (let ()
                                          (##fast-call
                                           gx#gentemps
                                           _%svars252423%_)))
                                       (_%linit252431%_
                                        (map (lambda (_%var252429%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#core-list 'quote '())))
                                             _%lvars252425%_)))
                                  (letrec ((_%make-loop252434%_
                                            (lambda (_%vars252438%_)
                                              (let ((__tmp253433
                                                     (cons (cons (cons _%$lp252415%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '())
                         (cons (let ((__tmp253448
                                      (cons _%$hd252411%_ _%lvars252425%_))
                                     (__tmp253434
                                      (let ((__tmp253447
                                             (let ()
                                               (declare (not safe))
                                               (gx#core-list
                                                'stx-pair?
                                                _%$hd252411%_)))
                                            (__tmp253439
                                             (let ((__tmp253446
                                                    (cons (cons (cons _%$lp-e252417%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())
                        (cons (let ()
                                (declare (not safe))
                                (gx#core-list
                                 _%unwrap-e252045%_
                                 _%$hd252411%_))
                              '()))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp253440
                                                    (let ((__tmp253445
                                                           (cons (cons (cons _%$lp-hd252419%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '())
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#core-list '##car _%$lp-e252417%_))
                                     '()))
                         (cons (cons (cons _%$lp-tl252421%_ '())
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#core-list
                                              '##cdr
                                              _%$lp-e252417%_))
                                           '()))
                               '())))
                  (__tmp253441
                   (let ((__tmp253442
                          (lambda (_%hdvars252440%_)
                            (cons _%$lp252415%_
                                  (cons _%$lp-tl252421%_
                                        (map (lambda (_%svar252442%_
                                                      _%lvar252443%_)
                                               (let ((__tmp253443
                                                      (let ((__tmp253444
                                                             (lambda ()
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%BUG252237%_ _%svar252442%_)))))
                (##fast-call
                 agetq/else
                 _%svar252442%_
                 _%hdvars252440%_
                 __tmp253444))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'cons
                                                  __tmp253443
                                                  _%lvar252443%_)))
                                             _%svars252423%_
                                             _%lvars252425%_))))))
                     (declare (not safe))
                     (_%recur252238%_
                      _%hd252405%_
                      '()
                      _%$lp-hd252419%_
                      _%E252335%_
                      __tmp253442))))
              (declare (not safe))
              (gx#core-list 'let-values __tmp253445 __tmp253441))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (gx#core-list
                                                'let-values
                                                __tmp253446
                                                __tmp253440)))
                                            (__tmp253435
                                             (let ((__tmp253438
                                                    (map (lambda (_%lvar252446%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%tlvar252447%_)
                   (cons (cons _%tlvar252447%_ '())
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#core-list 'reverse _%lvar252446%_))
                               '())))
                 _%lvars252425%_
                 _%tlvars252427%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp253436
                                                    (_%k252336%_
                                                     (let ((__tmp253437
                                                            (lambda (_%svar252449%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%tlvar252450%_
                             _%r252451%_)
                      (cons (cons _%svar252449%_ _%tlvar252450%_)
                            _%r252451%_))))
               (##fast-call
                foldl__1
                __tmp253437
                _%vars252438%_
                _%svars252423%_
                _%tlvars252427%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (gx#core-list
                                                'let-values
                                                __tmp253438
                                                __tmp253436))))
                                        (declare (not safe))
                                        (gx#core-list
                                         'if
                                         __tmp253447
                                         __tmp253439
                                         __tmp253435))))
                                 (declare (not safe))
                                 (gx#core-list
                                  'lambda%
                                  __tmp253448
                                  __tmp253434))
                               '()))
                   '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp253432
                                                     (cons _%$lp252415%_
                                                           (cons _%$target252409%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%linit252431%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (gx#core-list
                                                 'letrec-values
                                                 __tmp253433
                                                 __tmp253432)))))
                                    (let ((_%body252436%_
                                           (let ((__tmp253450
                                                  (cons (cons (cons _%$target252409%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$tl252413%_ '()))
                      (cons (let ()
                              (declare (not safe))
                              (gx#core-list
                               'syntax-split-splice
                               _%target252334%_
                               _%rlen252407%_))
                            '()))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp253449
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%recur252238%_
                                                     _%tl252404%_
                                                     _%vars252333%_
                                                     _%$tl252413%_
                                                     _%E252335%_
                                                     _%make-loop252434%_))))
                                             (declare (not safe))
                                             (gx#core-list
                                              'let-values
                                              __tmp253450
                                              __tmp253449))))
                                      (let ((__tmp253454
                                             (let ()
                                               (declare (not safe))
                                               (gx#core-list
                                                'stx-pair/null?
                                                _%target252334%_)))
                                            (__tmp253451
                                             (if (zero? _%rlen252407%_)
                                                 _%body252436%_
                                                 (let ((__tmp253452
                                                        (let ((__tmp253453
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#core-list 'stx-length _%target252334%_))))
                  (declare (not safe))
                  (gx#core-list 'fx>= __tmp253453 _%rlen252407%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (gx#core-list
                                                    'if
                                                    __tmp253452
                                                    _%body252436%_
                                                    _%E252335%_)))))
                                        (declare (not safe))
                                        (gx#core-list
                                         'if
                                         __tmp253454
                                         __tmp253451
                                         _%E252335%_))))))))
                        (if (pair? _%$%body252390252397%_)
                            (let ((_%$%hd252394252456%_
                                   (##car _%$%body252390252397%_))
                                  (_%$%tl252395252458%_
                                   (##cdr _%$%body252390252397%_)))
                              (let* ((_%hd252461%_ _%$%hd252394252456%_)
                                     (_%tl252463%_ _%$%tl252395252458%_))
                                (declare (not safe))
                                (_%$%K252393252453%_
                                 _%tl252463%_
                                 _%hd252461%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%E252392252401%_))))
                      (if (eq? 'null _%$e252354%_)
                          (let ((__tmp253456
                                 (let ()
                                   (declare (not safe))
                                   (gx#core-list 'stx-null? _%target252334%_)))
                                (__tmp253455 (_%k252336%_ _%vars252333%_)))
                            (declare (not safe))
                            (gx#core-list
                             'if
                             __tmp253456
                             __tmp253455
                             _%E252335%_))
                          (if (eq? 'vector _%$e252354%_)
                              (let ((_%$e252465%_
                                     (let () (##fast-call gx#genident__1 'e))))
                                (let ((__tmp253461
                                       (let ()
                                         (declare (not safe))
                                         (gx#core-list
                                          'stx-vector?
                                          _%target252334%_)))
                                      (__tmp253457
                                       (let ((__tmp253459
                                              (cons (cons (cons _%$e252465%_
                                                                '())
                                                          (cons (let ((__tmp253460
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (gx#core-list
                                  _%unwrap-e252045%_
                                  _%target252334%_))))
                          (declare (not safe))
                          (gx#core-list 'vector->list __tmp253460))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                             (__tmp253458
                                              (let ()
                                                (declare (not safe))
                                                (_%recur252238%_
                                                 _%body252351%_
                                                 _%vars252333%_
                                                 _%$e252465%_
                                                 _%E252335%_
                                                 _%k252336%_))))
                                         (declare (not safe))
                                         (gx#core-list
                                          'let-values
                                          __tmp253459
                                          __tmp253458))))
                                  (declare (not safe))
                                  (gx#core-list
                                   'if
                                   __tmp253461
                                   __tmp253457
                                   _%E252335%_)))
                              (if (eq? 'box _%$e252354%_)
                                  (let ((_%$e252467%_
                                         (let ()
                                           (##fast-call gx#genident__1 'e))))
                                    (let ((__tmp253466
                                           (let ()
                                             (declare (not safe))
                                             (gx#core-list
                                              'stx-box?
                                              _%target252334%_)))
                                          (__tmp253462
                                           (let ((__tmp253464
                                                  (cons (cons (cons _%$e252467%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())
                      (cons (let ((__tmp253465
                                   (let ()
                                     (declare (not safe))
                                     (gx#core-list
                                      _%unwrap-e252045%_
                                      _%target252334%_))))
                              (declare (not safe))
                              (gx#core-list 'unbox __tmp253465))
                            '()))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp253463
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%recur252238%_
                                                     _%body252351%_
                                                     _%vars252333%_
                                                     _%$e252467%_
                                                     _%E252335%_
                                                     _%k252336%_))))
                                             (declare (not safe))
                                             (gx#core-list
                                              'let-values
                                              __tmp253464
                                              __tmp253463))))
                                      (declare (not safe))
                                      (gx#core-list
                                       'if
                                       __tmp253466
                                       __tmp253462
                                       _%E252335%_)))
                                  (if (eq? 'datum _%$e252354%_)
                                      (let ((_%$e252469%_
                                             (let ()
                                               (##fast-call
                                                gx#genident__1
                                                'e))))
                                        (let ((__tmp253472
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'stx-datum?
                                                  _%target252334%_)))
                                              (__tmp253467
                                               (let ((__tmp253471
                                                      (cons (cons (cons _%$e252469%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons (let ()
                                  (declare (not safe))
                                  (gx#core-list 'stx-e _%target252334%_))
                                '()))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp253468
                                                      (let ((__tmp253470
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#core-list 'equal? _%$e252469%_ _%body252351%_)))
                    (__tmp253469 (_%k252336%_ _%vars252333%_)))
                (declare (not safe))
                (gx#core-list 'if __tmp253470 __tmp253469 _%E252335%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (gx#core-list
                                                  'let-values
                                                  __tmp253471
                                                  __tmp253468))))
                                          (declare (not safe))
                                          (gx#core-list
                                           'if
                                           __tmp253472
                                           __tmp253467
                                           _%E252335%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%BUG252237%_
                                         _%e252332%_)))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (if (pair? _%$%e252337252344%_)
                                    (let ((_%$%hd252341252474%_
                                           (##car _%$%e252337252344%_))
                                          (_%$%tl252342252476%_
                                           (##cdr _%$%e252337252344%_)))
                                      (let* ((_%tag252479%_
                                              _%$%hd252341252474%_)
                                             (_%body252481%_
                                              _%$%tl252342252476%_))
                                        (declare (not safe))
                                        (_%$%K252340252471%_
                                         _%body252481%_
                                         _%tag252479%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E252339252348%_))))))
                           (_%splice-rlen252239%_
                            (lambda (_%e252294%_)
                              (let _%lp252296%_ ((_%e252298%_ _%e252294%_)
                                                 (_%n252299%_ '0))
                                (let* ((_%$%e252300252307%_ _%e252298%_)
                                       (_%$%E252302252311%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%e252300252307%_
                                                   '([tag . body])))
                                          '#!void))
                                       (_%$%K252303252320%_
                                        (lambda (_%body252314%_ _%tag252315%_)
                                          (let ((_%$e252317%_ _%tag252315%_))
                                            (if (eq? 'splice _%$e252317%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Ambiguous pattern"
                                                   _%stx252043%_
                                                   _%where252230%_))
                                                (if (eq? 'cons _%$e252317%_)
                                                    (let ((__tmp253474
                                                           (cdr _%body252314%_))
                                                          (__tmp253473
                                                           (fx+ _%n252299%_
                                                                '1)))
                                                      (declare (not safe))
                                                      (_%lp252296%_
                                                       __tmp253474
                                                       __tmp253473))
                                                    _%n252299%_))))))
                                  (if (pair? _%$%e252300252307%_)
                                      (let ((_%$%hd252304252323%_
                                             (##car _%$%e252300252307%_))
                                            (_%$%tl252305252325%_
                                             (##cdr _%$%e252300252307%_)))
                                        (let* ((_%tag252328%_
                                                _%$%hd252304252323%_)
                                               (_%body252330%_
                                                _%$%tl252305252325%_))
                                          (declare (not safe))
                                          (_%$%K252303252320%_
                                           _%body252330%_
                                           _%tag252328%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E252302252311%_)))))))
                           (_%splice-vars252240%_
                            (lambda (_%e252250%_)
                              (let _%recur252252%_ ((_%e252254%_ _%e252250%_)
                                                    (_%vars252255%_ '()))
                                (let* ((_%$%e252256252263%_ _%e252254%_)
                                       (_%$%E252258252267%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%e252256252263%_
                                                   '([tag . body])))
                                          '#!void))
                                       (_%$%K252259252282%_
                                        (lambda (_%body252270%_ _%tag252271%_)
                                          (let ((_%$e252273%_ _%tag252271%_))
                                            (if (eq? 'var _%$e252273%_)
                                                (cons _%body252270%_
                                                      _%vars252255%_)
                                                (if (or (eq? 'cons
                                                             _%$e252273%_)
                                                        (eq? 'splice
                                                             _%$e252273%_))
                                                    (let ((__tmp253477
                                                           (cdr _%body252270%_))
                                                          (__tmp253475
                                                           (let ((__tmp253476
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (car _%body252270%_)))
                     (declare (not safe))
                     (_%recur252252%_ __tmp253476 _%vars252255%_))))
              (declare (not safe))
              (_%recur252252%_ __tmp253477 __tmp253475))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (or (eq? 'vector
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$e252273%_)
                    (eq? 'box _%$e252273%_))
                (let ()
                  (declare (not safe))
                  (_%recur252252%_ _%body252270%_ _%vars252255%_))
                _%vars252255%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (if (pair? _%$%e252256252263%_)
                                      (let ((_%$%hd252260252285%_
                                             (##car _%$%e252256252263%_))
                                            (_%$%tl252261252287%_
                                             (##cdr _%$%e252256252263%_)))
                                        (let* ((_%tag252290%_
                                                _%$%hd252260252285%_)
                                               (_%body252292%_
                                                _%$%tl252261252287%_))
                                          (declare (not safe))
                                          (_%$%K252259252282%_
                                           _%body252292%_
                                           _%tag252290%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E252258252267%_)))))))
                           (_%make-body252241%_
                            (lambda (_%vars252243%_)
                              (cons _%K252234%_
                                    (map (lambda (_%mvar252245%_)
                                           (let* ((_%id252247%_
                                                   (car _%mvar252245%_))
                                                  (__tmp253478
                                                   (lambda ()
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%BUG252237%_
                                                        _%id252247%_)))))
                                             (##fast-call
                                              agetq/else
                                              _%id252247%_
                                              _%vars252243%_
                                              __tmp253478)))
                                         _%mvars252233%_)))))
                    (let ()
                      (declare (not safe))
                      (_%recur252238%_
                       _%hd252232%_
                       '()
                       _%target252231%_
                       _%E252235%_
                       _%make-body252241%_)))))
               (_%parse-clause252052%_
                (lambda (_%hd252124%_ _%ids252125%_)
                  (let _%recur252127%_ ((_%e252129%_ _%hd252124%_)
                                        (_%vars252130%_ '())
                                        (_%depth252131%_ '0))
                    (if (let () (##fast-call gx#identifier? _%e252129%_))
                        (if (let () (##fast-call gx#underscore? _%e252129%_))
                            (values '(any) _%vars252130%_)
                            (if (let () (##fast-call gx#ellipsis? _%e252129%_))
                                (let ()
                                  (declare (not safe))
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Misplaced ellipsis"
                                   _%stx252043%_
                                   _%hd252124%_))
                                (if (let ((__tmp253479
                                           (lambda (_%id252136%_)
                                             (let ()
                                               (##fast-call
                                                gx#bound-identifier=?
                                                _%e252129%_
                                                _%id252136%_)))))
                                      (##fast-call
                                       find
                                       __tmp253479
                                       _%ids252125%_))
                                    (values (cons 'id _%e252129%_)
                                            _%vars252130%_)
                                    (if (let ((__tmp253480
                                               (lambda (_%var252139%_)
                                                 (let ((__tmp253481
                                                        (car _%var252139%_)))
                                                   (##fast-call
                                                    gx#bound-identifier=?
                                                    _%e252129%_
                                                    __tmp253481)))))
                                          (##fast-call
                                           find
                                           __tmp253480
                                           _%vars252130%_))
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Duplicate pattern variable"
                                           _%stx252043%_
                                           _%e252129%_))
                                        (values (cons 'var _%e252129%_)
                                                (cons (cons _%e252129%_
                                                            _%depth252131%_)
                                                      _%vars252130%_))))))
                        (if (let () (##fast-call gx#stx-pair? _%e252129%_))
                            (let* ((_%$%e252143252150%_ _%e252129%_)
                                   (_%$%E252145252154%_
                                    (lambda ()
                                      (let ()
                                        (declare (not safe))
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid syntax-case clause"
                                         _%$%e252143252150%_))))
                                   (_%$%E252144252215%_
                                    (lambda ()
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%e252143252150%_))
                                          (let ((_%$%e252146252158%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%e252143252150%_))))
                                            (let ((_%$%hd252147252161%_
                                                   (##car _%$%e252146252158%_))
                                                  (_%$%tl252148252163%_
                                                   (##cdr _%$%e252146252158%_)))
                                              (let* ((_%hd252166%_
                                                      _%$%hd252147252161%_)
                                                     (_%rest252168%_
                                                      _%$%tl252148252163%_)
                                                     (_%make-pair252183%_
                                                      (lambda (_%tag252170%_
                                                               _%hd252171%_
                                                               _%tl252172%_)
                                                        (let* ((_%hd-depth252174%_
                                                                (if (eq? _%tag252170%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 'splice)
                            (fx+ _%depth252131%_ '1)
                            _%depth252131%_))
                       (_g253482_
                        (let ()
                          (declare (not safe))
                          (_%recur252127%_
                           _%hd252171%_
                           _%vars252130%_
                           _%hd-depth252174%_))))
                  (begin
                    #!void
                    (let ((_%hd252176%_ (##values-ref _g253482_ 0))
                          (_%vars252177%_ (##values-ref _g253482_ 1)))
                      (let ((_g253483_
                             (let ()
                               (declare (not safe))
                               (_%recur252127%_
                                _%tl252172%_
                                _%vars252177%_
                                _%depth252131%_))))
                        (begin
                          #!void
                          (let ((_%tl252179%_ (##values-ref _g253483_ 0))
                                (_%vars252180%_ (##values-ref _g253483_ 1)))
                            (values (cons _%tag252170%_
                                          (cons _%hd252176%_ _%tl252179%_))
                                    _%vars252180%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%e252184252191%_
                                                      _%rest252168%_)
                                                     (_%$%E252186252195%_
                                                      (lambda ()
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%make-pair252183%_
                                                           'cons
                                                           _%hd252166%_
                                                           _%rest252168%_))))
                                                     (_%$%E252185252211%_
                                                      (lambda ()
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%e252184252191%_))
                                                            (let ((_%$%e252187252199%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#syntax-e _%$%e252184252191%_))))
                      (let ((_%$%hd252188252202%_ (##car _%$%e252187252199%_))
                            (_%$%tl252189252204%_ (##cdr _%$%e252187252199%_)))
                        (let* ((_%rest-hd252207%_ _%$%hd252188252202%_)
                               (_%rest-tl252209%_ _%$%tl252189252204%_))
                          (if (let ()
                                (##fast-call gx#ellipsis? _%rest-hd252207%_))
                              (let ()
                                (declare (not safe))
                                (_%make-pair252183%_
                                 'splice
                                 _%hd252166%_
                                 _%rest-tl252209%_))
                              (let ()
                                (declare (not safe))
                                (_%make-pair252183%_
                                 'cons
                                 _%hd252166%_
                                 _%rest252168%_))))))
                    (let () (declare (not safe)) (_%$%E252186252195%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%E252185252211%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E252145252154%_))))))
                              (declare (not safe))
                              (_%$%E252144252215%_))
                            (if (let () (##fast-call gx#stx-null? _%e252129%_))
                                (values '(null) _%vars252130%_)
                                (if (let ()
                                      (##fast-call gx#stx-vector? _%e252129%_))
                                    (let ((_g253484_
                                           (let ((__tmp253485
                                                  (vector->list
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%e252129%_)))))
                                             (declare (not safe))
                                             (_%recur252127%_
                                              __tmp253485
                                              _%vars252130%_
                                              _%depth252131%_))))
                                      (begin
                                        #!void
                                        (let ((_%e252221%_
                                               (##values-ref _g253484_ 0))
                                              (_%vars252222%_
                                               (##values-ref _g253484_ 1)))
                                          (values (cons 'vector _%e252221%_)
                                                  _%vars252222%_))))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-box?
                                           _%e252129%_))
                                        (let ((_g253486_
                                               (let ((__tmp253487
                                                      (unbox (let ()
                                                               (##fast-call
                                                                gx#syntax-e
                                                                _%e252129%_)))))
                                                 (declare (not safe))
                                                 (_%recur252127%_
                                                  __tmp253487
                                                  _%vars252130%_
                                                  _%depth252131%_))))
                                          (begin
                                            #!void
                                            (let ((_%e252225%_
                                                   (##values-ref _g253486_ 0))
                                                  (_%vars252226%_
                                                   (##values-ref _g253486_ 1)))
                                              (values (cons 'box _%e252225%_)
                                                      _%vars252226%_))))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-datum?
                                               _%e252129%_))
                                            (values (cons 'datum
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%e252129%_)))
                                                    _%vars252130%_)
                                            (let ()
                                              (declare (not safe))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad pattern"
                                               _%stx252043%_
                                               _%e252129%_))))))))))))
        (let* ((_%$%e252053252066%_ _%stx252043%_)
               (_%$%E252055252070%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid syntax-case clause"
                     _%$%e252053252066%_))))
               (_%$%E252054252120%_
                (lambda ()
                  (if (let () (##fast-call gx#stx-pair? _%$%e252053252066%_))
                      (let ((_%$%e252056252074%_
                             (let ()
                               (##fast-call gx#syntax-e _%$%e252053252066%_))))
                        (let ((_%$%hd252057252077%_
                               (##car _%$%e252056252074%_))
                              (_%$%tl252058252079%_
                               (##cdr _%$%e252056252074%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl252058252079%_))
                              (let ((_%$%e252059252082%_
                                     (let ()
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl252058252079%_))))
                                (let ((_%$%hd252060252085%_
                                       (##car _%$%e252059252082%_))
                                      (_%$%tl252061252087%_
                                       (##cdr _%$%e252059252082%_)))
                                  (let ((_%expr252090%_ _%$%hd252060252085%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl252061252087%_))
                                        (let ((_%$%e252062252092%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%tl252061252087%_))))
                                          (let ((_%$%hd252063252095%_
                                                 (##car _%$%e252062252092%_))
                                                (_%$%tl252064252097%_
                                                 (##cdr _%$%e252062252092%_)))
                                            (let* ((_%ids252100%_
                                                    _%$%hd252063252095%_)
                                                   (_%clauses252102%_
                                                    _%$%tl252064252097%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier-list?
                                                     _%ids252100%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-list?
                                                         _%clauses252102%_))
                                                      (let* ((_%ids252107%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#syntax->list
                         _%ids252100%_)))
                     (_%clauses252109%_
                      (let () (##fast-call gx#syntax->list _%clauses252102%_)))
                     (_%clause-ids252111%_
                      (let () (##fast-call gx#gentemps _%clauses252109%_)))
                     (_%E252113%_ (let () (##fast-call gx#genident__0)))
                     (_%target252115%_ (let () (##fast-call gx#genident__0)))
                     (_%first252117%_
                      (if (null? _%clauses252109%_)
                          _%E252113%_
                          (car _%clause-ids252111%_))))
                (let ((__tmp253489
                       (let ((__tmp253490
                              (let ((__tmp253492
                                     (let ((__tmp253496
                                            (cons (cons (cons _%E252113%_ '())
                                                        (cons (let ((__tmp253498
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%target252115%_ '()))
                            (__tmp253497
                             (let ()
                               (declare (not safe))
                               (gx#core-list
                                'raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%target252115%_))))
                        (declare (not safe))
                        (gx#core-list 'lambda% __tmp253498 __tmp253497))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                           (__tmp253493
                                            (let ((__tmp253495
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%generate-bindings252048%_
                                                      _%target252115%_
                                                      _%ids252107%_
                                                      _%clauses252109%_
                                                      _%clause-ids252111%_
                                                      _%E252113%_)))
                                                  (__tmp253494
                                                   (cons _%first252117%_
                                                         (cons _%expr252090%_
                                                               '()))))
                                              (declare (not safe))
                                              (_%generate-body252049%_
                                               __tmp253495
                                               __tmp253494))))
                                       (declare (not safe))
                                       (gx#core-list
                                        'let-values
                                        __tmp253496
                                        __tmp253493)))
                                    (__tmp253491
                                     (let ()
                                       (##fast-call
                                        gx#stx-source
                                        _%stx252043%_))))
                                (##fast-call
                                 gx#stx-wrap-source
                                 __tmp253492
                                 __tmp253491))))
                         (declare (not safe))
                         (gx#core-list
                          'begin-annotation
                          '@syntax-case
                          __tmp253490)))
                      (__tmp253488
                       (let () (##fast-call gx#stx-source _%stx252043%_))))
                  (##fast-call gx#stx-wrap-source __tmp253489 __tmp253488)))
              (let ()
                (declare (not safe))
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; clauses expected"
                 _%stx252043%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad template identifier list"
                                                     _%stx252043%_
                                                     _%ids252100%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E252055252070%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%E252055252070%_)))))
                      (let () (declare (not safe)) (_%$%E252055252070%_))))))
          (declare (not safe))
          (_%$%E252054252120%_)))))
  (define gx#macro-expand-syntax-case__0
    (lambda (_%stx252772%_)
      (let* ((_%identifier=?252774%_ 'free-identifier=?)
             (_%unwrap-e252776%_ 'syntax-e)
             (_%wrap-e252778%_ 'quote-syntax))
        (gx#macro-expand-syntax-case__%
         _%stx252772%_
         _%identifier=?252774%_
         _%unwrap-e252776%_
         _%wrap-e252778%_))))
  (define gx#macro-expand-syntax-case__1
    (lambda (_%stx252780%_ _%identifier=?252781%_)
      (let* ((_%unwrap-e252783%_ 'syntax-e) (_%wrap-e252785%_ 'quote-syntax))
        (gx#macro-expand-syntax-case__%
         _%stx252780%_
         _%identifier=?252781%_
         _%unwrap-e252783%_
         _%wrap-e252785%_))))
  (define gx#macro-expand-syntax-case__2
    (lambda (_%stx252787%_ _%identifier=?252788%_ _%unwrap-e252789%_)
      (let ((_%wrap-e252791%_ 'quote-syntax))
        (gx#macro-expand-syntax-case__%
         _%stx252787%_
         _%identifier=?252788%_
         _%unwrap-e252789%_
         _%wrap-e252791%_))))
  (define gx#macro-expand-syntax-case
    (lambda (_g253499_
             #!optional
             (_g253500_ '#!missing-argument)
             (_g253501_ '#!missing-argument)
             (_g253502_ '#!missing-argument))
      (cond ((##eq? _g253500_ '#!missing-argument)
             (gx#macro-expand-syntax-case__0 _g253499_))
            ((##eq? _g253501_ '#!missing-argument)
             (gx#macro-expand-syntax-case__1 _g253499_ _g253500_))
            ((##eq? _g253502_ '#!missing-argument)
             (gx#macro-expand-syntax-case__2 _g253499_ _g253500_ _g253501_))
            (else
             (gx#macro-expand-syntax-case__%
              _g253499_
              _g253500_
              _g253501_
              _g253502_)))))
  (define gx#syntax-local-pattern?
    (lambda (_%stx252040%_)
      (if (let () (##fast-call gx#identifier? _%stx252040%_))
          (##structure-instance-of?
           (let () (##fast-call gx#syntax-local-e__% _%stx252040%_ false))
           'gx#syntax-pattern::t)
          '#f)))
  (define gx#syntax-check-splice-targets
    (lambda (_%hd251998%_ . _%rest251999%_)
      (let ((_%len252001%_ (length _%hd251998%_)))
        (let _%lp252003%_ ((_%rest252005%_ _%rest251999%_))
          (let* ((_%$%rest252006252014%_ _%rest252005%_)
                 (_%$%else252008252022%_ (lambda () '#!void))
                 (_%$%K252010252028%_
                  (lambda (_%rest252025%_ _%hd252026%_)
                    (if (##fx= _%len252001%_ (length _%hd252026%_))
                        (let ()
                          (declare (not safe))
                          (_%lp252003%_ _%rest252025%_))
                        (let ()
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Splice length mismatch"
                           _%hd252026%_))))))
            (if (pair? _%$%rest252006252014%_)
                (let ((_%$%hd252011252031%_ (##car _%$%rest252006252014%_))
                      (_%$%tl252012252033%_ (##cdr _%$%rest252006252014%_)))
                  (let* ((_%hd252036%_ _%$%hd252011252031%_)
                         (_%rest252038%_ _%$%tl252012252033%_))
                    (declare (not safe))
                    (_%$%K252010252028%_ _%rest252038%_ _%hd252036%_)))
                '#!void))))))
  (define gx#syntax-split-splice
    (lambda (_%stx251948%_ _%n251949%_)
      (let _%lp251951%_ ((_%rest251954%_ _%stx251948%_) (_%r251956%_ '()))
        (if (let () (##fast-call gx#stx-pair? _%rest251954%_))
            (let* ((_%$%g251958251965%_
                    (let () (##fast-call gx#syntax-e _%rest251954%_)))
                   (_%$%E251960251969%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (error '"No clause matching"
                               _%$%g251958251965%_
                               '([hd . rest])))
                      '#!void))
                   (_%$%K251961251976%_
                    (lambda (_%rest251972%_ _%hd251973%_)
                      (let ((__tmp253503 (cons _%hd251973%_ _%r251956%_)))
                        (declare (not safe))
                        (_%lp251951%_ _%rest251972%_ __tmp253503)))))
              (if (pair? _%$%g251958251965%_)
                  (let ((_%$%hd251962251979%_ (##car _%$%g251958251965%_))
                        (_%$%tl251963251981%_ (##cdr _%$%g251958251965%_)))
                    (let* ((_%hd251984%_ _%$%hd251962251979%_)
                           (_%rest251986%_ _%$%tl251963251981%_))
                      (declare (not safe))
                      (_%$%K251961251976%_ _%rest251986%_ _%hd251984%_)))
                  (let () (declare (not safe)) (_%$%E251960251969%_))))
            (let _%lp251988%_ ((_%n251990%_ _%n251949%_)
                               (_%l251991%_ _%r251956%_)
                               (_%r251993%_ _%rest251954%_))
              (if (null? _%l251991%_)
                  (values _%l251991%_ _%r251993%_)
                  (if (fxpositive? _%n251990%_)
                      (let ((__tmp253506 (fx- _%n251990%_ '1))
                            (__tmp253505 (cdr _%l251991%_))
                            (__tmp253504 (cons (car _%l251991%_) _%r251993%_)))
                        (declare (not safe))
                        (_%lp251988%_ __tmp253506 __tmp253505 __tmp253504))
                      (values (reverse! _%l251991%_) _%r251993%_))))))))
  (define gx#syntax-split-splice->vector
    (lambda (_%stx251898%_ _%n251899%_)
      (let _%lp251901%_ ((_%rest251904%_ _%stx251898%_) (_%r251906%_ '()))
        (if (let () (##fast-call gx#stx-pair? _%rest251904%_))
            (let* ((_%$%g251908251915%_
                    (let () (##fast-call gx#syntax-e _%rest251904%_)))
                   (_%$%E251910251919%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (error '"No clause matching"
                               _%$%g251908251915%_
                               '([hd . rest])))
                      '#!void))
                   (_%$%K251911251926%_
                    (lambda (_%rest251922%_ _%hd251923%_)
                      (let ((__tmp253507 (cons _%hd251923%_ _%r251906%_)))
                        (declare (not safe))
                        (_%lp251901%_ _%rest251922%_ __tmp253507)))))
              (if (pair? _%$%g251908251915%_)
                  (let ((_%$%hd251912251929%_ (##car _%$%g251908251915%_))
                        (_%$%tl251913251931%_ (##cdr _%$%g251908251915%_)))
                    (let* ((_%hd251934%_ _%$%hd251912251929%_)
                           (_%rest251936%_ _%$%tl251913251931%_))
                      (declare (not safe))
                      (_%$%K251911251926%_ _%rest251936%_ _%hd251934%_)))
                  (let () (declare (not safe)) (_%$%E251910251919%_))))
            (let _%lp251938%_ ((_%n251940%_ _%n251899%_)
                               (_%l251941%_ _%r251906%_)
                               (_%r251943%_ _%rest251904%_))
              (if (null? _%l251941%_)
                  (vector _%l251941%_ _%r251943%_)
                  (if (fxpositive? _%n251940%_)
                      (let ((__tmp253510 (fx- _%n251940%_ '1))
                            (__tmp253509 (cdr _%l251941%_))
                            (__tmp253508 (cons (car _%l251941%_) _%r251943%_)))
                        (declare (not safe))
                        (_%lp251938%_ __tmp253510 __tmp253509 __tmp253508))
                      (vector (reverse! _%l251941%_) _%r251943%_)))))))))
