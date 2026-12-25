(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define bootstrap-compile
    (lambda (_%stx257467%_)
      (__compile
       (let () (##fast-call gx#core-compile-top-syntax _%stx257467%_)))))
  (define __AST-id?
    (lambda (_%stx257465%_)
      (symbol? (let () (##fast-call __AST-e _%stx257465%_)))))
  (define __raise-syntax-error
    (lambda (_%where257460%_
             _%message257461%_
             _%stx257462%_
             .
             _%details257463%_)
      (let ((__tmp257787
             (let ((__tmp257788 (cons _%stx257462%_ _%details257463%_)))
               (##fast-call
                make-syntax-error
                _%message257461%_
                __tmp257788
                _%where257460%_
                '#f
                '#f
                '#f))))
        (##fast-call raise __tmp257787))))
  (define __syntax::t
    (let ((__tmp257790 (list)) (__tmp257789 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__syntax::t
       '__syntax
       __tmp257790
       '(e id)
       __tmp257789
       '#f)))
  (define __syntax? (let () (##fast-call __make-class-predicate __syntax::t)))
  (define make-__syntax
    (lambda _%$args257457%_
      (##apply make-instance __syntax::t _%$args257457%_)))
  (define __syntax-e
    (let () (##fast-call __make-class-slot-accessor __syntax::t 'e)))
  (define __syntax-id
    (let () (##fast-call __make-class-slot-accessor __syntax::t 'id)))
  (define __syntax-e-set!
    (let () (##fast-call __make-class-slot-mutator __syntax::t 'e)))
  (define __syntax-id-set!
    (let () (##fast-call __make-class-slot-mutator __syntax::t 'id)))
  (define &__syntax-e
    (let () (##fast-call __make-class-slot-unchecked-accessor __syntax::t 'e)))
  (define &__syntax-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor __syntax::t 'id)))
  (define &__syntax-e-set!
    (let () (##fast-call __make-class-slot-unchecked-mutator __syntax::t 'e)))
  (define &__syntax-id-set!
    (let () (##fast-call __make-class-slot-unchecked-mutator __syntax::t 'id)))
  (define __core-form::t
    (let ((__tmp257792 (list __syntax::t))
          (__tmp257791 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__core-form::t
       '__core-form
       __tmp257792
       '()
       __tmp257791
       '#f)))
  (define __core-form?
    (let () (##fast-call __make-class-predicate __core-form::t)))
  (define make-__core-form
    (lambda _%$args257454%_
      (##apply make-instance __core-form::t _%$args257454%_)))
  (define __core-form-e
    (let () (##fast-call __make-class-slot-accessor __core-form::t 'e)))
  (define __core-form-id
    (let () (##fast-call __make-class-slot-accessor __core-form::t 'id)))
  (define __core-form-e-set!
    (let () (##fast-call __make-class-slot-mutator __core-form::t 'e)))
  (define __core-form-id-set!
    (let () (##fast-call __make-class-slot-mutator __core-form::t 'id)))
  (define &__core-form-e
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor __core-form::t 'e)))
  (define &__core-form-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor __core-form::t 'id)))
  (define &__core-form-e-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator __core-form::t 'e)))
  (define &__core-form-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator __core-form::t 'id)))
  (define __core-expression::t
    (let ((__tmp257794 (list __core-form::t))
          (__tmp257793 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__core-expression::t
       '__core-expression
       __tmp257794
       '()
       __tmp257793
       '#f)))
  (define __core-expression?
    (let () (##fast-call __make-class-predicate __core-expression::t)))
  (define make-__core-expression
    (lambda _%$args257451%_
      (##apply make-instance __core-expression::t _%$args257451%_)))
  (define __core-expression-e
    (let () (##fast-call __make-class-slot-accessor __core-expression::t 'e)))
  (define __core-expression-id
    (let () (##fast-call __make-class-slot-accessor __core-expression::t 'id)))
  (define __core-expression-e-set!
    (let () (##fast-call __make-class-slot-mutator __core-expression::t 'e)))
  (define __core-expression-id-set!
    (let () (##fast-call __make-class-slot-mutator __core-expression::t 'id)))
  (define &__core-expression-e
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       __core-expression::t
       'e)))
  (define &__core-expression-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       __core-expression::t
       'id)))
  (define &__core-expression-e-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       __core-expression::t
       'e)))
  (define &__core-expression-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       __core-expression::t
       'id)))
  (define __core-special-form::t
    (let ((__tmp257796 (list __core-form::t))
          (__tmp257795 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       '__core-special-form::t
       '__core-special-form
       __tmp257796
       '()
       __tmp257795
       '#f)))
  (define __core-special-form?
    (let () (##fast-call __make-class-predicate __core-special-form::t)))
  (define make-__core-special-form
    (lambda _%$args257448%_
      (##apply make-instance __core-special-form::t _%$args257448%_)))
  (define __core-special-form-e
    (let ()
      (##fast-call __make-class-slot-accessor __core-special-form::t 'e)))
  (define __core-special-form-id
    (let ()
      (##fast-call __make-class-slot-accessor __core-special-form::t 'id)))
  (define __core-special-form-e-set!
    (let () (##fast-call __make-class-slot-mutator __core-special-form::t 'e)))
  (define __core-special-form-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator __core-special-form::t 'id)))
  (define &__core-special-form-e
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       __core-special-form::t
       'e)))
  (define &__core-special-form-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       __core-special-form::t
       'id)))
  (define &__core-special-form-e-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       __core-special-form::t
       'e)))
  (define &__core-special-form-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       __core-special-form::t
       'id)))
  (define __core (let () (declare (not safe)) (make-hash-table-eq)))
  (define __core-resolve
    (lambda (_%id257414%_)
      (let* ((_%h257422%_ __core)
             (_%key257425%_ (let () (##fast-call __AST-e _%id257414%_)))
             (_%key257446%_
              (let ((_%owner257438%_ _%h257422%_)
                    (_%candidate257440%_ _%key257425%_))
                _%candidate257440%_)))
        (##fast-call __hash-get _%h257422%_ _%key257446%_))))
  (define __core-bound-id?__%
    (lambda (_%id257397%_ _%is?257398%_)
      (let ((_%$e257400%_ (__core-resolve _%id257397%_)))
        (if _%$e257400%_ (_%is?257398%_ _%$e257400%_) '#f))))
  (define __core-bound-id?__0
    (lambda (_%id257407%_)
      (let ((_%is?257409%_ true))
        (__core-bound-id?__% _%id257407%_ _%is?257409%_))))
  (define __core-bound-id?
    (lambda (_g257797_ #!optional (_g257798_ '#!missing-argument))
      (cond ((##eq? _g257798_ '#!missing-argument)
             (__core-bound-id?__0 _g257797_))
            (else (__core-bound-id?__% _g257797_ _g257798_)))))
  (define __core-bind-syntax!__%
    (lambda (_%id257334%_ _%e257335%_ _%make257336%_)
      (let* ((_%h257344%_ __core)
             (_%key257347%_ _%id257334%_)
             (_%value257350%_
              (if (##structure-instance-of? _%e257335%_ '__syntax::t)
                  _%e257335%_
                  (_%make257336%_ _%e257335%_ _%id257334%_)))
             (_%key257372%_
              (let ((_%owner257364%_ _%h257344%_)
                    (_%candidate257366%_ _%key257347%_))
                _%candidate257366%_))
             (_%value257382%_
              (let ((_%owner257374%_ _%h257344%_)
                    (_%candidate257376%_ _%value257350%_))
                _%candidate257376%_)))
        (##fast-call __hash-put! _%h257344%_ _%key257372%_ _%value257382%_))))
  (define __core-bind-syntax!__0
    (lambda (_%id257387%_ _%e257388%_)
      (let ((_%make257390%_ make-__syntax))
        (__core-bind-syntax!__% _%id257387%_ _%e257388%_ _%make257390%_))))
  (define __core-bind-syntax!
    (lambda (_g257799_ _g257800_ #!optional (_g257801_ '#!missing-argument))
      (cond ((##eq? _g257801_ '#!missing-argument)
             (__core-bind-syntax!__0 _g257799_ _g257800_))
            (else (__core-bind-syntax!__% _g257799_ _g257800_ _g257801_)))))
  (define __SRC__%
    (lambda (_%e257314%_ _%src-stx257315%_)
      (if (or (pair? _%e257314%_) (symbol? _%e257314%_))
          (##make-source
           _%e257314%_
           (let () (##fast-call AST-locat _%src-stx257315%_)))
          (if (##structure-instance-of? _%e257314%_ 'AST::t)
              (##make-source
               (##unchecked-structure-ref _%e257314%_ '1 '#f '#f)
               (let () (##fast-call AST-locat _%e257314%_)))
              (let ()
                (declare (not safe))
                (error '"BUG! Cannot sourcify object" _%e257314%_))))))
  (define __SRC__0
    (lambda (_%e257326%_)
      (let ((_%src-stx257328%_ '#f))
        (__SRC__% _%e257326%_ _%src-stx257328%_))))
  (define __SRC
    (lambda (_g257802_ #!optional (_g257803_ '#!missing-argument))
      (cond ((##eq? _g257803_ '#!missing-argument) (__SRC__0 _g257802_))
            (else (__SRC__% _g257802_ _g257803_)))))
  (define ____check-values
    (lambda (_%obj257287%_ _%k257288%_)
      (let* ((_%k257297%_ _%k257288%_)
             (_%count257309%_
              (if (##values? _%obj257287%_)
                  (##values-length _%obj257287%_)
                  '1)))
        (if (##fx= _%count257309%_ _%k257297%_)
            '#!void
            (let ((__tmp257805
                   (if (##fx< _%count257309%_ _%k257297%_)
                       '"Too few values for context"
                       '"Too many values for context"))
                  (__tmp257804
                   (if (##values? _%obj257287%_)
                       (##values->list _%obj257287%_)
                       _%obj257287%_)))
              (declare (not safe))
              (error __tmp257805 __tmp257804 _%k257297%_))))))
  (define __check-values
    (lambda (_%obj257262%_ _%k257263%_)
      (let ((_%k257275%_
             (let ((_%val257272%_ _%k257263%_))
               (if (fixnum? _%val257272%_)
                   _%val257272%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/expander/bootstrap.ss\"@107.23-107.24"
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val257272%_))
                     '#!void)))))
        (____check-values _%obj257262%_ _%k257275%_))))
  (define ____values-rest
    (lambda (_%obj257203%_ _%k257204%_)
      (let* ((_%k257213%_ _%k257204%_)
             (_%lst257225%_
              (if (##values? _%obj257203%_)
                  (##values->list _%obj257203%_)
                  (list _%obj257203%_))))
        (if (##fx< (##length _%lst257225%_) _%k257213%_)
            (let ()
              (declare (not safe))
              (error '"Too few values for context" _%lst257225%_ _%k257213%_))
            (let _%lp257229%_ ((_%i257231%_ '0)
                               (_%rest257232%_ _%lst257225%_)
                               (_%fixed257233%_ '()))
              (if (##fx< _%i257231%_ _%k257213%_)
                  (let ((__tmp257808 (##fx+ _%i257231%_ '1))
                        (__tmp257807 (cdr _%rest257232%_))
                        (__tmp257806
                         (cons (car _%rest257232%_) _%fixed257233%_)))
                    (declare (not safe))
                    (_%lp257229%_ __tmp257808 __tmp257807 __tmp257806))
                  (##list->values
                   (let* ((_%f257250%_ cons)
                          (_%iv257253%_ (cons _%rest257232%_ '()))
                          (_%lst257256%_ _%fixed257233%_))
                     (##fast-call
                      __foldl__case0
                      _%f257250%_
                      _%iv257253%_
                      _%lst257256%_)))))))))
  (define __values-rest
    (lambda (_%obj257178%_ _%k257179%_)
      (let ((_%k257191%_
             (let ((_%val257188%_ _%k257179%_))
               (if (fixnum? _%val257188%_)
                   _%val257188%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/expander/bootstrap.ss\"@118.22-118.23"
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val257188%_))
                     '#!void)))))
        (____values-rest _%obj257178%_ _%k257191%_))))
  (define __compile-values-rest
    (lambda (_%hd257134%_ _%expr257135%_ _%stx257136%_)
      (let _%lp257138%_ ((_%rest257140%_ _%hd257134%_) (_%fixed257141%_ '()))
        (if (pair? _%rest257140%_)
            (let ((__tmp257810 (##cdr _%rest257140%_))
                  (__tmp257809 (cons (##car _%rest257140%_) _%fixed257141%_)))
              (declare (not safe))
              (_%lp257138%_ __tmp257810 __tmp257809))
            (if (or (null? _%rest257140%_) (null? _%fixed257141%_))
                (values _%hd257134%_ _%expr257135%_)
                (values (let* ((_%f257166%_ cons)
                               (_%iv257169%_ (cons _%rest257140%_ '()))
                               (_%lst257172%_ _%fixed257141%_))
                          (##fast-call
                           __foldl__case0
                           _%f257166%_
                           _%iv257169%_
                           _%lst257172%_))
                        (__SRC__%
                         (list '__values-rest
                               _%expr257135%_
                               (length _%fixed257141%_))
                         _%stx257136%_)))))))
  (define __compile
    (lambda (_%stx257105%_)
      (let* ((_%$e257107%_ _%stx257105%_)
             (_%$%$E257109257115%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e257107%_)))
             (_%$%$tgt257110257118%_
              (let () (##fast-call __AST-e _%$e257107%_))))
        (if (pair? _%$%$tgt257110257118%_)
            (let ((_%$%$hd257111257121%_ (##car _%$%$tgt257110257118%_))
                  (_%$%$tl257112257123%_ (##cdr _%$%$tgt257110257118%_)))
              (let* ((_%form257126%_ _%$%$hd257111257121%_)
                     (_%$e257128%_ (__core-resolve _%form257126%_)))
                (if _%$e257128%_
                    (let ((_%bind257131%_ _%$e257128%_))
                      ((##structure-ref _%bind257131%_ '1 __syntax::t '#f)
                       _%stx257105%_))
                    (__raise-syntax-error
                     '#f
                     '"Bad syntax; cannot resolve form"
                     _%stx257105%_
                     _%form257126%_))))
            (let () (declare (not safe)) (_%$%$E257109257115%_))))))
  (define __compile-error__%
    (lambda (_%stx257092%_ _%detail257093%_)
      (__raise-syntax-error
       'compile
       '"Bad syntax; cannot compile"
       _%stx257092%_
       _%detail257093%_)))
  (define __compile-error__0
    (lambda (_%stx257098%_)
      (let ((_%detail257100%_ '#f))
        (__compile-error__% _%stx257098%_ _%detail257100%_))))
  (define __compile-error
    (lambda (_g257811_ #!optional (_g257812_ '#!missing-argument))
      (cond ((##eq? _g257812_ '#!missing-argument)
             (__compile-error__0 _g257811_))
            (else (__compile-error__% _g257811_ _g257812_)))))
  (define __compile-ignore%
    (lambda (_%stx257089%_) (__SRC__% ''#!void _%stx257089%_)))
  (define __compile-begin%
    (lambda (_%stx257050%_)
      (let* ((_%$e257052%_ _%stx257050%_)
             (_%$%$E257054257078%_
              (lambda ()
                (let* ((_%$%$E257055257065%_
                        (lambda ()
                          (__raise-syntax-error
                           '#f
                           '"Bad syntax; malformed ast clause"
                           _%$e257052%_)))
                       (_%$%$tgt257056257068%_
                        (let () (##fast-call __AST-e _%$e257052%_))))
                  (if (pair? _%$%$tgt257056257068%_)
                      (let ((_%$%$hd257057257071%_
                             (##car _%$%$tgt257056257068%_))
                            (_%$%$tl257058257073%_
                             (##cdr _%$%$tgt257056257068%_)))
                        (let ((_%body257076%_ _%$%$tl257058257073%_))
                          (__SRC__%
                           (cons 'begin (map __compile _%body257076%_))
                           _%stx257050%_)))
                      (let () (declare (not safe)) (_%$%$E257055257065%_))))))
             (_%$%$tgt257059257081%_
              (let () (##fast-call __AST-e _%$e257052%_))))
        (if (pair? _%$%$tgt257059257081%_)
            (let ((_%$%$hd257060257084%_ (##car _%$%$tgt257059257081%_))
                  (_%$%$tl257061257086%_ (##cdr _%$%$tgt257059257081%_)))
              (if (equal? (let () (##fast-call __AST-e _%$%$tl257061257086%_))
                          '())
                  (__compile-ignore% _%stx257050%_)
                  (let () (declare (not safe)) (_%$%$E257054257078%_))))
            (let () (declare (not safe)) (_%$%$E257054257078%_))))))
  (define __compile-begin-foreign%
    (lambda (_%stx257027%_)
      (let* ((_%$e257029%_ _%stx257027%_)
             (_%$%$E257031257037%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e257029%_)))
             (_%$%$tgt257032257040%_
              (let () (##fast-call __AST-e _%$e257029%_))))
        (if (pair? _%$%$tgt257032257040%_)
            (let ((_%$%$hd257033257043%_ (##car _%$%$tgt257032257040%_))
                  (_%$%$tl257034257045%_ (##cdr _%$%$tgt257032257040%_)))
              (let ((_%body257048%_ _%$%$tl257034257045%_))
                (__SRC__%
                 (cons 'begin
                       (let () (##fast-call __AST->datum _%body257048%_)))
                 _%stx257027%_)))
            (let () (declare (not safe)) (_%$%$E257031257037%_))))))
  (define __compile-import%
    (lambda (_%stx257004%_)
      (let* ((_%$e257006%_ _%stx257004%_)
             (_%$%$E257008257014%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e257006%_)))
             (_%$%$tgt257009257017%_
              (let () (##fast-call __AST-e _%$e257006%_))))
        (if (pair? _%$%$tgt257009257017%_)
            (let ((_%$%$hd257010257020%_ (##car _%$%$tgt257009257017%_))
                  (_%$%$tl257011257022%_ (##cdr _%$%$tgt257009257017%_)))
              (let ((_%body257025%_ _%$%$tl257011257022%_))
                (__SRC__%
                 (list '__eval-import (list 'quote _%body257025%_))
                 _%stx257004%_)))
            (let () (declare (not safe)) (_%$%$E257008257014%_))))))
  (define __compile-begin-annotation%
    (lambda (_%stx256957%_)
      (let* ((_%$e256959%_ _%stx256957%_)
             (_%$%$E256961256973%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e256959%_)))
             (_%$%$tgt256962256976%_
              (let () (##fast-call __AST-e _%$e256959%_))))
        (if (pair? _%$%$tgt256962256976%_)
            (let ((_%$%$hd256963256979%_ (##car _%$%$tgt256962256976%_))
                  (_%$%$tl256964256981%_ (##cdr _%$%$tgt256962256976%_)))
              (let ((_%$%$tgt256965256984%_
                     (let () (##fast-call __AST-e _%$%$tl256964256981%_))))
                (if (pair? _%$%$tgt256965256984%_)
                    (let ((_%$%$hd256966256987%_
                           (##car _%$%$tgt256965256984%_))
                          (_%$%$tl256967256989%_
                           (##cdr _%$%$tgt256965256984%_)))
                      (let* ((_%ann256992%_ _%$%$hd256966256987%_)
                             (_%$%$tgt256968256994%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl256967256989%_))))
                        (if (pair? _%$%$tgt256968256994%_)
                            (let ((_%$%$hd256969256997%_
                                   (##car _%$%$tgt256968256994%_))
                                  (_%$%$tl256970256999%_
                                   (##cdr _%$%$tgt256968256994%_)))
                              (let ((_%expr257002%_ _%$%$hd256969256997%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl256970256999%_))
                                            '())
                                    (__compile _%expr257002%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E256961256973%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E256961256973%_)))))
                    (let () (declare (not safe)) (_%$%$E256961256973%_)))))
            (let () (declare (not safe)) (_%$%$E256961256973%_))))))
  (define __compile-define-values%
    (lambda (_%stx256816%_)
      (let* ((_%$e256818%_ _%stx256816%_)
             (_%$%$E256820256832%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e256818%_)))
             (_%$%$tgt256821256835%_
              (let () (##fast-call __AST-e _%$e256818%_))))
        (if (pair? _%$%$tgt256821256835%_)
            (let ((_%$%$hd256822256838%_ (##car _%$%$tgt256821256835%_))
                  (_%$%$tl256823256840%_ (##cdr _%$%$tgt256821256835%_)))
              (let ((_%$%$tgt256824256843%_
                     (let () (##fast-call __AST-e _%$%$tl256823256840%_))))
                (if (pair? _%$%$tgt256824256843%_)
                    (let ((_%$%$hd256825256846%_
                           (##car _%$%$tgt256824256843%_))
                          (_%$%$tl256826256848%_
                           (##cdr _%$%$tgt256824256843%_)))
                      (let* ((_%hd256851%_ _%$%$hd256825256846%_)
                             (_%$%$tgt256827256853%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl256826256848%_))))
                        (if (pair? _%$%$tgt256827256853%_)
                            (let ((_%$%$hd256828256856%_
                                   (##car _%$%$tgt256827256853%_))
                                  (_%$%$tl256829256858%_
                                   (##cdr _%$%$tgt256827256853%_)))
                              (let ((_%expr256861%_ _%$%$hd256828256856%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl256829256858%_))
                                            '())
                                    (let* ((_%$e256863%_ _%hd256851%_)
                                           (_%$%$E256865256946%_
                                            (lambda ()
                                              (let* ((_%$%$E256866256933%_
                                                      (lambda ()
                                                        (let* ((_%$%$E256867256878%_
                                                                (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (__raise-syntax-error
                           '#f
                           '"Bad syntax; malformed ast clause"
                           _%$e256863%_)))
                       (_%ids256881%_ _%hd256851%_)
                       (_%len256883%_ (length _%ids256881%_))
                       (_%tmp256885%_ (__SRC__0 (##gensym))))
                  (__SRC__%
                   (cons 'begin
                         (cons (__SRC__%
                                (list 'define
                                      _%tmp256885%_
                                      (__compile _%expr256861%_))
                                _%stx256816%_)
                               (cons (__SRC__%
                                      (list '__check-values
                                            _%tmp256885%_
                                            _%len256883%_)
                                      _%stx256816%_)
                                     (let* ((_%f256921%_
                                             (lambda (_%id256918%_ _%k256919%_)
                                               (if (let ()
                                                     (##fast-call
                                                      __AST-e
                                                      _%id256918%_))
                                                   (__SRC__%
                                                    (list 'define
                                                          (__SRC__0
                                                           _%id256918%_)
                                                          (list '##values-ref
                                                                _%tmp256885%_
                                                                _%k256919%_))
                                                    _%stx256816%_)
                                                   '#f)))
                                            (_%lst1256924%_ _%ids256881%_)
                                            (_%lst2256927%_
                                             (##iota _%len256883%_)))
                                       (##fast-call
                                        __filter-map__case1
                                        _%f256921%_
                                        _%lst1256924%_
                                        _%lst2256927%_)))))
                   _%stx256816%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%$tgt256868256936%_
                                                      (let ()
                                                        (##fast-call
                                                         __AST-e
                                                         _%$e256863%_))))
                                                (if (pair? _%$%$tgt256868256936%_)
                                                    (let ((_%$%$hd256869256939%_
                                                           (##car _%$%$tgt256868256936%_))
                                                          (_%$%$tl256870256941%_
                                                           (##cdr _%$%$tgt256868256936%_)))
                                                      (let ((_%id256944%_
                                                             _%$%$hd256869256939%_))
                                                        (if (equal? (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##fast-call __AST-e _%$%$tl256870256941%_))
                            '())
                    (__SRC__%
                     (list 'define
                           (__SRC__0 _%id256944%_)
                           (__compile _%expr256861%_))
                     _%stx256816%_)
                    (let () (declare (not safe)) (_%$%$E256866256933%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%$E256866256933%_))))))
                                           (_%$%$tgt256871256949%_
                                            (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$e256863%_))))
                                      (if (pair? _%$%$tgt256871256949%_)
                                          (let ((_%$%$hd256872256952%_
                                                 (##car _%$%$tgt256871256949%_))
                                                (_%$%$tl256873256954%_
                                                 (##cdr _%$%$tgt256871256949%_)))
                                            (if (equal? (let ()
                                                          (##fast-call
                                                           __AST-e
                                                           _%$%$hd256872256952%_))
                                                        '#f)
                                                (if (equal? (let ()
                                                              (##fast-call
                                                               __AST-e
                                                               _%$%$tl256873256954%_))
                                                            '())
                                                    (__compile _%expr256861%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%$E256865256946%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%$E256865256946%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%$E256865256946%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E256820256832%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E256820256832%_)))))
                    (let () (declare (not safe)) (_%$%$E256820256832%_)))))
            (let () (declare (not safe)) (_%$%$E256820256832%_))))))
  (define __compile-head-id
    (lambda (_%e256814%_)
      (__SRC__0
       (if (let () (##fast-call __AST-e _%e256814%_))
           _%e256814%_
           (##gensym)))))
  (define __compile-lambda-head
    (lambda (_%hd256773%_)
      (let _%recur256775%_ ((_%rest256777%_ _%hd256773%_))
        (let* ((_%$e256779%_ _%rest256777%_)
               (_%$%$E256781256799%_
                (lambda ()
                  (let ((_%$%$E256782256796%_
                         (lambda ()
                           (let* ((_%$%$E256783256791%_
                                   (lambda ()
                                     (__raise-syntax-error
                                      '#f
                                      '"Bad syntax; malformed ast clause"
                                      _%$e256779%_)))
                                  (_%tail256794%_ _%$e256779%_))
                             (__compile-head-id _%tail256794%_)))))
                    (if (equal? (let () (##fast-call __AST-e _%$e256779%_))
                                '())
                        '()
                        (let ()
                          (declare (not safe))
                          (_%$%$E256782256796%_))))))
               (_%$%$tgt256784256802%_
                (let () (##fast-call __AST-e _%$e256779%_))))
          (if (pair? _%$%$tgt256784256802%_)
              (let ((_%$%$hd256785256805%_ (##car _%$%$tgt256784256802%_))
                    (_%$%$tl256786256807%_ (##cdr _%$%$tgt256784256802%_)))
                (let* ((_%hd256810%_ _%$%$hd256785256805%_)
                       (_%rest256812%_ _%$%$tl256786256807%_))
                  (cons (__compile-head-id _%hd256810%_)
                        (let ()
                          (declare (not safe))
                          (_%recur256775%_ _%rest256812%_)))))
              (let () (declare (not safe)) (_%$%$E256781256799%_)))))))
  (define __compile-lambda%
    (lambda (_%stx256726%_)
      (let* ((_%$e256728%_ _%stx256726%_)
             (_%$%$E256730256742%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e256728%_)))
             (_%$%$tgt256731256745%_
              (let () (##fast-call __AST-e _%$e256728%_))))
        (if (pair? _%$%$tgt256731256745%_)
            (let ((_%$%$hd256732256748%_ (##car _%$%$tgt256731256745%_))
                  (_%$%$tl256733256750%_ (##cdr _%$%$tgt256731256745%_)))
              (let ((_%$%$tgt256734256753%_
                     (let () (##fast-call __AST-e _%$%$tl256733256750%_))))
                (if (pair? _%$%$tgt256734256753%_)
                    (let ((_%$%$hd256735256756%_
                           (##car _%$%$tgt256734256753%_))
                          (_%$%$tl256736256758%_
                           (##cdr _%$%$tgt256734256753%_)))
                      (let* ((_%hd256761%_ _%$%$hd256735256756%_)
                             (_%$%$tgt256737256763%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl256736256758%_))))
                        (if (pair? _%$%$tgt256737256763%_)
                            (let ((_%$%$hd256738256766%_
                                   (##car _%$%$tgt256737256763%_))
                                  (_%$%$tl256739256768%_
                                   (##cdr _%$%$tgt256737256763%_)))
                              (let ((_%body256771%_ _%$%$hd256738256766%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl256739256768%_))
                                            '())
                                    (__SRC__%
                                     (list 'lambda
                                           (__compile-lambda-head _%hd256761%_)
                                           (__compile _%body256771%_))
                                     _%stx256726%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E256730256742%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E256730256742%_)))))
                    (let () (declare (not safe)) (_%$%$E256730256742%_)))))
            (let () (declare (not safe)) (_%$%$E256730256742%_))))))
  (define __compile-case-lambda%
    (lambda (_%stx256511%_)
      (letrec ((_%variadic?256513%_
                (lambda (_%hd256693%_)
                  (let* ((_%$e256695%_ _%hd256693%_)
                         (_%$%$E256697256713%_
                          (lambda ()
                            (let ((_%$%$E256698256710%_
                                   (lambda ()
                                     (let ((_%$%$E256699256707%_
                                            (lambda ()
                                              (__raise-syntax-error
                                               '#f
                                               '"Bad syntax; malformed ast clause"
                                               _%$e256695%_))))
                                       '#t))))
                              (if (equal? (let ()
                                            (##fast-call __AST-e _%$e256695%_))
                                          '())
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%$%$E256698256710%_))))))
                         (_%$%$tgt256700256716%_
                          (let () (##fast-call __AST-e _%$e256695%_))))
                    (if (pair? _%$%$tgt256700256716%_)
                        (let ((_%$%$hd256701256719%_
                               (##car _%$%$tgt256700256716%_))
                              (_%$%$tl256702256721%_
                               (##cdr _%$%$tgt256700256716%_)))
                          (let ((_%rest256724%_ _%$%$tl256702256721%_))
                            (declare (not safe))
                            (_%variadic?256513%_ _%rest256724%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%$E256697256713%_))))))
               (_%arity256514%_
                (lambda (_%hd256637%_)
                  (let _%lp256639%_ ((_%k256641%_ '0)
                                     (_%rest256642%_ _%hd256637%_))
                    (let* ((_%k256655%_ _%k256641%_)
                           (_%$e256667%_ _%rest256642%_)
                           (_%$%$E256669256680%_
                            (lambda ()
                              (let ((_%$%$E256670256677%_
                                     (lambda ()
                                       (__raise-syntax-error
                                        '#f
                                        '"Bad syntax; malformed ast clause"
                                        _%$e256667%_))))
                                _%k256655%_)))
                           (_%$%$tgt256671256683%_
                            (let () (##fast-call __AST-e _%$e256667%_))))
                      (if (pair? _%$%$tgt256671256683%_)
                          (let ((_%$%$hd256672256686%_
                                 (##car _%$%$tgt256671256683%_))
                                (_%$%$tl256673256688%_
                                 (##cdr _%$%$tgt256671256683%_)))
                            (let* ((_%rest256691%_ _%$%$tl256673256688%_)
                                   (__tmp257813 (##fx+ _%k256655%_ '1)))
                              (declare (not safe))
                              (_%lp256639%_ __tmp257813 _%rest256691%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%$E256669256680%_)))))))
               (_%generate256515%_
                (lambda (_%rest256570%_ _%args256571%_ _%len256572%_)
                  (let* ((_%$e256574%_ _%rest256570%_)
                         (_%$%$E256576256587%_
                          (lambda ()
                            (let ((_%$%$E256577256584%_
                                   (lambda ()
                                     (__raise-syntax-error
                                      '#f
                                      '"Bad syntax; malformed ast clause"
                                      _%$e256574%_))))
                              (__SRC__%
                               (list 'error
                                     '"No clause matching arguments"
                                     _%args256571%_)
                               _%stx256511%_))))
                         (_%$%$tgt256578256590%_
                          (let () (##fast-call __AST-e _%$e256574%_))))
                    (if (pair? _%$%$tgt256578256590%_)
                        (let ((_%$%$hd256579256593%_
                               (##car _%$%$tgt256578256590%_))
                              (_%$%$tl256580256595%_
                               (##cdr _%$%$tgt256578256590%_)))
                          (let* ((_%clause256598%_ _%$%$hd256579256593%_)
                                 (_%rest256600%_ _%$%$tl256580256595%_)
                                 (_%$e256602%_ _%clause256598%_)
                                 (_%$%$E256604256613%_
                                  (lambda ()
                                    (__raise-syntax-error
                                     '#f
                                     '"Bad syntax; malformed ast clause"
                                     _%$e256602%_)))
                                 (_%$%$tgt256605256616%_
                                  (let () (##fast-call __AST-e _%$e256602%_))))
                            (if (pair? _%$%$tgt256605256616%_)
                                (let ((_%$%$hd256606256619%_
                                       (##car _%$%$tgt256605256616%_))
                                      (_%$%$tl256607256621%_
                                       (##cdr _%$%$tgt256605256616%_)))
                                  (let* ((_%hd256624%_ _%$%$hd256606256619%_)
                                         (_%$%$tgt256608256626%_
                                          (let ()
                                            (##fast-call
                                             __AST-e
                                             _%$%$tl256607256621%_))))
                                    (if (pair? _%$%$tgt256608256626%_)
                                        (let ((_%$%$hd256609256629%_
                                               (##car _%$%$tgt256608256626%_))
                                              (_%$%$tl256610256631%_
                                               (##cdr _%$%$tgt256608256626%_)))
                                          (if (equal? (let ()
                                                        (##fast-call
                                                         __AST-e
                                                         _%$%$tl256610256631%_))
                                                      '())
                                              (let ((_%clen256634%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%arity256514%_
                                                        _%hd256624%_)))
                                                    (_%cmp256635%_
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (_%variadic?256513%_
                                                            _%hd256624%_))
                                                         'fx>=
                                                         'fx=)))
                                                (__SRC__%
                                                 (list 'if
                                                       (list _%cmp256635%_
                                                             _%len256572%_
                                                             _%clen256634%_)
                                                       (__SRC__%
                                                        (list '##apply
                                                              (__compile-lambda%
                                                               (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%clause256598%_))
                      _%args256571%_)
                _%stx256511%_)
               (let ()
                 (declare (not safe))
                 (_%generate256515%_
                  _%rest256600%_
                  _%args256571%_
                  _%len256572%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%stx256511%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%$E256604256613%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%$E256604256613%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%$E256604256613%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%$E256576256587%_)))))))
        (let* ((_%$e256517%_ _%stx256511%_)
               (_%$%$E256519256549%_
                (lambda ()
                  (let* ((_%$%$E256520256533%_
                          (lambda ()
                            (__raise-syntax-error
                             '#f
                             '"Bad syntax; malformed ast clause"
                             _%$e256517%_)))
                         (_%$%$tgt256521256536%_
                          (let () (##fast-call __AST-e _%$e256517%_))))
                    (if (pair? _%$%$tgt256521256536%_)
                        (let ((_%$%$hd256522256539%_
                               (##car _%$%$tgt256521256536%_))
                              (_%$%$tl256523256541%_
                               (##cdr _%$%$tgt256521256536%_)))
                          (let ((_%clauses256544%_ _%$%$tl256523256541%_))
                            (let ((_%args256546%_
                                   (__SRC__% (##gensym) _%stx256511%_))
                                  (_%len256547%_
                                   (__SRC__% (##gensym) _%stx256511%_)))
                              (__SRC__%
                               (list 'lambda
                                     _%args256546%_
                                     (__SRC__%
                                      (list 'let
                                            (list (list _%len256547%_
                                                        (__SRC__%
                                                         (list '##length
                                                               _%args256546%_)
                                                         _%stx256511%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%generate256515%_
                                               _%clauses256544%_
                                               _%args256546%_
                                               _%len256547%_)))
                                      _%stx256511%_))
                               _%stx256511%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%$E256520256533%_))))))
               (_%$%$tgt256524256552%_
                (let () (##fast-call __AST-e _%$e256517%_))))
          (if (pair? _%$%$tgt256524256552%_)
              (let ((_%$%$hd256525256555%_ (##car _%$%$tgt256524256552%_))
                    (_%$%$tl256526256557%_ (##cdr _%$%$tgt256524256552%_)))
                (let ((_%$%$tgt256527256560%_
                       (let () (##fast-call __AST-e _%$%$tl256526256557%_))))
                  (if (pair? _%$%$tgt256527256560%_)
                      (let ((_%$%$hd256528256563%_
                             (##car _%$%$tgt256527256560%_))
                            (_%$%$tl256529256565%_
                             (##cdr _%$%$tgt256527256560%_)))
                        (let ((_%clause256568%_ _%$%$hd256528256563%_))
                          (if (equal? (let ()
                                        (##fast-call
                                         __AST-e
                                         _%$%$tl256529256565%_))
                                      '())
                              (__compile-lambda%
                               (cons '%#lambda _%clause256568%_))
                              (let ()
                                (declare (not safe))
                                (_%$%$E256519256549%_)))))
                      (let () (declare (not safe)) (_%$%$E256519256549%_)))))
              (let () (declare (not safe)) (_%$%$E256519256549%_)))))))
  (define __compile-let-form
    (lambda (_%stx256232%_ _%compile-simple256233%_ _%compile-values256234%_)
      (letrec ((_%simple-bind?256236%_
                (lambda (_%hd256469%_)
                  (let* ((_%$%hd256470256480%_ _%hd256469%_)
                         (_%$%else256473256488%_ (lambda () '#f)))
                    (let ((_%$%K256476256501%_ (lambda (_%id256499%_) '#t))
                          (_%$%K256475256493%_ (lambda () '#t)))
                      (let ((_%$%try-match256472256496%_
                             (lambda ()
                               (if (##eq? _%$%hd256470256480%_ '#f)
                                   (let ()
                                     (declare (not safe))
                                     (_%$%K256475256493%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else256473256488%_))))))
                        (if (pair? _%$%hd256470256480%_)
                            (let ((_%$%tl256478256506%_
                                   (##cdr _%$%hd256470256480%_))
                                  (_%$%hd256477256504%_
                                   (##car _%$%hd256470256480%_)))
                              (if (null? _%$%tl256478256506%_)
                                  (let ((_%id256509%_ _%$%hd256477256504%_))
                                    (declare (not safe))
                                    (_%$%K256476256501%_ _%id256509%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%try-match256472256496%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%try-match256472256496%_))))))))
               (_%car-e256237%_
                (lambda (_%hd256467%_)
                  (if (pair? _%hd256467%_)
                      (##car _%hd256467%_)
                      _%hd256467%_))))
        (let* ((_%$e256239%_ _%stx256232%_)
               (_%$%$E256241256438%_
                (lambda ()
                  (let* ((_%$%$E256242256264%_
                          (lambda ()
                            (__raise-syntax-error
                             '#f
                             '"Bad syntax; malformed ast clause"
                             _%$e256239%_)))
                         (_%$%$tgt256243256267%_
                          (let () (##fast-call __AST-e _%$e256239%_))))
                    (if (pair? _%$%$tgt256243256267%_)
                        (let ((_%$%$hd256244256270%_
                               (##car _%$%$tgt256243256267%_))
                              (_%$%$tl256245256272%_
                               (##cdr _%$%$tgt256243256267%_)))
                          (let ((_%$%$tgt256246256275%_
                                 (let ()
                                   (##fast-call
                                    __AST-e
                                    _%$%$tl256245256272%_))))
                            (if (pair? _%$%$tgt256246256275%_)
                                (let ((_%$%$hd256247256278%_
                                       (##car _%$%$tgt256246256275%_))
                                      (_%$%$tl256248256280%_
                                       (##cdr _%$%$tgt256246256275%_)))
                                  (let* ((_%hd256283%_ _%$%$hd256247256278%_)
                                         (_%$%$tgt256249256285%_
                                          (let ()
                                            (##fast-call
                                             __AST-e
                                             _%$%$tl256248256280%_))))
                                    (if (pair? _%$%$tgt256249256285%_)
                                        (let ((_%$%$hd256250256288%_
                                               (##car _%$%$tgt256249256285%_))
                                              (_%$%$tl256251256290%_
                                               (##cdr _%$%$tgt256249256285%_)))
                                          (let ((_%body256293%_
                                                 _%$%$hd256250256288%_))
                                            (if (equal? (let ()
                                                          (##fast-call
                                                           __AST-e
                                                           _%$%$tl256251256290%_))
                                                        '())
                                                (let* ((_%hd-ids256329%_
                                                        (map (lambda (_%bind256295%_)
                                                               (let* ((_%$e256297%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%bind256295%_)
                              (_%$%$E256299256308%_
                               (lambda ()
                                 (__raise-syntax-error
                                  '#f
                                  '"Bad syntax; malformed ast clause"
                                  _%$e256297%_)))
                              (_%$%$tgt256300256311%_
                               (let () (##fast-call __AST-e _%$e256297%_))))
                         (if (pair? _%$%$tgt256300256311%_)
                             (let ((_%$%$hd256301256314%_
                                    (##car _%$%$tgt256300256311%_))
                                   (_%$%$tl256302256316%_
                                    (##cdr _%$%$tgt256300256311%_)))
                               (let* ((_%ids256319%_ _%$%$hd256301256314%_)
                                      (_%$%$tgt256303256321%_
                                       (let ()
                                         (##fast-call
                                          __AST-e
                                          _%$%$tl256302256316%_))))
                                 (if (pair? _%$%$tgt256303256321%_)
                                     (let ((_%$%$hd256304256324%_
                                            (##car _%$%$tgt256303256321%_))
                                           (_%$%$tl256305256326%_
                                            (##cdr _%$%$tgt256303256321%_)))
                                       (if (equal? (let ()
                                                     (##fast-call
                                                      __AST-e
                                                      _%$%$tl256305256326%_))
                                                   '())
                                           _%ids256319%_
                                           (let ()
                                             (declare (not safe))
                                             (_%$%$E256299256308%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%$E256299256308%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%$E256299256308%_)))))
                     _%hd256283%_))
               (_%exprs256365%_
                (map (lambda (_%bind256331%_)
                       (let* ((_%$e256333%_ _%bind256331%_)
                              (_%$%$E256335256344%_
                               (lambda ()
                                 (__raise-syntax-error
                                  '#f
                                  '"Bad syntax; malformed ast clause"
                                  _%$e256333%_)))
                              (_%$%$tgt256336256347%_
                               (let () (##fast-call __AST-e _%$e256333%_))))
                         (if (pair? _%$%$tgt256336256347%_)
                             (let ((_%$%$hd256337256350%_
                                    (##car _%$%$tgt256336256347%_))
                                   (_%$%$tl256338256352%_
                                    (##cdr _%$%$tgt256336256347%_)))
                               (let ((_%$%$tgt256339256355%_
                                      (let ()
                                        (##fast-call
                                         __AST-e
                                         _%$%$tl256338256352%_))))
                                 (if (pair? _%$%$tgt256339256355%_)
                                     (let ((_%$%$hd256340256358%_
                                            (##car _%$%$tgt256339256355%_))
                                           (_%$%$tl256341256360%_
                                            (##cdr _%$%$tgt256339256355%_)))
                                       (let ((_%expr256363%_
                                              _%$%$hd256340256358%_))
                                         (if (equal? (let ()
                                                       (##fast-call
                                                        __AST-e
                                                        _%$%$tl256341256360%_))
                                                     '())
                                             (__compile _%expr256363%_)
                                             (let ()
                                               (declare (not safe))
                                               (_%$%$E256335256344%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%$E256335256344%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%$E256335256344%_)))))
                     _%hd256283%_))
               (_%body256367%_ (__compile _%body256293%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (let* ((_%f256396%_
                                                              _%simple-bind?256236%_)
                                                             (_%lst256399%_
                                                              _%hd-ids256329%_))
                                                        (##fast-call
                                                         __andmap__case0
                                                         _%f256396%_
                                                         _%lst256399%_))
                                                      (_%compile-simple256233%_
                                                       (map _%car-e256237%_
                                                            _%hd-ids256329%_)
                                                       _%exprs256365%_
                                                       _%body256367%_)
                                                      (if (let* ((_%f256419%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%ids256417%_)
                            (and (pair? _%ids256417%_)
                                 (not (list? _%ids256417%_)))))
                         (_%lst256422%_ _%hd-ids256329%_))
                    (##fast-call __ormap__case0 _%f256419%_ _%lst256422%_))
                  (let ((_%bindings256435%_
                         (map (lambda (_%ids256429%_ _%expr256430%_)
                                (let ((_g257814_
                                       (__compile-values-rest
                                        _%ids256429%_
                                        _%expr256430%_
                                        _%stx256232%_)))
                                  (begin
                                    #!void
                                    (let ((_%ids256432%_
                                           (##values-ref _g257814_ 0))
                                          (_%expr256433%_
                                           (##values-ref _g257814_ 1)))
                                      (cons _%ids256432%_ _%expr256433%_)))))
                              _%hd-ids256329%_
                              _%exprs256365%_)))
                    (_%compile-values256234%_
                     (map car _%bindings256435%_)
                     (map cdr _%bindings256435%_)
                     _%body256367%_))
                  (_%compile-values256234%_
                   _%hd-ids256329%_
                   _%exprs256365%_
                   _%body256367%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%$E256242256264%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%$E256242256264%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%$E256242256264%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%$E256242256264%_))))))
               (_%$%$tgt256252256441%_
                (let () (##fast-call __AST-e _%$e256239%_))))
          (if (pair? _%$%$tgt256252256441%_)
              (let ((_%$%$hd256253256444%_ (##car _%$%$tgt256252256441%_))
                    (_%$%$tl256254256446%_ (##cdr _%$%$tgt256252256441%_)))
                (let ((_%$%$tgt256255256449%_
                       (let () (##fast-call __AST-e _%$%$tl256254256446%_))))
                  (if (pair? _%$%$tgt256255256449%_)
                      (let ((_%$%$hd256256256452%_
                             (##car _%$%$tgt256255256449%_))
                            (_%$%$tl256257256454%_
                             (##cdr _%$%$tgt256255256449%_)))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$hd256256256452%_))
                                    '())
                            (let ((_%$%$tgt256258256457%_
                                   (let ()
                                     (##fast-call
                                      __AST-e
                                      _%$%$tl256257256454%_))))
                              (if (pair? _%$%$tgt256258256457%_)
                                  (let ((_%$%$hd256259256460%_
                                         (##car _%$%$tgt256258256457%_))
                                        (_%$%$tl256260256462%_
                                         (##cdr _%$%$tgt256258256457%_)))
                                    (let ((_%body256465%_
                                           _%$%$hd256259256460%_))
                                      (if (equal? (let ()
                                                    (##fast-call
                                                     __AST-e
                                                     _%$%$tl256260256462%_))
                                                  '())
                                          (__compile _%body256465%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%$E256241256438%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%$E256241256438%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E256241256438%_))))
                      (let () (declare (not safe)) (_%$%$E256241256438%_)))))
              (let () (declare (not safe)) (_%$%$E256241256438%_)))))))
  (define __compile-let-values%
    (lambda (_%stx255975%_)
      (letrec ((_%compile-simple255977%_
                (lambda (_%hd-ids256228%_ _%exprs256229%_ _%body256230%_)
                  (__SRC__%
                   (list 'let
                         (map list
                              (map __compile-head-id _%hd-ids256228%_)
                              _%exprs256229%_)
                         _%body256230%_)
                   _%stx255975%_)))
               (_%compile-values255978%_
                (lambda (_%hd-ids256108%_ _%exprs256109%_ _%body256110%_)
                  (let _%lp256112%_ ((_%rest256114%_ _%hd-ids256108%_)
                                     (_%exprs256115%_ _%exprs256109%_)
                                     (_%bind256116%_ '())
                                     (_%post256117%_ '()))
                    (let* ((_%$%rest256118256132%_ _%rest256114%_)
                           (_%$%else256121256140%_
                            (lambda ()
                              (__SRC__%
                               (list 'let
                                     (reverse _%bind256116%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%compile-post255979%_
                                        _%post256117%_
                                        _%body256110%_)))
                               _%stx255975%_))))
                      (let ((_%$%K256126256211%_
                             (lambda (_%rest256208%_ _%id256209%_)
                               (let ((__tmp257816 (cdr _%exprs256115%_))
                                     (__tmp257815
                                      (cons (list (__compile-head-id
                                                   _%id256209%_)
                                                  (car _%exprs256115%_))
                                            _%bind256116%_)))
                                 (declare (not safe))
                                 (_%lp256112%_
                                  _%rest256208%_
                                  __tmp257816
                                  __tmp257815
                                  _%post256117%_))))
                            (_%$%K256123256193%_
                             (lambda (_%rest256144%_ _%hd256145%_)
                               (if (__AST-id? _%hd256145%_)
                                   (let ((__tmp257818 (cdr _%exprs256115%_))
                                         (__tmp257817
                                          (cons (list (__compile-head-id
                                                       _%hd256145%_)
                                                      (list 'values->list
                                                            (car _%exprs256115%_)))
                                                _%bind256116%_)))
                                     (declare (not safe))
                                     (_%lp256112%_
                                      _%rest256144%_
                                      __tmp257818
                                      __tmp257817
                                      _%post256117%_))
                                   (if (list? _%hd256145%_)
                                       (let* ((_%len256149%_
                                               (##length _%hd256145%_))
                                              (_%tmp256151%_
                                               (__SRC__0 (##gensym))))
                                         (let ((__tmp257821
                                                (cdr _%exprs256115%_))
                                               (__tmp257820
                                                (cons (list _%tmp256151%_
                                                            (car _%exprs256115%_))
                                                      _%bind256116%_))
                                               (__tmp257819
                                                (cons (cons _%tmp256151%_
                                                            (cons _%len256149%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let* ((_%f256180%_
                                  (lambda (_%id256177%_ _%k256178%_)
                                    (if (let ()
                                          (##fast-call __AST-e _%id256177%_))
                                        (cons (__SRC__0 _%id256177%_)
                                              _%k256178%_)
                                        '#f)))
                                 (_%lst1256183%_ _%hd256145%_)
                                 (_%lst2256186%_ (##iota _%len256149%_)))
                            (##fast-call
                             __filter-map__case1
                             _%f256180%_
                             _%lst1256183%_
                             _%lst2256186%_))))
              _%post256117%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%lp256112%_
                                            _%rest256144%_
                                            __tmp257821
                                            __tmp257820
                                            __tmp257819)))
                                       (__compile-error__%
                                        _%stx255975%_
                                        _%hd256145%_))))))
                        (if (pair? _%$%rest256118256132%_)
                            (let ((_%$%tl256128256216%_
                                   (##cdr _%$%rest256118256132%_))
                                  (_%$%hd256127256214%_
                                   (##car _%$%rest256118256132%_)))
                              (if (pair? _%$%hd256127256214%_)
                                  (let ((_%$%tl256130256221%_
                                         (##cdr _%$%hd256127256214%_))
                                        (_%$%hd256129256219%_
                                         (##car _%$%hd256127256214%_)))
                                    (if (null? _%$%tl256130256221%_)
                                        (let ((_%id256224%_
                                               _%$%hd256129256219%_)
                                              (_%rest256226%_
                                               _%$%tl256128256216%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K256126256211%_
                                             _%rest256226%_
                                             _%id256224%_)))
                                        (let ((_%hd256201%_
                                               _%$%hd256127256214%_)
                                              (_%rest256203%_
                                               _%$%tl256128256216%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K256123256193%_
                                             _%rest256203%_
                                             _%hd256201%_)))))
                                  (let ((_%hd256201%_ _%$%hd256127256214%_)
                                        (_%rest256203%_ _%$%tl256128256216%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K256123256193%_
                                       _%rest256203%_
                                       _%hd256201%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else256121256140%_))))))))
               (_%compile-post255979%_
                (lambda (_%post255981%_ _%body255982%_)
                  (let _%lp255984%_ ((_%rest255986%_ _%post255981%_)
                                     (_%check255987%_ '())
                                     (_%bind255988%_ '()))
                    (let* ((_%$%rest255989256001%_ _%rest255986%_)
                           (_%$%else255991256009%_
                            (lambda ()
                              (__SRC__%
                               (cons 'begin
                                     (append _%check255987%_
                                             (list (__SRC__%
                                                    (list 'let
                                                          _%bind255988%_
                                                          _%body255982%_)
                                                    _%stx255975%_))))
                               _%stx255975%_)))
                           (_%$%K255993256082%_
                            (lambda (_%rest256012%_
                                     _%init256013%_
                                     _%len256014%_
                                     _%tmp256015%_)
                              (let ((__tmp257823
                                     (cons (__SRC__%
                                            (list '__check-values
                                                  _%tmp256015%_
                                                  _%len256014%_)
                                            _%stx255975%_)
                                           _%check255987%_))
                                    (__tmp257822
                                     (let* ((_%f256070%_
                                             (lambda (_%hd256039%_ _%r256040%_)
                                               (let* ((_%$%hd256041256048%_
                                                       _%hd256039%_)
                                                      (_%$%E256043256052%_
                                                       (lambda ()
                                                         (let ()
                                                           (declare (not safe))
                                                           (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd256041256048%_
                          '([id . k])))
                 '#!void))
              (_%$%K256044256058%_
               (lambda (_%k256055%_ _%id256056%_)
                 (cons (list _%id256056%_
                             (list '##values-ref _%tmp256015%_ _%k256055%_))
                       _%r256040%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (pair? _%$%hd256041256048%_)
                                                     (let ((_%$%hd256045256061%_
                                                            (##car _%$%hd256041256048%_))
                                                           (_%$%tl256046256063%_
                                                            (##cdr _%$%hd256041256048%_)))
                                                       (let* ((_%id256066%_
                                                               _%$%hd256045256061%_)
                                                              (_%k256068%_
                                                               _%$%tl256046256063%_))
                                                         (declare (not safe))
                                                         (_%$%K256044256058%_
                                                          _%k256068%_
                                                          _%id256066%_)))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E256043256052%_))))))
                                            (_%iv256073%_ _%bind255988%_)
                                            (_%lst256076%_ _%init256013%_))
                                       (##fast-call
                                        __foldr__case0
                                        _%f256070%_
                                        _%iv256073%_
                                        _%lst256076%_))))
                                (declare (not safe))
                                (_%lp255984%_
                                 _%rest256012%_
                                 __tmp257823
                                 __tmp257822)))))
                      (if (pair? _%$%rest255989256001%_)
                          (let ((_%$%hd255994256085%_
                                 (##car _%$%rest255989256001%_))
                                (_%$%tl255995256087%_
                                 (##cdr _%$%rest255989256001%_)))
                            (if (pair? _%$%hd255994256085%_)
                                (let ((_%$%hd255996256090%_
                                       (##car _%$%hd255994256085%_))
                                      (_%$%tl255997256092%_
                                       (##cdr _%$%hd255994256085%_)))
                                  (let ((_%tmp256095%_ _%$%hd255996256090%_))
                                    (if (pair? _%$%tl255997256092%_)
                                        (let ((_%$%hd255998256097%_
                                               (##car _%$%tl255997256092%_))
                                              (_%$%tl255999256099%_
                                               (##cdr _%$%tl255997256092%_)))
                                          (let* ((_%len256102%_
                                                  _%$%hd255998256097%_)
                                                 (_%init256104%_
                                                  _%$%tl255999256099%_)
                                                 (_%rest256106%_
                                                  _%$%tl255995256087%_))
                                            (declare (not safe))
                                            (_%$%K255993256082%_
                                             _%rest256106%_
                                             _%init256104%_
                                             _%len256102%_
                                             _%tmp256095%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else255991256009%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else255991256009%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else255991256009%_))))))))
        (__compile-let-form
         _%stx255975%_
         _%compile-simple255977%_
         _%compile-values255978%_))))
  (define __compile-letrec-values%
    (lambda (_%stx255678%_)
      (letrec ((_%compile-simple255680%_
                (lambda (_%hd-ids255971%_ _%exprs255972%_ _%body255973%_)
                  (__SRC__%
                   (list 'letrec
                         (map list
                              (map __compile-head-id _%hd-ids255971%_)
                              _%exprs255972%_)
                         _%body255973%_)
                   _%stx255678%_)))
               (_%compile-values255681%_
                (lambda (_%hd-ids255822%_ _%exprs255823%_ _%body255824%_)
                  (let _%lp255826%_ ((_%rest255828%_ _%hd-ids255822%_)
                                     (_%exprs255829%_ _%exprs255823%_)
                                     (_%pre255830%_ '())
                                     (_%bind255831%_ '())
                                     (_%post255832%_ '()))
                    (let* ((_%$%rest255833255847%_ _%rest255828%_)
                           (_%$%else255836255855%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (_%compile-inner255682%_
                                 _%pre255830%_
                                 _%bind255831%_
                                 _%post255832%_
                                 _%body255824%_)))))
                      (let ((_%$%K255841255954%_
                             (lambda (_%rest255951%_ _%id255952%_)
                               (let ((__tmp257825 (cdr _%exprs255829%_))
                                     (__tmp257824
                                      (cons (list (__compile-head-id
                                                   _%id255952%_)
                                                  (car _%exprs255829%_))
                                            _%bind255831%_)))
                                 (declare (not safe))
                                 (_%lp255826%_
                                  _%rest255951%_
                                  __tmp257825
                                  _%pre255830%_
                                  __tmp257824
                                  _%post255832%_))))
                            (_%$%K255838255936%_
                             (lambda (_%rest255859%_ _%hd255860%_)
                               (if (__AST-id? _%hd255860%_)
                                   (let ((__tmp257827 (cdr _%exprs255829%_))
                                         (__tmp257826
                                          (cons (list (__compile-head-id
                                                       _%hd255860%_)
                                                      (list 'values->list
                                                            (car _%exprs255829%_)))
                                                _%bind255831%_)))
                                     (declare (not safe))
                                     (_%lp255826%_
                                      _%rest255859%_
                                      __tmp257827
                                      _%pre255830%_
                                      __tmp257826
                                      _%post255832%_))
                                   (if (list? _%hd255860%_)
                                       (let* ((_%len255864%_
                                               (##length _%hd255860%_))
                                              (_%tmp255866%_
                                               (__SRC__0 (##gensym))))
                                         (let ((__tmp257831
                                                (cdr _%exprs255829%_))
                                               (__tmp257830
                                                (let* ((_%f255897%_
                                                        (lambda (_%id255894%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%r255895%_)
                  (if (let () (##fast-call __AST-e _%id255894%_))
                      (cons (cons (__SRC__0 _%id255894%_) '('#!void))
                            _%r255895%_)
                      _%r255895%_)))
               (_%iv255900%_ _%pre255830%_)
               (_%lst255903%_ _%hd255860%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   __foldl__case0
                                                   _%f255897%_
                                                   _%iv255900%_
                                                   _%lst255903%_)))
                                               (__tmp257829
                                                (cons (list _%tmp255866%_
                                                            (car _%exprs255829%_))
                                                      _%bind255831%_))
                                               (__tmp257828
                                                (cons (cons _%tmp255866%_
                                                            (cons _%len255864%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let* ((_%f255923%_
                                  (lambda (_%id255920%_ _%k255921%_)
                                    (if (let ()
                                          (##fast-call __AST-e _%id255920%_))
                                        (cons (__SRC__0 _%id255920%_)
                                              _%k255921%_)
                                        '#f)))
                                 (_%lst1255926%_ _%hd255860%_)
                                 (_%lst2255929%_ (##iota _%len255864%_)))
                            (##fast-call
                             __filter-map__case1
                             _%f255923%_
                             _%lst1255926%_
                             _%lst2255929%_))))
              _%post255832%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%lp255826%_
                                            _%rest255859%_
                                            __tmp257831
                                            __tmp257830
                                            __tmp257829
                                            __tmp257828)))
                                       (__compile-error__%
                                        _%stx255678%_
                                        _%hd255860%_))))))
                        (if (pair? _%$%rest255833255847%_)
                            (let ((_%$%tl255843255959%_
                                   (##cdr _%$%rest255833255847%_))
                                  (_%$%hd255842255957%_
                                   (##car _%$%rest255833255847%_)))
                              (if (pair? _%$%hd255842255957%_)
                                  (let ((_%$%tl255845255964%_
                                         (##cdr _%$%hd255842255957%_))
                                        (_%$%hd255844255962%_
                                         (##car _%$%hd255842255957%_)))
                                    (if (null? _%$%tl255845255964%_)
                                        (let ((_%id255967%_
                                               _%$%hd255844255962%_)
                                              (_%rest255969%_
                                               _%$%tl255843255959%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K255841255954%_
                                             _%rest255969%_
                                             _%id255967%_)))
                                        (let ((_%hd255944%_
                                               _%$%hd255842255957%_)
                                              (_%rest255946%_
                                               _%$%tl255843255959%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K255838255936%_
                                             _%rest255946%_
                                             _%hd255944%_)))))
                                  (let ((_%hd255944%_ _%$%hd255842255957%_)
                                        (_%rest255946%_ _%$%tl255843255959%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K255838255936%_
                                       _%rest255946%_
                                       _%hd255944%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else255836255855%_))))))))
               (_%compile-inner255682%_
                (lambda (_%pre255817%_
                         _%bind255818%_
                         _%post255819%_
                         _%body255820%_)
                  (if (null? _%pre255817%_)
                      (let ()
                        (declare (not safe))
                        (_%compile-bind255683%_
                         _%bind255818%_
                         _%post255819%_
                         _%body255820%_))
                      (__SRC__%
                       (list 'let
                             (reverse _%pre255817%_)
                             (let ()
                               (declare (not safe))
                               (_%compile-bind255683%_
                                _%bind255818%_
                                _%post255819%_
                                _%body255820%_)))
                       _%stx255678%_))))
               (_%compile-bind255683%_
                (lambda (_%bind255813%_ _%post255814%_ _%body255815%_)
                  (__SRC__%
                   (list 'letrec
                         (reverse _%bind255813%_)
                         (let ()
                           (declare (not safe))
                           (_%compile-post255684%_
                            _%post255814%_
                            _%body255815%_)))
                   _%stx255678%_)))
               (_%compile-post255684%_
                (lambda (_%post255686%_ _%body255687%_)
                  (let _%lp255689%_ ((_%rest255691%_ _%post255686%_)
                                     (_%check255692%_ '())
                                     (_%bind255693%_ '()))
                    (let* ((_%$%rest255694255706%_ _%rest255691%_)
                           (_%$%else255696255714%_
                            (lambda ()
                              (__SRC__%
                               (cons 'begin
                                     (append _%check255692%_
                                             _%bind255693%_
                                             (list _%body255687%_)))
                               _%stx255678%_)))
                           (_%$%K255698255787%_
                            (lambda (_%rest255717%_
                                     _%init255718%_
                                     _%len255719%_
                                     _%tmp255720%_)
                              (let ((__tmp257833
                                     (cons (__SRC__%
                                            (list '__check-values
                                                  _%tmp255720%_
                                                  _%len255719%_)
                                            _%stx255678%_)
                                           _%check255692%_))
                                    (__tmp257832
                                     (let* ((_%f255775%_
                                             (lambda (_%hd255744%_ _%r255745%_)
                                               (let* ((_%$%hd255746255753%_
                                                       _%hd255744%_)
                                                      (_%$%E255748255757%_
                                                       (lambda ()
                                                         (let ()
                                                           (declare (not safe))
                                                           (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd255746255753%_
                          '([id . k])))
                 '#!void))
              (_%$%K255749255763%_
               (lambda (_%k255760%_ _%id255761%_)
                 (cons (list 'set!
                             _%id255761%_
                             (list '##values-ref _%tmp255720%_ _%k255760%_))
                       _%r255745%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (pair? _%$%hd255746255753%_)
                                                     (let ((_%$%hd255750255766%_
                                                            (##car _%$%hd255746255753%_))
                                                           (_%$%tl255751255768%_
                                                            (##cdr _%$%hd255746255753%_)))
                                                       (let* ((_%id255771%_
                                                               _%$%hd255750255766%_)
                                                              (_%k255773%_
                                                               _%$%tl255751255768%_))
                                                         (declare (not safe))
                                                         (_%$%K255749255763%_
                                                          _%k255773%_
                                                          _%id255771%_)))
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E255748255757%_))))))
                                            (_%iv255778%_ _%bind255693%_)
                                            (_%lst255781%_ _%init255718%_))
                                       (##fast-call
                                        __foldr__case0
                                        _%f255775%_
                                        _%iv255778%_
                                        _%lst255781%_))))
                                (declare (not safe))
                                (_%lp255689%_
                                 _%rest255717%_
                                 __tmp257833
                                 __tmp257832)))))
                      (if (pair? _%$%rest255694255706%_)
                          (let ((_%$%hd255699255790%_
                                 (##car _%$%rest255694255706%_))
                                (_%$%tl255700255792%_
                                 (##cdr _%$%rest255694255706%_)))
                            (if (pair? _%$%hd255699255790%_)
                                (let ((_%$%hd255701255795%_
                                       (##car _%$%hd255699255790%_))
                                      (_%$%tl255702255797%_
                                       (##cdr _%$%hd255699255790%_)))
                                  (let ((_%tmp255800%_ _%$%hd255701255795%_))
                                    (if (pair? _%$%tl255702255797%_)
                                        (let ((_%$%hd255703255802%_
                                               (##car _%$%tl255702255797%_))
                                              (_%$%tl255704255804%_
                                               (##cdr _%$%tl255702255797%_)))
                                          (let* ((_%len255807%_
                                                  _%$%hd255703255802%_)
                                                 (_%init255809%_
                                                  _%$%tl255704255804%_)
                                                 (_%rest255811%_
                                                  _%$%tl255700255792%_))
                                            (declare (not safe))
                                            (_%$%K255698255787%_
                                             _%rest255811%_
                                             _%init255809%_
                                             _%len255807%_
                                             _%tmp255800%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else255696255714%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else255696255714%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else255696255714%_))))))))
        (__compile-let-form
         _%stx255678%_
         _%compile-simple255680%_
         _%compile-values255681%_))))
  (define __compile-letrec*-values%
    (lambda (_%stx255341%_)
      (letrec ((_%compile-simple255343%_
                (lambda (_%hd-ids255674%_ _%exprs255675%_ _%body255676%_)
                  (__SRC__%
                   (list 'letrec*
                         (map list
                              (map __compile-head-id _%hd-ids255674%_)
                              _%exprs255675%_)
                         _%body255676%_)
                   _%stx255341%_)))
               (_%compile-values255344%_
                (lambda (_%hd-ids255521%_ _%exprs255522%_ _%body255523%_)
                  (let _%lp255525%_ ((_%rest255527%_ _%hd-ids255521%_)
                                     (_%exprs255528%_ _%exprs255522%_)
                                     (_%bind255529%_ '())
                                     (_%post255530%_ '()))
                    (let* ((_%$%rest255531255545%_ _%rest255527%_)
                           (_%$%else255534255553%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (_%compile-bind255345%_
                                 _%bind255529%_
                                 _%post255530%_
                                 _%body255523%_)))))
                      (let ((_%$%K255539255657%_
                             (lambda (_%rest255652%_ _%hd255653%_)
                               (if (__AST-id? _%hd255653%_)
                                   (let ((_%id255655%_
                                          (__SRC__0 _%hd255653%_)))
                                     (let ((__tmp257836 (cdr _%exprs255528%_))
                                           (__tmp257835
                                            (cons (cons _%id255655%_
                                                        '('#!void))
                                                  _%bind255529%_))
                                           (__tmp257834
                                            (cons (list _%id255655%_
                                                        (car _%exprs255528%_))
                                                  _%post255530%_)))
                                       (declare (not safe))
                                       (_%lp255525%_
                                        _%rest255652%_
                                        __tmp257836
                                        __tmp257835
                                        __tmp257834)))
                                   (let ((__tmp257838 (cdr _%exprs255528%_))
                                         (__tmp257837
                                          (cons (list '#f
                                                      (car _%exprs255528%_))
                                                _%post255530%_)))
                                     (declare (not safe))
                                     (_%lp255525%_
                                      _%rest255652%_
                                      __tmp257838
                                      _%bind255529%_
                                      __tmp257837)))))
                            (_%$%K255536255637%_
                             (lambda (_%rest255557%_ _%hd255558%_)
                               (if (__AST-id? _%hd255558%_)
                                   (let ((_%id255561%_
                                          (__SRC__0 _%hd255558%_)))
                                     (let ((__tmp257841 (cdr _%exprs255528%_))
                                           (__tmp257840
                                            (cons (cons _%id255561%_
                                                        '('#!void))
                                                  _%bind255529%_))
                                           (__tmp257839
                                            (cons (list _%id255561%_
                                                        (list 'values->list
                                                              (car _%exprs255528%_)))
                                                  _%post255530%_)))
                                       (declare (not safe))
                                       (_%lp255525%_
                                        _%rest255557%_
                                        __tmp257841
                                        __tmp257840
                                        __tmp257839)))
                                   (if (let ()
                                         (##fast-call __AST-e _%hd255558%_))
                                       (if (list? _%hd255558%_)
                                           (let* ((_%len255565%_
                                                   (##length _%hd255558%_))
                                                  (_%tmp255567%_
                                                   (__SRC__0 (##gensym))))
                                             (let ((__tmp257844
                                                    (cdr _%exprs255528%_))
                                                   (__tmp257843
                                                    (let* ((_%f255598%_
                                                            (lambda (_%id255595%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%r255596%_)
                      (if (let () (##fast-call __AST-e _%id255595%_))
                          (cons (cons (__SRC__0 _%id255595%_) '('#!void))
                                _%r255596%_)
                          _%r255596%_)))
                   (_%iv255601%_ _%bind255529%_)
                   (_%lst255604%_ _%hd255558%_))
              (##fast-call
               __foldl__case0
               _%f255598%_
               _%iv255601%_
               _%lst255604%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp257842
                                                    (cons (cons _%tmp255567%_
                                                                (cons (car _%exprs255528%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%len255565%_
                                    (let* ((_%f255624%_
                                            (lambda (_%id255621%_ _%k255622%_)
                                              (if (let ()
                                                    (##fast-call
                                                     __AST-e
                                                     _%id255621%_))
                                                  (cons (__SRC__0 _%id255621%_)
                                                        _%k255622%_)
                                                  '#f)))
                                           (_%lst1255627%_ _%hd255558%_)
                                           (_%lst2255630%_
                                            (##iota _%len255565%_)))
                                      (##fast-call
                                       __filter-map__case1
                                       _%f255624%_
                                       _%lst1255627%_
                                       _%lst2255630%_)))))
                  _%post255530%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (_%lp255525%_
                                                _%rest255557%_
                                                __tmp257844
                                                __tmp257843
                                                __tmp257842)))
                                           (__compile-error__%
                                            _%stx255341%_
                                            _%hd255558%_))
                                       (let ((__tmp257846
                                              (cdr _%exprs255528%_))
                                             (__tmp257845
                                              (cons (list '#f
                                                          (car _%exprs255528%_))
                                                    _%post255530%_)))
                                         (declare (not safe))
                                         (_%lp255525%_
                                          _%rest255557%_
                                          __tmp257846
                                          _%bind255529%_
                                          __tmp257845)))))))
                        (if (pair? _%$%rest255531255545%_)
                            (let ((_%$%tl255541255662%_
                                   (##cdr _%$%rest255531255545%_))
                                  (_%$%hd255540255660%_
                                   (##car _%$%rest255531255545%_)))
                              (if (pair? _%$%hd255540255660%_)
                                  (let ((_%$%tl255543255667%_
                                         (##cdr _%$%hd255540255660%_))
                                        (_%$%hd255542255665%_
                                         (##car _%$%hd255540255660%_)))
                                    (if (null? _%$%tl255543255667%_)
                                        (let ((_%hd255670%_
                                               _%$%hd255542255665%_)
                                              (_%rest255672%_
                                               _%$%tl255541255662%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K255539255657%_
                                             _%rest255672%_
                                             _%hd255670%_)))
                                        (let ((_%hd255645%_
                                               _%$%hd255540255660%_)
                                              (_%rest255647%_
                                               _%$%tl255541255662%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K255536255637%_
                                             _%rest255647%_
                                             _%hd255645%_)))))
                                  (let ((_%hd255645%_ _%$%hd255540255660%_)
                                        (_%rest255647%_ _%$%tl255541255662%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K255536255637%_
                                       _%rest255647%_
                                       _%hd255645%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else255534255553%_))))))))
               (_%compile-bind255345%_
                (lambda (_%bind255517%_ _%post255518%_ _%body255519%_)
                  (__SRC__%
                   (list 'let
                         (reverse _%bind255517%_)
                         (let ()
                           (declare (not safe))
                           (_%compile-post255346%_
                            _%post255518%_
                            _%body255519%_)))
                   _%stx255341%_)))
               (_%compile-post255346%_
                (lambda (_%post255348%_ _%body255349%_)
                  (__SRC__%
                   (cons 'begin
                         (let* ((_%f255505%_
                                 (lambda (_%hd255367%_ _%r255368%_)
                                   (let* ((_%$%hd255369255392%_ _%hd255367%_)
                                          (_%$%E255373255396%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (error '"No clause matching"
                                                      _%$%hd255369255392%_
                                                      '([#f expr])
                                                      '([id expr])
                                                      '([tmp
                                                         expr
                                                         len
                                                         .
                                                         init])))
                                             '#!void)))
                                     (let ((_%$%K255386255490%_
                                            (lambda (_%expr255488%_)
                                              (cons _%expr255488%_
                                                    _%r255368%_)))
                                           (_%$%K255381255468%_
                                            (lambda (_%expr255465%_
                                                     _%id255466%_)
                                              (cons (__SRC__%
                                                     (list 'set!
                                                           _%id255466%_
                                                           _%expr255465%_)
                                                     _%stx255341%_)
                                                    _%r255368%_)))
                                           (_%$%K255374255435%_
                                            (lambda (_%init255400%_
                                                     _%len255401%_
                                                     _%expr255402%_
                                                     _%tmp255403%_)
                                              (cons (__SRC__%
                                                     (cons 'let
                                                           (cons (list (list _%tmp255403%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%expr255402%_))
                         (cons (__SRC__%
                                (list '__check-values
                                      _%tmp255403%_
                                      _%len255401%_)
                                _%stx255341%_)
                               (map (lambda (_%hd255405%_)
                                      (let* ((_%$%hd255406255413%_
                                              _%hd255405%_)
                                             (_%$%E255408255417%_
                                              (lambda ()
                                                (let ()
                                                  (declare (not safe))
                                                  (error '"No clause matching"
                                                         _%$%hd255406255413%_
                                                         '([id . k])))
                                                '#!void))
                                             (_%$%K255409255423%_
                                              (lambda (_%k255420%_
                                                       _%id255421%_)
                                                (__SRC__%
                                                 (list 'set!
                                                       _%id255421%_
                                                       (list '##values-ref
                                                             _%tmp255403%_
                                                             _%k255420%_))
                                                 _%stx255341%_))))
                                        (if (pair? _%$%hd255406255413%_)
                                            (let ((_%$%hd255410255426%_
                                                   (##car _%$%hd255406255413%_))
                                                  (_%$%tl255411255428%_
                                                   (##cdr _%$%hd255406255413%_)))
                                              (let* ((_%id255431%_
                                                      _%$%hd255410255426%_)
                                                     (_%k255433%_
                                                      _%$%tl255411255428%_))
                                                (declare (not safe))
                                                (_%$%K255409255423%_
                                                 _%k255433%_
                                                 _%id255431%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E255408255417%_)))))
                                    _%init255400%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%stx255341%_)
                                                    _%r255368%_))))
                                       (let* ((_%__match257685257686%_
                                               (lambda (_%$%hd255375255438%_
                                                        _%$%tl255376255440%_
                                                        _%$%hd255377255445%_
                                                        _%$%tl255378255447%_)
                                                 (let ((_%tmp255443%_
                                                        _%$%hd255375255438%_)
                                                       (_%expr255450%_
                                                        _%$%hd255377255445%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E255373255396%_)))))
                                              (_%__match257679257680%_
                                               (lambda (_%$%hd255375255438%_
                                                        _%$%tl255376255440%_)
                                                 (let ((_%tmp255443%_
                                                        _%$%hd255375255438%_))
                                                   (declare (not safe))
                                                   (_%$%E255373255396%_)))))
                                         (if (pair? _%$%hd255369255392%_)
                                             (let ((_%$%tl255388255495%_
                                                    (##cdr _%$%hd255369255392%_))
                                                   (_%$%hd255387255493%_
                                                    (##car _%$%hd255369255392%_)))
                                               (if (##eq? _%$%hd255387255493%_
                                                          '#f)
                                                   (if (pair? _%$%tl255388255495%_)
                                                       (let ((_%$%tl255390255500%_
                                                              (##cdr _%$%tl255388255495%_))
                                                             (_%$%hd255389255498%_
                                                              (##car _%$%tl255388255495%_)))
                                                         (if (null? _%$%tl255390255500%_)
                                                             (let ((_%expr255503%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd255389255498%_))
                       (declare (not safe))
                       (_%$%K255386255490%_ _%expr255503%_))
                     (if (pair? _%$%tl255390255500%_)
                         (let ((_%$%tl255380255454%_
                                (##cdr _%$%tl255390255500%_))
                               (_%$%hd255379255452%_
                                (##car _%$%tl255390255500%_)))
                           (let ((_%tmp255443%_ _%$%hd255387255493%_)
                                 (_%expr255450%_ _%$%hd255389255498%_)
                                 (_%len255457%_ _%$%hd255379255452%_)
                                 (_%init255459%_ _%$%tl255380255454%_))
                             (let ()
                               (declare (not safe))
                               (_%$%K255374255435%_
                                _%init255459%_
                                _%len255457%_
                                _%expr255450%_
                                _%tmp255443%_))))
                         (_%__match257685257686%_
                          _%$%hd255387255493%_
                          _%$%tl255388255495%_
                          _%$%hd255389255498%_
                          _%$%tl255390255500%_))))
               (_%__match257679257680%_
                _%$%hd255387255493%_
                _%$%tl255388255495%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if (pair? _%$%tl255388255495%_)
                                                       (let ((_%$%tl255385255480%_
                                                              (##cdr _%$%tl255388255495%_))
                                                             (_%$%hd255384255478%_
                                                              (##car _%$%tl255388255495%_)))
                                                         (if (null? _%$%tl255385255480%_)
                                                             (let ((_%id255476%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd255387255493%_)
                           (_%expr255483%_ _%$%hd255384255478%_))
                       (let ()
                         (declare (not safe))
                         (_%$%K255381255468%_ _%expr255483%_ _%id255476%_)))
                     (if (pair? _%$%tl255385255480%_)
                         (let ((_%$%tl255380255454%_
                                (##cdr _%$%tl255385255480%_))
                               (_%$%hd255379255452%_
                                (##car _%$%tl255385255480%_)))
                           (let ((_%tmp255443%_ _%$%hd255387255493%_)
                                 (_%expr255450%_ _%$%hd255384255478%_)
                                 (_%len255457%_ _%$%hd255379255452%_)
                                 (_%init255459%_ _%$%tl255380255454%_))
                             (let ()
                               (declare (not safe))
                               (_%$%K255374255435%_
                                _%init255459%_
                                _%len255457%_
                                _%expr255450%_
                                _%tmp255443%_))))
                         (_%__match257685257686%_
                          _%$%hd255387255493%_
                          _%$%tl255388255495%_
                          _%$%hd255384255478%_
                          _%$%tl255385255480%_))))
               (_%__match257679257680%_
                _%$%hd255387255493%_
                _%$%tl255388255495%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E255373255396%_))))))))
                                (_%iv255508%_ (list _%body255349%_))
                                (_%lst255511%_ _%post255348%_))
                           (##fast-call
                            __foldl__case0
                            _%f255505%_
                            _%iv255508%_
                            _%lst255511%_)))
                   _%stx255341%_))))
        (__compile-let-form
         _%stx255341%_
         _%compile-simple255343%_
         _%compile-values255344%_))))
  (define __compile-call%
    (lambda (_%stx255305%_)
      (let* ((_%$e255307%_ _%stx255305%_)
             (_%$%$E255309255318%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e255307%_)))
             (_%$%$tgt255310255321%_
              (let () (##fast-call __AST-e _%$e255307%_))))
        (if (pair? _%$%$tgt255310255321%_)
            (let ((_%$%$hd255311255324%_ (##car _%$%$tgt255310255321%_))
                  (_%$%$tl255312255326%_ (##cdr _%$%$tgt255310255321%_)))
              (let ((_%$%$tgt255313255329%_
                     (let () (##fast-call __AST-e _%$%$tl255312255326%_))))
                (if (pair? _%$%$tgt255313255329%_)
                    (let ((_%$%$hd255314255332%_
                           (##car _%$%$tgt255313255329%_))
                          (_%$%$tl255315255334%_
                           (##cdr _%$%$tgt255313255329%_)))
                      (let* ((_%rator255337%_ _%$%$hd255314255332%_)
                             (_%rands255339%_ _%$%$tl255315255334%_))
                        (__SRC__%
                         (cons (__compile _%rator255337%_)
                               (map __compile _%rands255339%_))
                         _%stx255305%_)))
                    (let () (declare (not safe)) (_%$%$E255309255318%_)))))
            (let () (declare (not safe)) (_%$%$E255309255318%_))))))
  (define __compile-ref%
    (lambda (_%stx255271%_)
      (let* ((_%$e255273%_ _%stx255271%_)
             (_%$%$E255275255284%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e255273%_)))
             (_%$%$tgt255276255287%_
              (let () (##fast-call __AST-e _%$e255273%_))))
        (if (pair? _%$%$tgt255276255287%_)
            (let ((_%$%$hd255277255290%_ (##car _%$%$tgt255276255287%_))
                  (_%$%$tl255278255292%_ (##cdr _%$%$tgt255276255287%_)))
              (let ((_%$%$tgt255279255295%_
                     (let () (##fast-call __AST-e _%$%$tl255278255292%_))))
                (if (pair? _%$%$tgt255279255295%_)
                    (let ((_%$%$hd255280255298%_
                           (##car _%$%$tgt255279255295%_))
                          (_%$%$tl255281255300%_
                           (##cdr _%$%$tgt255279255295%_)))
                      (let ((_%id255303%_ _%$%$hd255280255298%_))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$tl255281255300%_))
                                    '())
                            (__SRC__% _%id255303%_ _%stx255271%_)
                            (let ()
                              (declare (not safe))
                              (_%$%$E255275255284%_)))))
                    (let () (declare (not safe)) (_%$%$E255275255284%_)))))
            (let () (declare (not safe)) (_%$%$E255275255284%_))))))
  (define __compile-setq%
    (lambda (_%stx255224%_)
      (let* ((_%$e255226%_ _%stx255224%_)
             (_%$%$E255228255240%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e255226%_)))
             (_%$%$tgt255229255243%_
              (let () (##fast-call __AST-e _%$e255226%_))))
        (if (pair? _%$%$tgt255229255243%_)
            (let ((_%$%$hd255230255246%_ (##car _%$%$tgt255229255243%_))
                  (_%$%$tl255231255248%_ (##cdr _%$%$tgt255229255243%_)))
              (let ((_%$%$tgt255232255251%_
                     (let () (##fast-call __AST-e _%$%$tl255231255248%_))))
                (if (pair? _%$%$tgt255232255251%_)
                    (let ((_%$%$hd255233255254%_
                           (##car _%$%$tgt255232255251%_))
                          (_%$%$tl255234255256%_
                           (##cdr _%$%$tgt255232255251%_)))
                      (let* ((_%id255259%_ _%$%$hd255233255254%_)
                             (_%$%$tgt255235255261%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl255234255256%_))))
                        (if (pair? _%$%$tgt255235255261%_)
                            (let ((_%$%$hd255236255264%_
                                   (##car _%$%$tgt255235255261%_))
                                  (_%$%$tl255237255266%_
                                   (##cdr _%$%$tgt255235255261%_)))
                              (let ((_%expr255269%_ _%$%$hd255236255264%_))
                                (if (equal? (let ()
                                              (##fast-call
                                               __AST-e
                                               _%$%$tl255237255266%_))
                                            '())
                                    (__SRC__%
                                     (list 'set!
                                           (__SRC__%
                                            _%id255259%_
                                            _%stx255224%_)
                                           (__compile _%expr255269%_))
                                     _%stx255224%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E255228255240%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E255228255240%_)))))
                    (let () (declare (not safe)) (_%$%$E255228255240%_)))))
            (let () (declare (not safe)) (_%$%$E255228255240%_))))))
  (define __compile-if%
    (lambda (_%stx255164%_)
      (let* ((_%$e255166%_ _%stx255164%_)
             (_%$%$E255168255183%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e255166%_)))
             (_%$%$tgt255169255186%_
              (let () (##fast-call __AST-e _%$e255166%_))))
        (if (pair? _%$%$tgt255169255186%_)
            (let ((_%$%$hd255170255189%_ (##car _%$%$tgt255169255186%_))
                  (_%$%$tl255171255191%_ (##cdr _%$%$tgt255169255186%_)))
              (let ((_%$%$tgt255172255194%_
                     (let () (##fast-call __AST-e _%$%$tl255171255191%_))))
                (if (pair? _%$%$tgt255172255194%_)
                    (let ((_%$%$hd255173255197%_
                           (##car _%$%$tgt255172255194%_))
                          (_%$%$tl255174255199%_
                           (##cdr _%$%$tgt255172255194%_)))
                      (let* ((_%p255202%_ _%$%$hd255173255197%_)
                             (_%$%$tgt255175255204%_
                              (let ()
                                (##fast-call __AST-e _%$%$tl255174255199%_))))
                        (if (pair? _%$%$tgt255175255204%_)
                            (let ((_%$%$hd255176255207%_
                                   (##car _%$%$tgt255175255204%_))
                                  (_%$%$tl255177255209%_
                                   (##cdr _%$%$tgt255175255204%_)))
                              (let* ((_%t255212%_ _%$%$hd255176255207%_)
                                     (_%$%$tgt255178255214%_
                                      (let ()
                                        (##fast-call
                                         __AST-e
                                         _%$%$tl255177255209%_))))
                                (if (pair? _%$%$tgt255178255214%_)
                                    (let ((_%$%$hd255179255217%_
                                           (##car _%$%$tgt255178255214%_))
                                          (_%$%$tl255180255219%_
                                           (##cdr _%$%$tgt255178255214%_)))
                                      (let ((_%f255222%_
                                             _%$%$hd255179255217%_))
                                        (if (equal? (let ()
                                                      (##fast-call
                                                       __AST-e
                                                       _%$%$tl255180255219%_))
                                                    '())
                                            (__SRC__%
                                             (list 'if
                                                   (__compile _%p255202%_)
                                                   (__compile _%t255212%_)
                                                   (__compile _%f255222%_))
                                             _%stx255164%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%$E255168255183%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%$E255168255183%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%$E255168255183%_)))))
                    (let () (declare (not safe)) (_%$%$E255168255183%_)))))
            (let () (declare (not safe)) (_%$%$E255168255183%_))))))
  (define __compile-quote%
    (lambda (_%stx255130%_)
      (let* ((_%$e255132%_ _%stx255130%_)
             (_%$%$E255134255143%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e255132%_)))
             (_%$%$tgt255135255146%_
              (let () (##fast-call __AST-e _%$e255132%_))))
        (if (pair? _%$%$tgt255135255146%_)
            (let ((_%$%$hd255136255149%_ (##car _%$%$tgt255135255146%_))
                  (_%$%$tl255137255151%_ (##cdr _%$%$tgt255135255146%_)))
              (let ((_%$%$tgt255138255154%_
                     (let () (##fast-call __AST-e _%$%$tl255137255151%_))))
                (if (pair? _%$%$tgt255138255154%_)
                    (let ((_%$%$hd255139255157%_
                           (##car _%$%$tgt255138255154%_))
                          (_%$%$tl255140255159%_
                           (##cdr _%$%$tgt255138255154%_)))
                      (let ((_%e255162%_ _%$%$hd255139255157%_))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$tl255140255159%_))
                                    '())
                            (__SRC__%
                             (list 'quote
                                   (let ()
                                     (##fast-call __AST->datum _%e255162%_)))
                             _%stx255130%_)
                            (let ()
                              (declare (not safe))
                              (_%$%$E255134255143%_)))))
                    (let () (declare (not safe)) (_%$%$E255134255143%_)))))
            (let () (declare (not safe)) (_%$%$E255134255143%_))))))
  (define __compile-quote-syntax%
    (lambda (_%stx255096%_)
      (let* ((_%$e255098%_ _%stx255096%_)
             (_%$%$E255100255109%_
              (lambda ()
                (__raise-syntax-error
                 '#f
                 '"Bad syntax; malformed ast clause"
                 _%$e255098%_)))
             (_%$%$tgt255101255112%_
              (let () (##fast-call __AST-e _%$e255098%_))))
        (if (pair? _%$%$tgt255101255112%_)
            (let ((_%$%$hd255102255115%_ (##car _%$%$tgt255101255112%_))
                  (_%$%$tl255103255117%_ (##cdr _%$%$tgt255101255112%_)))
              (let ((_%$%$tgt255104255120%_
                     (let () (##fast-call __AST-e _%$%$tl255103255117%_))))
                (if (pair? _%$%$tgt255104255120%_)
                    (let ((_%$%$hd255105255123%_
                           (##car _%$%$tgt255104255120%_))
                          (_%$%$tl255106255125%_
                           (##cdr _%$%$tgt255104255120%_)))
                      (let ((_%e255128%_ _%$%$hd255105255123%_))
                        (if (equal? (let ()
                                      (##fast-call
                                       __AST-e
                                       _%$%$tl255106255125%_))
                                    '())
                            (__SRC__% (list 'quote _%e255128%_) _%stx255096%_)
                            (let ()
                              (declare (not safe))
                              (_%$%$E255100255109%_)))))
                    (let () (declare (not safe)) (_%$%$E255100255109%_)))))
            (let () (declare (not safe)) (_%$%$E255100255109%_))))))
  (__core-bind-syntax!__% '%#begin __compile-begin% make-__core-special-form)
  (__core-bind-syntax!__%
   '%#begin-syntax
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#begin-foreign
   __compile-begin-foreign%
   make-__core-special-form)
  (__core-bind-syntax!__% '%#module __compile-ignore% make-__core-special-form)
  (__core-bind-syntax!__% '%#import __compile-import% make-__core-special-form)
  (__core-bind-syntax!__% '%#export __compile-ignore% make-__core-special-form)
  (__core-bind-syntax!__%
   '%#provide
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#define-values
   __compile-define-values%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#define-syntax
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#define-alias
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#define-runtime
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__% '%#extern __compile-ignore% make-__core-special-form)
  (__core-bind-syntax!__%
   '%#declare
   __compile-ignore%
   make-__core-special-form)
  (__core-bind-syntax!__%
   '%#begin-annotation
   __compile-begin-annotation%
   make-__core-expression)
  (__core-bind-syntax!__% '%#quote __compile-quote% make-__core-expression)
  (__core-bind-syntax!__%
   '%#quote-syntax
   __compile-quote-syntax%
   make-__core-expression)
  (__core-bind-syntax!__% '%#lambda __compile-lambda% make-__core-expression)
  (__core-bind-syntax!__%
   '%#case-lambda
   __compile-case-lambda%
   make-__core-expression)
  (__core-bind-syntax!__%
   '%#let-values
   __compile-let-values%
   make-__core-expression)
  (__core-bind-syntax!__%
   '%#letrec-values
   __compile-letrec-values%
   make-__core-expression)
  (__core-bind-syntax!__%
   '%#letrec*-values
   __compile-letrec*-values%
   make-__core-expression)
  (__core-bind-syntax!__% '%#call __compile-call% make-__core-expression)
  (__core-bind-syntax!__% '%#if __compile-if% make-__core-expression)
  (__core-bind-syntax!__% '%#ref __compile-ref% make-__core-expression)
  (__core-bind-syntax!__% '%#set! __compile-setq% make-__core-expression)
  (__core-bind-syntax!__% '%#cond-expand __compile-error make-__core-form)
  (__core-bind-syntax!__% '%#include __compile-error make-__core-form)
  (__core-bind-syntax!__% '%#let-syntax __compile-error make-__core-form)
  (__core-bind-syntax!__% '%#letrec-syntax __compile-error make-__core-form))
