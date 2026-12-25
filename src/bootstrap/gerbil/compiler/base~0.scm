(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#__DEBUG-COMPILE
    (if (string? __DEBUG) (##string-contains __DEBUG '"compilation") '#f))
  (define gxc#current-compile-symbol-table (make-parameter '#f))
  (define gxc#current-compile-runtime-sections (make-parameter '#f))
  (define gxc#current-compile-keyword-entries (make-parameter '#f))
  (define gxc#current-compile-runtime-names (make-parameter '#f))
  (define gxc#current-compile-output-dir (make-parameter '#f))
  (define gxc#current-compile-invoke-gsc (make-parameter '#f))
  (define gxc#current-compile-gsc-options (make-parameter '#f))
  (define gxc#current-compile-keep-scm (make-parameter '#f))
  (define gxc#current-compile-verbose
    (make-parameter
     (let ((_%$%verbosity261106261108%_
            (##getenv '"GERBIL_BUILD_VERBOSE" '#f)))
       (if _%$%verbosity261106261108%_
           (let* ((_%verbosity261110%_ _%$%verbosity261106261108%_)
                  (_%$e261112%_ (string->number _%verbosity261110%_)))
             (if _%$e261112%_ _%$e261112%_ _%verbosity261110%_))
           '#f))))
  (define gxc#current-compile-optimize (make-parameter '#f))
  (define gxc#current-compile-fast-call
    (make-parameter
     (not (equal? (##getenv '"GERBIL_BUILD_NO_FAST_CALL" '#f) '"1"))))
  (define gxc#native-fixnum-bounds (cons (##least-fixnum) (##greatest-fixnum)))
  (define gxc#portable-fixnum-bounds
    (let ((_%max261105%_ (macro-max-fixnum32)))
      (cons (fxnot _%max261105%_) _%max261105%_)))
  (define gxc#current-compile-fixnum-bounds
    (make-parameter gxc#native-fixnum-bounds))
  (define gxc#compile-target-fixnum?
    (lambda (_%n261101%_)
      (let ((_%bounds261103%_
             (let ()
               (declare (not safe))
               (gxc#current-compile-fixnum-bounds))))
        (if (exact-integer? _%n261101%_)
            (<= (car _%bounds261103%_) _%n261101%_ (cdr _%bounds261103%_))
            '#f))))
  (define gxc#current-compile-debug (make-parameter '#f))
  (define gxc#current-compile-static (make-parameter '#f))
  (define gxc#current-compile-timestamp (make-parameter '#f))
  (define gxc#current-compile-decls (make-parameter '#f))
  (define gxc#current-compile-context (make-parameter '#f))
  (define gxc#current-compile-parallel (make-parameter '#f))
  (define gxc#current-compile-lift (make-parameter '#f))
  (define gxc#current-compile-marks (make-parameter '#f))
  (define gxc#current-compile-identifiers (make-parameter '#f))
  (define gxc#current-compile-boolean-context (make-parameter '#f))
  (define gxc#make-bound-identifier-table
    (lambda ()
      (letrec ((_%hash-e261097%_
                (lambda (_%id261099%_)
                  (symbol-hash (let () (##fast-call gx#stx-e _%id261099%_))))))
        (let ()
          (##fast-call
           make-hash-table__%
           '#f
           absent-value
           absent-value
           gx#bound-identifier=?
           _%hash-e261097%_
           absent-value
           absent-value
           absent-value)))))
  (define gxc#current-compile-local-env (make-parameter '()))
  (define gxc#symbol-table::t
    (let ((__tmp261242 (list)) (__tmp261241 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#symbol-table::t
       'symbol-table
       __tmp261242
       '(gensyms bindings resolutions phase-resolutions)
       __tmp261241
       ':init!)))
  (define gxc#symbol-table?
    (let () (##fast-call __make-class-predicate gxc#symbol-table::t)))
  (define gxc#make-symbol-table
    (lambda _%$args261093%_
      (##apply make-instance gxc#symbol-table::t _%$args261093%_)))
  (define gxc#symbol-table-gensyms
    (let ()
      (##fast-call __make-class-slot-accessor gxc#symbol-table::t 'gensyms)))
  (define gxc#symbol-table-bindings
    (let ()
      (##fast-call __make-class-slot-accessor gxc#symbol-table::t 'bindings)))
  (define gxc#symbol-table-resolutions
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#symbol-table::t
       'resolutions)))
  (define gxc#symbol-table-phase-resolutions
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#symbol-table::t
       'phase-resolutions)))
  (define gxc#symbol-table-unchecked-gensyms-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#symbol-table::t 'gensyms)))
  (define gxc#symbol-table-unchecked-bindings-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#symbol-table::t 'bindings)))
  (define gxc#symbol-table-resolutions-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#symbol-table::t
       'resolutions)))
  (define gxc#symbol-table-unchecked-phase-resolutions-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#symbol-table::t
       'phase-resolutions)))
  (define gxc#&symbol-table-gensyms
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#symbol-table::t
       'gensyms)))
  (define gxc#&symbol-table-bindings
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#symbol-table::t
       'bindings)))
  (define gxc#&symbol-table-resolutions
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#symbol-table::t
       'resolutions)))
  (define gxc#&symbol-table-phase-resolutions
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#symbol-table::t
       'phase-resolutions)))
  (define gxc#&symbol-table-unchecked-gensyms-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#symbol-table::t
       'gensyms)))
  (define gxc#&symbol-table-unchecked-bindings-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#symbol-table::t
       'bindings)))
  (define gxc#&symbol-table-resolutions-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#symbol-table::t
       'resolutions)))
  (define gxc#&symbol-table-unchecked-phase-resolutions-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#symbol-table::t
       'phase-resolutions)))
  (define gxc#__symbol-table-gensyms-set!
    (lambda (_%$obj261068%_ _%gensyms261069%_)
      (let* ((_%$obj261078%_ _%$obj261068%_)
             (_%gensyms261083%_ _%gensyms261069%_))
        (##unchecked-structure-set!
         _%$obj261078%_
         _%gensyms261083%_
         '1
         '#f
         '#f))))
  (define gxc#symbol-table-gensyms-set!
    (lambda (_%$obj261039%_ _%gensyms261040%_)
      (let* ((_%$obj261053%_
              (let ((_%val261050%_ _%$obj261039%_))
                (if (##structure-instance-of?
                     _%val261050%_
                     'gxc#symbol-table::t)
                    _%val261050%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(symbol-table? val)
                         'value:
                         _%val261050%_))
                      '#!void))))
             (_%gensyms261058%_
              (let ((_g261226_ _%gensyms261040%_))
                (if (##structure-direct-instance-of? _g261226_ 'HashTable::t)
                    _g261226_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g261226_))))))
        (gxc#__symbol-table-gensyms-set! _%$obj261053%_ _%gensyms261058%_))))
  (define gxc#__symbol-table-bindings-set!
    (lambda (_%$obj261014%_ _%bindings261015%_)
      (let* ((_%$obj261024%_ _%$obj261014%_)
             (_%bindings261029%_ _%bindings261015%_))
        (##unchecked-structure-set!
         _%$obj261024%_
         _%bindings261029%_
         '2
         '#f
         '#f))))
  (define gxc#symbol-table-bindings-set!
    (lambda (_%$obj260985%_ _%bindings260986%_)
      (let* ((_%$obj260999%_
              (let ((_%val260996%_ _%$obj260985%_))
                (if (##structure-instance-of?
                     _%val260996%_
                     'gxc#symbol-table::t)
                    _%val260996%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(symbol-table? val)
                         'value:
                         _%val260996%_))
                      '#!void))))
             (_%bindings261004%_
              (let ((_g261227_ _%bindings260986%_))
                (if (##structure-direct-instance-of? _g261227_ 'HashTable::t)
                    _g261227_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g261227_))))))
        (gxc#__symbol-table-bindings-set! _%$obj260999%_ _%bindings261004%_))))
  (define gxc#__symbol-table-phase-resolutions-set!
    (lambda (_%$obj260960%_ _%phase-resolutions260961%_)
      (let* ((_%$obj260970%_ _%$obj260960%_)
             (_%phase-resolutions260975%_ _%phase-resolutions260961%_))
        (##unchecked-structure-set!
         _%$obj260970%_
         _%phase-resolutions260975%_
         '4
         '#f
         '#f))))
  (define gxc#symbol-table-phase-resolutions-set!
    (lambda (_%$obj260930%_ _%phase-resolutions260932%_)
      (let* ((_%$obj260945%_
              (let ((_%val260942%_ _%$obj260930%_))
                (if (##structure-instance-of?
                     _%val260942%_
                     'gxc#symbol-table::t)
                    _%val260942%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(symbol-table? val)
                         'value:
                         _%val260942%_))
                      '#!void))))
             (_%phase-resolutions260950%_
              (let ((_g261228_ _%phase-resolutions260932%_))
                (if (##structure-direct-instance-of? _g261228_ 'HashTable::t)
                    _g261228_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g261228_))))))
        (gxc#__symbol-table-phase-resolutions-set!
         _%$obj260945%_
         _%phase-resolutions260950%_))))
  (define gxc#symbol-table:::init!
    (lambda (_%self260845%_)
      (let ((_%self260855%_ _%self260845%_))
        (let* ((_%$obj260868%_ _%self260855%_)
               (_%gensyms260871%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj260878%_
                (let ((_%val260875%_ _%$obj260868%_)) _%val260875%_))
               (_%gensyms260886%_ _%gensyms260871%_))
          (##unchecked-structure-set!
           _%$obj260878%_
           _%gensyms260886%_
           '1
           '#f
           '#f))
        (let* ((_%$obj260890%_ _%self260855%_)
               (_%bindings260893%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj260900%_
                (let ((_%val260897%_ _%$obj260890%_)) _%val260897%_))
               (_%bindings260906%_ _%bindings260893%_))
          (##unchecked-structure-set!
           _%$obj260900%_
           _%bindings260906%_
           '2
           '#f
           '#f))
        (##unchecked-structure-set!
         _%self260855%_
         (gxc#compile-make-resolution-table)
         '3
         '#f
         '#f)
        (let* ((_%$obj260910%_ _%self260855%_)
               (_%phase-resolutions260913%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj260920%_
                (let ((_%val260917%_ _%$obj260910%_)) _%val260917%_))
               (_%phase-resolutions260926%_ _%phase-resolutions260913%_))
          (##unchecked-structure-set!
           _%$obj260920%_
           _%phase-resolutions260926%_
           '4
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#symbol-table::t
     ':init!
     gxc#symbol-table:::init!
     '#f))
  (define gxc#raise-compile-error
    (lambda (_%message260714%_ _%stx260715%_ . _%details260716%_)
      (let ((_%ctx260721%_
             (let ((_%$e260718%_
                    (let ()
                      (declare (not safe))
                      (gxc#current-compile-context))))
               (if _%$e260718%_ _%$e260718%_ '(compile)))))
        (##apply gx#raise-syntax-error
                 _%ctx260721%_
                 _%message260714%_
                 _%stx260715%_
                 _%details260716%_))))
  (define gxc#current-compile-warnings-as-errors (make-parameter '#f))
  (define gxc#compiler-warning-groups
    '((specializer . #t)
      (traversal . #t)
      (constructor . #t)
      (fixpoint . #t)
      (inference . #t)))
  (define gxc#current-compile-warning-groups
    (make-parameter gxc#compiler-warning-groups))
  (define gxc#compiler-warning-option
    (lambda (_%flag260705%_)
      (let* ((_%disable?260707%_ (string-prefix? '"-Wno-" _%flag260705%_))
             (_%start260709%_ (if _%disable?260707%_ '5 '2))
             (_%group260711%_
              (##string->symbol
               (substring
                _%flag260705%_
                _%start260709%_
                (string-length _%flag260705%_)))))
        (if (assq _%group260711%_ gxc#compiler-warning-groups)
            '#!void
            (let ()
              (declare (not safe))
              (error '"Unknown compiler warning group" _%flag260705%_)))
        (cons _%group260711%_ (not _%disable?260707%_)))))
  (define gxc#current-module-pragmas (make-parameter '#f))
  (define gxc#current-body-pragmas (make-parameter '()))
  (define gxc#warning-setting
    (lambda (_%group260649%_)
      (let ((_%$e260651%_
             (assq _%group260649%_
                   (let () (declare (not safe)) (gxc#current-body-pragmas)))))
        (if _%$e260651%_
            (##cdr _%$e260651%_)
            (let ((_%$e260700%_
                   (let ((_%$%modules260653260655%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-module-pragmas))))
                     (if _%$%modules260653260655%_
                         (let* ((_%modules260657%_ _%$%modules260653260655%_)
                                (_%$%settings260658260695%_
                                 (let* ((_%h260669%_ _%modules260657%_)
                                        (_%key260672%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#current-expander-context))))
                                   (if (##structure-instance-of?
                                        _%h260669%_
                                        'Table::template::t)
                                       (let ((_%key260693%_
                                              (let ((_%owner260685%_
                                                     _%h260669%_)
                                                    (_%candidate260687%_
                                                     _%key260672%_))
                                                ((let* ((_%obj260690%_
                                                         _%owner260685%_)
                                                        (__method261229
                                                         (let ()
                                                           (##fast-call
                                                            method-ref
                                                            _%obj260690%_
                                                            '|[:0:]#Table::check-argument-0|))))
                                                   (if __method261229
                                                       (let ()
                                                         (declare (not safe))
                                                         (__method261229
                                                          _%obj260690%_))
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%obj260690%_
                          '|[:0:]#Table::check-argument-0|))
                 '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%candidate260687%_))))
                                         (##fast-call
                                          __hash-get
                                          _%h260669%_
                                          _%key260693%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (raise-contract-violation-error
                                            '"contract violation"
                                            'context:
                                            'gerbil/compiler/base
                                            'contract:
                                            '(Table::template? h)
                                            'value:
                                            _%h260669%_))
                                         '#!void)))))
                           (if _%$%settings260658260695%_
                               (let ((_%settings260697%_
                                      _%$%settings260658260695%_))
                                 (assq _%group260649%_ _%settings260697%_))
                               '#f))
                         '#f))))
              (if _%$e260700%_
                  (##cdr _%$e260700%_)
                  (if (eq? _%group260649%_ 'error)
                      (let ()
                        (declare (not safe))
                        (gxc#current-compile-warnings-as-errors))
                      (let ((__tmp261243
                             (let ()
                               (declare (not safe))
                               (gxc#current-compile-warning-groups))))
                        (##fast-call
                         agetq__0
                         _%group260649%_
                         __tmp261243)))))))))
  (define gxc#pragma-options
    (lambda (_%stx260520%_ _%declarations260521%_ _%options260522%_)
      (letrec ((_%parse260524%_
                (lambda (_%option260640%_)
                  (let* ((_%sym260642%_
                          (let () (##fast-call gx#stx-e _%option260640%_)))
                         (_%$e260644%_ _%sym260642%_))
                    (if (eq? '-Werror _%$e260644%_)
                        '(error . #t)
                        (if (eq? '-Wno-error _%$e260644%_)
                            '(error . #f)
                            (let ((_%flag260647%_
                                   (if (symbol? _%sym260642%_)
                                       (##symbol->string _%sym260642%_)
                                       '#f)))
                              (if (and _%flag260647%_
                                       (##string-prefix? '"-W" _%flag260647%_))
                                  '#!void
                                  (gxc#raise-compile-error
                                   '"Unknown compiler pragma"
                                   _%stx260520%_
                                   _%sym260642%_))
                              (gxc#compiler-warning-option
                               _%flag260647%_))))))))
        (let ((__tmp261244
               (lambda (_%declaration260526%_ _%options260527%_)
                 (let* ((_%__stx261164261165%_ _%declaration260526%_)
                        (_%$%g260531260553%_
                         (lambda ()
                           (let ()
                             (declare (not safe))
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%__stx261164261165%_)))))
                   (let ((_%__kont261166261167%_
                          (lambda ()
                            (gxc#raise-compile-error
                             '"Missing compiler pragma option"
                             _%stx260520%_)))
                         (_%__kont261168261169%_
                          (lambda (_%$%g260536260595%_)
                            (let ((__tmp261247
                                   (lambda (_%option260612%_ _%rest260613%_)
                                     (cons (let ()
                                             (declare (not safe))
                                             (_%parse260524%_
                                              _%option260612%_))
                                           _%rest260613%_)))
                                  (__tmp261245
                                   (let ((__tmp261246
                                          (lambda (_%$%g260614260617%_
                                                   _%$%g260615260619%_)
                                            (cons _%$%g260614260617%_
                                                  _%$%g260615260619%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp261246
                                      '()
                                      _%$%g260536260595%_))))
                              (##fast-call
                               foldl__0
                               __tmp261247
                               _%options260527%_
                               __tmp261245))))
                         (_%__kont261172261173%_
                          (lambda () _%options260527%_)))
                     (let* ((_%__match261203261204%_
                             (lambda (_%$%e260537260565%_
                                      _%$%hd260538260568%_
                                      _%$%tl260539260570%_
                                      _%__splice261170261171%_
                                      _%$%target260540260573%_
                                      _%$%tl260542260575%_)
                               (letrec ((_%$%loop260543260578%_
                                         (lambda (_%$%hd260541260581%_
                                                  _%$%option260547260583%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd260541260581%_))
                                               (let ((_%$%e260544260585%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd260541260581%_))))
                                                 (let ((_%$%lp-tl260546260590%_
                                                        (##cdr _%$%e260544260585%_))
                                                       (_%$%lp-hd260545260588%_
                                                        (##car _%$%e260544260585%_)))
                                                   (let ((__tmp261248
                                                          (cons _%$%lp-hd260545260588%_
                                                                _%$%option260547260583%_)))
                                                     (declare (not safe))
                                                     (_%$%loop260543260578%_
                                                      _%$%lp-tl260546260590%_
                                                      __tmp261248))))
                                               (let ((_%$%option260548260593%_
                                                      (reverse _%$%option260547260583%_)))
                                                 (_%__kont261168261169%_
                                                  _%$%option260548260593%_))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop260543260578%_
                                    _%$%target260540260573%_
                                    '())))))
                            (_%__match261195261196%_
                             (lambda (_%$%e260537260565%_
                                      _%$%hd260538260568%_
                                      _%$%tl260539260570%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair/null?
                                      _%$%tl260539260570%_))
                                   (let ((_%__splice261170261171%_
                                          (let ()
                                            (##fast-call
                                             gx#syntax-split-splice->vector
                                             _%$%tl260539260570%_
                                             '0))))
                                     (let ((_%$%tl260542260575%_
                                            (##vector-ref
                                             _%__splice261170261171%_
                                             '1))
                                           (_%$%target260540260573%_
                                            (##vector-ref
                                             _%__splice261170261171%_
                                             '0)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl260542260575%_))
                                           (_%__match261203261204%_
                                            _%$%e260537260565%_
                                            _%$%hd260538260568%_
                                            _%$%tl260539260570%_
                                            _%__splice261170261171%_
                                            _%$%target260540260573%_
                                            _%$%tl260542260575%_)
                                           (_%__kont261172261173%_))))
                                   (_%__kont261172261173%_)))))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx261164261165%_))
                           (let ((_%$%e260533260627%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx261164261165%_))))
                             (let ((_%$%tl260535260632%_
                                    (##cdr _%$%e260533260627%_))
                                   (_%$%hd260534260630%_
                                    (##car _%$%e260533260627%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#identifier?
                                      _%$%hd260534260630%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-eq?
                                          'pragma
                                          _%$%hd260534260630%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl260535260632%_))
                                           (_%__kont261166261167%_)
                                           (_%__match261195261196%_
                                            _%$%e260533260627%_
                                            _%$%hd260534260630%_
                                            _%$%tl260535260632%_))
                                       (_%__kont261172261173%_))
                                   (_%__kont261172261173%_))))
                           (_%__kont261172261173%_))))))))
          (##fast-call
           foldl__0
           __tmp261244
           _%options260522%_
           _%declarations260521%_)))))
  (define gxc#collect-module-pragmas%
    (lambda (_%self260419%_ _%stx260420%_)
      (let ((_%$%modules260421260423%_
             (let () (declare (not safe)) (gxc#current-module-pragmas))))
        (if _%$%modules260421260423%_
            (let* ((_%modules260425%_ _%$%modules260421260423%_)
                   (_%ctx260427%_
                    (let ()
                      (declare (not safe))
                      (gx#current-expander-context)))
                   (_%old260467%_
                    (let ((_%$e260464%_
                           (let* ((_%h260438%_ _%modules260425%_)
                                  (_%key260441%_ _%ctx260427%_))
                             (if (##structure-instance-of?
                                  _%h260438%_
                                  'Table::template::t)
                                 (let ((_%key260462%_
                                        (let ((_%owner260454%_ _%h260438%_)
                                              (_%candidate260456%_
                                               _%key260441%_))
                                          ((let* ((_%obj260459%_
                                                   _%owner260454%_)
                                                  (__method261230
                                                   (let ()
                                                     (##fast-call
                                                      method-ref
                                                      _%obj260459%_
                                                      '|[:0:]#Table::check-argument-0|))))
                                             (if __method261230
                                                 (let ()
                                                   (declare (not safe))
                                                   (__method261230
                                                    _%obj260459%_))
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (error '"Missing method"
                                                            _%obj260459%_
                                                            '|[:0:]#Table::check-argument-0|))
                                                   '#!void)))
                                           _%candidate260456%_))))
                                   (##fast-call
                                    __hash-get
                                    _%h260438%_
                                    _%key260462%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/compiler/base
                                      'contract:
                                      '(Table::template? h)
                                      'value:
                                      _%h260438%_))
                                   '#!void)))))
                      (if _%$e260464%_ _%$e260464%_ '())))
                   (_%new260469%_
                    (gxc#pragma-options
                     _%stx260420%_
                     (let () (##fast-call gx#stx-cdr _%stx260420%_))
                     _%old260467%_)))
              (if (eq? _%old260467%_ _%new260469%_)
                  '#!void
                  (let* ((_%h260480%_ _%modules260425%_)
                         (_%key260483%_ _%ctx260427%_)
                         (_%value260486%_ _%new260469%_))
                    (if (##structure-instance-of?
                         _%h260480%_
                         'Table::template::t)
                        (let* ((_%key260508%_
                                (let ((_%owner260500%_ _%h260480%_)
                                      (_%candidate260502%_ _%key260483%_))
                                  ((let* ((_%obj260505%_ _%owner260500%_)
                                          (__method261231
                                           (let ()
                                             (##fast-call
                                              method-ref
                                              _%obj260505%_
                                              '|[:0:]#Table::check-argument-0|))))
                                     (if __method261231
                                         (let ()
                                           (declare (not safe))
                                           (__method261231 _%obj260505%_))
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (error '"Missing method"
                                                    _%obj260505%_
                                                    '|[:0:]#Table::check-argument-0|))
                                           '#!void)))
                                   _%candidate260502%_)))
                               (_%value260518%_
                                (let ((_%owner260510%_ _%h260480%_)
                                      (_%candidate260512%_ _%value260486%_))
                                  ((let* ((_%obj260515%_ _%owner260510%_)
                                          (__method261232
                                           (let ()
                                             (##fast-call
                                              method-ref
                                              _%obj260515%_
                                              '|[:0:]#Table::check-argument-1|))))
                                     (if __method261232
                                         (let ()
                                           (declare (not safe))
                                           (__method261232 _%obj260515%_))
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (error '"Missing method"
                                                    _%obj260515%_
                                                    '|[:0:]#Table::check-argument-1|))
                                           '#!void)))
                                   _%candidate260512%_))))
                          (##fast-call
                           __hash-put!
                           _%h260480%_
                           _%key260508%_
                           _%value260518%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/compiler/base
                             'contract:
                             '(Table::template? h)
                             'value:
                             _%h260480%_))
                          '#!void)))))
            '#f))))
  (define gxc#with-body-pragmas
    (lambda (_%stx260414%_ _%decls260415%_ _%thunk260416%_)
      (let ((__tmp261250 (lambda () (_%thunk260416%_)))
            (__tmp261249
             (gxc#pragma-options
              _%stx260414%_
              _%decls260415%_
              (let () (declare (not safe)) (gxc#current-body-pragmas)))))
        (##fast-call
         call-with-parameters__1
         __tmp261250
         gxc#current-body-pragmas
         __tmp261249))))
  (define gxc#compile-warning
    (lambda (_%group260409%_
             _%message260410%_
             _%stx260411%_
             .
             _%details260412%_)
      (if (gxc#warning-setting _%group260409%_)
          (##apply gxc#report-compile-warning
                   _%group260409%_
                   _%message260410%_
                   _%stx260411%_
                   _%details260412%_)
          '#!void)))
  (define gxc#report-compile-warning
    (lambda (_%group260389%_
             _%message260390%_
             _%stx260391%_
             .
             _%details260392%_)
      (if (gxc#warning-setting 'error)
          (let ((_g261233_ gxc#raise-compile-error)
                (_g261234_
                 (string-append
                  _%message260390%_
                  '" [-W"
                  (symbol->string _%group260389%_)
                  '"]"))
                (_g261235_ _%stx260391%_)
                (_g261236_ _%details260392%_))
            (if (list? _g261236_)
                (##apply _g261233_ _g261234_ _g261235_ _g261236_)
                (apply _g261233_ _g261234_ _g261235_ _g261236_)))
          (let ((_%line260407%_
                 (call-with-output-string
                  '""
                  (lambda (_%out260394%_)
                    (let ((_%$e260396%_
                           (let () (##fast-call AST-locat _%stx260391%_))))
                      (if _%$e260396%_
                          (let ((_%loc260399%_ _%$e260396%_))
                            (##display-locat _%loc260399%_ '#t _%out260394%_))
                          (display (let ((_%$e260402%_
                                          (let ()
                                            (declare (not safe))
                                            (gxc#current-compile-context))))
                                     (if _%$e260402%_ _%$e260402%_ 'gxc))
                                   _%out260394%_)))
                    (display '" warning: " _%out260394%_)
                    (display _%message260390%_ _%out260394%_)
                    (for-each
                     (lambda (_%detail260405%_)
                       (display '" " _%out260394%_)
                       (write _%detail260405%_ _%out260394%_))
                     _%details260392%_)
                    (display '" [-W" _%out260394%_)
                    (display _%group260389%_ _%out260394%_)
                    (display '"]" _%out260394%_)
                    (newline _%out260394%_)))))
            (display _%line260407%_ (current-error-port))))))
  (define gxc#compile-budgets::t
    (let ((__tmp261252 (list))
          (__tmp261251
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#compile-budgets::t
       'compile-budgets
       __tmp261252
       '(fixpoint inference reported)
       __tmp261251
       '#f)))
  (define gxc#compile-budgets?
    (let () (##fast-call __make-class-predicate gxc#compile-budgets::t)))
  (define gxc#compile-budgets-fixpoint
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#compile-budgets::t
       'fixpoint)))
  (define gxc#compile-budgets-inference
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#compile-budgets::t
       'inference)))
  (define gxc#compile-budgets-reported
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#compile-budgets::t
       'reported)))
  (define gxc#compile-budgets-unchecked-fixpoint-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#compile-budgets::t
       'fixpoint)))
  (define gxc#compile-budgets-unchecked-inference-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#compile-budgets::t
       'inference)))
  (define gxc#compile-budgets-reported-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#compile-budgets::t
       'reported)))
  (define gxc#&compile-budgets-fixpoint
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#compile-budgets::t
       'fixpoint)))
  (define gxc#&compile-budgets-inference
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#compile-budgets::t
       'inference)))
  (define gxc#&compile-budgets-reported
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#compile-budgets::t
       'reported)))
  (define gxc#&compile-budgets-unchecked-fixpoint-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#compile-budgets::t
       'fixpoint)))
  (define gxc#&compile-budgets-unchecked-inference-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#compile-budgets::t
       'inference)))
  (define gxc#&compile-budgets-reported-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#compile-budgets::t
       'reported)))
  (define gxc#__make-compile-budgets__%
    (lambda (_%@@keywords260337%_
             _%$%fixpoint260332260338%_
             _%$%inference260333260340%_
             _%$%reported260334260342%_)
      (let* ((_%fixpoint260345%_
              (if (eq? _%$%fixpoint260332260338%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'fixpoint:))
                  _%$%fixpoint260332260338%_))
             (_%inference260347%_
              (if (eq? _%$%inference260333260340%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'inference:))
                  _%$%inference260333260340%_))
             (_%reported260349%_
              (if (eq? _%$%reported260334260342%_ absent-value)
                  '()
                  _%$%reported260334260342%_))
             (_%fixpoint260361%_ _%fixpoint260345%_)
             (_%inference260366%_ _%inference260347%_))
        (##structure
         gxc#compile-budgets::t
         _%fixpoint260361%_
         _%inference260366%_
         _%reported260349%_))))
  (define gxc#__make-compile-budgets__@
    (letrec ((_g261256_
              (lambda (_g261257_
                       #!optional
                       (_g261259_ '#!missing-argument)
                       #!rest
                       _g261258_)
                (if (##vector? _g261257_)
                    (let _g261260_ ((_g261262_ _g261259_) (_g261263_ #f))
                      (cond ((##not (##pair? _g261262_))
                             (##apply gxc#__make-compile-budgets__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g261259_))
                            ((##keyword? (##car _g261262_))
                             (let _g261261_ ((_g261262_ _g261262_)
                                             (_g261253_ absent-value)
                                             (_g261254_ absent-value)
                                             (_g261255_ absent-value))
                               (if (##pair? _g261262_)
                                   (let ((_g261264_ (##car _g261262_))
                                         (_g261265_ (##cdr _g261262_)))
                                     (cond ((##not (##pair? _g261265_))
                                            (##apply keyword-dispatch
                                                     _g261257_
                                                     _g261256_
                                                     _g261259_))
                                           ((and (##eq? _g261264_ 'fixpoint:)
                                                 (##eq? _g261253_
                                                        absent-value))
                                            (_g261261_
                                             (##cdr _g261265_)
                                             (##car _g261265_)
                                             _g261254_
                                             _g261255_))
                                           ((and (##eq? _g261264_ 'inference:)
                                                 (##eq? _g261254_
                                                        absent-value))
                                            (_g261261_
                                             (##cdr _g261265_)
                                             _g261253_
                                             (##car _g261265_)
                                             _g261255_))
                                           ((and (##eq? _g261264_ 'reported:)
                                                 (##eq? _g261255_
                                                        absent-value))
                                            (_g261261_
                                             (##cdr _g261265_)
                                             _g261253_
                                             _g261254_
                                             (##car _g261265_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g261257_
                                                     _g261256_
                                                     _g261259_))))
                                   (if _g261263_
                                       (begin
                                         (##set-cdr! _g261263_ '())
                                         (##apply gxc#__make-compile-budgets__%
                                                  #f
                                                  _g261253_
                                                  _g261254_
                                                  _g261255_
                                                  _g261259_))
                                       (gxc#__make-compile-budgets__%
                                        #f
                                        _g261253_
                                        _g261254_
                                        _g261255_)))))
                            ((or (##eq? (##car _g261262_) '#!key)
                                 (##eq? (##car _g261262_) '#!rest))
                             (##apply keyword-dispatch
                                      _g261257_
                                      _g261256_
                                      _g261259_))
                            (else (_g261260_ (##cdr _g261262_) _g261262_))))
                    (##apply gxc#__make-compile-budgets__%
                             _g261257_
                             (symbolic-table-ref
                              _g261257_
                              'fixpoint:
                              absent-value)
                             (symbolic-table-ref
                              _g261257_
                              'inference:
                              absent-value)
                             (symbolic-table-ref
                              _g261257_
                              'reported:
                              absent-value)
                             (if (##eq? _g261259_ '#!missing-argument)
                                 _g261258_
                                 (##cons _g261259_ _g261258_)))))))
      _g261256_))
  (define gxc#__make-compile-budgets
    (lambda _%$%args260335260386%_
      (gxc#__make-compile-budgets__@
       '#(inference: fixpoint: #f #f #f #f reported: #f #f)
       _%$%args260335260386%_)))
  (define gxc#make-compile-budgets__%
    (lambda (_%@@keywords260272%_
             _%$%fixpoint260267260273%_
             _%$%inference260268260275%_
             _%$%reported260269260277%_)
      (let* ((_%fixpoint260280%_
              (if (eq? _%$%fixpoint260267260273%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'fixpoint:))
                  _%$%fixpoint260267260273%_))
             (_%inference260282%_
              (if (eq? _%$%inference260268260275%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'inference:))
                  _%$%inference260268260275%_))
             (_%reported260284%_
              (if (eq? _%$%reported260269260277%_ absent-value)
                  '()
                  _%$%reported260269260277%_))
             (_%fixpoint260300%_
              (let ((_%val260297%_ _%fixpoint260280%_))
                (if (fixnum? _%val260297%_)
                    _%val260297%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val260297%_))
                      '#!void))))
             (_%inference260308%_
              (let ((_%val260305%_ _%inference260282%_))
                (if (fixnum? _%val260305%_)
                    _%val260305%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val260305%_))
                      '#!void)))))
        (gxc#__make-compile-budgets__%
         '#f
         _%fixpoint260300%_
         _%inference260308%_
         _%reported260284%_))))
  (define gxc#make-compile-budgets__@
    (letrec ((_g261269_
              (lambda (_g261270_
                       #!optional
                       (_g261272_ '#!missing-argument)
                       #!rest
                       _g261271_)
                (if (##vector? _g261270_)
                    (let _g261273_ ((_g261275_ _g261272_) (_g261276_ #f))
                      (cond ((##not (##pair? _g261275_))
                             (##apply gxc#make-compile-budgets__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g261272_))
                            ((##keyword? (##car _g261275_))
                             (let _g261274_ ((_g261275_ _g261275_)
                                             (_g261266_ absent-value)
                                             (_g261267_ absent-value)
                                             (_g261268_ absent-value))
                               (if (##pair? _g261275_)
                                   (let ((_g261277_ (##car _g261275_))
                                         (_g261278_ (##cdr _g261275_)))
                                     (cond ((##not (##pair? _g261278_))
                                            (##apply keyword-dispatch
                                                     _g261270_
                                                     _g261269_
                                                     _g261272_))
                                           ((and (##eq? _g261277_ 'fixpoint:)
                                                 (##eq? _g261266_
                                                        absent-value))
                                            (_g261274_
                                             (##cdr _g261278_)
                                             (##car _g261278_)
                                             _g261267_
                                             _g261268_))
                                           ((and (##eq? _g261277_ 'inference:)
                                                 (##eq? _g261267_
                                                        absent-value))
                                            (_g261274_
                                             (##cdr _g261278_)
                                             _g261266_
                                             (##car _g261278_)
                                             _g261268_))
                                           ((and (##eq? _g261277_ 'reported:)
                                                 (##eq? _g261268_
                                                        absent-value))
                                            (_g261274_
                                             (##cdr _g261278_)
                                             _g261266_
                                             _g261267_
                                             (##car _g261278_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g261270_
                                                     _g261269_
                                                     _g261272_))))
                                   (if _g261276_
                                       (begin
                                         (##set-cdr! _g261276_ '())
                                         (##apply gxc#make-compile-budgets__%
                                                  #f
                                                  _g261266_
                                                  _g261267_
                                                  _g261268_
                                                  _g261272_))
                                       (gxc#make-compile-budgets__%
                                        #f
                                        _g261266_
                                        _g261267_
                                        _g261268_)))))
                            ((or (##eq? (##car _g261275_) '#!key)
                                 (##eq? (##car _g261275_) '#!rest))
                             (##apply keyword-dispatch
                                      _g261270_
                                      _g261269_
                                      _g261272_))
                            (else (_g261273_ (##cdr _g261275_) _g261275_))))
                    (##apply gxc#make-compile-budgets__%
                             _g261270_
                             (symbolic-table-ref
                              _g261270_
                              'fixpoint:
                              absent-value)
                             (symbolic-table-ref
                              _g261270_
                              'inference:
                              absent-value)
                             (symbolic-table-ref
                              _g261270_
                              'reported:
                              absent-value)
                             (if (##eq? _g261272_ '#!missing-argument)
                                 _g261271_
                                 (##cons _g261272_ _g261271_)))))))
      _g261269_))
  (define gxc#make-compile-budgets
    (lambda _%$%args260270260328%_
      (gxc#make-compile-budgets__@
       '#(inference: fixpoint: #f #f #f #f reported: #f #f)
       _%$%args260270260328%_)))
  (define gxc#__compile-budgets-fixpoint-set!
    (lambda (_%$obj260241%_ _%fixpoint260242%_)
      (let* ((_%$obj260251%_ _%$obj260241%_)
             (_%fixpoint260256%_ _%fixpoint260242%_))
        (##unchecked-structure-set!
         _%$obj260251%_
         _%fixpoint260256%_
         '1
         '#f
         '#f))))
  (define gxc#compile-budgets-fixpoint-set!
    (lambda (_%$obj260209%_ _%fixpoint260210%_)
      (let* ((_%$obj260223%_
              (let ((_%val260220%_ _%$obj260209%_))
                (if (##structure-direct-instance-of?
                     _%val260220%_
                     'gxc#compile-budgets::t)
                    _%val260220%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(compile-budgets? val)
                         'value:
                         _%val260220%_))
                      '#!void))))
             (_%fixpoint260231%_
              (let ((_%val260228%_ _%fixpoint260210%_))
                (if (fixnum? _%val260228%_)
                    _%val260228%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val260228%_))
                      '#!void)))))
        (gxc#__compile-budgets-fixpoint-set!
         _%$obj260223%_
         _%fixpoint260231%_))))
  (define gxc#__compile-budgets-inference-set!
    (lambda (_%$obj260184%_ _%inference260185%_)
      (let* ((_%$obj260194%_ _%$obj260184%_)
             (_%inference260199%_ _%inference260185%_))
        (##unchecked-structure-set!
         _%$obj260194%_
         _%inference260199%_
         '2
         '#f
         '#f))))
  (define gxc#compile-budgets-inference-set!
    (lambda (_%$obj260151%_ _%inference260153%_)
      (let* ((_%$obj260166%_
              (let ((_%val260163%_ _%$obj260151%_))
                (if (##structure-direct-instance-of?
                     _%val260163%_
                     'gxc#compile-budgets::t)
                    _%val260163%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(compile-budgets? val)
                         'value:
                         _%val260163%_))
                      '#!void))))
             (_%inference260174%_
              (let ((_%val260171%_ _%inference260153%_))
                (if (fixnum? _%val260171%_)
                    _%val260171%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/base
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val260171%_))
                      '#!void)))))
        (gxc#__compile-budgets-inference-set!
         _%$obj260166%_
         _%inference260174%_))))
  (define gxc#compiler-budgets
    (lambda (_%opts260113%_)
      (letrec ((_%limit260115%_
                (lambda (_%key260146%_ _%default260147%_)
                  (let ((_%n260149%_
                         (let ()
                           (##fast-call
                            pgetq__case1
                            _%key260146%_
                            _%opts260113%_
                            _%default260147%_))))
                    (if (and (fixnum? _%n260149%_) (##fxpositive? _%n260149%_))
                        '#!void
                        (let ()
                          (declare (not safe))
                          (error '"Expected a positive compiler budget"
                                 _%key260146%_
                                 _%n260149%_)))
                    _%n260149%_))))
        (let* ((_%fixpoint260117%_
                (let ()
                  (declare (not safe))
                  (_%limit260115%_ 'fixpoint-budget: '32)))
               (_%inference260120%_
                (let ()
                  (declare (not safe))
                  (_%limit260115%_ 'inference-budget: '16384)))
               (_%reported260123%_ '())
               (_%fixpoint260130%_
                (let ((_%val260127%_ _%fixpoint260117%_)) _%val260127%_))
               (_%inference260142%_
                (let ((_%val260139%_ _%inference260120%_)) _%val260139%_)))
          (gxc#__make-compile-budgets__%
           '#f
           _%fixpoint260130%_
           _%inference260142%_
           _%reported260123%_)))))
  (define gxc#current-compile-budgets
    (make-parameter (gxc#compiler-budgets '())))
  (define gxc#warn-budget-exhausted
    (lambda (_%group260056%_
             _%limit260057%_
             _%stx260058%_
             _%message260059%_
             .
             _%details260060%_)
      (let ((_%budgets260062%_
             (let () (declare (not safe)) (gxc#current-compile-budgets))))
        (if (and (let () (declare (not safe)) (gxc#current-compile-context))
                 (gxc#warning-setting _%group260056%_)
                 (not (memq _%group260056%_
                            (##unchecked-structure-ref
                             _%budgets260062%_
                             '3
                             '#f
                             '#f))))
            (begin
              (##unchecked-structure-set!
               _%budgets260062%_
               (cons _%group260056%_
                     (##unchecked-structure-ref _%budgets260062%_ '3 '#f '#f))
               '3
               '#f
               '#f)
              (let ((_%site260111%_
                     (let ((_%$e260066%_ _%stx260058%_))
                       (if _%$e260066%_
                           _%$e260066%_
                           (let* ((_%$%g260068260080%_
                                   (let ()
                                     (declare (not safe))
                                     (gxc#current-compile-context)))
                                  (_%$%else260070260088%_ (lambda () '#f))
                                  (_%$%K260072260093%_
                                   (lambda (_%source260091%_)
                                     (let ()
                                       (##fast-call
                                        gx#stx-wrap-source
                                        _%group260056%_
                                        _%source260091%_)))))
                             (if (pair? _%$%g260068260080%_)
                                 (let ((_%$%hd260073260096%_
                                        (##car _%$%g260068260080%_)))
                                   (if (pair? _%$%hd260073260096%_)
                                       (let ((_%$%hd260075260099%_
                                              (##car _%$%hd260073260096%_))
                                             (_%$%tl260076260101%_
                                              (##cdr _%$%hd260073260096%_)))
                                         (if (##eq? _%$%hd260075260099%_ '@)
                                             (if (pair? _%$%tl260076260101%_)
                                                 (let ((_%$%hd260077260104%_
                                                        (##car _%$%tl260076260101%_))
                                                       (_%$%tl260078260106%_
                                                        (##cdr _%$%tl260076260101%_)))
                                                   (let ((_%source260109%_
                                                          _%$%hd260077260104%_))
                                                     (if (null? _%$%tl260078260106%_)
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%K260072260093%_
                                                            _%source260109%_))
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%else260070260088%_)))))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%else260070260088%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else260070260088%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else260070260088%_))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else260070260088%_))))))))
                (##apply gxc#report-compile-warning
                         _%group260056%_
                         (string-append
                          '"-"
                          (symbol->string _%group260056%_)
                          '"-budget "
                          (number->string _%limit260057%_)
                          '" exhausted, "
                          _%message260059%_)
                         _%site260111%_
                         _%details260060%_)))
            '#!void))))
  (define gxc#CompilerBug::t
    (let ((__tmp261279 (list Error::t)))
      (##fast-call
       make-class-type
       'gxc#CompilerBug::t
       'CompilerBug
       __tmp261279
       '()
       '((transparent: . #t))
       ':init!)))
  (define gxc#CompilerBug?
    (let () (##fast-call __make-class-predicate gxc#CompilerBug::t)))
  (define gxc#make-CompilerBug
    (lambda _%$args260053%_
      (##apply make-instance gxc#CompilerBug::t _%$args260053%_)))
  (define gxc#CompilerBug-continuation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#CompilerBug::t
       'continuation)))
  (define gxc#CompilerBug-message
    (let ()
      (##fast-call __make-class-slot-accessor gxc#CompilerBug::t 'message)))
  (define gxc#CompilerBug-irritants
    (let ()
      (##fast-call __make-class-slot-accessor gxc#CompilerBug::t 'irritants)))
  (define gxc#CompilerBug-where
    (let ()
      (##fast-call __make-class-slot-accessor gxc#CompilerBug::t 'where)))
  (define gxc#CompilerBug-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#CompilerBug::t
       'continuation)))
  (define gxc#CompilerBug-message-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#CompilerBug::t 'message)))
  (define gxc#CompilerBug-irritants-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#CompilerBug::t 'irritants)))
  (define gxc#CompilerBug-where-set!
    (let () (##fast-call __make-class-slot-mutator gxc#CompilerBug::t 'where)))
  (define gxc#&CompilerBug-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#CompilerBug::t
       'continuation)))
  (define gxc#&CompilerBug-message
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#CompilerBug::t
       'message)))
  (define gxc#&CompilerBug-irritants
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#CompilerBug::t
       'irritants)))
  (define gxc#&CompilerBug-where
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#CompilerBug::t
       'where)))
  (define gxc#&CompilerBug-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#CompilerBug::t
       'continuation)))
  (define gxc#&CompilerBug-message-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#CompilerBug::t
       'message)))
  (define gxc#&CompilerBug-irritants-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#CompilerBug::t
       'irritants)))
  (define gxc#&CompilerBug-where-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#CompilerBug::t
       'where)))
  (define gxc#CompilerBug:::init! Error:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     gxc#CompilerBug::t
     ':init!
     gxc#CompilerBug:::init!
     '#f))
  (define gxc#__raise-compiler-bug
    (lambda (_%where259904%_
             _%origin259905%_
             _%message259906%_
             _%irritants259907%_)
      (let* ((_%message259916%_ _%message259906%_)
             (_%irritants259921%_ _%irritants259907%_)
             (__tmp261280
              (let ((__obj261239
                     (##structure gxc#CompilerBug::t '#f '#f '#f '#f)))
                (let ((__tmp261282
                       (##string-append '"BUG: " _%message259916%_))
                      (__tmp261281
                       (cons _%origin259905%_
                             (cons 'compilation-context:
                                   (cons (let ()
                                           (declare (not safe))
                                           (gxc#current-compile-context))
                                         _%irritants259921%_)))))
                  (declare (not safe))
                  (gxc#CompilerBug:::init!
                   __obj261239
                   __tmp261282
                   'where:
                   _%where259904%_
                   'irritants:
                   __tmp261281))
                __obj261239)))
        (##fast-call raise __tmp261280))))
  (define gxc#raise-compiler-bug
    (lambda (_%where259869%_
             _%origin259870%_
             _%message259871%_
             _%irritants259872%_)
      (let* ((_%message259884%_
              (let ((_%val259881%_ _%message259871%_))
                (if (string? _%val259881%_)
                    _%val259881%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/base.ss\"@258.40-258.47"
                         'contract:
                         '(string? val)
                         'value:
                         _%val259881%_))
                      '#!void))))
             (_%irritants259894%_
              (let ((_%val259889%_ _%irritants259872%_))
                (if (let () (##fast-call list-of?__1 true _%val259889%_))
                    _%val259889%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/base.ss\"@258.60-258.69"
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val259889%_))
                      '#!void)))))
        (gxc#__raise-compiler-bug
         _%where259869%_
         _%origin259870%_
         _%message259884%_
         _%irritants259894%_))))
  (define gxc#verbose
    (lambda _%args259866%_
      (if (let () (declare (not safe)) (gxc#current-compile-verbose))
          (let ((__tmp261283 (lambda () (##apply displayln _%args259866%_))))
            (##fast-call with-lock gxc#__verbose-mutex __tmp261283))
          '#!void)))
  (define gxc#__verbose-mutex (make-mutex 'compiler/driver))
  (define gxc#module-path-reserved-chars '":#<>&!?*;()[]{}|'`\"\\")
  (define gxc#module-id->path-string
    (lambda (_%id259848%_)
      (let* ((_%str259850%_
              (if (symbol? _%id259848%_)
                  (##symbol->string _%id259848%_)
                  _%id259848%_))
             (_%len259852%_ (string-length _%str259850%_))
             (_%res259854%_ (##make-string _%len259852%_)))
        (let _%lp259857%_ ((_%i259859%_ '0))
          (if (##fx< _%i259859%_ _%len259852%_)
              (let* ((_%char259861%_ (string-ref _%str259850%_ _%i259859%_))
                     (_%xchar259863%_
                      (if (let ()
                            (##fast-call
                             string-index__0
                             gxc#module-path-reserved-chars
                             _%char259861%_))
                          '#\_
                          _%char259861%_)))
                (if (and (string? _%res259854%_)
                         (##mutable? _%res259854%_)
                         (##fx< _%i259859%_ (##string-length _%res259854%_)))
                    (begin
                      (##string-set! _%res259854%_ _%i259859%_ _%xchar259863%_)
                      '#!void)
                    (string-set! _%res259854%_ _%i259859%_ _%xchar259863%_))
                (let ((__tmp261284 (fx+ _%i259859%_ '1)))
                  (declare (not safe))
                  (_%lp259857%_ __tmp261284)))
              _%res259854%_)))))
  (define gxc#compile-module-output-base
    (lambda (_%ctx259834%_)
      (let* ((_%name259836%_
              (gxc#module-id->path-string
               (##structure-ref _%ctx259834%_ '1 gx#expander-context::t '#f)))
             (_%$e259838%_
              (let () (declare (not safe)) (gxc#current-compile-output-dir))))
        (if _%$e259838%_
            (path-expand _%name259836%_ _%$e259838%_)
            (let ((_%source259846%_
                   (##structure-ref
                    _%ctx259834%_
                    '7
                    gx#module-context::t
                    '#f)))
              (path-expand
               (path-strip-directory _%name259836%_)
               (path-directory
                (if (string? _%source259846%_)
                    _%source259846%_
                    (last _%source259846%_)))))))))
  (define gxc#map*
    (lambda (_%proc259776%_ _%maybe-improper-list259777%_)
      (let _%recur259779%_ ((_%rest259781%_ _%maybe-improper-list259777%_))
        (let* ((_%$%rest259782259793%_ _%rest259781%_)
               (_%$%E259786259797%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%rest259782259793%_
                           '([hd . rest])
                           '([])
                           '(tail)))
                  '#!void)))
          (let ((_%$%K259789259822%_
                 (lambda (_%rest259819%_ _%hd259820%_)
                   (cons (_%proc259776%_ _%hd259820%_)
                         (let ()
                           (declare (not safe))
                           (_%recur259779%_ _%rest259819%_)))))
                (_%$%K259788259813%_ (lambda () '()))
                (_%$%K259787259803%_
                 (lambda (_%tail259801%_) (_%proc259776%_ _%tail259801%_))))
            (let ((_%$%try-match259784259816%_
                   (lambda ()
                     (if (null? _%$%rest259782259793%_)
                         (let () (declare (not safe)) (_%$%K259788259813%_))
                         (let ((_%tail259806%_ _%$%rest259782259793%_))
                           (declare (not safe))
                           (_%proc259776%_ _%tail259806%_))))))
              (if (pair? _%$%rest259782259793%_)
                  (let ((_%$%tl259791259827%_ (##cdr _%$%rest259782259793%_))
                        (_%$%hd259790259825%_ (##car _%$%rest259782259793%_)))
                    (let ((_%hd259830%_ _%$%hd259790259825%_)
                          (_%rest259832%_ _%$%tl259791259827%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K259789259822%_ _%rest259832%_ _%hd259830%_))))
                  (let ()
                    (declare (not safe))
                    (_%$%try-match259784259816%_)))))))))
  (define gxc#symbol-in-local-scope?
    (lambda (_%sym259771%_)
      (let ((_%$e259773%_ (not (gxc#gensym-reference? _%sym259771%_))))
        (if _%$e259773%_
            _%$e259773%_
            (memq _%sym259771%_
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-local-env)))))))
  (define gxc#gensym-reference?
    (lambda (_%sym259767%_)
      (let ((_%str259769%_ (symbol->string _%sym259767%_)))
        (if (##string-prefix? '"_%" _%str259769%_)
            (##string-suffix? '"%_" _%str259769%_)
            '#f))))
  (define gxc#compile-make-resolution-table
    (lambda ()
      (letrec ((_%hash-id259749%_
                (lambda (_%id259765%_)
                  (##fxxor (symbol-hash
                            (##unchecked-structure-ref
                             _%id259765%_
                             '1
                             '#f
                             '#f))
                           (eq?-hash
                            (##unchecked-structure-ref
                             (##unchecked-structure-ref
                              _%id259765%_
                              '3
                              '#f
                              '#f)
                             '1
                             '#f
                             '#f)))))
               (_%same-marks?259750%_
                (lambda (_%x259759%_ _%y259760%_)
                  (let ((_%$e259762%_ (eq? _%x259759%_ _%y259760%_)))
                    (if _%$e259762%_
                        _%$e259762%_
                        (if (pair? _%x259759%_)
                            (if (pair? _%y259760%_)
                                (if (eq? (##car _%x259759%_)
                                         (##car _%y259760%_))
                                    (let ((__tmp261286 (##cdr _%x259759%_))
                                          (__tmp261285 (##cdr _%y259760%_)))
                                      (declare (not safe))
                                      (_%same-marks?259750%_
                                       __tmp261286
                                       __tmp261285))
                                    '#f)
                                '#f)
                            '#f)))))
               (_%same-id?259751%_
                (lambda (_%x259753%_ _%y259754%_)
                  (let ((_%$e259756%_ (eq? _%x259753%_ _%y259754%_)))
                    (if _%$e259756%_
                        _%$e259756%_
                        (if (eq? (##unchecked-structure-ref
                                  _%x259753%_
                                  '1
                                  '#f
                                  '#f)
                                 (##unchecked-structure-ref
                                  _%y259754%_
                                  '1
                                  '#f
                                  '#f))
                            (if (eq? (##unchecked-structure-ref
                                      _%x259753%_
                                      '3
                                      '#f
                                      '#f)
                                     (##unchecked-structure-ref
                                      _%y259754%_
                                      '3
                                      '#f
                                      '#f))
                                (let ((__tmp261288
                                       (##unchecked-structure-ref
                                        _%x259753%_
                                        '4
                                        '#f
                                        '#f))
                                      (__tmp261287
                                       (##unchecked-structure-ref
                                        _%y259754%_
                                        '4
                                        '#f
                                        '#f)))
                                  (declare (not safe))
                                  (_%same-marks?259750%_
                                   __tmp261288
                                   __tmp261287))
                                '#f)
                            '#f))))))
        (let ()
          (##fast-call
           make-raw-table__0
           '#f
           _%hash-id259749%_
           _%same-id?259751%_)))))
  (define gxc#compile-resolution-table
    (lambda (_%symbols259658%_ _%phi259659%_)
      (if (fxzero? _%phi259659%_)
          (##unchecked-structure-ref _%symbols259658%_ '3 '#f '#f)
          (let* ((_%phases259661%_
                  (##unchecked-structure-ref _%symbols259658%_ '4 '#f '#f))
                 (_%$e259696%_
                  (let* ((_%h259670%_ _%phases259661%_)
                         (_%key259673%_ _%phi259659%_)
                         (_%key259694%_
                          (let ((_%owner259686%_ _%h259670%_)
                                (_%candidate259688%_ _%key259673%_))
                            _%candidate259688%_)))
                    (##fast-call __hash-get _%h259670%_ _%key259694%_))))
            (if _%$e259696%_
                _%$e259696%_
                (let ((_%bindings259699%_ (gxc#compile-make-resolution-table)))
                  (let* ((_%h259708%_ _%phases259661%_)
                         (_%key259711%_ _%phi259659%_)
                         (_%value259714%_ _%bindings259699%_)
                         (_%key259736%_
                          (let ((_%owner259728%_ _%h259708%_)
                                (_%candidate259730%_ _%key259711%_))
                            _%candidate259730%_))
                         (_%value259746%_
                          (let ((_%owner259738%_ _%h259708%_)
                                (_%candidate259740%_ _%value259714%_))
                            _%candidate259740%_)))
                    (##fast-call
                     __hash-put!
                     _%h259708%_
                     _%key259736%_
                     _%value259746%_))
                  _%bindings259699%_))))))
  (define gxc#compile-resolve-identifier
    (lambda (_%id259634%_)
      (let ((_%$e259637%_
             (if (##structure-direct-instance-of?
                  _%id259634%_
                  'gx#syntax-quote::t)
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-symbol-table))
                 '#f)))
        (if _%$e259637%_
            (let* ((_%symbols259640%_ _%$e259637%_)
                   (_%phi259642%_
                    (let () (declare (not safe)) (gx#current-expander-phi)))
                   (_%$e259644%_
                    (let ()
                      (##fast-call
                       gx#core-terminal-binding
                       _%id259634%_
                       _%phi259642%_))))
              (if _%$e259644%_
                  _%$e259644%_
                  (let* ((_%table259647%_
                          (gxc#compile-resolution-table
                           _%symbols259640%_
                           _%phi259642%_))
                         (_%$e259649%_
                          (let ()
                            (##fast-call
                             raw-table-ref
                             _%table259647%_
                             _%id259634%_
                             '#f))))
                    (if _%$e259649%_
                        _%$e259649%_
                        (let ((_%$%binding259651259653%_
                               (let ()
                                 (##fast-call
                                  gx#resolve-identifier__1
                                  _%id259634%_
                                  _%phi259642%_))))
                          (if _%$%binding259651259653%_
                              (let ((_%binding259655%_
                                     _%$%binding259651259653%_))
                                (let ()
                                  (##fast-call
                                   raw-table-set!
                                   _%table259647%_
                                   _%id259634%_
                                   _%binding259655%_))
                                _%binding259655%_)
                              '#f))))))
            (let () (##fast-call gx#resolve-identifier__0 _%id259634%_))))))
  (define gxc#compile-free-identifier=?
    (lambda (_%x259631%_ _%y259632%_)
      (let ((__tmp261290 (gxc#compile-resolve-identifier _%x259631%_))
            (__tmp261289 (gxc#compile-resolve-identifier _%y259632%_)))
        (##fast-call
         gx#compile-resolved-identifier=?
         _%x259631%_
         _%y259632%_
         __tmp261290
         __tmp261289))))
  (define gxc#compile-syntax-local-e__%
    (lambda (_%stx259618%_ _%E259619%_)
      (let ((__tmp261291 (gxc#compile-resolve-identifier _%stx259618%_)))
        (##fast-call
         gx#compile-resolved-syntax-e
         _%stx259618%_
         _%E259619%_
         __tmp261291))))
  (define gxc#compile-syntax-local-e__0
    (lambda (_%stx259624%_)
      (let ((_%E259626%_ gx#raise-syntax-ref-error))
        (gxc#compile-syntax-local-e__% _%stx259624%_ _%E259626%_))))
  (define gxc#compile-syntax-local-e
    (lambda (_g261292_ #!optional (_g261293_ '#!missing-argument))
      (cond ((##eq? _g261293_ '#!missing-argument)
             (gxc#compile-syntax-local-e__0 _g261292_))
            (else (gxc#compile-syntax-local-e__% _g261292_ _g261293_)))))
  (define gxc#compile-syntax-local-value
    (lambda (_%stx259614%_ _%E259615%_)
      (let ((__tmp261294
             (gxc#compile-syntax-local-e__% _%stx259614%_ _%E259615%_)))
        (##fast-call gx#compile-unwrap-expander-value __tmp261294))))
  (define gxc#compile-bind-runtime!
    (lambda (_%id259571%_)
      (let ((_%$%prior259572259574%_
             (gxc#compile-resolve-identifier _%id259571%_)))
        (if _%$%prior259572259574%_
            (let* ((_%prior259578%_ _%$%prior259572259574%_)
                   (_%where259581%_ 'compile-bind-runtime!)
                   (_%origin259584%_ _%id259571%_)
                   (_%message259587%_
                    '"Generated identifier already has a binding")
                   (_%irritants259590%_
                    (cons (let () (##fast-call gx#stx-e _%id259571%_))
                          (cons (##unchecked-structure-ref
                                 _%prior259578%_
                                 '1
                                 '#f
                                 '#f)
                                '())))
                   (_%message259597%_
                    (let ((_%val259594%_ _%message259587%_)) _%val259594%_))
                   (_%irritants259610%_
                    (let ((_%val259605%_ _%irritants259590%_))
                      (if (let () (##fast-call list-of?__1 true _%val259605%_))
                          _%val259605%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/compiler/base
                               'contract:
                               '((lambda (val)
                                   (and (true val) (list-of? true val)))
                                 val)
                               'value:
                               _%val259605%_))
                            '#!void)))))
              (gxc#__raise-compiler-bug
               _%where259581%_
               _%origin259584%_
               _%message259597%_
               _%irritants259610%_))
            '#f))
      (let () (##fast-call gx#core-bind-runtime!__0 _%id259571%_))))
  (define gxc#generate-runtime-binding-id
    (lambda (_%id259412%_)
      (let ((_%$e259414%_
             (if (##structure-direct-instance-of?
                  _%id259412%_
                  'gx#syntax-quote::t)
                 (gxc#compile-resolve-identifier _%id259412%_)
                 '#f)))
        (if _%$e259414%_
            (let ((_%bind259417%_ _%$e259414%_))
              (let ((_%eid259419%_
                     (##unchecked-structure-ref _%bind259417%_ '1 '#f '#f))
                    (_%ht259420%_
                     (##structure-ref
                      (let ()
                        (declare (not safe))
                        (gxc#current-compile-symbol-table))
                      '2
                      gxc#symbol-table::t
                      '#f)))
                (if (let () (##fast-call interned-symbol? _%eid259419%_))
                    _%eid259419%_
                    (let ((_%$e259458%_
                           (let* ((_%h259432%_ _%ht259420%_)
                                  (_%key259435%_ _%eid259419%_)
                                  (_%key259456%_
                                   (let ((_%owner259448%_ _%h259432%_)
                                         (_%candidate259450%_ _%key259435%_))
                                     _%candidate259450%_)))
                             (##fast-call
                              __hash-get
                              _%h259432%_
                              _%key259456%_))))
                      (if _%$e259458%_
                          _%$e259458%_
                          (if (##structure-instance-of?
                               _%bind259417%_
                               'gx#local-binding::t)
                              (let ((_%gid259462%_
                                     (gxc#generate-runtime-gensym-reference__0
                                      _%eid259419%_)))
                                (let* ((_%h259472%_ _%ht259420%_)
                                       (_%key259475%_ _%eid259419%_)
                                       (_%value259478%_ _%gid259462%_)
                                       (_%key259500%_
                                        (let ((_%owner259492%_ _%h259472%_)
                                              (_%candidate259494%_
                                               _%key259475%_))
                                          _%candidate259494%_))
                                       (_%value259510%_
                                        (let ((_%owner259502%_ _%h259472%_)
                                              (_%candidate259504%_
                                               _%value259478%_))
                                          _%candidate259504%_)))
                                  (##fast-call
                                   __hash-put!
                                   _%h259472%_
                                   _%key259500%_
                                   _%value259510%_))
                                _%gid259462%_)
                              (if (##structure-instance-of?
                                   _%bind259417%_
                                   'gx#module-binding::t)
                                  (let ((_%gid259519%_
                                         (let ((_%$e259513%_
                                                (##structure-ref
                                                 (##unchecked-structure-ref
                                                  _%bind259417%_
                                                  '8
                                                  '#f
                                                  '#f)
                                                 '6
                                                 gx#module-context::t
                                                 '#f)))
                                           (if _%$e259513%_
                                               (let ((_%ns259516%_
                                                      _%$e259513%_))
                                                 (declare (not safe))
                                                 (make-symbol__1
                                                  _%ns259516%_
                                                  '"#"
                                                  _%eid259419%_))
                                               (gxc#generate-runtime-gensym-reference__0
                                                _%eid259419%_)))))
                                    (let* ((_%h259528%_ _%ht259420%_)
                                           (_%key259531%_ _%eid259419%_)
                                           (_%value259534%_ _%gid259519%_)
                                           (_%key259556%_
                                            (let ((_%owner259548%_ _%h259528%_)
                                                  (_%candidate259550%_
                                                   _%key259531%_))
                                              _%candidate259550%_))
                                           (_%value259566%_
                                            (let ((_%owner259558%_ _%h259528%_)
                                                  (_%candidate259560%_
                                                   _%value259534%_))
                                              _%candidate259560%_)))
                                      (##fast-call
                                       __hash-put!
                                       _%h259528%_
                                       _%key259556%_
                                       _%value259566%_))
                                    _%gid259519%_)
                                  (gxc#raise-compile-error
                                   '"Cannot compile reference to uninterned binding"
                                   _%id259412%_
                                   _%eid259419%_
                                   _%bind259417%_))))))))
            (if (let ((__tmp261295
                       (let () (##fast-call gx#stx-e _%id259412%_))))
                  (##fast-call interned-symbol? __tmp261295))
                (let () (##fast-call gx#stx-e _%id259412%_))
                (gxc#raise-compile-error
                 '"Cannot compile reference to uninterned identifier"
                 _%id259412%_))))))
  (define gxc#generate-runtime-binding-id*
    (lambda (_%id259410%_)
      (if (let () (##fast-call gx#identifier? _%id259410%_))
          (gxc#generate-runtime-binding-id _%id259410%_)
          (gxc#generate-runtime-temporary__0))))
  (define gxc#generate-runtime-temporary__%
    (lambda (_%top259397%_)
      (if _%top259397%_
          (let ((_%ns259399%_
                 (##structure-ref
                  (let ((__tmp261296
                         (let ()
                           (declare (not safe))
                           (gx#current-expander-context))))
                    (##fast-call gx#core-context-top__1 __tmp261296))
                  '6
                  gx#module-context::t
                  '#f))
                (_%phi259400%_
                 (let () (declare (not safe)) (gx#current-expander-phi))))
            (if _%ns259399%_
                (if (fxpositive? _%phi259400%_)
                    (let ((__tmp261298 (number->string _%phi259400%_))
                          (__tmp261297 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1
                       _%ns259399%_
                       '"["
                       __tmp261298
                       '"]#_"
                       __tmp261297
                       '"_"))
                    (let ((__tmp261299 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1 _%ns259399%_ '"#_" __tmp261299 '"_")))
                (if (fxpositive? _%phi259400%_)
                    (let ((__tmp261301 (number->string _%phi259400%_))
                          (__tmp261300 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1
                       '"["
                       __tmp261301
                       '"]#_"
                       __tmp261300
                       '"_"))
                    (let ((__tmp261302 (##gensym)))
                      (declare (not safe))
                      (make-symbol__1 '"_" __tmp261302 '"_")))))
          (let ((__tmp261303 (##gensym)))
            (declare (not safe))
            (make-symbol__1 '"_" __tmp261303 '"_")))))
  (define gxc#generate-runtime-temporary__0
    (lambda ()
      (let ((_%top259406%_ '#f))
        (gxc#generate-runtime-temporary__% _%top259406%_))))
  (define gxc#generate-runtime-temporary
    (lambda (#!optional (_g261304_ '#!missing-argument))
      (cond ((##eq? _g261304_ '#!missing-argument)
             (gxc#generate-runtime-temporary__0))
            (else (gxc#generate-runtime-temporary__% _g261304_)))))
  (define gxc#generate-runtime-gensym-reference__%
    (lambda (_%sym259212%_ _%quote?259213%_)
      (let* ((_%ht259215%_
              (##structure-ref
               (let () (declare (not safe)) (gxc#current-compile-symbol-table))
               '1
               gxc#symbol-table::t
               '#f))
             (_%$e259250%_
              (let* ((_%h259224%_ _%ht259215%_)
                     (_%key259227%_ _%sym259212%_)
                     (_%key259248%_
                      (let ((_%owner259240%_ _%h259224%_)
                            (_%candidate259242%_ _%key259227%_))
                        _%candidate259242%_)))
                (##fast-call __hash-get _%h259224%_ _%key259248%_))))
        (if _%$e259250%_
            _%$e259250%_
            (let _%loop259254%_ ((_%name259256%_ _%sym259212%_))
              (let ((_%g259258%_
                     (if _%quote?259213%_
                         (let ((__tmp261305
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-timestamp))))
                           (declare (not safe))
                           (make-symbol__1
                            '"__"
                            _%name259256%_
                            '"__"
                            __tmp261305))
                         (let ()
                           (declare (not safe))
                           (make-symbol__1 '"_%" _%name259256%_ '"%_")))))
                (if (let* ((_%h259270%_ _%ht259215%_)
                           (_%key259273%_ _%g259258%_)
                           (_%key259294%_
                            (let ((_%owner259286%_ _%h259270%_)
                                  (_%candidate259288%_ _%key259273%_))
                              _%candidate259288%_)))
                      (##fast-call __hash-get _%h259270%_ _%key259294%_))
                    (let ((__tmp261306
                           (let ()
                             (declare (not safe))
                             (make-symbol__1 _%name259256%_ '"_"))))
                      (declare (not safe))
                      (_%loop259254%_ __tmp261306))
                    (begin
                      (let* ((_%h259301%_ _%ht259215%_)
                             (_%key259304%_ _%g259258%_)
                             (_%value259307%_ _%sym259212%_)
                             (_%key259329%_
                              (let ((_%owner259321%_ _%h259301%_)
                                    (_%candidate259323%_ _%key259304%_))
                                _%candidate259323%_))
                             (_%value259339%_
                              (let ((_%owner259331%_ _%h259301%_)
                                    (_%candidate259333%_ _%value259307%_))
                                _%candidate259333%_)))
                        (##fast-call
                         __hash-put!
                         _%h259301%_
                         _%key259329%_
                         _%value259339%_))
                      (let* ((_%h259346%_ _%ht259215%_)
                             (_%key259349%_ _%sym259212%_)
                             (_%value259352%_ _%g259258%_)
                             (_%key259374%_
                              (let ((_%owner259366%_ _%h259346%_)
                                    (_%candidate259368%_ _%key259349%_))
                                _%candidate259368%_))
                             (_%value259384%_
                              (let ((_%owner259376%_ _%h259346%_)
                                    (_%candidate259378%_ _%value259352%_))
                                _%candidate259378%_)))
                        (##fast-call
                         __hash-put!
                         _%h259346%_
                         _%key259374%_
                         _%value259384%_))
                      _%g259258%_))))))))
  (define gxc#generate-runtime-gensym-reference__0
    (lambda (_%sym259389%_)
      (let ((_%quote?259391%_ '#f))
        (gxc#generate-runtime-gensym-reference__%
         _%sym259389%_
         _%quote?259391%_))))
  (define gxc#generate-runtime-gensym-reference
    (lambda (_g261307_ #!optional (_g261308_ '#!missing-argument))
      (cond ((##eq? _g261308_ '#!missing-argument)
             (gxc#generate-runtime-gensym-reference__0 _g261307_))
            (else
             (gxc#generate-runtime-gensym-reference__% _g261307_ _g261308_)))))
  (define gxc#generate-runtime-identifier
    (lambda (_%id259209%_)
      (gxc#generate-runtime-identifier-key
       (let () (##fast-call gx#core-identifier-key _%id259209%_)))))
  (define gxc#generate-runtime-identifier-key
    (lambda (_%key259126%_)
      (if (let () (##fast-call interned-symbol? _%key259126%_))
          _%key259126%_
          (if (uninterned-symbol? _%key259126%_)
              (gxc#generate-runtime-gensym-reference__0 _%key259126%_)
              (let* ((_%$%key259130259137%_ _%key259126%_)
                     (_%$%E259132259141%_
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (error '"No clause matching"
                                 _%$%key259130259137%_
                                 '([eid . mark])))
                        '#!void))
                     (_%$%K259133259197%_
                      (lambda (_%mark259144%_ _%eid259145%_)
                        (let ((_%$e259147%_
                               (##structure-ref
                                _%mark259144%_
                                '1
                                gx#expander-mark::t
                                '#f)))
                          (if _%$e259147%_
                              (let* ((_%ht259150%_ _%$e259147%_)
                                     (_%$e259190%_
                                      (let* ((_%h259164%_ _%ht259150%_)
                                             (_%key259167%_ _%eid259145%_))
                                        (if (##structure-instance-of?
                                             _%h259164%_
                                             'Table::template::t)
                                            (let ((_%key259188%_
                                                   (let ((_%owner259180%_
                                                          _%h259164%_)
                                                         (_%candidate259182%_
                                                          _%key259167%_))
                                                     ((let* ((_%obj259185%_
                                                              _%owner259180%_)
                                                             (__method261240
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         method-ref
                         _%obj259185%_
                         '|[:0:]#Table::check-argument-0|))))
                (if __method261240
                    (let ()
                      (declare (not safe))
                      (__method261240 _%obj259185%_))
                    (begin
                      (let ()
                        (declare (not safe))
                        (error '"Missing method"
                               _%obj259185%_
                               '|[:0:]#Table::check-argument-0|))
                      '#!void)))
              _%candidate259182%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               __hash-get
                                               _%h259164%_
                                               _%key259188%_))
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (raise-contract-violation-error
                                                 '"contract violation"
                                                 'context:
                                                 'gerbil/compiler/base
                                                 'contract:
                                                 '(Table::template? h)
                                                 'value:
                                                 _%h259164%_))
                                              '#!void)))))
                                (if _%$e259190%_
                                    (let ((_%id259193%_ _%$e259190%_))
                                      (if (let ()
                                            (##fast-call
                                             interned-symbol?
                                             _%id259193%_))
                                          _%id259193%_
                                          (gxc#generate-runtime-gensym-reference__0
                                           _%id259193%_)))
                                    (gxc#generate-runtime-identifier-key
                                     _%eid259145%_)))
                              (gxc#generate-runtime-identifier-key
                               _%eid259145%_))))))
                (if (pair? _%$%key259130259137%_)
                    (let ((_%$%hd259134259200%_ (##car _%$%key259130259137%_))
                          (_%$%tl259135259202%_ (##cdr _%$%key259130259137%_)))
                      (let* ((_%eid259205%_ _%$%hd259134259200%_)
                             (_%mark259207%_ _%$%tl259135259202%_))
                        (declare (not safe))
                        (_%$%K259133259197%_ _%mark259207%_ _%eid259205%_)))
                    (let () (declare (not safe)) (_%$%E259132259141%_))))))))
  (define gxc#runtime-identifier=?
    (lambda (_%id1259119%_ _%id2259120%_)
      (letrec ((_%symbol-e259122%_
                (lambda (_%id259124%_)
                  (if (symbol? _%id259124%_)
                      _%id259124%_
                      (gxc#generate-runtime-binding-id _%id259124%_)))))
        (eq? (let () (declare (not safe)) (_%symbol-e259122%_ _%id1259119%_))
             (let ()
               (declare (not safe))
               (_%symbol-e259122%_ _%id2259120%_))))))
  (define gxc#mutable-binding?
    (lambda (_%id259113%_)
      (let ((_%bind259115%_ (gxc#compile-resolve-identifier _%id259113%_)))
        (if (##structure-instance-of? _%bind259115%_ 'gx#runtime-binding::t)
            (##unchecked-structure-ref _%bind259115%_ '7 '#f '#f)
            (if _%bind259115%_
                '#f
                (##structure-direct-instance-of?
                 _%id259113%_
                 'gx#syntax-quote::t))))))
  (define gxc#identifier-symbol
    (lambda (_%stx259111%_)
      (if (##structure-direct-instance-of? _%stx259111%_ 'gx#syntax-quote::t)
          (gxc#generate-runtime-binding-id _%stx259111%_)
          (let () (##fast-call gx#stx-e _%stx259111%_)))))
  (define gxc#runtime-identifier-properties__%
    (lambda (_%id258981%_ _%encode-type258982%_ _%lift-type258983%_)
      (let* ((_%bind258985%_ (gxc#compile-resolve-identifier _%id258981%_))
             (_%runtime-props259021%_
              (if (##structure-instance-of?
                   _%bind258985%_
                   'gx#runtime-binding::t)
                  (let* ((_%props258996%_
                          (let ((_%$e258990%_
                                 (##unchecked-structure-ref
                                  _%bind258985%_
                                  '6
                                  '#f
                                  '#f)))
                            (if _%$e258990%_
                                (let ((_%macro-id258993%_ _%$e258990%_))
                                  (cons 'macro:
                                        (cons (gxc#generate-runtime-identifier
                                               _%macro-id258993%_)
                                              '())))
                                '())))
                         (_%props259017%_
                          (let ((_%$e258998%_
                                 (##unchecked-structure-ref
                                  _%bind258985%_
                                  '5
                                  '#f
                                  '#f)))
                            (if _%$e258998%_
                                (let* ((_%type259001%_ _%$e258998%_)
                                       (_%$e259003%_
                                        (if _%lift-type258983%_
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%type259001%_
                                               ':type-initializer))
                                            '#f)))
                                  (if _%$e259003%_
                                      (let ((_%initializer259006%_
                                             _%$e259003%_))
                                        (cons 'type:
                                              (cons (_%lift-type258983%_
                                                     _%id258981%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%initializer259006%_
                                                        _%type259001%_)))
                                                    _%props258996%_)))
                                      (let ((_%$e259008%_
                                             (let ()
                                               (##fast-call
                                                method-ref
                                                _%type259001%_
                                                ':repr))))
                                        (if _%$e259008%_
                                            (let* ((_%method259011%_
                                                    _%$e259008%_)
                                                   (_%repr259013%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%method259011%_
                                                       _%type259001%_))))
                                              (cons 'type:
                                                    (cons (_%encode-type258982%_
                                                           _%repr259013%_)
                                                          _%props258996%_)))
                                            (gxc#raise-compile-error
                                             '"unrepresentable type"
                                             _%id258981%_
                                             _%type259001%_)))))
                                _%props258996%_))))
                    (if (and (##structure-instance-of?
                              _%bind258985%_
                              'gx#module-binding::t)
                             (##unchecked-structure-ref
                              _%bind258985%_
                              '7
                              '#f
                              '#f))
                        (cons 'mutable: (cons '#t _%props259017%_))
                        _%props259017%_))
                  '()))
             (_%$e259024%_
              (##structure-ref _%bind258985%_ '4 gx#binding::t '#f)))
        (if _%$e259024%_
            (let ((_%props259027%_ _%$e259024%_))
              (let _%loop259029%_ ((_%tail259031%_ _%props259027%_)
                                   (_%result259032%_ _%runtime-props259021%_))
                (let* ((_%$%tail259033259044%_ _%tail259031%_)
                       (_%$%E259036259048%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (error '"No clause matching"
                                   _%$%tail259033259044%_
                                   '([key value . rest])
                                   '([])))
                          '#!void)))
                  (let ((_%$%K259038259073%_
                         (lambda (_%rest259059%_ _%value259060%_ _%key259061%_)
                           (if (eq? _%key259061%_ 'unchecked-entry:)
                               (let ()
                                 (declare (not safe))
                                 (_%loop259029%_
                                  _%rest259059%_
                                  _%result259032%_))
                               (if (memq _%key259061%_
                                         '(checked-entry: instance-selector:))
                                   (let* ((_%id259065%_
                                           (gxc#generate-runtime-identifier-key
                                            (##structure-ref
                                             (gxc#compile-resolve-identifier
                                              _%value259060%_)
                                             '2
                                             gx#binding::t
                                             '#f)))
                                          (__tmp261309
                                           (cons _%key259061%_
                                                 (cons (cons '%#quote-syntax
                                                             (cons _%id259065%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               _%result259032%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (declare (not safe))
                                     (_%loop259029%_
                                      _%rest259059%_
                                      __tmp261309))
                                   (let ((_%$e259067%_
                                          (let ()
                                            (##fast-call
                                             method-ref
                                             _%value259060%_
                                             ':repr))))
                                     (if _%$e259067%_
                                         (let* ((_%repr259070%_ _%$e259067%_)
                                                (__tmp261310
                                                 (cons _%key259061%_
                                                       (cons (_%encode-type258982%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (_%repr259070%_ _%value259060%_)))
                     _%result259032%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%loop259029%_
                                            _%rest259059%_
                                            __tmp261310))
                                         (let ((__tmp261311
                                                (cons _%key259061%_
                                                      (cons (cons 'quote
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%value259060%_ '()))
                    _%result259032%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%loop259029%_
                                            _%rest259059%_
                                            __tmp261311))))))))
                        (_%$%K259037259053%_ (lambda () _%result259032%_)))
                    (let ((_%$%try-match259035259056%_
                           (lambda ()
                             (if (null? _%$%tail259033259044%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%$%K259037259053%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%E259036259048%_))))))
                      (if (pair? _%$%tail259033259044%_)
                          (let ((_%$%tl259040259078%_
                                 (##cdr _%$%tail259033259044%_))
                                (_%$%hd259039259076%_
                                 (##car _%$%tail259033259044%_)))
                            (if (pair? _%$%tl259040259078%_)
                                (let ((_%$%tl259042259085%_
                                       (##cdr _%$%tl259040259078%_))
                                      (_%$%hd259041259083%_
                                       (##car _%$%tl259040259078%_)))
                                  (let ((_%key259081%_ _%$%hd259039259076%_)
                                        (_%value259088%_ _%$%hd259041259083%_)
                                        (_%rest259090%_ _%$%tl259042259085%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K259038259073%_
                                       _%rest259090%_
                                       _%value259088%_
                                       _%key259081%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E259036259048%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%try-match259035259056%_))))))))
            _%runtime-props259021%_))))
  (define gxc#runtime-identifier-properties__0
    (lambda (_%id259096%_)
      (let* ((_%encode-type259098%_ identity) (_%lift-type259100%_ '#f))
        (gxc#runtime-identifier-properties__%
         _%id259096%_
         _%encode-type259098%_
         _%lift-type259100%_))))
  (define gxc#runtime-identifier-properties__1
    (lambda (_%id259102%_ _%encode-type259103%_)
      (let ((_%lift-type259105%_ '#f))
        (gxc#runtime-identifier-properties__%
         _%id259102%_
         _%encode-type259103%_
         _%lift-type259105%_))))
  (define gxc#runtime-identifier-properties
    (lambda (_g261312_
             #!optional
             (_g261313_ '#!missing-argument)
             (_g261314_ '#!missing-argument))
      (cond ((##eq? _g261313_ '#!missing-argument)
             (gxc#runtime-identifier-properties__0 _g261312_))
            ((##eq? _g261314_ '#!missing-argument)
             (gxc#runtime-identifier-properties__1 _g261312_ _g261313_))
            (else
             (gxc#runtime-identifier-properties__%
              _g261312_
              _g261313_
              _g261314_)))))
  (define gxc#__compile-jobs '())
  (define gxc#__available-cores
    (string->number (##getenv '"GERBIL_BUILD_CORES" '"1")))
  (define gxc#__jobs-mx (make-mutex))
  (define gxc#__jobs-cv (make-condition-variable))
  (define gxc#add-compile-job!__%
    (lambda (_%thunk258967%_ _%name258968%_)
      (gxc#queue-compile-job! _%thunk258967%_ _%name258968%_ '0)))
  (define gxc#add-compile-job!__0
    (lambda (_%thunk258973%_)
      (let ((_%name258975%_
             (let () (declare (not safe)) (gxc#current-compile-context))))
        (gxc#add-compile-job!__% _%thunk258973%_ _%name258975%_))))
  (define gxc#add-compile-job!
    (lambda (_g261315_ #!optional (_g261316_ '#!missing-argument))
      (cond ((##eq? _g261316_ '#!missing-argument)
             (gxc#add-compile-job!__0 _g261315_))
            (else (gxc#add-compile-job!__% _g261315_ _g261316_)))))
  (define gxc#queue-compile-job!
    (lambda (_%thunk258960%_ _%name258961%_ _%input-size258962%_)
      (let ((_%job258964%_
             (cons _%input-size258962%_
                   (gxc#make-compile-job _%thunk258960%_ _%name258961%_))))
        (mutex-lock! gxc#__jobs-mx)
        (set! gxc#__compile-jobs (cons _%job258964%_ gxc#__compile-jobs))
        (mutex-unlock! gxc#__jobs-mx))))
  (define gxc#pending-compile-jobs
    (lambda ()
      (mutex-lock! gxc#__jobs-mx)
      (let ((_%result258955%_ (reverse! gxc#__compile-jobs)))
        (set! gxc#__compile-jobs '())
        (mutex-unlock! gxc#__jobs-mx)
        (map cdr
             (list-sort!
              (lambda (_%a258957%_ _%b258958%_)
                (> (car _%a258957%_) (car _%b258958%_)))
              _%result258955%_)))))
  (define gxc#execute-pending-compile-jobs!__%
    (lambda (_%cores258923%_)
      (if (and _%cores258923%_
               (not (and (fixnum? _%cores258923%_)
                         (##fx> _%cores258923%_ '0))))
          (let ()
            (declare (not safe))
            (error '"invalid native compilation concurrency" _%cores258923%_))
          '#!void)
      (let ((_%saved-cores258925%_ gxc#__available-cores))
        (if _%cores258923%_
            (set! gxc#__available-cores _%cores258923%_)
            '#!void)
        (let ((__tmp261318
               (lambda ()
                 (let _%drain258928%_ ()
                   (let ((_%pending258931%_ (gxc#pending-compile-jobs))
                         (_%failure258932%_ '#f))
                     (if (null? _%pending258931%_)
                         '#!void
                         (begin
                           (for-each thread-start! _%pending258931%_)
                           (for-each
                            (lambda (_%job258940%_)
                              (let ((__tmp261320
                                     (lambda (_%exn258942%_)
                                       (if _%failure258932%_
                                           '#!void
                                           (set! _%failure258932%_
                                                 (list _%exn258942%_)))))
                                    (__tmp261319
                                     (lambda () (gxc#join! _%job258940%_))))
                                (##fast-call
                                 with-catch
                                 __tmp261320
                                 __tmp261319)))
                            _%pending258931%_)
                           (if _%failure258932%_
                               (let ((__tmp261321 (car _%failure258932%_)))
                                 (##fast-call raise __tmp261321))
                               (let ()
                                 (declare (not safe))
                                 (_%drain258928%_)))))))))
              (__tmp261317
               (lambda () (set! gxc#__available-cores _%saved-cores258925%_))))
          (##fast-call with-unwind-protect __tmp261318 __tmp261317)))))
  (define gxc#execute-pending-compile-jobs!__0
    (lambda ()
      (let ((_%cores258950%_ '#f))
        (gxc#execute-pending-compile-jobs!__% _%cores258950%_))))
  (define gxc#execute-pending-compile-jobs!
    (lambda (#!optional (_g261322_ '#!missing-argument))
      (cond ((##eq? _g261322_ '#!missing-argument)
             (gxc#execute-pending-compile-jobs!__0))
            (else (gxc#execute-pending-compile-jobs!__% _g261322_)))))
  (define gxc#make-compile-job
    (lambda (_%thunk258911%_ _%name258912%_)
      (make-thread
       (lambda ()
         (let _%loop258915%_ ()
           (mutex-lock! gxc#__jobs-mx)
           (if (> gxc#__available-cores '0)
               (begin
                 (set! gxc#__available-cores (- gxc#__available-cores '1))
                 (mutex-unlock! gxc#__jobs-mx)
                 (let ((__tmp261323
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (displayln
                             '"... execute compile job "
                             _%name258912%_)))))
                   (##fast-call with-lock gxc#__verbose-mutex __tmp261323))
                 (let ((__tmp261324
                        (lambda ()
                          (let ((__tmp261326 (lambda () (_%thunk258911%_)))
                                (__tmp261325
                                 (lambda ()
                                   (mutex-lock! gxc#__jobs-mx)
                                   (set! gxc#__available-cores
                                         (fx+ gxc#__available-cores '1))
                                   (condition-variable-signal! gxc#__jobs-cv)
                                   (mutex-unlock! gxc#__jobs-mx))))
                            (##fast-call
                             with-unwind-protect
                             __tmp261326
                             __tmp261325)))))
                   (##fast-call with-catch raise __tmp261324)))
               (begin
                 (mutex-unlock! gxc#__jobs-mx gxc#__jobs-cv)
                 (let () (declare (not safe)) (_%loop258915%_))))))
       _%name258912%_)))
  (define gxc#join!
    (lambda (_%thread258906%_)
      (let ((__tmp261328
             (lambda (_%exn258908%_)
               (if (let () (##fast-call uncaught-exception? _%exn258908%_))
                   (let ((__tmp261329
                          (let ()
                            (##fast-call
                             uncaught-exception-reason
                             _%exn258908%_))))
                     (##fast-call raise __tmp261329))
                   (let () (##fast-call raise _%exn258908%_)))))
            (__tmp261327 (lambda () (thread-join! _%thread258906%_))))
        (##fast-call with-catch __tmp261328 __tmp261327)))))
