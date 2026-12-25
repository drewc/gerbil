(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define __scheme-source (make-parameter '#f))
  (define load-scheme
    (lambda (_%path231584%_)
      (let ((__tmp231594 (lambda () (load _%path231584%_))))
        (##fast-call
         call-with-parameters__1
         __tmp231594
         __scheme-source
         _%path231584%_))))
  (define __modules
    (let ()
      (##fast-call
       make-hash-table__%
       '#f
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value)))
  (define __load-mx (make-mutex 'loader))
  (define __load-cv (make-condition-variable 'loader))
  (define __load-path '())
  (define __load-order
    (let ()
      (##fast-call
       make-hash-table__%
       '#f
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value)))
  (define __load-order-next (let ((_%val231576%_ '1)) _%val231576%_))
  (define __fetch-library-module '#f)
  (define set-fetch-library-module!
    (lambda (_%proc231574%_) (set! __fetch-library-module _%proc231574%_)))
  (define fetch-library-module
    (lambda (_%modpath231571%_ _%expander?231572%_)
      (if __fetch-library-module
          (__fetch-library-module _%modpath231571%_ _%expander?231572%_)
          '#f)))
  (define load-path (lambda () __load-path))
  (define add-load-path!
    (lambda _%paths231557%_
      (set! __load-path
            (let ((_%val231559%_ (append _%paths231557%_ __load-path)))
              (if (let () (##fast-call list-of?__1 string? _%paths231557%_))
                  _%val231559%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/loader.ss\"@59.21-59.47"
                       'contract:
                       '((lambda (val) (and (true val) (list-of? string? val)))
                         val)
                       'value:
                       _%val231559%_))
                    '#!void))))))
  (define __set-load-path!
    (lambda (_%paths231531%_)
      (let ((_%paths231540%_ _%paths231531%_))
        (set! __load-path _%paths231540%_))))
  (define set-load-path!
    (lambda (_%paths231505%_)
      (let ((_%paths231519%_
             (let ((_%val231514%_ _%paths231505%_))
               (if (let () (##fast-call list-of?__1 string? _%val231514%_))
                   _%val231514%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/loader.ss\"@61.23-61.28"
                        'contract:
                        '((lambda (val)
                            (and (true val) (list-of? string? val)))
                          val)
                        'value:
                        _%val231514%_))
                     '#!void)))))
        (__set-load-path! _%paths231519%_))))
  (define __load-module
    (lambda (_%modpath231484%_)
      (let ((_%modpath231493%_ _%modpath231484%_))
        (__load-module-from-path__% _%modpath231493%_ '#f '#f '#f '#t))))
  (define load-module
    (lambda (_%modpath231460%_)
      (let ((_%modpath231472%_
             (let ((_%val231469%_ _%modpath231460%_))
               (if (string? _%val231469%_)
                   _%val231469%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/loader.ss\"@64.20-64.27"
                        'contract:
                        '(string? val)
                        'value:
                        _%val231469%_))
                     '#!void)))))
        (__load-module _%modpath231472%_))))
  (define __load-module-from-file__%
    (lambda (_%@@keywords231414%_
             _%$%linker231411231415%_
             _%modpath231416%_
             _%path231417%_)
      (let* ((_%linker231419%_
              (if (eq? _%$%linker231411231415%_ absent-value)
                  '#f
                  _%$%linker231411231415%_))
             (_%modpath231429%_ _%modpath231416%_)
             (_%path231434%_ _%path231417%_)
             (_%linker231437%_ _%linker231419%_))
        (__load-module-from-path__0
         _%modpath231429%_
         (path-expand _%path231434%_)
         _%linker231437%_))))
  (define __load-module-from-file__@
    (letrec ((_g231596_
              (lambda (_g231597_
                       #!optional
                       (_g231599_ '#!missing-argument)
                       #!rest
                       _g231598_)
                (if (##vector? _g231597_)
                    (let _g231600_ ((_g231602_ _g231599_) (_g231603_ #f))
                      (cond ((##not (##pair? _g231602_))
                             (##apply __load-module-from-file__%
                                      #f
                                      absent-value
                                      _g231599_))
                            ((##keyword? (##car _g231602_))
                             (let _g231601_ ((_g231602_ _g231602_)
                                             (_g231595_ absent-value))
                               (if (##pair? _g231602_)
                                   (let ((_g231604_ (##car _g231602_))
                                         (_g231605_ (##cdr _g231602_)))
                                     (cond ((##not (##pair? _g231605_))
                                            (##apply keyword-dispatch
                                                     _g231597_
                                                     _g231596_
                                                     _g231599_))
                                           ((and (##eq? _g231604_ 'linker:)
                                                 (##eq? _g231595_
                                                        absent-value))
                                            (_g231601_
                                             (##cdr _g231605_)
                                             (##car _g231605_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g231597_
                                                     _g231596_
                                                     _g231599_))))
                                   (if _g231603_
                                       (begin
                                         (##set-cdr! _g231603_ '())
                                         (##apply __load-module-from-file__%
                                                  #f
                                                  _g231595_
                                                  _g231599_))
                                       (__load-module-from-file__%
                                        #f
                                        _g231595_)))))
                            ((or (##eq? (##car _g231602_) '#!key)
                                 (##eq? (##car _g231602_) '#!rest))
                             (##apply keyword-dispatch
                                      _g231597_
                                      _g231596_
                                      _g231599_))
                            (else (_g231600_ (##cdr _g231602_) _g231602_))))
                    (##apply __load-module-from-file__%
                             _g231597_
                             (symbolic-table-ref
                              _g231597_
                              'linker:
                              absent-value)
                             (if (##eq? _g231599_ '#!missing-argument)
                                 _g231598_
                                 (##cons _g231599_ _g231598_)))))))
      _g231596_))
  (define __load-module-from-file
    (lambda _%$%args231412231457%_
      (__load-module-from-file__@ '#(linker:) _%$%args231412231457%_)))
  (define load-module-from-file__%
    (lambda (_%@@keywords231350%_
             _%$%linker231347231351%_
             _%modpath231352%_
             _%path231353%_)
      (let* ((_%linker231355%_
              (if (eq? _%$%linker231347231351%_ absent-value)
                  '#f
                  _%$%linker231347231351%_))
             (_%modpath231368%_
              (let ((_%val231365%_ _%modpath231352%_))
                (if (string? _%val231365%_)
                    _%val231365%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/loader.ss\"@70.30-70.37"
                         'contract:
                         '(string? val)
                         'value:
                         _%val231365%_))
                      '#!void))))
             (_%path231376%_
              (let ((_%val231373%_ _%path231353%_))
                (if (string? _%val231373%_)
                    _%val231373%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/loader.ss\"@71.30-71.34"
                         'contract:
                         '(string? val)
                         'value:
                         _%val231373%_))
                      '#!void))))
             (_%linker231387%_
              (let ((_%val231379%_ _%linker231355%_))
                (if (or (not _%val231379%_) (string? _%val231379%_))
                    _%val231379%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/loader.ss\"@72.38-72.44"
                         'contract:
                         '((lambda (val) (or (not val) (string? val))) val)
                         'value:
                         _%val231379%_))
                      '#!void)))))
        (__load-module-from-file__%
         '#f
         _%linker231387%_
         _%modpath231368%_
         _%path231376%_))))
  (define load-module-from-file__@
    (letrec ((_g231607_
              (lambda (_g231608_
                       #!optional
                       (_g231610_ '#!missing-argument)
                       #!rest
                       _g231609_)
                (if (##vector? _g231608_)
                    (let _g231611_ ((_g231613_ _g231610_) (_g231614_ #f))
                      (cond ((##not (##pair? _g231613_))
                             (##apply load-module-from-file__%
                                      #f
                                      absent-value
                                      _g231610_))
                            ((##keyword? (##car _g231613_))
                             (let _g231612_ ((_g231613_ _g231613_)
                                             (_g231606_ absent-value))
                               (if (##pair? _g231613_)
                                   (let ((_g231615_ (##car _g231613_))
                                         (_g231616_ (##cdr _g231613_)))
                                     (cond ((##not (##pair? _g231616_))
                                            (##apply keyword-dispatch
                                                     _g231608_
                                                     _g231607_
                                                     _g231610_))
                                           ((and (##eq? _g231615_ 'linker:)
                                                 (##eq? _g231606_
                                                        absent-value))
                                            (_g231612_
                                             (##cdr _g231616_)
                                             (##car _g231616_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g231608_
                                                     _g231607_
                                                     _g231610_))))
                                   (if _g231614_
                                       (begin
                                         (##set-cdr! _g231614_ '())
                                         (##apply load-module-from-file__%
                                                  #f
                                                  _g231606_
                                                  _g231610_))
                                       (load-module-from-file__%
                                        #f
                                        _g231606_)))))
                            ((or (##eq? (##car _g231613_) '#!key)
                                 (##eq? (##car _g231613_) '#!rest))
                             (##apply keyword-dispatch
                                      _g231608_
                                      _g231607_
                                      _g231610_))
                            (else (_g231611_ (##cdr _g231613_) _g231613_))))
                    (##apply load-module-from-file__%
                             _g231608_
                             (symbolic-table-ref
                              _g231608_
                              'linker:
                              absent-value)
                             (if (##eq? _g231610_ '#!missing-argument)
                                 _g231609_
                                 (##cons _g231610_ _g231609_)))))))
      _g231607_))
  (define load-module-from-file
    (lambda _%$%args231348231407%_
      (load-module-from-file__@ '#(linker:) _%$%args231348231407%_)))
  (define __reload-module-from-file__%
    (lambda (_%@@keywords231300%_
             _%$%linker231297231301%_
             _%modpath231302%_
             _%path231303%_)
      (let* ((_%linker231305%_
              (if (eq? _%$%linker231297231301%_ absent-value)
                  '#f
                  _%$%linker231297231301%_))
             (_%modpath231315%_ _%modpath231302%_)
             (_%path231320%_ _%path231303%_)
             (_%linker231323%_ _%linker231305%_))
        (__load-module-from-path__1
         _%modpath231315%_
         (path-normalize _%path231320%_)
         _%linker231323%_
         '#t))))
  (define __reload-module-from-file__@
    (letrec ((_g231618_
              (lambda (_g231619_
                       #!optional
                       (_g231621_ '#!missing-argument)
                       #!rest
                       _g231620_)
                (if (##vector? _g231619_)
                    (let _g231622_ ((_g231624_ _g231621_) (_g231625_ #f))
                      (cond ((##not (##pair? _g231624_))
                             (##apply __reload-module-from-file__%
                                      #f
                                      absent-value
                                      _g231621_))
                            ((##keyword? (##car _g231624_))
                             (let _g231623_ ((_g231624_ _g231624_)
                                             (_g231617_ absent-value))
                               (if (##pair? _g231624_)
                                   (let ((_g231626_ (##car _g231624_))
                                         (_g231627_ (##cdr _g231624_)))
                                     (cond ((##not (##pair? _g231627_))
                                            (##apply keyword-dispatch
                                                     _g231619_
                                                     _g231618_
                                                     _g231621_))
                                           ((and (##eq? _g231626_ 'linker:)
                                                 (##eq? _g231617_
                                                        absent-value))
                                            (_g231623_
                                             (##cdr _g231627_)
                                             (##car _g231627_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g231619_
                                                     _g231618_
                                                     _g231621_))))
                                   (if _g231625_
                                       (begin
                                         (##set-cdr! _g231625_ '())
                                         (##apply __reload-module-from-file__%
                                                  #f
                                                  _g231617_
                                                  _g231621_))
                                       (__reload-module-from-file__%
                                        #f
                                        _g231617_)))))
                            ((or (##eq? (##car _g231624_) '#!key)
                                 (##eq? (##car _g231624_) '#!rest))
                             (##apply keyword-dispatch
                                      _g231619_
                                      _g231618_
                                      _g231621_))
                            (else (_g231622_ (##cdr _g231624_) _g231624_))))
                    (##apply __reload-module-from-file__%
                             _g231619_
                             (symbolic-table-ref
                              _g231619_
                              'linker:
                              absent-value)
                             (if (##eq? _g231621_ '#!missing-argument)
                                 _g231620_
                                 (##cons _g231621_ _g231620_)))))))
      _g231618_))
  (define __reload-module-from-file
    (lambda _%$%args231298231343%_
      (__reload-module-from-file__@ '#(linker:) _%$%args231298231343%_)))
  (define reload-module-from-file__%
    (lambda (_%@@keywords231236%_
             _%$%linker231233231237%_
             _%modpath231238%_
             _%path231239%_)
      (let* ((_%linker231241%_
              (if (eq? _%$%linker231233231237%_ absent-value)
                  '#f
                  _%$%linker231233231237%_))
             (_%modpath231254%_
              (let ((_%val231251%_ _%modpath231238%_))
                (if (string? _%val231251%_)
                    _%val231251%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/loader.ss\"@79.32-79.39"
                         'contract:
                         '(string? val)
                         'value:
                         _%val231251%_))
                      '#!void))))
             (_%path231262%_
              (let ((_%val231259%_ _%path231239%_))
                (if (string? _%val231259%_)
                    _%val231259%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/loader.ss\"@80.32-80.36"
                         'contract:
                         '(string? val)
                         'value:
                         _%val231259%_))
                      '#!void))))
             (_%linker231273%_
              (let ((_%val231265%_ _%linker231241%_))
                (if (or (not _%val231265%_) (string? _%val231265%_))
                    _%val231265%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/loader.ss\"@81.40-81.46"
                         'contract:
                         '((lambda (val) (or (not val) (string? val))) val)
                         'value:
                         _%val231265%_))
                      '#!void)))))
        (__reload-module-from-file__%
         '#f
         _%linker231273%_
         _%modpath231254%_
         _%path231262%_))))
  (define reload-module-from-file__@
    (letrec ((_g231629_
              (lambda (_g231630_
                       #!optional
                       (_g231632_ '#!missing-argument)
                       #!rest
                       _g231631_)
                (if (##vector? _g231630_)
                    (let _g231633_ ((_g231635_ _g231632_) (_g231636_ #f))
                      (cond ((##not (##pair? _g231635_))
                             (##apply reload-module-from-file__%
                                      #f
                                      absent-value
                                      _g231632_))
                            ((##keyword? (##car _g231635_))
                             (let _g231634_ ((_g231635_ _g231635_)
                                             (_g231628_ absent-value))
                               (if (##pair? _g231635_)
                                   (let ((_g231637_ (##car _g231635_))
                                         (_g231638_ (##cdr _g231635_)))
                                     (cond ((##not (##pair? _g231638_))
                                            (##apply keyword-dispatch
                                                     _g231630_
                                                     _g231629_
                                                     _g231632_))
                                           ((and (##eq? _g231637_ 'linker:)
                                                 (##eq? _g231628_
                                                        absent-value))
                                            (_g231634_
                                             (##cdr _g231638_)
                                             (##car _g231638_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g231630_
                                                     _g231629_
                                                     _g231632_))))
                                   (if _g231636_
                                       (begin
                                         (##set-cdr! _g231636_ '())
                                         (##apply reload-module-from-file__%
                                                  #f
                                                  _g231628_
                                                  _g231632_))
                                       (reload-module-from-file__%
                                        #f
                                        _g231628_)))))
                            ((or (##eq? (##car _g231635_) '#!key)
                                 (##eq? (##car _g231635_) '#!rest))
                             (##apply keyword-dispatch
                                      _g231630_
                                      _g231629_
                                      _g231632_))
                            (else (_g231633_ (##cdr _g231635_) _g231635_))))
                    (##apply reload-module-from-file__%
                             _g231630_
                             (symbolic-table-ref
                              _g231630_
                              'linker:
                              absent-value)
                             (if (##eq? _g231632_ '#!missing-argument)
                                 _g231631_
                                 (##cons _g231632_ _g231631_)))))))
      _g231629_))
  (define reload-module-from-file
    (lambda _%$%args231234231293%_
      (reload-module-from-file__@ '#(linker:) _%$%args231234231293%_)))
  (define __load-module-from-path__%
    (lambda (_%modpath230836%_
             _%path230837%_
             _%linker230838%_
             _%reload?230839%_
             _%fetch?230840%_)
      (mutex-lock! __load-mx)
      (if _%reload?230839%_
          (let ((_%state230874%_
                 (let* ((_%h230848%_ __modules)
                        (_%key230851%_ _%modpath230836%_)
                        (_%key230872%_
                         (let ((_%owner230864%_ _%h230848%_)
                               (_%candidate230866%_ _%key230851%_))
                           _%candidate230866%_)))
                   (##fast-call __hash-get _%h230848%_ _%key230872%_))))
            (if (eq? _%state230874%_ 'builtin)
                (let ()
                  (mutex-unlock! __load-mx)
                  (let ()
                    (declare (not safe))
                    (error '"cannot reload builtin module" _%modpath230836%_)))
                (if (if (eq? _%state230874%_ 'loading)
                        '#f
                        (or (not (string? _%state230874%_))
                            (equal? (path-extension _%state230874%_) '".scm")
                            (not (equal? _%state230874%_ _%path230837%_))))
                    (let* ((_%h230891%_ __modules)
                           (_%key230894%_ _%modpath230836%_)
                           (_%key230915%_
                            (let ((_%owner230907%_ _%h230891%_)
                                  (_%candidate230909%_ _%key230894%_))
                              _%candidate230909%_)))
                      (##fast-call __hash-remove! _%h230891%_ _%key230915%_))
                    '#!void)))
          '#!void)
      (let ((_%$e230948%_
             (let* ((_%h230922%_ __modules)
                    (_%key230925%_ _%modpath230836%_)
                    (_%key230946%_
                     (let ((_%owner230938%_ _%h230922%_)
                           (_%candidate230940%_ _%key230925%_))
                       _%candidate230940%_)))
               (##fast-call __hash-get _%h230922%_ _%key230946%_))))
        (if _%$e230948%_
            (let ((_%state230952%_ _%$e230948%_))
              (if (or (eq? 'builtin _%state230952%_) (string? _%state230952%_))
                  (let () (mutex-unlock! __load-mx) _%state230952%_)
                  (if (eq? 'loading _%state230952%_)
                      (let ()
                        (mutex-unlock! __load-mx __load-cv)
                        (__load-module-from-path__%
                         _%modpath230836%_
                         _%path230837%_
                         _%linker230838%_
                         _%reload?230839%_
                         _%fetch?230840%_))
                      (if (and (pair? _%state230952%_)
                               (eq? (##car _%state230952%_) 'error))
                          (let ()
                            (mutex-unlock! __load-mx)
                            (let ((__tmp231639 (cadr _%state230952%_)))
                              (##fast-call raise __tmp231639)))
                          (let ()
                            (mutex-unlock! __load-mx)
                            (let ()
                              (declare (not safe))
                              (error '"inernal error; unexpected loading state"
                                     _%state230952%_)))))))
            (let ((_%$e230965%_
                   (let ((_%$e230962%_ _%path230837%_))
                     (if _%$e230962%_
                         _%$e230962%_
                         (__find-library-module _%modpath230836%_)))))
              (if _%$e230965%_
                  (let ((_%path230968%_ _%$e230965%_))
                    (let* ((_%h230977%_ __modules)
                           (_%key230980%_ _%modpath230836%_)
                           (_%value230983%_ 'loading)
                           (_%key231005%_
                            (let ((_%owner230997%_ _%h230977%_)
                                  (_%candidate230999%_ _%key230980%_))
                              _%candidate230999%_))
                           (_%value231015%_
                            (let ((_%owner231007%_ _%h230977%_)
                                  (_%candidate231009%_ _%value230983%_))
                              _%candidate231009%_)))
                      (##fast-call
                       __hash-put!
                       _%h230977%_
                       _%key231005%_
                       _%value231015%_))
                    (mutex-unlock! __load-mx)
                    (let ((__tmp231641
                           (lambda (_%exn231017%_)
                             (mutex-lock! __load-mx)
                             (let* ((_%h231025%_ __modules)
                                    (_%key231028%_ _%modpath230836%_)
                                    (_%value231031%_
                                     (list 'error _%exn231017%_))
                                    (_%key231053%_
                                     (let ((_%owner231045%_ _%h231025%_)
                                           (_%candidate231047%_ _%key231028%_))
                                       _%candidate231047%_))
                                    (_%value231063%_
                                     (let ((_%owner231055%_ _%h231025%_)
                                           (_%candidate231057%_
                                            _%value231031%_))
                                       _%candidate231057%_)))
                               (##fast-call
                                __hash-put!
                                _%h231025%_
                                _%key231053%_
                                _%value231063%_))
                             (condition-variable-broadcast! __load-cv)
                             (mutex-unlock! __load-mx)
                             (let () (##fast-call raise _%exn231017%_))))
                          (__tmp231640
                           (lambda ()
                             (let ((_%loaded-path231066%_
                                    (if _%linker230838%_
                                        (##load _%path230968%_
                                                void
                                                '#t
                                                '#t
                                                _%linker230838%_
                                                '#f)
                                        (load-scheme _%path230968%_))))
                               (mutex-lock! __load-mx)
                               (let* ((_%h231075%_ __modules)
                                      (_%key231078%_ _%modpath230836%_)
                                      (_%value231081%_ _%loaded-path231066%_)
                                      (_%key231103%_
                                       (let ((_%owner231095%_ _%h231075%_)
                                             (_%candidate231097%_
                                              _%key231078%_))
                                         _%candidate231097%_))
                                      (_%value231113%_
                                       (let ((_%owner231105%_ _%h231075%_)
                                             (_%candidate231107%_
                                              _%value231081%_))
                                         _%candidate231107%_)))
                                 (##fast-call
                                  __hash-put!
                                  _%h231075%_
                                  _%key231103%_
                                  _%value231113%_))
                               (if (let* ((_%h231120%_ __load-order)
                                          (_%key231123%_ _%modpath230836%_)
                                          (_%key231144%_
                                           (let ((_%owner231136%_ _%h231120%_)
                                                 (_%candidate231138%_
                                                  _%key231123%_))
                                             _%candidate231138%_)))
                                     (##fast-call
                                      __hash-get
                                      _%h231120%_
                                      _%key231144%_))
                                   '#!void
                                   (begin
                                     (let* ((_%h231151%_ __load-order)
                                            (_%key231154%_ _%modpath230836%_)
                                            (_%value231157%_ __load-order-next)
                                            (_%key231179%_
                                             (let ((_%owner231171%_
                                                    _%h231151%_)
                                                   (_%candidate231173%_
                                                    _%key231154%_))
                                               _%candidate231173%_))
                                            (_%value231189%_
                                             (let ((_%owner231181%_
                                                    _%h231151%_)
                                                   (_%candidate231183%_
                                                    _%value231157%_))
                                               _%candidate231183%_)))
                                       (##fast-call
                                        __hash-put!
                                        _%h231151%_
                                        _%key231179%_
                                        _%value231189%_))
                                     (set! __load-order-next
                                           (let ((_%val231204%_
                                                  (let* ((_%x231191%_
                                                          __load-order-next)
                                                         (_%x231198%_
                                                          (let ((_%val231195%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%x231191%_))
                    _%val231195%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     __1+
                                                     _%x231198%_))))
                                             (if (exact-integer? _%val231204%_)
                                                 _%val231204%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      '"\"gerbil/runtime/loader.ss\"@135.42-135.64"
                                                      'contract:
                                                      '(exact-integer? val)
                                                      'value:
                                                      _%val231204%_))
                                                   '#!void))))))
                               (condition-variable-broadcast! __load-cv)
                               (mutex-unlock! __load-mx)
                               _%loaded-path231066%_))))
                      (##fast-call with-catch __tmp231641 __tmp231640)))
                  (let ()
                    (mutex-unlock! __load-mx)
                    (if (and _%fetch?230840%_
                             (fetch-library-module _%modpath230836%_ '#f))
                        (__load-module-from-path__%
                         _%modpath230836%_
                         _%path230837%_
                         _%linker230838%_
                         _%reload?230839%_
                         '#f)
                        (let ()
                          (declare (not safe))
                          (error '"module not found"
                                 _%modpath230836%_))))))))))
  (define __load-module-from-path__0
    (lambda (_%modpath231211%_ _%path231212%_ _%linker231213%_)
      (let* ((_%reload?231215%_ '#f) (_%fetch?231217%_ '#f))
        (__load-module-from-path__%
         _%modpath231211%_
         _%path231212%_
         _%linker231213%_
         _%reload?231215%_
         _%fetch?231217%_))))
  (define __load-module-from-path__1
    (lambda (_%modpath231219%_
             _%path231220%_
             _%linker231221%_
             _%reload?231222%_)
      (let ((_%fetch?231224%_ '#f))
        (__load-module-from-path__%
         _%modpath231219%_
         _%path231220%_
         _%linker231221%_
         _%reload?231222%_
         _%fetch?231224%_))))
  (define __load-module-from-path
    (lambda (_g231642_
             _g231643_
             _g231644_
             #!optional
             (_g231645_ '#!missing-argument)
             (_g231646_ '#!missing-argument))
      (cond ((##eq? _g231645_ '#!missing-argument)
             (__load-module-from-path__0 _g231642_ _g231643_ _g231644_))
            ((##eq? _g231646_ '#!missing-argument)
             (__load-module-from-path__1
              _g231642_
              _g231643_
              _g231644_
              _g231645_))
            (else
             (__load-module-from-path__%
              _g231642_
              _g231643_
              _g231644_
              _g231645_
              _g231646_)))))
  (define __reload-module!
    (lambda (_%modpath230659%_)
      (let ((_%modpath230668%_ _%modpath230659%_))
        (mutex-lock! __load-mx)
        (let ((_%$e230712%_
               (let* ((_%h230686%_ __modules)
                      (_%key230689%_ _%modpath230668%_)
                      (_%key230710%_
                       (let ((_%owner230702%_ _%h230686%_)
                             (_%candidate230704%_ _%key230689%_))
                         _%candidate230704%_)))
                 (##fast-call __hash-get _%h230686%_ _%key230710%_))))
          (if _%$e230712%_
              (let ((_%state230716%_ _%$e230712%_))
                (if (eq? _%state230716%_ 'builtin)
                    (let ()
                      (mutex-unlock! __load-mx)
                      (let ()
                        (declare (not safe))
                        (error '"cannot reload builtin module"
                               _%modpath230668%_)))
                    (if (eq? 'loading _%state230716%_)
                        (let ()
                          (mutex-unlock! __load-mx __load-cv)
                          (let ()
                            (declare (not safe))
                            (error '"module is still loading")))
                        (if (string? _%state230716%_)
                            (let ((_%latest-path230722%_
                                   (__find-library-module _%modpath230668%_)))
                              (if (or (equal? (path-extension _%state230716%_)
                                              '".scm")
                                      (not (equal? _%state230716%_
                                                   _%latest-path230722%_)))
                                  (begin
                                    (let* ((_%h230734%_ __modules)
                                           (_%key230737%_ _%modpath230668%_)
                                           (_%key230758%_
                                            (let ((_%owner230750%_ _%h230734%_)
                                                  (_%candidate230752%_
                                                   _%key230737%_))
                                              _%candidate230752%_)))
                                      (##fast-call
                                       __hash-remove!
                                       _%h230734%_
                                       _%key230758%_))
                                    (mutex-unlock! __load-mx)
                                    (let* ((_%modpath230760%_
                                            _%modpath230668%_)
                                           (_%modpath230767%_
                                            (let ((_%val230764%_
                                                   _%modpath230760%_))
                                              _%val230764%_)))
                                      (__load-module _%modpath230767%_)))
                                  (mutex-unlock! __load-mx)))
                            (if (and (pair? _%state230716%_)
                                     (eq? (##car _%state230716%_) 'error))
                                (let ()
                                  (let* ((_%h230780%_ __modules)
                                         (_%key230783%_ _%modpath230668%_)
                                         (_%key230804%_
                                          (let ((_%owner230796%_ _%h230780%_)
                                                (_%candidate230798%_
                                                 _%key230783%_))
                                            _%candidate230798%_)))
                                    (##fast-call
                                     __hash-remove!
                                     _%h230780%_
                                     _%key230804%_))
                                  (mutex-unlock! __load-mx)
                                  (let* ((_%modpath230806%_ _%modpath230668%_)
                                         (_%modpath230813%_
                                          (let ((_%val230810%_
                                                 _%modpath230806%_))
                                            _%val230810%_)))
                                    (__load-module _%modpath230813%_)))
                                (let ()
                                  (mutex-unlock! __load-mx)
                                  (let ()
                                    (declare (not safe))
                                    (error '"inernal error; unexpected loading state"
                                           _%state230716%_))))))))
              (let ()
                (mutex-unlock! __load-mx)
                (let* ((_%modpath230821%_ _%modpath230668%_)
                       (_%modpath230828%_
                        (let ((_%val230825%_ _%modpath230821%_))
                          _%val230825%_)))
                  (__load-module _%modpath230828%_))))))))
  (define reload-module!
    (lambda (_%modpath230635%_)
      (let ((_%modpath230647%_
             (let ((_%val230644%_ _%modpath230635%_))
               (if (string? _%val230644%_)
                   _%val230644%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/loader.ss\"@145.23-145.30"
                        'contract:
                        '(string? val)
                        'value:
                        _%val230644%_))
                     '#!void)))))
        (__reload-module! _%modpath230647%_))))
  (define __find-library-module
    (lambda (_%modpath230507%_)
      (letrec ((_%find-compiled-file230509%_
                (lambda (_%npath230602%_)
                  (let ((_%basepath230604%_
                         (##string-append _%npath230602%_ '".o")))
                    (let _%lp230606%_ ((_%n230608%_ '1)
                                       (_%current230609%_ '#f))
                      (let* ((_%n230621%_ _%n230608%_)
                             (_%next230633%_
                              (##string-append
                               _%basepath230604%_
                               (##number->string _%n230621%_))))
                        (if (##file-exists? _%next230633%_)
                            (let ((__tmp231647 (##fx+ _%n230621%_ '1)))
                              (declare (not safe))
                              (_%lp230606%_ __tmp231647 _%next230633%_))
                            _%current230609%_))))))
               (_%find-source-file230510%_
                (lambda (_%npath230598%_)
                  (let ((_%spath230600%_
                         (##string-append _%npath230598%_ '".scm")))
                    (if (##file-exists? _%spath230600%_)
                        _%spath230600%_
                        '#f)))))
        (let _%lp230512%_ ((_%rest230514%_ (load-path)))
          (let* ((_%$%rest230515230523%_ _%rest230514%_)
                 (_%$%else230517230531%_ (lambda () '#f))
                 (_%$%K230519230586%_
                  (lambda (_%rest230534%_ _%dir230535%_)
                    (let* ((_%npath230537%_
                            (path-expand
                             _%modpath230507%_
                             (path-expand _%dir230535%_)))
                           (_%native230539%_
                            (let ()
                              (declare (not safe))
                              (_%find-compiled-file230509%_ _%npath230537%_)))
                           (_%source230541%_
                            (let ()
                              (declare (not safe))
                              (_%find-source-file230510%_ _%npath230537%_))))
                      (if (and _%source230541%_
                               (or (not _%native230539%_)
                                   (let* ((_%file1230547%_ _%source230541%_)
                                          (_%file2230550%_ _%native230539%_)
                                          (_%file1230557%_
                                           (let ((_%val230554%_
                                                  _%file1230547%_))
                                             _%val230554%_))
                                          (_%file2230579%_
                                           (let ((_%val230576%_
                                                  _%file2230550%_))
                                             (if (string? _%val230576%_)
                                                 _%val230576%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      'gerbil/runtime/loader
                                                      'contract:
                                                      '(string? val)
                                                      'value:
                                                      _%val230576%_))
                                                   '#!void)))))
                                     (##fast-call
                                      __file-newer?
                                      _%file1230557%_
                                      _%file2230579%_))))
                          (path-normalize _%source230541%_)
                          (if _%native230539%_
                              (path-normalize _%native230539%_)
                              (let ()
                                (declare (not safe))
                                (_%lp230512%_ _%rest230534%_))))))))
            (if (pair? _%$%rest230515230523%_)
                (let ((_%$%hd230520230589%_ (##car _%$%rest230515230523%_))
                      (_%$%tl230521230591%_ (##cdr _%$%rest230515230523%_)))
                  (let* ((_%dir230594%_ _%$%hd230520230589%_)
                         (_%rest230596%_ _%$%tl230521230591%_))
                    (declare (not safe))
                    (_%$%K230519230586%_ _%rest230596%_ _%dir230594%_)))
                (let () (declare (not safe)) (_%$%else230517230531%_))))))))
  (define list-modules
    (lambda ()
      (let ()
        (mutex-lock! __load-mx)
        (let ((_%result230504%_
               (let ((_%h230492%_ __modules))
                 (##fast-call __hash->list _%h230492%_))))
          (mutex-unlock! __load-mx)
          _%result230504%_))))
  (define __module-load-order
    (lambda (_%modpath230392%_)
      (let ((_%modpath230401%_ _%modpath230392%_))
        (mutex-lock! __load-mx)
        (let ((_%ord230481%_
               (if (eq? (let* ((_%h230419%_ __modules)
                               (_%key230422%_ _%modpath230401%_)
                               (_%key230443%_
                                (let ((_%owner230435%_ _%h230419%_)
                                      (_%candidate230437%_ _%key230422%_))
                                  _%candidate230437%_)))
                          (##fast-call __hash-get _%h230419%_ _%key230443%_))
                        'builtin)
                   '0
                   (let ((_%$e230477%_
                          (let* ((_%h230451%_ __load-order)
                                 (_%key230454%_ _%modpath230401%_)
                                 (_%key230475%_
                                  (let ((_%owner230467%_ _%h230451%_)
                                        (_%candidate230469%_ _%key230454%_))
                                    _%candidate230469%_)))
                            (##fast-call
                             __hash-get
                             _%h230451%_
                             _%key230475%_))))
                     (if _%$e230477%_ _%$e230477%_ '#f)))))
          (mutex-unlock! __load-mx)
          (if (exact-integer? _%ord230481%_)
              _%ord230481%_
              (begin
                (let ()
                  (declare (not safe))
                  (error '"unknown module load order"
                         'module:
                         _%modpath230401%_))
                '#!void))))))
  (define module-load-order
    (lambda (_%modpath230368%_)
      (let ((_%modpath230380%_
             (let ((_%val230377%_ _%modpath230368%_))
               (if (string? _%val230377%_)
                   _%val230377%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/loader.ss\"@210.26-210.33"
                        'contract:
                        '(string? val)
                        'value:
                        _%val230377%_))
                     '#!void)))))
        (__module-load-order _%modpath230380%_)))))
