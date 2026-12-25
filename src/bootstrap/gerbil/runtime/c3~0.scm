(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define c4-linearize__%
    (lambda (_%@@keywords191269%_
             _%$%get-precedence-list191263191270%_
             _%$%struct?191264191271%_
             _%$%eq191265191272%_
             _%$%get-name191266191273%_
             _%rhead191274%_
             _%supers191275%_)
      (let* ((_%get-precedence-list191277%_
              (if (eq? _%$%get-precedence-list191263191270%_ absent-value)
                  (error '"Missing required keyword argument"
                         'get-precedence-list:)
                  _%$%get-precedence-list191263191270%_))
             (_%struct?191281%_
              (if (eq? _%$%struct?191264191271%_ absent-value)
                  (lambda (_%_191279%_) '#f)
                  _%$%struct?191264191271%_))
             (_%eq191283%_
              (if (eq? _%$%eq191265191272%_ absent-value)
                  eq?
                  _%$%eq191265191272%_))
             (_%get-name191285%_
              (if (eq? _%$%get-name191266191273%_ absent-value)
                  identity
                  _%$%get-name191266191273%_)))
        (c4-linearize*__%
         '#f
         _%get-precedence-list191277%_
         _%struct?191281%_
         absent-value
         _%eq191283%_
         _%get-name191285%_
         (reverse _%rhead191274%_)
         (list _%supers191275%_)))))
  (define c4-linearize__@
    (letrec ((_g191404_
              (lambda (_g191405_
                       #!optional
                       (_g191407_ '#!missing-argument)
                       #!rest
                       _g191406_)
                (if (##vector? _g191405_)
                    (let _g191408_ ((_g191410_ _g191407_) (_g191411_ #f))
                      (cond ((##not (##pair? _g191410_))
                             (##apply c4-linearize__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g191407_))
                            ((##keyword? (##car _g191410_))
                             (let _g191409_ ((_g191410_ _g191410_)
                                             (_g191400_ absent-value)
                                             (_g191401_ absent-value)
                                             (_g191402_ absent-value)
                                             (_g191403_ absent-value))
                               (if (##pair? _g191410_)
                                   (let ((_g191412_ (##car _g191410_))
                                         (_g191413_ (##cdr _g191410_)))
                                     (cond ((##not (##pair? _g191413_))
                                            (##apply keyword-dispatch
                                                     _g191405_
                                                     _g191404_
                                                     _g191407_))
                                           ((and (##eq? _g191412_
                                                        'get-precedence-list:)
                                                 (##eq? _g191400_
                                                        absent-value))
                                            (_g191409_
                                             (##cdr _g191413_)
                                             (##car _g191413_)
                                             _g191401_
                                             _g191402_
                                             _g191403_))
                                           ((and (##eq? _g191412_ 'struct:)
                                                 (##eq? _g191401_
                                                        absent-value))
                                            (_g191409_
                                             (##cdr _g191413_)
                                             _g191400_
                                             (##car _g191413_)
                                             _g191402_
                                             _g191403_))
                                           ((and (##eq? _g191412_ 'eq:)
                                                 (##eq? _g191402_
                                                        absent-value))
                                            (_g191409_
                                             (##cdr _g191413_)
                                             _g191400_
                                             _g191401_
                                             (##car _g191413_)
                                             _g191403_))
                                           ((and (##eq? _g191412_ 'get-name:)
                                                 (##eq? _g191403_
                                                        absent-value))
                                            (_g191409_
                                             (##cdr _g191413_)
                                             _g191400_
                                             _g191401_
                                             _g191402_
                                             (##car _g191413_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g191405_
                                                     _g191404_
                                                     _g191407_))))
                                   (if _g191411_
                                       (begin
                                         (##set-cdr! _g191411_ '())
                                         (##apply c4-linearize__%
                                                  #f
                                                  _g191400_
                                                  _g191401_
                                                  _g191402_
                                                  _g191403_
                                                  _g191407_))
                                       (c4-linearize__%
                                        #f
                                        _g191400_
                                        _g191401_
                                        _g191402_
                                        _g191403_)))))
                            ((or (##eq? (##car _g191410_) '#!key)
                                 (##eq? (##car _g191410_) '#!rest))
                             (##apply keyword-dispatch
                                      _g191405_
                                      _g191404_
                                      _g191407_))
                            (else (_g191408_ (##cdr _g191410_) _g191410_))))
                    (##apply c4-linearize__%
                             _g191405_
                             (symbolic-table-ref
                              _g191405_
                              'get-precedence-list:
                              absent-value)
                             (symbolic-table-ref
                              _g191405_
                              'struct:
                              absent-value)
                             (symbolic-table-ref _g191405_ 'eq: absent-value)
                             (symbolic-table-ref
                              _g191405_
                              'get-name:
                              absent-value)
                             (if (##eq? _g191407_ '#!missing-argument)
                                 _g191406_
                                 (##cons _g191407_ _g191406_)))))))
      _g191404_))
  (define c4-linearize
    (lambda _%$%args191267191298%_
      (c4-linearize__@
       '#(#f get-name: struct: get-precedence-list: #f eq:)
       _%$%args191267191298%_)))
  (define c4-linearize*__%
    (lambda (_%@@keywords190488%_
             _%$%get-precedence-list190481190489%_
             _%$%suffix?190482190490%_
             _%$%super-suffix190483190491%_
             _%$%eq190484190492%_
             _%$%get-name190485190493%_
             _%head190494%_
             _%parents190495%_)
      (let* ((_%get-precedence-list190497%_
              (if (eq? _%$%get-precedence-list190481190489%_ absent-value)
                  (error '"Missing required keyword argument"
                         'get-precedence-list:)
                  _%$%get-precedence-list190481190489%_))
             (_%suffix?190499%_
              (if (eq? _%$%suffix?190482190490%_ absent-value)
                  (error '"Missing required keyword argument" 'suffix:)
                  _%$%suffix?190482190490%_))
             (_%super-suffix190519%_
              (if (eq? _%$%super-suffix190483190491%_ absent-value)
                  (lambda (_%x190501%_)
                    (let* ((_%pred190510%_ _%suffix?190499%_)
                           (_%lst190513%_
                            (cdr (_%get-precedence-list190497%_ _%x190501%_))))
                      (if (procedure? _%pred190510%_)
                          (let ()
                            (##fast-call __find _%pred190510%_ _%lst190513%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/c3
                               'contract:
                               'procedure?
                               'value:
                               _%pred190510%_))
                            '#!void))))
                  _%$%super-suffix190483190491%_))
             (_%eq190521%_
              (if (eq? _%$%eq190484190492%_ absent-value)
                  eq?
                  _%$%eq190484190492%_))
             (_%get-name190523%_
              (if (eq? _%$%get-name190485190493%_ absent-value)
                  identity
                  _%$%get-name190485190493%_)))
        (set! _%parents190495%_
              (let () (##fast-call remove-nulls! _%parents190495%_)))
        (if (null? _%parents190495%_)
            (values _%head190494%_ '#f)
            (if (and (null? (cdr _%parents190495%_))
                     (null? (cdar _%parents190495%_)))
                (let* ((_%parent190528%_ (caar _%parents190495%_))
                       (_%pl190530%_
                        (_%get-precedence-list190497%_ _%parent190528%_)))
                  (values (append _%head190494%_ _%pl190530%_)
                          (if (_%suffix?190499%_ _%parent190528%_)
                              _%parent190528%_
                              (_%super-suffix190519%_ _%parent190528%_))))
                (let ((_%rcandidates190534%_ '())
                      (_%suffix190535%_ '#f)
                      (_%suffix-tail190542%_ '()))
                  (letrec* ((_g191414_
                             (let ((_g191415_
                                    (if (eq? _%eq190521%_ eq?)
                                        (values (lambda ()
                                                  (make-table 'test: eq?))
                                                table-ref
                                                table-set!
                                                table-set!
                                                table->list)
                                        (if (eq? _%eq190521%_ eqv?)
                                            (values (lambda ()
                                                      (make-table 'test: eqv?))
                                                    table-ref
                                                    table-set!
                                                    table-set!
                                                    table->list)
                                            (if (eq? _%eq190521%_ equal?)
                                                (values (lambda ()
                                                          (make-table
                                                           'test:
                                                           equal?))
                                                        table-ref
                                                        table-set!
                                                        table-set!
                                                        table->list)
                                                (values (lambda ()
                                                          (letrec* ((_%this191178%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons '#f '())))
                    (##set-car! _%this191178%_ _%this191178%_)
                    _%this191178%_))
                (lambda (_%tab191183%_ _%key191184%_ _%default191185%_)
                  (let ((_%$e191187%_
                         (assoc _%key191184%_
                                (cdr _%tab191183%_)
                                _%eq190521%_)))
                    (if _%$e191187%_ (##cdr _%$e191187%_) _%default191185%_)))
                (lambda (_%tab191191%_ _%key191192%_ _%value191193%_)
                  (let ((_%$e191195%_
                         (assoc _%key191192%_
                                (cdr _%tab191191%_)
                                _%eq190521%_)))
                    (if _%$e191195%_
                        (let ((_%entry191198%_ _%$e191195%_))
                          (##set-cdr! _%entry191198%_ _%value191193%_))
                        (let ((_%tail191201%_
                               (cons (cons _%key191192%_ _%value191193%_)
                                     '())))
                          (set-cdr! (car _%tab191191%_) _%tail191201%_)
                          (set-car! _%tab191191%_ _%tail191201%_)))))
                (lambda (_%tab191203%_ _%key191204%_)
                  (let _%lp191206%_ ((_%prev191208%_ _%tab191203%_)
                                     (_%rest191209%_ (cdr _%tab191203%_)))
                    (let* ((_%$%rest191210191219%_ _%rest191209%_)
                           (_%$%E191213191223%_
                            (lambda ()
                              (error '"No clause matching"
                                     _%$%rest191210191219%_
                                     '([])
                                     '([entry . tail]))
                              '#!void)))
                      (let ((_%$%K191217191246%_ (lambda () '#!void))
                            (_%$%K191214191230%_
                             (lambda (_%tail191227%_ _%entry191228%_)
                               (if (_%eq190521%_
                                    _%key191204%_
                                    (car _%entry191228%_))
                                   (begin
                                     (set-cdr! _%prev191208%_ _%tail191227%_)
                                     (if (null? _%tail191227%_)
                                         (set-car!
                                          _%tab191203%_
                                          _%prev191208%_)
                                         '#!void))
                                   (let ()
                                     (declare (not safe))
                                     (_%lp191206%_
                                      _%rest191209%_
                                      _%tail191227%_))))))
                        (let ((_%$%try-match191212191242%_
                               (lambda ()
                                 (if (pair? _%$%rest191210191219%_)
                                     (let ((_%$%tl191216191235%_
                                            (##cdr _%$%rest191210191219%_))
                                           (_%$%hd191215191233%_
                                            (##car _%$%rest191210191219%_)))
                                       (let ((_%entry191238%_
                                              _%$%hd191215191233%_)
                                             (_%tail191240%_
                                              _%$%tl191216191235%_))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K191214191230%_
                                            _%tail191240%_
                                            _%entry191238%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E191213191223%_))))))
                          (if (null? _%$%rest191210191219%_)
                              '#!void
                              (let ()
                                (declare (not safe))
                                (_%$%try-match191212191242%_))))))))
                cdr))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               #!void
                               _g191415_))
                            (_%make-tab190544%_ (##values-ref _g191414_ 0))
                            (_%tab-ref190545%_ (##values-ref _g191414_ 1))
                            (_%tab-set!190546%_ (##values-ref _g191414_ 2))
                            (_%tab-remove!190547%_ (##values-ref _g191414_ 3))
                            (_%tab->list190548%_ (##values-ref _g191414_ 4))
                            (_%get-names190549%_
                             (lambda (_%lst191168%_)
                               (map _%get-name190523%_ _%lst191168%_)))
                            (_%err190550%_
                             (lambda _%a191140%_
                               (apply error
                                      '"Inconsistent precedence graph"
                                      'head:
                                      (let ()
                                        (declare (not safe))
                                        (_%get-names190549%_ _%head190494%_))
                                      'parents:
                                      (map _%get-names190549%_
                                           _%parents190495%_)
                                      'precedence-lists:
                                      (map _%get-names190549%_
                                           (map _%get-precedence-list190497%_
                                                (let* ((_%f191156%_ append)
                                                       (_%iv191159%_ '())
                                                       (_%lst191162%_
                                                        _%parents190495%_))
                                                  (##fast-call
                                                   __foldl__case0
                                                   _%f191156%_
                                                   _%iv191159%_
                                                   _%lst191162%_))))
                                      'common-suffix-tail:
                                      (let ()
                                        (declare (not safe))
                                        (_%get-names190549%_
                                         _%suffix-tail190542%_))
                                      'rcandidates:
                                      (map _%get-names190549%_
                                           _%rcandidates190534%_)
                                      _%a191140%_)))
                            (_%super-suffix?190552%_
                             (lambda (_%s1191127%_ _%s2191128%_)
                               (let ((_%$e191130%_ (not _%s2191128%_)))
                                 (if _%$e191130%_
                                     _%$e191130%_
                                     (let _%loop191133%_ ((_%s191135%_
                                                           _%s1191127%_))
                                       (if _%s191135%_
                                           (let ((_%$e191137%_
                                                  (_%eq190521%_
                                                   _%s191135%_
                                                   _%s2191128%_)))
                                             (if _%$e191137%_
                                                 _%$e191137%_
                                                 (let ((__tmp191416
                                                        (_%super-suffix190519%_
                                                         _%s191135%_)))
                                                   (declare (not safe))
                                                   (_%loop191133%_
                                                    __tmp191416))))
                                           '#f))))))
                            (_%merge-suffix190553%_
                             (lambda (_%s1191111%_ _%s2191112%_)
                               (if _%s2191112%_
                                   (if _%s1191111%_
                                       (let _%loop191117%_ ((_%t1191119%_
                                                             _%s1191111%_)
                                                            (_%t2191120%_
                                                             _%s2191112%_))
                                         (if _%t1191119%_
                                             (if _%t2191120%_
                                                 (if (_%eq190521%_
                                                      _%t1191119%_
                                                      _%s2191112%_)
                                                     _%s1191111%_
                                                     (if (_%eq190521%_
                                                          _%t2191120%_
                                                          _%s1191111%_)
                                                         _%s2191112%_
                                                         (let ((__tmp191418
                                                                (_%super-suffix190519%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%t1191119%_))
                       (__tmp191417 (_%super-suffix190519%_ _%t2191120%_)))
                   (declare (not safe))
                   (_%loop191117%_ __tmp191418 __tmp191417))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (_%super-suffix?190552%_
                                                        _%t1191119%_
                                                        _%s2191112%_))
                                                     _%s1191111%_
                                                     (let ((__tmp191419
                                                            (cons (_%get-name190523%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%s1191111%_)
                          (cons (_%get-name190523%_ _%s2191112%_) '()))))
               (declare (not safe))
               (_%err190550%_ 'suffix-incompatibility: __tmp191419))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (if (let ()
                                                   (declare (not safe))
                                                   (_%super-suffix?190552%_
                                                    _%t2191120%_
                                                    _%s1191111%_))
                                                 _%s2191112%_
                                                 (let ((__tmp191420
                                                        (cons (_%get-name190523%_
                                                               _%s1191111%_)
                                                              (cons (_%get-name190523%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%s2191112%_)
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%err190550%_
                                                    'suffix-incompatibility:
                                                    __tmp191420)))))
                                       _%s2191112%_)
                                   _%s1191111%_)))
                            (_%ancestor-counts190554%_
                             (let ()
                               (declare (not safe))
                               (_%make-tab190544%_)))
                            (_%get-ancestor-count190555%_
                             (lambda (_%c191109%_)
                               (let ()
                                 (declare (not safe))
                                 (_%tab-ref190545%_
                                  _%ancestor-counts190554%_
                                  _%c191109%_
                                  '0))))
                            (_%increment-ancestor-count190556%_
                             (lambda (_%c191093%_)
                               (let ((__tmp191421
                                      (let* ((_%x191095%_
                                              (let ()
                                                (declare (not safe))
                                                (_%get-ancestor-count190555%_
                                                 _%c191093%_)))
                                             (_%x191102%_
                                              (let ((_%val191099%_
                                                     _%x191095%_))
                                                (if (number? _%val191099%_)
                                                    _%val191099%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (raise-contract-violation-error
                                                         '"contract violation"
                                                         'context:
                                                         'gerbil/runtime/c3
                                                         'contract:
                                                         '(number? val)
                                                         'value:
                                                         _%val191099%_))
                                                      '#!void)))))
                                        (##fast-call __1+ _%x191102%_))))
                                 (declare (not safe))
                                 (_%tab-set!190546%_
                                  _%ancestor-counts190554%_
                                  _%c191093%_
                                  __tmp191421))))
                            (_%decrement-ancestor-count190557%_
                             (lambda (_%c191074%_)
                               (let ((_%count191090%_
                                      (let* ((_%x191076%_
                                              (let ()
                                                (declare (not safe))
                                                (_%get-ancestor-count190555%_
                                                 _%c191074%_)))
                                             (_%x191083%_
                                              (let ((_%val191080%_
                                                     _%x191076%_))
                                                (if (number? _%val191080%_)
                                                    _%val191080%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (raise-contract-violation-error
                                                         '"contract violation"
                                                         'context:
                                                         'gerbil/runtime/c3
                                                         'contract:
                                                         '(number? val)
                                                         'value:
                                                         _%val191080%_))
                                                      '#!void)))))
                                        (##fast-call __1- _%x191083%_))))
                                 (if (= '0 _%count191090%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%tab-remove!190547%_
                                        _%ancestor-counts190554%_
                                        _%c191074%_))
                                     (let ()
                                       (declare (not safe))
                                       (_%tab-set!190546%_
                                        _%ancestor-counts190554%_
                                        _%c191074%_
                                        _%count191090%_))))))
                            (_g191422_
                             (let ((_g191423_
                                    (for-each
                                     (lambda (_%parent-list190559%_)
                                       (for-each
                                        (lambda (_%parent190561%_)
                                          (if (zero? (let ()
                                                       (declare (not safe))
                                                       (_%get-ancestor-count190555%_
                                                        _%parent190561%_)))
                                              (let _%loop190563%_ ((_%al190565%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (_%get-precedence-list190497%_ _%parent190561%_))
                           (_%r190566%_ '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (letrec ((_%done190568%_
                                                          (lambda ()
                                                            (if (null? _%r190566%_)
                                                                '#!void
                                                                (set! _%rcandidates190534%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%r190566%_ _%rcandidates190534%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%$%al190569190578%_
                                                          _%al190565%_)
                                                         (_%$%E190572190582%_
                                                          (lambda ()
                                                            (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%al190569190578%_
                           '([])
                           '([a . ar]))
                    '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%K190576190649%_
                                                           (lambda ()
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (_%done190568%_))))
                  (_%$%K190573190633%_
                   (lambda (_%ar190586%_ _%a190587%_)
                     (if (_%suffix?190499%_ _%a190587%_)
                         (let ((_%ms190589%_
                                (let ()
                                  (declare (not safe))
                                  (_%merge-suffix190553%_
                                   _%a190587%_
                                   _%suffix190535%_))))
                           (if (and _%suffix190535%_
                                    (_%eq190521%_
                                     _%ms190589%_
                                     _%suffix190535%_))
                               '#!void
                               (begin
                                 (let _%loop2190591%_ ((_%tl190593%_
                                                        _%al190565%_))
                                   (let* ((_%$%tl190594190603%_ _%tl190593%_)
                                          (_%$%E190597190607%_
                                           (lambda ()
                                             (error '"No clause matching"
                                                    _%$%tl190594190603%_
                                                    '([])
                                                    '([t . tr]))
                                             '#!void)))
                                     (let ((_%$%K190601190630%_
                                            (lambda () '#!void))
                                           (_%$%K190598190614%_
                                            (lambda (_%tr190611%_ _%t190612%_)
                                              (if (and _%suffix190535%_
                                                       (_%eq190521%_
                                                        _%t190612%_
                                                        _%suffix190535%_))
                                                  '#!void
                                                  (begin
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%increment-ancestor-count190556%_
                                                       _%t190612%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%loop2190591%_
                                                       _%tr190611%_)))))))
                                       (let ((_%$%try-match190596190626%_
                                              (lambda ()
                                                (if (pair? _%$%tl190594190603%_)
                                                    (let ((_%$%tl190600190619%_
                                                           (##cdr _%$%tl190594190603%_))
                                                          (_%$%hd190599190617%_
                                                           (##car _%$%tl190594190603%_)))
                                                      (let ((_%t190622%_
                                                             _%$%hd190599190617%_)
                                                            (_%tr190624%_
                                                             _%$%tl190600190619%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K190598190614%_
                                                           _%tr190624%_
                                                           _%t190622%_))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E190597190607%_))))))
                                         (if (null? _%$%tl190594190603%_)
                                             '#!void
                                             (let ()
                                               (declare (not safe))
                                               (_%$%try-match190596190626%_)))))))
                                 (set! _%suffix190535%_ _%a190587%_)
                                 (set! _%suffix-tail190542%_ _%al190565%_)))
                           (let () (declare (not safe)) (_%done190568%_)))
                         (begin
                           (let ()
                             (declare (not safe))
                             (_%increment-ancestor-count190556%_ _%a190587%_))
                           (let ((__tmp191425 (cons _%a190587%_ _%r190566%_)))
                             (declare (not safe))
                             (_%loop190563%_ _%ar190586%_ __tmp191425)))))))
              (let ((_%$%try-match190571190645%_
                     (lambda ()
                       (if (pair? _%$%al190569190578%_)
                           (let ((_%$%tl190575190638%_
                                  (##cdr _%$%al190569190578%_))
                                 (_%$%hd190574190636%_
                                  (##car _%$%al190569190578%_)))
                             (let ((_%a190641%_ _%$%hd190574190636%_)
                                   (_%ar190643%_ _%$%tl190575190638%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%K190573190633%_
                                  _%ar190643%_
                                  _%a190641%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%E190572190582%_))))))
                (if (null? _%$%al190569190578%_)
                    (let () (declare (not safe)) (_%done190568%_))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match190571190645%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '#!void))
                                        _%parent-list190559%_))
                                     _%parents190495%_)))
                               #!void
                               _g191423_))
                            (_%suffix-tail-index190652%_
                             (let ()
                               (declare (not safe))
                               (_%make-tab190544%_)))
                            (_g191426_
                             (let ((_g191427_
                                    (let _%loop190654%_ ((_%i190656%_
                                                          (length _%suffix-tail190542%_))
                                                         (_%t190657%_
                                                          _%suffix-tail190542%_))
                                      (let* ((_%$%t190658190667%_ _%t190657%_)
                                             (_%$%E190661190671%_
                                              (lambda ()
                                                (error '"No clause matching"
                                                       _%$%t190658190667%_
                                                       '([])
                                                       '([a . r]))
                                                '#!void)))
                                        (let ((_%$%K190665190713%_
                                               (lambda () '#!void))
                                              (_%$%K190662190697%_
                                               (lambda (_%r190675%_
                                                        _%a190676%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%tab-set!190546%_
                                                    _%suffix-tail-index190652%_
                                                    _%a190676%_
                                                    _%i190656%_))
                                                 (let ((__tmp191429
                                                        (let* ((_%x190678%_
                                                                _%i190656%_)
                                                               (_%x190685%_
                                                                (let ((_%val190682%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%x190678%_))
                          (if (number? _%val190682%_)
                              _%val190682%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/c3
                                   'contract:
                                   '(number? val)
                                   'value:
                                   _%val190682%_))
                                '#!void)))))
                  (##fast-call __1- _%x190685%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%loop190654%_
                                                    __tmp191429
                                                    _%r190675%_)))))
                                          (let ((_%$%try-match190660190709%_
                                                 (lambda ()
                                                   (if (pair? _%$%t190658190667%_)
                                                       (let ((_%$%tl190664190702%_
                                                              (##cdr _%$%t190658190667%_))
                                                             (_%$%hd190663190700%_
                                                              (##car _%$%t190658190667%_)))
                                                         (let ((_%a190705%_
                                                                _%$%hd190663190700%_)
                                                               (_%r190707%_
                                                                _%$%tl190664190702%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K190662190697%_
                                                              _%r190707%_
                                                              _%a190705%_))))
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%$%E190661190671%_))))))
                                            (if (null? _%$%t190658190667%_)
                                                '#!void
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%try-match190660190709%_)))))))))
                               #!void
                               _g191427_))
                            (_%r-local-order190715%_
                             (let* ((_%f191065%_
                                     (lambda (_%parent-list191063%_)
                                       (if (null? (cdr _%parent-list191063%_))
                                           '#f
                                           (reverse _%parent-list191063%_))))
                                    (_%lst191068%_ _%parents190495%_))
                               (##fast-call
                                __filter-map__case0
                                _%f191065%_
                                _%lst191068%_)))
                            (_g191430_
                             (let ((_g191431_
                                    (for-each
                                     (lambda (_%cl190717%_)
                                       (for-each
                                        _%increment-ancestor-count190556%_
                                        _%cl190717%_))
                                     _%r-local-order190715%_)))
                               #!void
                               _g191431_))
                            (_g191433_
                             (let ((_g191434_
                                    (set! _%rcandidates190534%_
                                          (append _%r-local-order190715%_
                                                  _%rcandidates190534%_))))
                               #!void
                               _g191434_))
                            (_%remove-suffix-tail-and-reverse190718%_
                             (lambda (_%rcl190928%_)
                               (let _%u190930%_ ((_%cl-rhead190932%_
                                                  _%rcl190928%_)
                                                 (_%suffix-pos190933%_ '-1))
                                 (let* ((_%$%cl-rhead190934190943%_
                                         _%cl-rhead190932%_)
                                        (_%$%E190937190947%_
                                         (lambda ()
                                           (error '"No clause matching"
                                                  _%$%cl-rhead190934190943%_
                                                  '([])
                                                  '([c . clrh]))
                                           '#!void)))
                                   (let ((_%$%K190941191049%_ (lambda () '()))
                                         (_%$%K190938191033%_
                                          (lambda (_%clrh190951%_ _%c190952%_)
                                            (let ((_%p190954%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%tab-ref190545%_
                                                      _%suffix-tail-index190652%_
                                                      _%c190952%_
                                                      '#f))))
                                              (letrec ((_%err2190956%_
                                                        (lambda _%a190999%_
                                                          (##apply _%err190550%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           'reverse-candidate-list:
                           (let ()
                             (declare (not safe))
                             (_%get-names190549%_ _%rcl190928%_))
                           'suffix-tail-index:
                           (map (lambda (_%$%e191000191002%_)
                                  (let* ((_%$%$%e191000191004191011%_
                                          _%$%e191000191002%_)
                                         (_%$%E191006191015%_
                                          (lambda ()
                                            (error '"No clause matching"
                                                   _%$%$%e191000191004191011%_
                                                   '([a . i]))
                                            '#!void))
                                         (_%$%K191007191021%_
                                          (lambda (_%i191018%_ _%a191019%_)
                                            (cons (_%get-name190523%_
                                                   _%a191019%_)
                                                  _%i191018%_))))
                                    (if (pair? _%$%$%e191000191004191011%_)
                                        (let ((_%$%hd191008191024%_
                                               (##car _%$%$%e191000191004191011%_))
                                              (_%$%tl191009191026%_
                                               (##cdr _%$%$%e191000191004191011%_)))
                                          (let* ((_%a191029%_
                                                  _%$%hd191008191024%_)
                                                 (_%i191031%_
                                                  _%$%tl191009191026%_))
                                            (declare (not safe))
                                            (_%$%K191007191021%_
                                             _%i191031%_
                                             _%a191029%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E191006191015%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%tab->list190548%_
                                   _%suffix-tail-index190652%_)))
                           'c:
                           (_%get-name190523%_ _%c190952%_)
                           'p:
                           _%p190954%_
                           'suffix-pos:
                           _%suffix-pos190933%_
                           _%a190999%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if _%p190954%_
                                                    (if (> _%p190954%_
                                                           _%suffix-pos190933%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%u190930%_
                                                           _%clrh190951%_
                                                           _%p190954%_))
                                                        (let ((__tmp191436
                                                               (_%get-name190523%_
                                                                _%c190952%_)))
                                                          (declare (not safe))
                                                          (_%err2190956%_
                                                           'ancestor-out-of-order-vs-suffix-tail:
                                                           __tmp191436)))
                                                    (let ((_g191437_
                                                           (let* ((_%pred190972%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g190967190969%_)
                             (let ()
                               (declare (not safe))
                               (_%tab-ref190545%_
                                _%suffix-tail-index190652%_
                                _%$%g190967190969%_
                                '#f))))
                          (_%rhead190975%_ _%clrh190951%_)
                          (_%tail190978%_ (cons _%c190952%_ '()))
                          (_%pred190985%_
                           (let ((_%val190982%_ _%pred190972%_))
                             _%val190982%_)))
                     (##fast-call
                      __append-reverse-until
                      _%pred190985%_
                      _%rhead190975%_
                      _%tail190978%_))))
              (begin
                #!void
                (let ((_%clrh2190994%_ (##values-ref _g191437_ 0))
                      (_%h190995%_ (##values-ref _g191437_ 1)))
                  (if (null? _%clrh2190994%_)
                      _%h190995%_
                      (let ((__tmp191441
                             (let ()
                               (declare (not safe))
                               (_%get-names190549%_ _%h190995%_)))
                            (__tmp191440
                             (_%get-name190523%_ (car _%clrh2190994%_)))
                            (__tmp191438
                             (let ((__tmp191439 (reverse _%clrh2190994%_)))
                               (declare (not safe))
                               (_%get-names190549%_ __tmp191439))))
                        (declare (not safe))
                        (_%err2190956%_
                         'precedence-list-tail:
                         __tmp191441
                         'ancestor-out-of-order-vs-suffix-tail:
                         __tmp191440
                         'precedence-list-head:
                         __tmp191438))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (let ((_%$%try-match190936191045%_
                                            (lambda ()
                                              (if (pair? _%$%cl-rhead190934190943%_)
                                                  (let ((_%$%tl190940191038%_
                                                         (##cdr _%$%cl-rhead190934190943%_))
                                                        (_%$%hd190939191036%_
                                                         (##car _%$%cl-rhead190934190943%_)))
                                                    (let ((_%c191041%_
                                                           _%$%hd190939191036%_)
                                                          (_%clrh191043%_
                                                           _%$%tl190940191038%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K190938191033%_
                                                         _%clrh191043%_
                                                         _%c191041%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%E190937190947%_))))))
                                       (if (null? _%$%cl-rhead190934190943%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K190941191049%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%try-match190936191045%_)))))))))
                            (_%candidates190719%_
                             (reverse (let ((__tmp191442
                                             (map _%remove-suffix-tail-and-reverse190718%_
                                                  _%rcandidates190534%_)))
                                        (##fast-call
                                         remove-nulls!
                                         __tmp191442))))
                            (_g191443_
                             (let ((_g191444_
                                    (for-each
                                     (lambda (_%cl190721%_)
                                       (let ((__tmp191446 (car _%cl190721%_)))
                                         (declare (not safe))
                                         (_%decrement-ancestor-count190557%_
                                          __tmp191446)))
                                     _%candidates190719%_)))
                               #!void
                               _g191444_))
                            (_%c3-select-next190722%_
                             (lambda (_%tails190884%_)
                               (let _%loop190886%_ ((_%ts190888%_
                                                     _%tails190884%_))
                                 (let* ((_%$%ts190889190899%_ _%ts190888%_)
                                        (_%$%else190891190907%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (_%err190550%_
                                              'c3-select-next:
                                              'fail))))
                                        (_%$%K190893190913%_
                                         (lambda (_%rts190910%_ _%c190911%_)
                                           (if (zero? (let ()
                                                        (declare (not safe))
                                                        (_%get-ancestor-count190555%_
                                                         _%c190911%_)))
                                               _%c190911%_
                                               (let ()
                                                 (declare (not safe))
                                                 (_%loop190886%_
                                                  _%rts190910%_))))))
                                   (if (pair? _%$%ts190889190899%_)
                                       (let ((_%$%hd190894190916%_
                                              (##car _%$%ts190889190899%_))
                                             (_%$%tl190895190918%_
                                              (##cdr _%$%ts190889190899%_)))
                                         (if (pair? _%$%hd190894190916%_)
                                             (let* ((_%$%hd190896190921%_
                                                     (##car _%$%hd190894190916%_))
                                                    (_%c190924%_
                                                     _%$%hd190896190921%_)
                                                    (_%rts190926%_
                                                     _%$%tl190895190918%_))
                                               (declare (not safe))
                                               (_%$%K190893190913%_
                                                _%rts190926%_
                                                _%c190924%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else190891190907%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else190891190907%_)))))))
                            (_%remove-next!190723%_
                             (lambda (_%next190774%_ _%tails190775%_)
                               (let _%loop190777%_ ((_%t190779%_
                                                     _%tails190775%_))
                                 (let* ((_%$%t190780190795%_ _%t190779%_)
                                        (_%$%E190784190799%_
                                         (lambda ()
                                           (error '"No clause matching"
                                                  _%$%t190780190795%_
                                                  '([(and hd
                                                          [(? (cut eq next <>))
                                                           .
                                                           tl])
                                                     .
                                                     rr])
                                                  '([_ . rr])
                                                  '(_))
                                           '#!void)))
                                   (let ((_%$%K190789190861%_
                                          (lambda (_%rr190824%_
                                                   _%tl190825%_
                                                   _%hd190826%_)
                                            (let* ((_%$%tl190827190836%_
                                                    _%tl190825%_)
                                                   (_%$%E190830190840%_
                                                    (lambda ()
                                                      (error '"No clause matching"
                                                             _%$%tl190827190836%_
                                                             '([c . _])
                                                             '(_))
                                                      '#!void)))
                                              (let ((_%$%K190832190853%_
                                                     (lambda (_%c190851%_)
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%decrement-ancestor-count190557%_
                                                          _%c190851%_))))
                                                    (_%$%K190831190845%_
                                                     (lambda () '#!void)))
                                                (if (pair? _%$%tl190827190836%_)
                                                    (let* ((_%$%hd190833190856%_
                                                            (##car _%$%tl190827190836%_))
                                                           (_%c190859%_
                                                            _%$%hd190833190856%_))
                                                      (declare (not safe))
                                                      (_%decrement-ancestor-count190557%_
                                                       _%c190859%_))
                                                    '#!void)))
                                            (set-car! _%t190779%_ _%tl190825%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%loop190777%_ _%rr190824%_))))
                                         (_%$%K190786190813%_
                                          (lambda (_%rr190811%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%loop190777%_ _%rr190811%_))))
                                         (_%$%K190785190804%_
                                          (lambda () _%tails190775%_)))
                                     (if (pair? _%$%t190780190795%_)
                                         (let ((_%$%tl190791190866%_
                                                (##cdr _%$%t190780190795%_))
                                               (_%$%hd190790190864%_
                                                (##car _%$%t190780190795%_)))
                                           (if (pair? _%$%hd190790190864%_)
                                               (let ((_%$%tl190793190873%_
                                                      (##cdr _%$%hd190790190864%_))
                                                     (_%$%hd190792190871%_
                                                      (##car _%$%hd190790190864%_)))
                                                 (if (_%eq190521%_
                                                      _%next190774%_
                                                      _%$%hd190792190871%_)
                                                     (let ((_%hd190869%_
                                                            _%$%hd190790190864%_)
                                                           (_%tl190880%_
                                                            _%$%tl190793190873%_)
                                                           (_%rr190882%_
                                                            _%$%tl190791190866%_))
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%$%K190789190861%_
                                                          _%rr190882%_
                                                          _%tl190880%_
                                                          _%hd190869%_)))
                                                     (let ((_%rr190819%_
                                                            _%$%tl190791190866%_))
                                                       (declare (not safe))
                                                       (_%loop190777%_
                                                        _%rr190819%_))))
                                               (let ((_%rr190819%_
                                                      _%$%tl190791190866%_))
                                                 (declare (not safe))
                                                 (_%loop190777%_
                                                  _%rr190819%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K190785190804%_))))))))
                            (_%precedence-list190724%_
                             (let _%c3loop190726%_ ((_%rhead190728%_
                                                     (reverse _%head190494%_))
                                                    (_%tails190729%_
                                                     _%candidates190719%_))
                               (let* ((_%$%tails190730190740%_ _%tails190729%_)
                                      (_%$%else190733190751%_
                                       (lambda ()
                                         (let ((_%next190748%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%c3-select-next190722%_
                                                   _%tails190729%_))))
                                           (let ((__tmp191449
                                                  (cons _%next190748%_
                                                        _%rhead190728%_))
                                                 (__tmp191447
                                                  (let ((__tmp191448
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%remove-next!190723%_
                                                            _%next190748%_
                                                            _%tails190729%_))))
                                                    (##fast-call
                                                     remove-nulls!
                                                     __tmp191448))))
                                             (declare (not safe))
                                             (_%c3loop190726%_
                                              __tmp191449
                                              __tmp191447))))))
                                 (let ((_%$%K190738190771%_
                                        (lambda ()
                                          (append-reverse
                                           _%rhead190728%_
                                           _%suffix-tail190542%_)))
                                       (_%$%K190735190757%_
                                        (lambda (_%tail190755%_)
                                          (append-reverse
                                           _%rhead190728%_
                                           (append _%tail190755%_
                                                   _%suffix-tail190542%_)))))
                                   (let ((_%$%try-match190732190767%_
                                          (lambda ()
                                            (if (pair? _%$%tails190730190740%_)
                                                (let ((_%$%tl190737190762%_
                                                       (##cdr _%$%tails190730190740%_))
                                                      (_%$%hd190736190760%_
                                                       (##car _%$%tails190730190740%_)))
                                                  (if (null? _%$%tl190737190762%_)
                                                      (let ((_%tail190765%_
                                                             _%$%hd190736190760%_))
                                                        (declare (not safe))
                                                        (_%$%K190735190757%_
                                                         _%tail190765%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%else190733190751%_))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else190733190751%_))))))
                                     (if (null? _%$%tails190730190740%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K190738190771%_))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%try-match190732190767%_)))))))))
                    (values _%precedence-list190724%_ _%suffix190535%_))))))))
  (define c4-linearize*__@
    (letrec ((_g191455_
              (lambda (_g191456_
                       #!optional
                       (_g191458_ '#!missing-argument)
                       #!rest
                       _g191457_)
                (if (##vector? _g191456_)
                    (let _g191459_ ((_g191461_ _g191458_) (_g191462_ #f))
                      (cond ((##not (##pair? _g191461_))
                             (##apply c4-linearize*__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g191458_))
                            ((##keyword? (##car _g191461_))
                             (let _g191460_ ((_g191461_ _g191461_)
                                             (_g191450_ absent-value)
                                             (_g191451_ absent-value)
                                             (_g191452_ absent-value)
                                             (_g191453_ absent-value)
                                             (_g191454_ absent-value))
                               (if (##pair? _g191461_)
                                   (let ((_g191463_ (##car _g191461_))
                                         (_g191464_ (##cdr _g191461_)))
                                     (cond ((##not (##pair? _g191464_))
                                            (##apply keyword-dispatch
                                                     _g191456_
                                                     _g191455_
                                                     _g191458_))
                                           ((and (##eq? _g191463_
                                                        'get-precedence-list:)
                                                 (##eq? _g191450_
                                                        absent-value))
                                            (_g191460_
                                             (##cdr _g191464_)
                                             (##car _g191464_)
                                             _g191451_
                                             _g191452_
                                             _g191453_
                                             _g191454_))
                                           ((and (##eq? _g191463_ 'suffix:)
                                                 (##eq? _g191451_
                                                        absent-value))
                                            (_g191460_
                                             (##cdr _g191464_)
                                             _g191450_
                                             (##car _g191464_)
                                             _g191452_
                                             _g191453_
                                             _g191454_))
                                           ((and (##eq? _g191463_
                                                        'super-suffix:)
                                                 (##eq? _g191452_
                                                        absent-value))
                                            (_g191460_
                                             (##cdr _g191464_)
                                             _g191450_
                                             _g191451_
                                             (##car _g191464_)
                                             _g191453_
                                             _g191454_))
                                           ((and (##eq? _g191463_ 'eq:)
                                                 (##eq? _g191453_
                                                        absent-value))
                                            (_g191460_
                                             (##cdr _g191464_)
                                             _g191450_
                                             _g191451_
                                             _g191452_
                                             (##car _g191464_)
                                             _g191454_))
                                           ((and (##eq? _g191463_ 'get-name:)
                                                 (##eq? _g191454_
                                                        absent-value))
                                            (_g191460_
                                             (##cdr _g191464_)
                                             _g191450_
                                             _g191451_
                                             _g191452_
                                             _g191453_
                                             (##car _g191464_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g191456_
                                                     _g191455_
                                                     _g191458_))))
                                   (if _g191462_
                                       (begin
                                         (##set-cdr! _g191462_ '())
                                         (##apply c4-linearize*__%
                                                  #f
                                                  _g191450_
                                                  _g191451_
                                                  _g191452_
                                                  _g191453_
                                                  _g191454_
                                                  _g191458_))
                                       (c4-linearize*__%
                                        #f
                                        _g191450_
                                        _g191451_
                                        _g191452_
                                        _g191453_
                                        _g191454_)))))
                            ((or (##eq? (##car _g191461_) '#!key)
                                 (##eq? (##car _g191461_) '#!rest))
                             (##apply keyword-dispatch
                                      _g191456_
                                      _g191455_
                                      _g191458_))
                            (else (_g191459_ (##cdr _g191461_) _g191461_))))
                    (##apply c4-linearize*__%
                             _g191456_
                             (symbolic-table-ref
                              _g191456_
                              'get-precedence-list:
                              absent-value)
                             (symbolic-table-ref
                              _g191456_
                              'suffix:
                              absent-value)
                             (symbolic-table-ref
                              _g191456_
                              'super-suffix:
                              absent-value)
                             (symbolic-table-ref _g191456_ 'eq: absent-value)
                             (symbolic-table-ref
                              _g191456_
                              'get-name:
                              absent-value)
                             (if (##eq? _g191458_ '#!missing-argument)
                                 _g191457_
                                 (##cons _g191458_ _g191457_)))))))
      _g191455_))
  (define c4-linearize*
    (lambda _%$%args190486191259%_
      (c4-linearize*__@
       '#(#f
          #f
          super-suffix:
          eq:
          suffix:
          #f
          #f
          get-precedence-list:
          #f
          get-name:)
       _%$%args190486191259%_)))
  (define c4-compute-class-slots
    (lambda (_%precedence-list190438%_
             _%direct-slot-list190439%_
             _%mixin-slot-names190440%_
             _%result190441%_)
      (let* ((_%next-slot190443%_ '1)
             (_%slot-table190445%_
              (let () (##fast-call make-symbolic-table__% '#f '0)))
             (_%r-slots190447%_ (cons 'class '()))
             (_%process-slot190469%_
              (lambda (_%slot190449%_)
                (if (symbol? _%slot190449%_)
                    '#!void
                    (error '"invalid slot name" _%slot190449%_))
                (if (eq? (let ()
                           (##fast-call
                            symbolic-table-ref
                            _%slot-table190445%_
                            _%slot190449%_
                            absent-value))
                         absent-value)
                    (begin
                      (let ()
                        (##fast-call
                         symbolic-table-set!
                         _%slot-table190445%_
                         _%slot190449%_
                         _%next-slot190443%_))
                      (let ((__tmp191465
                             (let* ((_%sym190451%_ _%slot190449%_)
                                    (_%sym190458%_
                                     (let ((_%val190455%_ _%sym190451%_))
                                       (if (symbol? _%val190455%_)
                                           _%val190455%_
                                           (begin
                                             (let ()
                                               (declare (not safe))
                                               (raise-contract-violation-error
                                                '"contract violation"
                                                'context:
                                                'gerbil/runtime/c3
                                                'contract:
                                                '(symbol? val)
                                                'value:
                                                _%val190455%_))
                                             '#!void)))))
                               (##fast-call __symbol->keyword _%sym190458%_))))
                        (##fast-call
                         symbolic-table-set!
                         _%slot-table190445%_
                         __tmp191465
                         _%next-slot190443%_))
                      (set! _%r-slots190447%_
                            (cons _%slot190449%_ _%r-slots190447%_))
                      (set! _%next-slot190443%_
                            (##fx+ _%next-slot190443%_ '1)))
                    '#!void)))
             (_%process-slots190475%_
              (lambda (_%$%g190470190472%_)
                (for-each _%process-slot190469%_ _%$%g190470190472%_))))
        (for-each
         (lambda (_%mixin190478%_)
           (let ((__tmp191466 (_%mixin-slot-names190440%_ _%mixin190478%_)))
             (declare (not safe))
             (_%process-slots190475%_ __tmp191466)))
         (reverse _%precedence-list190438%_))
        (let ()
          (declare (not safe))
          (_%process-slots190475%_ _%direct-slot-list190439%_))
        (_%result190441%_
         (reverse! _%r-slots190447%_)
         _%slot-table190445%_)))))
