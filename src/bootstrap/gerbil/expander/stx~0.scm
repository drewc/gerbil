(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#identifier-wrap::t
    (##fast-call
     make-class-type
     'gx#identifier-wrap::t
     'syntax
     (list AST::t)
     '(marks)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     '#f))
  (define gx#identifier-wrap?
    (##fast-call __make-class-predicate gx#identifier-wrap::t))
  (define gx#make-identifier-wrap
    (lambda _%$args235217%_
      (##apply make-instance gx#identifier-wrap::t _%$args235217%_)))
  (define gx#identifier-wrap-marks
    (##fast-call __make-class-slot-accessor gx#identifier-wrap::t 'marks))
  (define gx#identifier-wrap-e
    (##fast-call __make-class-slot-accessor gx#identifier-wrap::t 'e))
  (define gx#identifier-wrap-source
    (##fast-call __make-class-slot-accessor gx#identifier-wrap::t 'source))
  (define gx#identifier-wrap-marks-set!
    (##fast-call __make-class-slot-mutator gx#identifier-wrap::t 'marks))
  (define gx#identifier-wrap-e-set!
    (##fast-call __make-class-slot-mutator gx#identifier-wrap::t 'e))
  (define gx#identifier-wrap-source-set!
    (##fast-call __make-class-slot-mutator gx#identifier-wrap::t 'source))
  (define gx#&identifier-wrap-marks
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#identifier-wrap::t
     'marks))
  (define gx#&identifier-wrap-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#identifier-wrap::t
     'e))
  (define gx#&identifier-wrap-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#identifier-wrap::t
     'source))
  (define gx#&identifier-wrap-marks-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#identifier-wrap::t
     'marks))
  (define gx#&identifier-wrap-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#identifier-wrap::t 'e))
  (define gx#&identifier-wrap-source-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#identifier-wrap::t
     'source))
  (define gx#syntax-wrap::t
    (##fast-call
     make-class-type
     'gx#syntax-wrap::t
     'syntax
     (list AST::t)
     '(mark)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     '#f))
  (define gx#syntax-wrap?
    (##fast-call __make-class-predicate gx#syntax-wrap::t))
  (define gx#make-syntax-wrap
    (lambda _%$args235214%_
      (##apply make-instance gx#syntax-wrap::t _%$args235214%_)))
  (define gx#syntax-wrap-mark
    (##fast-call __make-class-slot-accessor gx#syntax-wrap::t 'mark))
  (define gx#syntax-wrap-e
    (##fast-call __make-class-slot-accessor gx#syntax-wrap::t 'e))
  (define gx#syntax-wrap-source
    (##fast-call __make-class-slot-accessor gx#syntax-wrap::t 'source))
  (define gx#syntax-wrap-mark-set!
    (##fast-call __make-class-slot-mutator gx#syntax-wrap::t 'mark))
  (define gx#syntax-wrap-e-set!
    (##fast-call __make-class-slot-mutator gx#syntax-wrap::t 'e))
  (define gx#syntax-wrap-source-set!
    (##fast-call __make-class-slot-mutator gx#syntax-wrap::t 'source))
  (define gx#&syntax-wrap-mark
    (##fast-call __make-class-slot-unchecked-accessor gx#syntax-wrap::t 'mark))
  (define gx#&syntax-wrap-e
    (##fast-call __make-class-slot-unchecked-accessor gx#syntax-wrap::t 'e))
  (define gx#&syntax-wrap-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-wrap::t
     'source))
  (define gx#&syntax-wrap-mark-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-wrap::t 'mark))
  (define gx#&syntax-wrap-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-wrap::t 'e))
  (define gx#&syntax-wrap-source-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-wrap::t
     'source))
  (define gx#syntax-quote::t
    (##fast-call
     make-class-type
     'gx#syntax-quote::t
     'syntax
     (list AST::t)
     '(context marks binding)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     '#f))
  (define gx#syntax-quote?
    (##fast-call __make-class-predicate gx#syntax-quote::t))
  (define gx#make-syntax-quote
    (lambda _%$args235211%_
      (##apply make-instance gx#syntax-quote::t _%$args235211%_)))
  (define gx#syntax-quote-context
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'context))
  (define gx#syntax-quote-marks
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'marks))
  (define gx#syntax-quote-binding
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'binding))
  (define gx#syntax-quote-e
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'e))
  (define gx#syntax-quote-source
    (##fast-call __make-class-slot-accessor gx#syntax-quote::t 'source))
  (define gx#syntax-quote-context-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'context))
  (define gx#syntax-quote-marks-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'marks))
  (define gx#syntax-quote-binding-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'binding))
  (define gx#syntax-quote-e-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'e))
  (define gx#syntax-quote-source-set!
    (##fast-call __make-class-slot-mutator gx#syntax-quote::t 'source))
  (define gx#&syntax-quote-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-quote::t
     'context))
  (define gx#&syntax-quote-marks
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-quote::t
     'marks))
  (define gx#&syntax-quote-binding
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-quote::t
     'binding))
  (define gx#&syntax-quote-e
    (##fast-call __make-class-slot-unchecked-accessor gx#syntax-quote::t 'e))
  (define gx#&syntax-quote-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-quote::t
     'source))
  (define gx#&syntax-quote-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-quote::t
     'context))
  (define gx#&syntax-quote-marks-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-quote::t
     'marks))
  (define gx#&syntax-quote-binding-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-quote::t
     'binding))
  (define gx#&syntax-quote-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-quote::t 'e))
  (define gx#&syntax-quote-source-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-quote::t
     'source))
  (define gx#identifier?
    (lambda (_%stx235209%_) (symbol? (gx#stx-e _%stx235209%_))))
  (define gx#identifier-quote?
    (lambda (_%stx235207%_)
      (if (##structure-direct-instance-of? _%stx235207%_ 'gx#syntax-quote::t)
          (symbol? (##unchecked-structure-ref _%stx235207%_ '1 '#f '#f))
          '#f)))
  (define gx#sealed-syntax?
    (lambda (_%stx235202%_)
      (if (##structure-direct-instance-of? _%stx235202%_ 'gx#syntax-quote::t)
          '#t
          (if (##structure-direct-instance-of?
               _%stx235202%_
               'gx#syntax-wrap::t)
              (gx#sealed-syntax?
               (##unchecked-structure-ref _%stx235202%_ '1 '#f '#f))
              '#f))))
  (define gx#sealed-syntax-unwrap
    (lambda (_%stx235197%_)
      (if (##structure-direct-instance-of? _%stx235197%_ 'gx#syntax-quote::t)
          _%stx235197%_
          (if (##structure-direct-instance-of?
               _%stx235197%_
               'gx#syntax-wrap::t)
              (gx#sealed-syntax-unwrap
               (##unchecked-structure-ref _%stx235197%_ '1 '#f '#f))
              '#f))))
  (define gx#syntax-e
    (lambda (_%stx235171%_)
      (if (##structure-direct-instance-of? _%stx235171%_ 'gx#syntax-wrap::t)
          (let _%lp235174%_ ((_%e235176%_
                              (##unchecked-structure-ref
                               _%stx235171%_
                               '1
                               '#f
                               '#f))
                             (_%marks235177%_
                              (cons (##unchecked-structure-ref
                                     _%stx235171%_
                                     '3
                                     '#f
                                     '#f)
                                    '())))
            (if (##structure? _%e235176%_)
                (let ((_%$e235180%_
                       (##type-id (##structure-type _%e235176%_))))
                  (if (eq? 'gx#syntax-wrap::t _%$e235180%_)
                      (_%lp235174%_
                       (##unchecked-structure-ref _%e235176%_ '1 '#f '#f)
                       (gx#apply-mark
                        (##unchecked-structure-ref _%e235176%_ '3 '#f '#f)
                        _%marks235177%_))
                      (if (or (eq? 'gx#syntax-quote::t _%$e235180%_)
                              (eq? 'gx#identifier-wrap::t _%$e235180%_))
                          (##unchecked-structure-ref _%e235176%_ '1 '#f '#f)
                          (if (eq? 'AST::t _%$e235180%_)
                              (_%lp235174%_
                               (##unchecked-structure-ref
                                _%e235176%_
                                '1
                                '#f
                                '#f)
                               _%marks235177%_)
                              _%e235176%_))))
                (if (null? _%marks235177%_)
                    _%e235176%_
                    (if (pair? _%e235176%_)
                        (cons (gx#stx-wrap (##car _%e235176%_) _%marks235177%_)
                              (gx#stx-wrap
                               (##cdr _%e235176%_)
                               _%marks235177%_))
                        (if (vector? _%e235176%_)
                            (vector-map
                             (lambda (_%$%g235188235190%_)
                               (gx#stx-wrap
                                _%$%g235188235190%_
                                _%marks235177%_))
                             _%e235176%_)
                            (if (box? _%e235176%_)
                                (box (gx#stx-wrap
                                      (unbox _%e235176%_)
                                      _%marks235177%_))
                                _%e235176%_))))))
          (if (##structure-instance-of? _%stx235171%_ 'AST::t)
              (##unchecked-structure-ref _%stx235171%_ '1 '#f '#f)
              _%stx235171%_))))
  (define gx#syntax->datum
    (lambda (_%stx235164%_)
      (if (##structure-instance-of? _%stx235164%_ 'AST::t)
          (gx#syntax->datum
           (##unchecked-structure-ref _%stx235164%_ '1 '#f '#f))
          (if (pair? _%stx235164%_)
              (cons (gx#syntax->datum (##car _%stx235164%_))
                    (gx#syntax->datum (##cdr _%stx235164%_)))
              (if (vector? _%stx235164%_)
                  (vector-map gx#syntax->datum _%stx235164%_)
                  (if (box? _%stx235164%_)
                      (box (gx#syntax->datum (unbox _%stx235164%_)))
                      _%stx235164%_))))))
  (define gx#datum->syntax__%
    (lambda (_%stx235098%_ _%datum235099%_ _%src235100%_ _%quote?235101%_)
      (letrec ((_%wrap-datum235103%_
                (lambda (_%e235136%_ _%marks235137%_)
                  (_%wrap-inner235105%_
                   _%e235136%_
                   (lambda (_%$%g235138235140%_)
                     (##structure
                      gx#identifier-wrap::t
                      _%$%g235138235140%_
                      _%src235100%_
                      _%marks235137%_)))))
               (_%wrap-quote235104%_
                (lambda (_%e235128%_ _%ctx235129%_ _%marks235130%_)
                  (_%wrap-inner235105%_
                   _%e235128%_
                   (lambda (_%$%g235131235133%_)
                     (##structure
                      gx#syntax-quote::t
                      _%$%g235131235133%_
                      _%src235100%_
                      _%ctx235129%_
                      _%marks235130%_
                      '#f)))))
               (_%wrap-inner235105%_
                (lambda (_%e235116%_ _%wrap-e235117%_)
                  (let _%recur235119%_ ((_%e235121%_ _%e235116%_))
                    (if (symbol? _%e235121%_)
                        (_%wrap-e235117%_ _%e235121%_)
                        (if (pair? _%e235121%_)
                            (cons (_%recur235119%_ (##car _%e235121%_))
                                  (_%recur235119%_ (##cdr _%e235121%_)))
                            (if (vector? _%e235121%_)
                                (vector-map _%recur235119%_ _%e235121%_)
                                (if (box? _%e235121%_)
                                    (box (_%recur235119%_ (unbox _%e235121%_)))
                                    _%e235121%_)))))))
               (_%wrap-outer235106%_
                (lambda (_%e235114%_)
                  (if (##structure-instance-of? _%e235114%_ 'AST::t)
                      _%e235114%_
                      (##structure AST::t _%e235114%_ _%src235100%_)))))
        (if (##structure-instance-of? _%datum235099%_ 'AST::t)
            _%datum235099%_
            (if _%stx235098%_
                (if (gx#identifier? _%stx235098%_)
                    (let ((_%stx235111%_ (gx#stx-unwrap__0 _%stx235098%_)))
                      (_%wrap-outer235106%_
                       (if (##structure-direct-instance-of?
                            _%stx235111%_
                            'gx#syntax-quote::t)
                           (if _%quote?235101%_
                               (_%wrap-quote235104%_
                                _%datum235099%_
                                (##unchecked-structure-ref
                                 _%stx235111%_
                                 '3
                                 '#f
                                 '#f)
                                (##unchecked-structure-ref
                                 _%stx235111%_
                                 '4
                                 '#f
                                 '#f))
                               (_%wrap-datum235103%_
                                _%datum235099%_
                                (##unchecked-structure-ref
                                 _%stx235111%_
                                 '4
                                 '#f
                                 '#f)))
                           (_%wrap-datum235103%_
                            _%datum235099%_
                            (##unchecked-structure-ref
                             _%stx235111%_
                             '3
                             '#f
                             '#f)))))
                    (error '"Bad template syntax; expected identifier"
                           _%stx235098%_))
                (##structure AST::t _%datum235099%_ _%src235100%_))))))
  (define gx#datum->syntax__0
    (lambda (_%stx235146%_ _%datum235147%_)
      (let* ((_%src235149%_ '#f) (_%quote?235151%_ '#t))
        (gx#datum->syntax__%
         _%stx235146%_
         _%datum235147%_
         _%src235149%_
         _%quote?235151%_))))
  (define gx#datum->syntax__1
    (lambda (_%stx235153%_ _%datum235154%_ _%src235155%_)
      (let ((_%quote?235157%_ '#t))
        (gx#datum->syntax__%
         _%stx235153%_
         _%datum235154%_
         _%src235155%_
         _%quote?235157%_))))
  (define gx#datum->syntax
    (lambda (_g235299_
             _g235300_
             #!optional
             (_g235301_ '#!missing-argument)
             (_g235302_ '#!missing-argument))
      (cond ((##eq? _g235301_ '#!missing-argument)
             (gx#datum->syntax__0 _g235299_ _g235300_))
            ((##eq? _g235302_ '#!missing-argument)
             (gx#datum->syntax__1 _g235299_ _g235300_ _g235301_))
            (else
             (gx#datum->syntax__% _g235299_ _g235300_ _g235301_ _g235302_)))))
  (define gx#stx-unwrap__%
    (lambda (_%stx235064%_ _%marks235065%_)
      (let _%lp235067%_ ((_%e235069%_ _%stx235064%_)
                         (_%marks235070%_ _%marks235065%_)
                         (_%src235071%_ (gx#stx-source _%stx235064%_)))
        (if (##structure-direct-instance-of? _%e235069%_ 'gx#syntax-wrap::t)
            (_%lp235067%_
             (##unchecked-structure-ref _%e235069%_ '1 '#f '#f)
             (gx#apply-mark
              (##unchecked-structure-ref _%e235069%_ '3 '#f '#f)
              _%marks235070%_)
             (##unchecked-structure-ref _%e235069%_ '2 '#f '#f))
            (if (##structure-direct-instance-of?
                 _%e235069%_
                 'gx#identifier-wrap::t)
                (if (null? _%marks235070%_)
                    _%e235069%_
                    (##structure
                     gx#identifier-wrap::t
                     (##unchecked-structure-ref _%e235069%_ '1 '#f '#f)
                     (##unchecked-structure-ref _%e235069%_ '2 '#f '#f)
                     (##fast-call
                      foldl__0
                      gx#apply-mark
                      (##unchecked-structure-ref _%e235069%_ '3 '#f '#f)
                      _%marks235070%_)))
                (if (##structure-direct-instance-of?
                     _%e235069%_
                     'gx#syntax-quote::t)
                    _%e235069%_
                    (if (##structure-instance-of? _%e235069%_ 'AST::t)
                        (_%lp235067%_
                         (##unchecked-structure-ref _%e235069%_ '1 '#f '#f)
                         _%marks235070%_
                         (##unchecked-structure-ref _%e235069%_ '2 '#f '#f))
                        (if (symbol? _%e235069%_)
                            (##structure
                             gx#identifier-wrap::t
                             _%e235069%_
                             _%src235071%_
                             (reverse _%marks235070%_))
                            (if (null? _%marks235070%_)
                                _%e235069%_
                                (if (pair? _%e235069%_)
                                    (cons (gx#stx-wrap
                                           (##car _%e235069%_)
                                           _%marks235070%_)
                                          (gx#stx-wrap
                                           (##cdr _%e235069%_)
                                           _%marks235070%_))
                                    (if (vector? _%e235069%_)
                                        (vector-map
                                         (lambda (_%$%g235080235082%_)
                                           (gx#stx-wrap
                                            _%$%g235080235082%_
                                            _%marks235070%_))
                                         _%e235069%_)
                                        (if (box? _%e235069%_)
                                            (box (gx#stx-wrap
                                                  (unbox _%e235069%_)
                                                  _%marks235070%_))
                                            _%e235069%_))))))))))))
  (define gx#stx-unwrap__0
    (lambda (_%stx235090%_)
      (let ((_%marks235092%_ '()))
        (gx#stx-unwrap__% _%stx235090%_ _%marks235092%_))))
  (define gx#stx-unwrap
    (lambda (_g235303_ #!optional (_g235304_ '#!missing-argument))
      (cond ((##eq? _g235304_ '#!missing-argument)
             (gx#stx-unwrap__0 _g235303_))
            (else (gx#stx-unwrap__% _g235303_ _g235304_)))))
  (define gx#stx-wrap
    (lambda (_%stx235057%_ _%marks235058%_)
      (##fast-call
       foldl__0
       (lambda (_%mark235060%_ _%stx235061%_)
         (gx#stx-apply-mark _%stx235061%_ _%mark235060%_))
       _%stx235057%_
       _%marks235058%_)))
  (define gx#stx-rewrap
    (lambda (_%stx235051%_ _%marks235052%_)
      (##fast-call
       foldr__0
       (lambda (_%mark235054%_ _%stx235055%_)
         (gx#stx-apply-mark _%stx235055%_ _%mark235054%_))
       _%stx235051%_
       _%marks235052%_)))
  (define gx#stx-apply-mark
    (lambda (_%stx235045%_ _%mark235046%_)
      (if (##structure-direct-instance-of? _%stx235045%_ 'gx#syntax-quote::t)
          _%stx235045%_
          (if (and (##structure-direct-instance-of?
                    _%stx235045%_
                    'gx#syntax-wrap::t)
                   (eq? _%mark235046%_
                        (##unchecked-structure-ref _%stx235045%_ '3 '#f '#f)))
              (##unchecked-structure-ref _%stx235045%_ '1 '#f '#f)
              (##structure
               gx#syntax-wrap::t
               _%stx235045%_
               (gx#stx-source _%stx235045%_)
               _%mark235046%_)))))
  (define gx#apply-mark
    (lambda (_%mark235009%_ _%marks235010%_)
      (let* ((_%$%marks235011235019%_ _%marks235010%_)
             (_%$%else235013235027%_
              (lambda () (cons _%mark235009%_ _%marks235010%_)))
             (_%$%K235015235033%_
              (lambda (_%rest235030%_ _%hd235031%_)
                (if (eq? _%mark235009%_ _%hd235031%_)
                    _%rest235030%_
                    (cons _%mark235009%_ _%marks235010%_)))))
        (if (pair? _%$%marks235011235019%_)
            (let ((_%$%hd235016235036%_ (##car _%$%marks235011235019%_))
                  (_%$%tl235017235038%_ (##cdr _%$%marks235011235019%_)))
              (let* ((_%hd235041%_ _%$%hd235016235036%_)
                     (_%rest235043%_ _%$%tl235017235038%_))
                (_%$%K235015235033%_ _%rest235043%_ _%hd235041%_)))
            (_%$%else235013235027%_)))))
  (define gx#stx-e
    (lambda (_%stx235004%_)
      (if (##structure-direct-instance-of? _%stx235004%_ 'gx#syntax-wrap::t)
          (gx#stx-e (##unchecked-structure-ref _%stx235004%_ '1 '#f '#f))
          (if (##structure-instance-of? _%stx235004%_ 'AST::t)
              (##unchecked-structure-ref _%stx235004%_ '1 '#f '#f)
              _%stx235004%_))))
  (define gx#stx-source
    (lambda (_%stx235002%_)
      (if (##structure-instance-of? _%stx235002%_ 'AST::t)
          (##unchecked-structure-ref _%stx235002%_ '2 '#f '#f)
          '#f)))
  (define gx#stx-wrap-source
    (lambda (_%stx234996%_ _%src234997%_)
      (if (or (##structure-instance-of? _%stx234996%_ 'AST::t)
              (not _%src234997%_))
          _%stx234996%_
          (##structure AST::t _%stx234996%_ _%src234997%_))))
  (define gx#stx-datum?
    (lambda (_%stx234994%_) (gx#self-quoting? (gx#stx-e _%stx234994%_))))
  (define gx#self-quoting?
    (lambda (_%x234977%_)
      (let ((_%$e234979%_ (##fast-call immediate? _%x234977%_)))
        (if _%$e234979%_
            _%$e234979%_
            (let ((_%$e234982%_ (number? _%x234977%_)))
              (if _%$e234982%_
                  _%$e234982%_
                  (let ((_%$e234985%_ (keyword? _%x234977%_)))
                    (if _%$e234985%_
                        _%$e234985%_
                        (let ((_%$e234988%_ (string? _%x234977%_)))
                          (if _%$e234988%_
                              _%$e234988%_
                              (let ((_%$e234991%_ (vector? _%x234977%_)))
                                (if _%$e234991%_
                                    _%$e234991%_
                                    (u8vector? _%x234977%_)))))))))))))
  (define gx#stx-boolean?
    (lambda (_%e234975%_) (boolean? (gx#stx-e _%e234975%_))))
  (define gx#stx-keyword?
    (lambda (_%e234973%_) (keyword? (gx#stx-e _%e234973%_))))
  (define gx#stx-char? (lambda (_%e234971%_) (char? (gx#stx-e _%e234971%_))))
  (define gx#stx-number?
    (lambda (_%e234969%_) (number? (gx#stx-e _%e234969%_))))
  (define gx#stx-fixnum?
    (lambda (_%e234967%_) (fixnum? (gx#stx-e _%e234967%_))))
  (define gx#stx-string?
    (lambda (_%e234965%_) (string? (gx#stx-e _%e234965%_))))
  (define gx#stx-null? (lambda (_%e234963%_) (null? (gx#stx-e _%e234963%_))))
  (define gx#stx-pair? (lambda (_%e234961%_) (pair? (gx#stx-e _%e234961%_))))
  (define gx#stx-list?
    (lambda (_%e234923%_)
      (let* ((_%$%g234924234933%_ (gx#stx-e _%e234923%_))
             (_%$%E234927234937%_
              (lambda ()
                (error '"No clause matching"
                       _%$%g234924234933%_
                       '([_ . rest])
                       '(tail))
                '#!void)))
        (let ((_%$%K234929234953%_
               (lambda (_%rest234951%_) (gx#stx-list? _%rest234951%_)))
              (_%$%K234928234943%_
               (lambda (_%tail234941%_) (null? _%tail234941%_))))
          (if (pair? _%$%g234924234933%_)
              (let* ((_%$%tl234931234956%_ (##cdr _%$%g234924234933%_))
                     (_%rest234959%_ _%$%tl234931234956%_))
                (gx#stx-list? _%rest234959%_))
              (let ((_%tail234946%_ _%$%g234924234933%_))
                (null? _%tail234946%_)))))))
  (define gx#stx-pair/null?
    (lambda (_%e234916%_)
      (let* ((_%e234918%_ (gx#stx-e _%e234916%_))
             (_%$e234920%_ (pair? _%e234918%_)))
        (if _%$e234920%_ _%$e234920%_ (null? _%e234918%_)))))
  (define gx#stx-vector?
    (lambda (_%e234914%_) (vector? (gx#stx-e _%e234914%_))))
  (define gx#stx-box? (lambda (_%e234912%_) (box? (gx#stx-e _%e234912%_))))
  (define gx#stx-eq?
    (lambda (_%x234909%_ _%y234910%_)
      (eq? (gx#stx-e _%x234909%_) (gx#stx-e _%y234910%_))))
  (define gx#stx-eqv?
    (lambda (_%x234906%_ _%y234907%_)
      (eqv? (gx#stx-e _%x234906%_) (gx#stx-e _%y234907%_))))
  (define gx#stx-equal?
    (lambda (_%x234903%_ _%y234904%_)
      (equal? (gx#stx-e _%x234903%_) (gx#stx-e _%y234904%_))))
  (define gx#stx-false? (lambda (_%x234901%_) (not (gx#stx-e _%x234901%_))))
  (define gx#stx-identifier
    (lambda (_%template234898%_ . _%args234899%_)
      (gx#datum->syntax__1
       _%template234898%_
       (let ((_g235297_ make-symbol)
             (_g235298_ (gx#syntax->datum _%args234899%_)))
         (if (list? _g235298_)
             (##apply _g235297_ _g235298_)
             (apply _g235297_ _g235298_)))
       (gx#stx-source _%template234898%_))))
  (define gx#stx-identifier-marks
    (lambda (_%stx234896%_)
      (gx#stx-identifier-marks* (gx#stx-unwrap__0 _%stx234896%_))))
  (define gx#stx-identifier-marks*
    (lambda (_%stx234891%_)
      (if (##structure-direct-instance-of?
           _%stx234891%_
           'gx#identifier-wrap::t)
          (##unchecked-structure-ref _%stx234891%_ '3 '#f '#f)
          (if (##structure-direct-instance-of?
               _%stx234891%_
               'gx#syntax-quote::t)
              (##unchecked-structure-ref _%stx234891%_ '4 '#f '#f)
              (error '"Bad wrap; expected unwrapped identifier"
                     _%stx234891%_)))))
  (define gx#stx-identifier-context
    (lambda (_%stx234887%_)
      (let ((_%stx234889%_ (gx#stx-unwrap__0 _%stx234887%_)))
        (if (gx#identifier-quote? _%stx234889%_)
            (##unchecked-structure-ref _%stx234889%_ '3 '#f '#f)
            '#f))))
  (define gx#identifier-list?
    (lambda (_%stx234842%_)
      (let* ((_%$%g234843234853%_ (gx#stx-e _%stx234842%_))
             (_%$%else234846234861%_ (lambda () '#f)))
        (let ((_%$%K234849234875%_
               (lambda (_%rest234872%_ _%hd234873%_)
                 (if (gx#identifier? _%hd234873%_)
                     (gx#identifier-list? _%rest234872%_)
                     '#f)))
              (_%$%K234848234866%_ (lambda () '#t)))
          (let ((_%$%try-match234845234869%_
                 (lambda ()
                   (if (null? _%$%g234843234853%_)
                       (_%$%K234848234866%_)
                       (_%$%else234846234861%_)))))
            (if (pair? _%$%g234843234853%_)
                (let ((_%$%tl234851234880%_ (##cdr _%$%g234843234853%_))
                      (_%$%hd234850234878%_ (##car _%$%g234843234853%_)))
                  (let ((_%hd234883%_ _%$%hd234850234878%_)
                        (_%rest234885%_ _%$%tl234851234880%_))
                    (_%$%K234849234875%_ _%rest234885%_ _%hd234883%_)))
                (_%$%try-match234845234869%_)))))))
  (define gx#genident__%
    (lambda (_%e234822%_ _%src234823%_)
      (gx#datum->syntax__1
       (if (gx#identifier? _%src234823%_) _%src234823%_ '#f)
       (make-symbol__1
        '"$%"
        (##gensym
         (let ((_%e234825%_ (gx#stx-e _%e234822%_)))
           (if (symbol? _%e234825%_) _%e234825%_ 'g))))
       _%src234823%_)))
  (define gx#genident__0
    (lambda ()
      (let* ((_%e234831%_ 'g) (_%src234833%_ '#f))
        (gx#genident__% _%e234831%_ _%src234833%_))))
  (define gx#genident__1
    (lambda (_%e234835%_)
      (let ((_%src234837%_ '#f)) (gx#genident__% _%e234835%_ _%src234837%_))))
  (define gx#genident
    (lambda (#!optional
             (_g235305_ '#!missing-argument)
             (_g235306_ '#!missing-argument))
      (cond ((##eq? _g235305_ '#!missing-argument) (gx#genident__0))
            ((##eq? _g235306_ '#!missing-argument) (gx#genident__1 _g235305_))
            (else (gx#genident__% _g235305_ _g235306_)))))
  (define gx#gentemps
    (lambda (_%stx-lst234817%_)
      (gx#stx-map1
       (lambda (_%x234819%_) (gx#genident__% _%x234819%_ _%x234819%_))
       _%stx-lst234817%_)))
  (define gx#syntax->list
    (lambda (_%stx234815%_) (gx#stx-map1 values _%stx234815%_)))
  (define gx#stx-car
    (lambda (_%stx234812%_)
      (declare (safe))
      (car (gx#syntax-e _%stx234812%_))))
  (define gx#stx-cdr
    (lambda (_%stx234809%_)
      (declare (safe))
      (cdr (gx#syntax-e _%stx234809%_))))
  (define gx#stx-length
    (lambda (_%stx234774%_)
      (let _%lp234776%_ ((_%rest234778%_ _%stx234774%_) (_%n234779%_ '0))
        (let* ((_%$%g234780234788%_ (gx#stx-e _%rest234778%_))
               (_%$%else234782234796%_ (lambda () _%n234779%_))
               (_%$%K234784234801%_
                (lambda (_%rest234799%_)
                  (_%lp234776%_ _%rest234799%_ (fx+ _%n234779%_ '1)))))
          (if (pair? _%$%g234780234788%_)
              (let* ((_%$%tl234786234804%_ (##cdr _%$%g234780234788%_))
                     (_%rest234807%_ _%$%tl234786234804%_))
                (_%$%K234784234801%_ _%rest234807%_))
              (_%$%else234782234796%_))))))
  (define gx#stx-for-each
    (lambda (_g235307_ _g235308_ #!optional (_g235309_ '#!missing-argument))
      (cond ((##eq? _g235309_ '#!missing-argument)
             (gx#stx-for-each1 _g235307_ _g235308_))
            (else (gx#stx-for-each2 _g235307_ _g235308_ _g235309_)))))
  (define gx#stx-for-each1
    (lambda (_%f234717%_ _%stx234718%_)
      (if (procedure? _%f234717%_)
          '#!void
          (error '"expected procedure" _%f234717%_))
      (let _%lp234720%_ ((_%rest234722%_ _%stx234718%_))
        (let* ((_%$%g234723234733%_ (gx#syntax-e _%rest234722%_))
               (_%$%else234726234741%_
                (lambda () (_%f234717%_ _%rest234722%_))))
          (let ((_%$%K234729234755%_
                 (lambda (_%rest234752%_ _%hd234753%_)
                   (_%f234717%_ _%hd234753%_)
                   (_%lp234720%_ _%rest234752%_)))
                (_%$%K234728234746%_ (lambda () '#!void)))
            (let ((_%$%try-match234725234749%_
                   (lambda ()
                     (if (null? _%$%g234723234733%_)
                         (_%$%K234728234746%_)
                         (_%$%else234726234741%_)))))
              (if (pair? _%$%g234723234733%_)
                  (let ((_%$%tl234731234760%_ (##cdr _%$%g234723234733%_))
                        (_%$%hd234730234758%_ (##car _%$%g234723234733%_)))
                    (let ((_%hd234763%_ _%$%hd234730234758%_)
                          (_%rest234765%_ _%$%tl234731234760%_))
                      (_%$%K234729234755%_ _%rest234765%_ _%hd234763%_)))
                  (_%$%try-match234725234749%_))))))))
  (define gx#stx-for-each2
    (lambda (_%f234622%_ _%xstx234623%_ _%ystx234624%_)
      (if (procedure? _%f234622%_)
          '#!void
          (error '"expected procedure" _%f234622%_))
      (let _%lp234626%_ ((_%xrest234628%_ _%xstx234623%_)
                         (_%yrest234629%_ _%ystx234624%_))
        (let* ((_%$%g234630234640%_ (gx#syntax-e _%xrest234628%_))
               (_%$%else234633234648%_ (lambda () '#!void)))
          (let ((_%$%K234636234705%_
                 (lambda (_%xrest234674%_ _%xhd234675%_)
                   (let* ((_%$%g234676234683%_ (gx#syntax-e _%yrest234629%_))
                          (_%$%E234678234687%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%g234676234683%_
                                    '([yhd . yrest]))
                             '#!void))
                          (_%$%K234679234693%_
                           (lambda (_%yrest234690%_ _%yhd234691%_)
                             (_%f234622%_ _%xhd234675%_ _%yhd234691%_)
                             (_%lp234626%_ _%xrest234674%_ _%yrest234690%_))))
                     (if (pair? _%$%g234676234683%_)
                         (let ((_%$%hd234680234696%_
                                (##car _%$%g234676234683%_))
                               (_%$%tl234681234698%_
                                (##cdr _%$%g234676234683%_)))
                           (let* ((_%yhd234701%_ _%$%hd234680234696%_)
                                  (_%yrest234703%_ _%$%tl234681234698%_))
                             (_%$%K234679234693%_
                              _%yrest234703%_
                              _%yhd234701%_)))
                         (_%$%E234678234687%_)))))
                (_%$%K234635234668%_
                 (lambda ()
                   (let* ((_%$%yrest234652234657%_ _%yrest234629%_)
                          (_%$%E234654234661%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%yrest234652234657%_
                                    '((? (not stx-null?))))
                             '#!void))
                          (_%$%K234655234665%_
                           (lambda ()
                             (_%f234622%_ _%xrest234628%_ _%yrest234629%_))))
                     (if (gx#stx-null? _%$%yrest234652234657%_)
                         (_%$%E234654234661%_)
                         (_%$%K234655234665%_))))))
            (let ((_%$%try-match234632234671%_
                   (lambda ()
                     (if (null? _%$%g234630234640%_)
                         (_%$%else234633234648%_)
                         (_%$%K234635234668%_)))))
              (if (pair? _%$%g234630234640%_)
                  (let ((_%$%tl234638234710%_ (##cdr _%$%g234630234640%_))
                        (_%$%hd234637234708%_ (##car _%$%g234630234640%_)))
                    (let ((_%xhd234713%_ _%$%hd234637234708%_)
                          (_%xrest234715%_ _%$%tl234638234710%_))
                      (_%$%K234636234705%_ _%xrest234715%_ _%xhd234713%_)))
                  (_%$%try-match234632234671%_))))))))
  (define gx#stx-map
    (lambda (_g235310_ _g235311_ #!optional (_g235312_ '#!missing-argument))
      (cond ((##eq? _g235312_ '#!missing-argument)
             (gx#stx-map1 _g235310_ _g235311_))
            (else (gx#stx-map2 _g235310_ _g235311_ _g235312_)))))
  (define gx#stx-map1
    (lambda (_%f234565%_ _%stx234566%_)
      (if (procedure? _%f234565%_)
          '#!void
          (error '"expected procedure" _%f234565%_))
      (let _%recur234568%_ ((_%rest234570%_ _%stx234566%_))
        (let* ((_%$%g234571234581%_ (gx#syntax-e _%rest234570%_))
               (_%$%else234574234589%_
                (lambda () (_%f234565%_ _%rest234570%_))))
          (let ((_%$%K234577234603%_
                 (lambda (_%rest234600%_ _%hd234601%_)
                   (cons (_%f234565%_ _%hd234601%_)
                         (_%recur234568%_ _%rest234600%_))))
                (_%$%K234576234594%_ (lambda () '())))
            (let ((_%$%try-match234573234597%_
                   (lambda ()
                     (if (null? _%$%g234571234581%_)
                         (_%$%K234576234594%_)
                         (_%$%else234574234589%_)))))
              (if (pair? _%$%g234571234581%_)
                  (let ((_%$%tl234579234608%_ (##cdr _%$%g234571234581%_))
                        (_%$%hd234578234606%_ (##car _%$%g234571234581%_)))
                    (let ((_%hd234611%_ _%$%hd234578234606%_)
                          (_%rest234613%_ _%$%tl234579234608%_))
                      (_%$%K234577234603%_ _%rest234613%_ _%hd234611%_)))
                  (_%$%try-match234573234597%_))))))))
  (define gx#stx-map2
    (lambda (_%f234470%_ _%xstx234471%_ _%ystx234472%_)
      (if (procedure? _%f234470%_)
          '#!void
          (error '"expected procedure" _%f234470%_))
      (let _%recur234474%_ ((_%xrest234476%_ _%xstx234471%_)
                            (_%yrest234477%_ _%ystx234472%_))
        (let* ((_%$%g234478234488%_ (gx#syntax-e _%xrest234476%_))
               (_%$%else234481234496%_ (lambda () '())))
          (let ((_%$%K234484234553%_
                 (lambda (_%xrest234522%_ _%xhd234523%_)
                   (let* ((_%$%g234524234531%_ (gx#syntax-e _%yrest234477%_))
                          (_%$%E234526234535%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%g234524234531%_
                                    '([yhd . yrest]))
                             '#!void))
                          (_%$%K234527234541%_
                           (lambda (_%yrest234538%_ _%yhd234539%_)
                             (cons (_%f234470%_ _%xhd234523%_ _%yhd234539%_)
                                   (_%recur234474%_
                                    _%xrest234522%_
                                    _%yrest234538%_)))))
                     (if (pair? _%$%g234524234531%_)
                         (let ((_%$%hd234528234544%_
                                (##car _%$%g234524234531%_))
                               (_%$%tl234529234546%_
                                (##cdr _%$%g234524234531%_)))
                           (let* ((_%yhd234549%_ _%$%hd234528234544%_)
                                  (_%yrest234551%_ _%$%tl234529234546%_))
                             (_%$%K234527234541%_
                              _%yrest234551%_
                              _%yhd234549%_)))
                         (_%$%E234526234535%_)))))
                (_%$%K234483234516%_
                 (lambda ()
                   (let* ((_%$%yrest234500234505%_ _%yrest234477%_)
                          (_%$%E234502234509%_
                           (lambda ()
                             (error '"No clause matching"
                                    _%$%yrest234500234505%_
                                    '((? (not stx-null?))))
                             '#!void))
                          (_%$%K234503234513%_
                           (lambda ()
                             (_%f234470%_ _%xrest234476%_ _%yrest234477%_))))
                     (if (gx#stx-null? _%$%yrest234500234505%_)
                         (_%$%E234502234509%_)
                         (_%$%K234503234513%_))))))
            (let ((_%$%try-match234480234519%_
                   (lambda ()
                     (if (null? _%$%g234478234488%_)
                         (_%$%else234481234496%_)
                         (_%$%K234483234516%_)))))
              (if (pair? _%$%g234478234488%_)
                  (let ((_%$%tl234486234558%_ (##cdr _%$%g234478234488%_))
                        (_%$%hd234485234556%_ (##car _%$%g234478234488%_)))
                    (let ((_%xhd234561%_ _%$%hd234485234556%_)
                          (_%xrest234563%_ _%$%tl234486234558%_))
                      (_%$%K234484234553%_ _%xrest234563%_ _%xhd234561%_)))
                  (_%$%try-match234480234519%_))))))))
  (define gx#stx-andmap
    (lambda (_%f234420%_ _%stx234421%_)
      (if (procedure? _%f234420%_)
          '#!void
          (error '"expected procedure" _%f234420%_))
      (let _%lp234423%_ ((_%rest234425%_ _%stx234421%_))
        (let* ((_%$%g234426234436%_ (gx#syntax-e _%rest234425%_))
               (_%$%else234429234444%_
                (lambda () (_%f234420%_ _%rest234425%_))))
          (let ((_%$%K234432234458%_
                 (lambda (_%rest234455%_ _%hd234456%_)
                   (if (_%f234420%_ _%hd234456%_)
                       (_%lp234423%_ _%rest234455%_)
                       '#f)))
                (_%$%K234431234449%_ (lambda () '#t)))
            (let ((_%$%try-match234428234452%_
                   (lambda ()
                     (if (null? _%$%g234426234436%_)
                         (_%$%K234431234449%_)
                         (_%$%else234429234444%_)))))
              (if (pair? _%$%g234426234436%_)
                  (let ((_%$%tl234434234463%_ (##cdr _%$%g234426234436%_))
                        (_%$%hd234433234461%_ (##car _%$%g234426234436%_)))
                    (let ((_%hd234466%_ _%$%hd234433234461%_)
                          (_%rest234468%_ _%$%tl234434234463%_))
                      (_%$%K234432234458%_ _%rest234468%_ _%hd234466%_)))
                  (_%$%try-match234428234452%_))))))))
  (define gx#stx-ormap
    (lambda (_%f234367%_ _%stx234368%_)
      (if (procedure? _%f234367%_)
          '#!void
          (error '"expected procedure" _%f234367%_))
      (let _%lp234370%_ ((_%rest234372%_ _%stx234368%_))
        (let* ((_%$%g234373234383%_ (gx#syntax-e _%rest234372%_))
               (_%$%else234376234391%_
                (lambda () (_%f234367%_ _%rest234372%_))))
          (let ((_%$%K234379234408%_
                 (lambda (_%rest234402%_ _%hd234403%_)
                   (let ((_%$e234405%_ (_%f234367%_ _%hd234403%_)))
                     (if _%$e234405%_
                         _%$e234405%_
                         (_%lp234370%_ _%rest234402%_)))))
                (_%$%K234378234396%_ (lambda () '#f)))
            (let ((_%$%try-match234375234399%_
                   (lambda ()
                     (if (null? _%$%g234373234383%_)
                         (_%$%K234378234396%_)
                         (_%$%else234376234391%_)))))
              (if (pair? _%$%g234373234383%_)
                  (let ((_%$%tl234381234413%_ (##cdr _%$%g234373234383%_))
                        (_%$%hd234380234411%_ (##car _%$%g234373234383%_)))
                    (let ((_%hd234416%_ _%$%hd234380234411%_)
                          (_%rest234418%_ _%$%tl234381234413%_))
                      (_%$%K234379234408%_ _%rest234418%_ _%hd234416%_)))
                  (_%$%try-match234375234399%_))))))))
  (define gx#stx-foldl
    (lambda (_%f234315%_ _%iv234316%_ _%stx234317%_)
      (if (procedure? _%f234315%_)
          '#!void
          (error '"expected procedure" _%f234315%_))
      (let _%lp234319%_ ((_%r234321%_ _%iv234316%_)
                         (_%rest234322%_ _%stx234317%_))
        (let* ((_%$%g234323234333%_ (gx#syntax-e _%rest234322%_))
               (_%$%else234326234341%_
                (lambda () (_%f234315%_ _%rest234322%_ _%r234321%_))))
          (let ((_%$%K234329234355%_
                 (lambda (_%rest234352%_ _%hd234353%_)
                   (_%lp234319%_
                    (_%f234315%_ _%hd234353%_ _%r234321%_)
                    _%rest234352%_)))
                (_%$%K234328234346%_ (lambda () _%r234321%_)))
            (let ((_%$%try-match234325234349%_
                   (lambda ()
                     (if (null? _%$%g234323234333%_)
                         (_%$%K234328234346%_)
                         (_%$%else234326234341%_)))))
              (if (pair? _%$%g234323234333%_)
                  (let ((_%$%tl234331234360%_ (##cdr _%$%g234323234333%_))
                        (_%$%hd234330234358%_ (##car _%$%g234323234333%_)))
                    (let ((_%hd234363%_ _%$%hd234330234358%_)
                          (_%rest234365%_ _%$%tl234331234360%_))
                      (_%$%K234329234355%_ _%rest234365%_ _%hd234363%_)))
                  (_%$%try-match234325234349%_))))))))
  (define gx#stx-foldr
    (lambda (_%f234264%_ _%iv234265%_ _%stx234266%_)
      (if (procedure? _%f234264%_)
          '#!void
          (error '"expected procedure" _%f234264%_))
      (let _%recur234268%_ ((_%rest234270%_ _%stx234266%_))
        (let* ((_%$%g234271234281%_ (gx#syntax-e _%rest234270%_))
               (_%$%else234274234289%_
                (lambda () (_%f234264%_ _%rest234270%_ _%iv234265%_))))
          (let ((_%$%K234277234303%_
                 (lambda (_%rest234300%_ _%hd234301%_)
                   (_%f234264%_
                    _%hd234301%_
                    (_%recur234268%_ _%rest234300%_))))
                (_%$%K234276234294%_ (lambda () _%iv234265%_)))
            (let ((_%$%try-match234273234297%_
                   (lambda ()
                     (if (null? _%$%g234271234281%_)
                         (_%$%K234276234294%_)
                         (_%$%else234274234289%_)))))
              (if (pair? _%$%g234271234281%_)
                  (let ((_%$%tl234279234308%_ (##cdr _%$%g234271234281%_))
                        (_%$%hd234278234306%_ (##car _%$%g234271234281%_)))
                    (let ((_%hd234311%_ _%$%hd234278234306%_)
                          (_%rest234313%_ _%$%tl234279234308%_))
                      (_%$%K234277234303%_ _%rest234313%_ _%hd234311%_)))
                  (_%$%try-match234273234297%_))))))))
  (define gx#stx-reverse
    (lambda (_%stx234262%_) (gx#stx-foldl cons '() _%stx234262%_)))
  (define gx#stx-last
    (lambda (_%stx234223%_)
      (let _%lp234225%_ ((_%rest234227%_ _%stx234223%_))
        (let* ((_%$%g234228234236%_ (gx#syntax-e _%rest234227%_))
               (_%$%else234230234244%_ (lambda () _%rest234227%_))
               (_%$%K234232234250%_
                (lambda (_%rest234247%_ _%hd234248%_)
                  (if (gx#stx-null? _%rest234247%_)
                      _%hd234248%_
                      (_%lp234225%_ _%rest234247%_)))))
          (if (pair? _%$%g234228234236%_)
              (let ((_%$%hd234233234253%_ (##car _%$%g234228234236%_))
                    (_%$%tl234234234255%_ (##cdr _%$%g234228234236%_)))
                (let* ((_%hd234258%_ _%$%hd234233234253%_)
                       (_%rest234260%_ _%$%tl234234234255%_))
                  (_%$%K234232234250%_ _%rest234260%_ _%hd234258%_)))
              (_%$%else234230234244%_))))))
  (define gx#stx-last-pair
    (lambda (_%stx234194%_)
      (let _%lp234196%_ ((_%hd234198%_ _%stx234194%_))
        (let* ((_%$%g234199234206%_ (gx#syntax-e _%hd234198%_))
               (_%$%E234201234210%_
                (lambda ()
                  (error '"No clause matching"
                         _%$%g234199234206%_
                         '([_ . rest]))
                  '#!void))
               (_%$%K234202234215%_
                (lambda (_%rest234213%_)
                  (if (gx#stx-pair? _%rest234213%_)
                      (_%lp234196%_ _%rest234213%_)
                      _%hd234198%_))))
          (if (pair? _%$%g234199234206%_)
              (let* ((_%$%tl234204234218%_ (##cdr _%$%g234199234206%_))
                     (_%rest234221%_ _%$%tl234204234218%_))
                (_%$%K234202234215%_ _%rest234221%_))
              (_%$%E234201234210%_))))))
  (define gx#stx-list-tail
    (lambda (_%stx234163%_ _%k234164%_)
      (let _%lp234166%_ ((_%rest234168%_ _%stx234163%_)
                         (_%k234169%_ _%k234164%_))
        (if (fxpositive? _%k234169%_)
            (let* ((_%$%g234170234177%_ (gx#syntax-e _%rest234168%_))
                   (_%$%E234172234181%_
                    (lambda ()
                      (error '"No clause matching"
                             _%$%g234170234177%_
                             '([_ . rest]))
                      '#!void))
                   (_%$%K234173234186%_
                    (lambda (_%rest234184%_)
                      (_%lp234166%_ _%rest234184%_ (fx- _%k234169%_ '1)))))
              (if (pair? _%$%g234170234177%_)
                  (let* ((_%$%tl234175234189%_ (##cdr _%$%g234170234177%_))
                         (_%rest234192%_ _%$%tl234175234189%_))
                    (_%$%K234173234186%_ _%rest234192%_))
                  (_%$%E234172234181%_)))
            _%rest234168%_))))
  (define gx#stx-list-ref
    (lambda (_%stx234160%_ _%k234161%_)
      (gx#stx-car (gx#stx-list-tail _%stx234160%_ _%k234161%_))))
  (define gx#stx-plist?__%
    (lambda (_%stx234072%_ _%key?234073%_)
      (if (procedure? _%key?234073%_)
          '#!void
          (error '"expected procedure" _%key?234073%_))
      (let _%lp234075%_ ((_%rest234077%_ _%stx234072%_))
        (let* ((_%$%g234078234088%_ (gx#stx-e _%rest234077%_))
               (_%$%else234081234096%_ (lambda () '#f)))
          (let ((_%$%K234084234138%_
                 (lambda (_%rest234107%_ _%hd234108%_)
                   (if (_%key?234073%_ _%hd234108%_)
                       (let* ((_%$%g234109234117%_ (gx#stx-e _%rest234107%_))
                              (_%$%else234111234125%_ (lambda () '#f))
                              (_%$%K234113234130%_
                               (lambda (_%rest234128%_)
                                 (_%lp234075%_ _%rest234128%_))))
                         (if (pair? _%$%g234109234117%_)
                             (let* ((_%$%tl234115234133%_
                                     (##cdr _%$%g234109234117%_))
                                    (_%rest234136%_ _%$%tl234115234133%_))
                               (_%lp234075%_ _%rest234136%_))
                             (_%$%else234111234125%_)))
                       '#f)))
                (_%$%K234083234101%_ (lambda () '#t)))
            (let ((_%$%try-match234080234104%_
                   (lambda ()
                     (if (null? _%$%g234078234088%_)
                         (_%$%K234083234101%_)
                         (_%$%else234081234096%_)))))
              (if (pair? _%$%g234078234088%_)
                  (let ((_%$%tl234086234143%_ (##cdr _%$%g234078234088%_))
                        (_%$%hd234085234141%_ (##car _%$%g234078234088%_)))
                    (let ((_%hd234146%_ _%$%hd234085234141%_)
                          (_%rest234148%_ _%$%tl234086234143%_))
                      (_%$%K234084234138%_ _%rest234148%_ _%hd234146%_)))
                  (_%$%try-match234080234104%_))))))))
  (define gx#stx-plist?__0
    (lambda (_%stx234153%_)
      (let ((_%key?234155%_ gx#stx-keyword?))
        (gx#stx-plist?__% _%stx234153%_ _%key?234155%_))))
  (define gx#stx-plist?
    (lambda (_g235313_ #!optional (_g235314_ '#!missing-argument))
      (cond ((##eq? _g235314_ '#!missing-argument)
             (gx#stx-plist?__0 _g235313_))
            (else (gx#stx-plist?__% _g235313_ _g235314_)))))
  (define gx#stx-getq__%
    (lambda (_%key233990%_ _%stx233991%_ _%key=?233992%_)
      (if (procedure? _%key=?233992%_)
          '#!void
          (error '"expected procedure" _%key=?233992%_))
      (let _%lp233994%_ ((_%rest233996%_ _%stx233991%_))
        (let* ((_%$%g233997234005%_ (gx#syntax-e _%rest233996%_))
               (_%$%else233999234013%_ (lambda () '#f))
               (_%$%K234001234047%_
                (lambda (_%rest234016%_ _%hd234017%_)
                  (let* ((_%$%g234018234025%_ (gx#syntax-e _%rest234016%_))
                         (_%$%E234020234029%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%g234018234025%_
                                   '([val . rest]))
                            '#!void))
                         (_%$%K234021234035%_
                          (lambda (_%rest234032%_ _%val234033%_)
                            (if (_%key=?233992%_ _%hd234017%_ _%key233990%_)
                                _%val234033%_
                                (_%lp233994%_ _%rest234032%_)))))
                    (if (pair? _%$%g234018234025%_)
                        (let ((_%$%hd234022234038%_
                               (##car _%$%g234018234025%_))
                              (_%$%tl234023234040%_
                               (##cdr _%$%g234018234025%_)))
                          (let* ((_%val234043%_ _%$%hd234022234038%_)
                                 (_%rest234045%_ _%$%tl234023234040%_))
                            (_%$%K234021234035%_
                             _%rest234045%_
                             _%val234043%_)))
                        (_%$%E234020234029%_))))))
          (if (pair? _%$%g233997234005%_)
              (let ((_%$%hd234002234050%_ (##car _%$%g233997234005%_))
                    (_%$%tl234003234052%_ (##cdr _%$%g233997234005%_)))
                (let* ((_%hd234055%_ _%$%hd234002234050%_)
                       (_%rest234057%_ _%$%tl234003234052%_))
                  (_%$%K234001234047%_ _%rest234057%_ _%hd234055%_)))
              (_%$%else233999234013%_))))))
  (define gx#stx-getq__0
    (lambda (_%key234062%_ _%stx234063%_)
      (let ((_%key=?234065%_ gx#stx-eq?))
        (gx#stx-getq__% _%key234062%_ _%stx234063%_ _%key=?234065%_))))
  (define gx#stx-getq
    (lambda (_g235315_ _g235316_ #!optional (_g235317_ '#!missing-argument))
      (cond ((##eq? _g235317_ '#!missing-argument)
             (gx#stx-getq__0 _g235315_ _g235316_))
            (else (gx#stx-getq__% _g235315_ _g235316_ _g235317_)))))
  (define gx#stx-plist-assq__%
    (lambda (_%key233908%_ _%stx233909%_ _%key=?233910%_)
      (if (procedure? _%key=?233910%_)
          '#!void
          (error '"expected procedure" _%key=?233910%_))
      (let _%lp233912%_ ((_%rest233914%_ _%stx233909%_))
        (let* ((_%$%g233915233923%_ (gx#syntax-e _%rest233914%_))
               (_%$%else233917233931%_ (lambda () '#f))
               (_%$%K233919233965%_
                (lambda (_%rest233934%_ _%hd233935%_)
                  (let* ((_%$%g233936233943%_ (gx#syntax-e _%rest233934%_))
                         (_%$%E233938233947%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%g233936233943%_
                                   '([val . rest]))
                            '#!void))
                         (_%$%K233939233953%_
                          (lambda (_%rest233950%_ _%val233951%_)
                            (if (_%key=?233910%_ _%hd233935%_ _%key233908%_)
                                (cons _%hd233935%_ _%val233951%_)
                                (_%lp233912%_ _%rest233950%_)))))
                    (if (pair? _%$%g233936233943%_)
                        (let ((_%$%hd233940233956%_
                               (##car _%$%g233936233943%_))
                              (_%$%tl233941233958%_
                               (##cdr _%$%g233936233943%_)))
                          (let* ((_%val233961%_ _%$%hd233940233956%_)
                                 (_%rest233963%_ _%$%tl233941233958%_))
                            (_%$%K233939233953%_
                             _%rest233963%_
                             _%val233961%_)))
                        (_%$%E233938233947%_))))))
          (if (pair? _%$%g233915233923%_)
              (let ((_%$%hd233920233968%_ (##car _%$%g233915233923%_))
                    (_%$%tl233921233970%_ (##cdr _%$%g233915233923%_)))
                (let* ((_%hd233973%_ _%$%hd233920233968%_)
                       (_%rest233975%_ _%$%tl233921233970%_))
                  (_%$%K233919233965%_ _%rest233975%_ _%hd233973%_)))
              (_%$%else233917233931%_))))))
  (define gx#stx-plist-assq__0
    (lambda (_%key233980%_ _%stx233981%_)
      (let ((_%key=?233983%_ gx#stx-eq?))
        (gx#stx-plist-assq__% _%key233980%_ _%stx233981%_ _%key=?233983%_))))
  (define gx#stx-plist-assq
    (lambda (_g235318_ _g235319_ #!optional (_g235320_ '#!missing-argument))
      (cond ((##eq? _g235320_ '#!missing-argument)
             (gx#stx-plist-assq__0 _g235318_ _g235319_))
            (else (gx#stx-plist-assq__% _g235318_ _g235319_ _g235320_))))))
