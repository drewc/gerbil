(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define raise-contract-violation-error
    (let ((_%val179569%_ error))
      (if (procedure? _%val179569%_)
          _%val179569%_
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@13.37-13.42"
               'contract:
               '(procedure? val)
               'value:
               _%val179569%_))
            '#!void))))
  (set! raise-contract-violation-error
        (let ((_%val179566%_ raise-contract-violation-error)) _%val179566%_))
  (define displayln
    (lambda _%args179563%_
      (let () (for-each display _%args179563%_) (newline))))
  (define display* (lambda _%args179560%_ (for-each display _%args179560%_)))
  (define __file-newer?
    (lambda (_%file1179467%_ _%file2179468%_)
      (let* ((_%file1179477%_ _%file1179467%_)
             (_%file2179482%_ _%file2179468%_))
        (letrec ((_%__modification-time179495%_
                  (lambda (_%file179539%_)
                    (let ((_%file179548%_ _%file179539%_))
                      (##time->seconds
                       (##file-info-last-modification-time
                        (##file-info _%file179548%_ '#t))))))
                 (_%modification-time179496%_
                  (lambda (_%file179518%_)
                    (let ((_%file179527%_ _%file179518%_))
                      (declare (not safe))
                      (_%__modification-time179495%_ _%file179527%_)))))
          (##fl> (let* ((_%file179498%_ _%file1179477%_)
                        (_%file179502%_ _%file179498%_))
                   (declare (not safe))
                   (_%__modification-time179495%_ _%file179502%_))
                 (let* ((_%file179508%_ _%file2179482%_)
                        (_%file179512%_ _%file179508%_))
                   (declare (not safe))
                   (_%__modification-time179495%_ _%file179512%_)))))))
  (define file-newer?
    (lambda (_%file1179436%_ _%file2179437%_)
      (let* ((_%file1179449%_
              (let ((_%val179446%_ _%file1179436%_))
                (if (string? _%val179446%_)
                    _%val179446%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@75.20-75.25"
                         'contract:
                         '(string? val)
                         'value:
                         _%val179446%_))
                      '#!void))))
             (_%file2179457%_
              (let ((_%val179454%_ _%file2179437%_))
                (if (string? _%val179454%_)
                    _%val179454%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@76.20-76.25"
                         'contract:
                         '(string? val)
                         'value:
                         _%val179454%_))
                      '#!void)))))
        (__file-newer? _%file1179449%_ _%file2179457%_))))
  (define __create-directory*__%
    (lambda (_%dir179222%_ _%perms179223%_)
      (let* ((_%dir179232%_ _%dir179222%_) (_%perms179237%_ _%perms179223%_))
        (letrec ((_%__create1179250%_
                  (lambda (_%path179402%_)
                    (let ((_%path179411%_ _%path179402%_))
                      (if (##file-exists? _%path179411%_)
                          (if (eq? (file-type _%path179411%_) 'directory)
                              '#!void
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"Path component is not a directory"
                                   'value:
                                   _%path179411%_))
                                '#!void))
                          (if _%perms179237%_
                              (create-directory
                               (cons 'path:
                                     (cons _%path179411%_
                                           (cons 'permissions:
                                                 (cons _%perms179237%_ '())))))
                              (create-directory _%path179411%_))))))
                 (_%create1179251%_
                  (lambda (_%path179381%_)
                    (let ((_%path179390%_ _%path179381%_))
                      (declare (not safe))
                      (_%__create1179250%_ _%path179390%_)))))
          (if (##file-exists? _%dir179232%_)
              '#!void
              (let _%lp179253%_ ((_%start179255%_ '0))
                (let* ((_%start179265%_ _%start179255%_)
                       (_%$e179333%_
                        (let* ((_%str179277%_ _%dir179232%_)
                               (_%criterion179280%_ '#\/)
                               (_%start179283%_ _%start179265%_)
                               (_%end179286%_ '#f)
                               (_%str179293%_
                                (let ((_%val179290%_ _%str179277%_))
                                  _%val179290%_)))
                          (if (let ((_%$e179305%_ '#t))
                                (and _%$e179305%_ _%$e179305%_))
                              (let ((_%criterion179309%_ _%criterion179280%_))
                                (if (fx>=0? _%start179283%_)
                                    (let ((_%start179314%_ _%start179283%_))
                                      (if (let ((_%$e179321%_ '#t))
                                            (and _%$e179321%_ _%$e179321%_))
                                          (let ((_%end179328%_ _%end179286%_))
                                            (__string-index__%
                                             _%str179293%_
                                             _%criterion179309%_
                                             _%start179314%_
                                             _%end179328%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (raise-contract-violation-error
                                               '"contract violation"
                                               'context:
                                               'gerbil/runtime/util
                                               'contract:
                                               '(maybe (in-range-inclusive?
                                                        #f
                                                        (string-length str)))
                                               'value:
                                               _%end179286%_))
                                            '#!void)))
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         'gerbil/runtime/util
                                         'contract:
                                         'fx>=0?
                                         'value:
                                         _%start179283%_))
                                      '#!void)))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/util
                                   'contract:
                                   '(? (or char? procedure?))
                                   'value:
                                   _%criterion179280%_))
                                '#!void)))))
                  (if _%$e179333%_
                      (let ((_%x179346%_ _%$e179333%_))
                        (if (##fx> _%x179346%_ '0)
                            (let* ((_%path179358%_
                                    (substring _%dir179232%_ '0 _%x179346%_))
                                   (_%path179362%_ _%path179358%_))
                              (declare (not safe))
                              (_%__create1179250%_ _%path179362%_))
                            '#!void)
                        (let ((__tmp183254 (##fx+ _%x179346%_ '1)))
                          (declare (not safe))
                          (_%lp179253%_ __tmp183254)))
                      (let* ((_%path179370%_ _%dir179232%_)
                             (_%path179374%_ _%path179370%_))
                        (declare (not safe))
                        (_%__create1179250%_ _%path179374%_))))))
          '#!void))))
  (define __create-directory*__0
    (lambda (_%dir179429%_)
      (let ((_%perms179431%_ '493))
        (__create-directory*__% _%dir179429%_ _%perms179431%_))))
  (define __create-directory*
    (lambda (_g183255_ #!optional (_g183256_ '#!missing-argument))
      (cond ((##eq? _g183256_ '#!missing-argument)
             (__create-directory*__0 _g183255_))
            (else (__create-directory*__% _g183255_ _g183256_)))))
  (define create-directory*__%
    (lambda (_%dir179180%_ _%perms179181%_)
      (let* ((_%dir179193%_
              (let ((_%val179190%_ _%dir179180%_))
                (if (string? _%val179190%_)
                    _%val179190%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@86.26-86.29"
                         'contract:
                         '(string? val)
                         'value:
                         _%val179190%_))
                      '#!void))))
             (_%perms179201%_
              (let ((_%val179198%_ _%perms179181%_))
                (if (fixnum? _%val179198%_)
                    _%val179198%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@87.26-87.31"
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val179198%_))
                      '#!void)))))
        (__create-directory*__% _%dir179193%_ _%perms179201%_))))
  (define create-directory*__0
    (lambda (_%dir179214%_)
      (let ((_%perms179216%_ '493))
        (create-directory*__% _%dir179214%_ _%perms179216%_))))
  (define create-directory*
    (lambda (_g183257_ #!optional (_g183258_ '#!missing-argument))
      (cond ((##eq? _g183258_ '#!missing-argument)
             (create-directory*__0 _g183257_))
            (else (create-directory*__% _g183257_ _g183258_)))))
  (define __move-file__%
    (lambda (_%src179124%_ _%dest179125%_ _%replace?179126%_)
      (let* ((_%src179135%_ _%src179124%_)
             (_%dest179140%_ _%dest179125%_)
             (_%replace?179143%_ _%replace?179126%_))
        (letrec ((_%force-move-it179153%_
                  (lambda ()
                    (let ((_%tmp179159%_
                           (if _%replace?179143%_
                               (if (##file-exists? _%dest179140%_)
                                   (##string-append
                                    _%dest179140%_
                                    '"."
                                    (number->string (##current-time-point)))
                                   '#f)
                               '#f)))
                      (if _%tmp179159%_
                          (##rename-file _%dest179140%_ _%tmp179159%_)
                          '#!void)
                      (with-exception-catcher
                       (lambda (_%e179161%_)
                         (if _%tmp179159%_
                             (##rename-file _%tmp179159%_ _%dest179140%_ '#t)
                             '#!void)
                         (raise _%e179161%_))
                       (lambda ()
                         (let ((_%fi179164%_ (##file-info _%src179135%_ '#f)))
                           (if (eq? (##file-info-type _%fi179164%_)
                                    'symbolic-link)
                               (##create-symbolic-link
                                (path-normalize _%src179135%_)
                                _%dest179140%_)
                               (##copy-file _%src179135%_ _%dest179140%_)))
                         (##delete-file _%src179135%_)
                         (if _%tmp179159%_
                             (with-exception-catcher
                              void
                              (lambda () (##delete-file _%tmp179159%_)))
                             '#!void)))))))
          (with-exception-catcher
           (lambda (_%e179155%_)
             (if (##file-exists? _%src179135%_)
                 (let () (declare (not safe)) (_%force-move-it179153%_))
                 (raise _%e179155%_)))
           (lambda ()
             (##rename-file _%src179135%_ _%dest179140%_ _%replace?179143%_)))
          '#!void))))
  (define __move-file__0
    (lambda (_%src179170%_ _%dest179171%_)
      (let ((_%replace?179173%_ '#t))
        (__move-file__% _%src179170%_ _%dest179171%_ _%replace?179173%_))))
  (define __move-file
    (lambda (_g183259_ _g183260_ #!optional (_g183261_ '#!missing-argument))
      (cond ((##eq? _g183261_ '#!missing-argument)
             (__move-file__0 _g183259_ _g183260_))
            (else (__move-file__% _g183259_ _g183260_ _g183261_)))))
  (define move-file__%
    (lambda (_%src179073%_ _%dest179074%_ _%replace?179075%_)
      (let* ((_%src179087%_
              (let ((_%val179084%_ _%src179073%_))
                (if (string? _%val179084%_)
                    _%val179084%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@112.18-112.21"
                         'contract:
                         '(string? val)
                         'value:
                         _%val179084%_))
                      '#!void))))
             (_%dest179095%_
              (let ((_%val179092%_ _%dest179074%_))
                (if (string? _%val179092%_)
                    _%val179092%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@112.34-112.38"
                         'contract:
                         '(string? val)
                         'value:
                         _%val179092%_))
                      '#!void))))
             (_%replace?179101%_
              (let ((_%val179098%_ _%replace?179075%_))
                (if (boolean? _%val179098%_)
                    _%val179098%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@112.51-112.59"
                         'contract:
                         '(boolean? val)
                         'value:
                         _%val179098%_))
                      '#!void)))))
        (__move-file__% _%src179087%_ _%dest179095%_ _%replace?179101%_))))
  (define move-file__0
    (lambda (_%src179114%_ _%dest179115%_)
      (let ((_%replace?179117%_ '#t))
        (move-file__% _%src179114%_ _%dest179115%_ _%replace?179117%_))))
  (define move-file
    (lambda (_g183262_ _g183263_ #!optional (_g183264_ '#!missing-argument))
      (cond ((##eq? _g183264_ '#!missing-argument)
             (move-file__0 _g183262_ _g183263_))
            (else (move-file__% _g183262_ _g183263_ _g183264_)))))
  (define absent-obj (##absent-object))
  (define absent-value '#(#!void))
  (define true (lambda _%ignore179069%_ '#t))
  (define true? (lambda (_%obj179066%_) (eq? _%obj179066%_ '#t)))
  (define false (lambda _%ignore179063%_ '#f))
  (define void (lambda _%ignore179060%_ '#!void))
  (define void? (lambda (_%obj179057%_) (eq? _%obj179057%_ '#!void)))
  (define dssl-object?
    (lambda (_%obj179054%_)
      (if (memq _%obj179054%_ '(#!key #!rest #!optional)) '#t '#f)))
  (define dssl-key-object? (lambda (_%obj179051%_) (eq? _%obj179051%_ '#!key)))
  (define dssl-rest-object?
    (lambda (_%obj179048%_) (eq? _%obj179048%_ '#!rest)))
  (define dssl-optional-object?
    (lambda (_%obj179045%_) (eq? _%obj179045%_ '#!optional)))
  (define immediate?
    (lambda (_%obj179042%_) (not (##mem-allocated? _%obj179042%_))))
  (define u8?
    (lambda (_%x179039%_)
      (if (fixnum? _%x179039%_) (##fx<= '0 _%x179039%_ '255) '#f)))
  (define s8?
    (lambda (_%x179036%_)
      (if (fixnum? _%x179036%_) (##fx<= '-128 _%x179036%_ '127) '#f)))
  (define u16?
    (lambda (_%x179033%_)
      (if (fixnum? _%x179033%_) (##fx<= '0 _%x179033%_ '65535) '#f)))
  (define s16?
    (lambda (_%x179029%_)
      (if (fixnum? _%x179029%_) (##fx<= '-32768 _%x179029%_ '32767) '#f)))
  (define u32?
    (lambda (_%x179026%_)
      (if (exact-integer? _%x179026%_) (<= '0 _%x179026%_ '4294967295) '#f)))
  (define s32?
    (lambda (_%x179023%_)
      (if (exact-integer? _%x179023%_)
          (<= '-2147483648 _%x179023%_ '2147483647)
          '#f)))
  (define u64?
    (lambda (_%x179020%_)
      (if (exact-integer? _%x179020%_)
          (<= '0 _%x179020%_ '18446744073709551615)
          '#f)))
  (define s64?
    (lambda (_%x179016%_)
      (if (exact-integer? _%x179016%_)
          (<= '-9223372036854775808 _%x179016%_ '9223372036854775807)
          '#f)))
  (define pair-or-null?
    (lambda (_%obj179010%_)
      (let ((_%$e179013%_ (pair? _%obj179010%_)))
        (if _%$e179013%_ _%$e179013%_ (null? _%obj179010%_)))))
  (define values-count
    (lambda (_%obj179007%_)
      (if (##values? _%obj179007%_) (##values-length _%obj179007%_) '1)))
  (define __values-ref
    (lambda (_%obj178985%_ _%k178986%_)
      (let ((_%k178995%_ _%k178986%_))
        (if (##values? _%obj178985%_)
            (##values-ref _%obj178985%_ _%k178995%_)
            _%obj178985%_))))
  (define values-ref
    (lambda (_%obj178960%_ _%k178961%_)
      (let ((_%k178973%_
             (let ((_%val178970%_ _%k178961%_))
               (if (fixnum? _%val178970%_)
                   _%val178970%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@269.23-269.24"
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val178970%_))
                     '#!void)))))
        (__values-ref _%obj178960%_ _%k178973%_))))
  (define values->list
    (lambda (_%obj178957%_)
      (if (##values? _%obj178957%_)
          (##values->list _%obj178957%_)
          (list _%obj178957%_))))
  (define __foldl1
    (lambda (_%f178891%_ _%iv178892%_ _%lst178893%_)
      (let* ((_%f178903%_ _%f178891%_) (_%iv178908%_ _%iv178892%_))
        (let _%lp178919%_ ((_%rest178921%_ _%lst178893%_)
                           (_%r178922%_ _%iv178908%_))
          (let* ((_%$%rest178923178931%_ _%rest178921%_)
                 (_%$%else178925178939%_ (lambda () _%r178922%_))
                 (_%$%K178927178945%_
                  (lambda (_%rest178942%_ _%x178943%_)
                    (let ((__tmp183265
                           (let ()
                             (declare (not safe))
                             (_%f178903%_ _%x178943%_ _%r178922%_))))
                      (declare (not safe))
                      (_%lp178919%_ _%rest178942%_ __tmp183265)))))
            (if (pair? _%$%rest178923178931%_)
                (let ((_%$%hd178928178948%_ (##car _%$%rest178923178931%_))
                      (_%$%tl178929178950%_ (##cdr _%$%rest178923178931%_)))
                  (let* ((_%x178953%_ _%$%hd178928178948%_)
                         (_%rest178955%_ _%$%tl178929178950%_))
                    (declare (not safe))
                    (_%$%K178927178945%_ _%rest178955%_ _%x178953%_)))
                (let () (declare (not safe)) (_%$%else178925178939%_))))))))
  (define foldl1
    (lambda (_%f178858%_ _%iv178859%_ _%lst178860%_)
      (if (procedure? _%f178858%_)
          (let* ((_%f178871%_ _%f178858%_) (_%iv178877%_ _%iv178859%_))
            (declare (not safe))
            (__foldl1 _%f178871%_ _%iv178877%_ _%lst178860%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@292.23-292.24"
               'contract:
               'procedure?
               'value:
               _%f178858%_))
            '#!void))))
  (define __foldl2
    (lambda (_%f178753%_ _%iv178754%_ _%lst1178755%_ _%lst2178756%_)
      (let* ((_%f178766%_ _%f178753%_) (_%iv178771%_ _%iv178754%_))
        (let _%lp178782%_ ((_%rest1178784%_ _%lst1178755%_)
                           (_%rest2178785%_ _%lst2178756%_)
                           (_%r178786%_ _%iv178771%_))
          (let* ((_%$%rest1178787178795%_ _%rest1178784%_)
                 (_%$%else178789178803%_ (lambda () _%r178786%_))
                 (_%$%K178791178842%_
                  (lambda (_%rest1178806%_ _%x1178807%_)
                    (let* ((_%$%rest2178808178816%_ _%rest2178785%_)
                           (_%$%else178810178824%_ (lambda () _%r178786%_))
                           (_%$%K178812178830%_
                            (lambda (_%rest2178827%_ _%x2178828%_)
                              (let ((__tmp183266
                                     (let ()
                                       (declare (not safe))
                                       (_%f178766%_
                                        _%x1178807%_
                                        _%x2178828%_
                                        _%r178786%_))))
                                (declare (not safe))
                                (_%lp178782%_
                                 _%rest1178806%_
                                 _%rest2178827%_
                                 __tmp183266)))))
                      (if (pair? _%$%rest2178808178816%_)
                          (let ((_%$%hd178813178833%_
                                 (##car _%$%rest2178808178816%_))
                                (_%$%tl178814178835%_
                                 (##cdr _%$%rest2178808178816%_)))
                            (let* ((_%x2178838%_ _%$%hd178813178833%_)
                                   (_%rest2178840%_ _%$%tl178814178835%_))
                              (declare (not safe))
                              (_%$%K178812178830%_
                               _%rest2178840%_
                               _%x2178838%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else178810178824%_)))))))
            (if (pair? _%$%rest1178787178795%_)
                (let ((_%$%hd178792178845%_ (##car _%$%rest1178787178795%_))
                      (_%$%tl178793178847%_ (##cdr _%$%rest1178787178795%_)))
                  (let* ((_%x1178850%_ _%$%hd178792178845%_)
                         (_%rest1178852%_ _%$%tl178793178847%_))
                    (declare (not safe))
                    (_%$%K178791178842%_ _%rest1178852%_ _%x1178850%_)))
                (let () (declare (not safe)) (_%$%else178789178803%_))))))))
  (define foldl2
    (lambda (_%f178718%_ _%iv178719%_ _%lst1178720%_ _%lst2178721%_)
      (if (procedure? _%f178718%_)
          (let* ((_%f178732%_ _%f178718%_) (_%iv178738%_ _%iv178719%_))
            (declare (not safe))
            (__foldl2 _%f178732%_ _%iv178738%_ _%lst1178720%_ _%lst2178721%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@302.27-302.28"
               'contract:
               'procedure?
               'value:
               _%f178718%_))
            '#!void))))
  (define __foldl__case0
    (lambda (_%f178685%_ _%iv178686%_ _%lst178687%_)
      (let* ((_%f178697%_ _%f178685%_) (_%iv178702%_ _%iv178686%_))
        (declare (not safe))
        (__foldl1 _%f178697%_ _%iv178702%_ _%lst178687%_))))
  (define foldl__case0
    (lambda (_%f178649%_ _%iv178650%_ _%lst178651%_)
      (if (procedure? _%f178649%_)
          (let* ((_%f178662%_ _%f178649%_) (_%iv178668%_ _%iv178650%_))
            (declare (not safe))
            (__foldl__case0 _%f178662%_ _%iv178668%_ _%lst178651%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@317.6-317.7"
               'contract:
               'procedure?
               'value:
               _%f178649%_))
            '#!void))))
  (define __foldl__case1
    (lambda (_%f178613%_ _%iv178614%_ _%lst1178615%_ _%lst2178616%_)
      (let* ((_%f178626%_ _%f178613%_) (_%iv178631%_ _%iv178614%_))
        (declare (not safe))
        (__foldl2 _%f178626%_ _%iv178631%_ _%lst1178615%_ _%lst2178616%_))))
  (define foldl__case1
    (lambda (_%f178576%_ _%iv178577%_ _%lst1178578%_ _%lst2178579%_)
      (if (procedure? _%f178576%_)
          (let* ((_%f178590%_ _%f178576%_) (_%iv178596%_ _%iv178577%_))
            (declare (not safe))
            (__foldl__case1
             _%f178590%_
             _%iv178596%_
             _%lst1178578%_
             _%lst2178579%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@322.6-322.7"
               'contract:
               'procedure?
               'value:
               _%f178576%_))
            '#!void))))
  (define foldl__0
    (lambda (_%$%arg163994178444%_ _%$%arg163995178445%_ _%$%arg163996178446%_)
      (let* ((_%f178463%_ _%$%arg163994178444%_)
             (_%iv178466%_ _%$%arg163995178445%_)
             (_%lst178469%_ _%$%arg163996178446%_))
        (if (procedure? _%f178463%_)
            (let ()
              (declare (not safe))
              (__foldl__case0 _%f178463%_ _%iv178466%_ _%lst178469%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f178463%_))
              '#!void)))))
  (define foldl__1
    (lambda (_%$%arg163997178475%_
             _%$%arg163998178476%_
             _%$%arg163999178477%_
             _%$%arg164000178478%_)
      (let* ((_%f178494%_ _%$%arg163997178475%_)
             (_%iv178497%_ _%$%arg163998178476%_)
             (_%lst1178500%_ _%$%arg163999178477%_)
             (_%lst2178503%_ _%$%arg164000178478%_))
        (if (procedure? _%f178494%_)
            (let ()
              (declare (not safe))
              (__foldl__case1
               _%f178494%_
               _%iv178497%_
               _%lst1178500%_
               _%lst2178503%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f178494%_))
              '#!void)))))
  (define foldl__2
    (lambda (_%f178509%_
             _%iv178510%_
             _%lst1178511%_
             _%lst2178512%_
             _%lst3178513%_
             .
             _%rest178514%_)
      (if (procedure? _%f178509%_)
          (let* ((_%f178524%_ _%f178509%_) (_%iv178530%_ _%iv178510%_))
            (##apply __foldl*
                     _%f178524%_
                     _%iv178530%_
                     _%lst1178511%_
                     _%lst2178512%_
                     _%lst3178513%_
                     _%rest178514%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@328.6-328.7"
               'contract:
               'procedure?
               'value:
               _%f178509%_))
            '#!void))))
  (define foldl
    (lambda (_g183267_
             _g183268_
             _g183269_
             #!optional
             (_g183270_ '#!missing-argument)
             (_g183271_ '#!missing-argument)
             #!rest
             _g183272_)
      (cond ((##eq? _g183270_ '#!missing-argument)
             (foldl__0 _g183267_ _g183268_ _g183269_))
            ((##eq? _g183271_ '#!missing-argument)
             (foldl__1 _g183267_ _g183268_ _g183269_ _g183270_))
            (else
             ((lambda (_%f178509%_
                       _%iv178510%_
                       _%lst1178511%_
                       _%lst2178512%_
                       _%lst3178513%_
                       _%rest178514%_)
                (##apply foldl__2
                         _%f178509%_
                         _%iv178510%_
                         _%lst1178511%_
                         _%lst2178512%_
                         _%lst3178513%_
                         _%rest178514%_))
              _g183267_
              _g183268_
              _g183269_
              _g183270_
              _g183271_
              _g183272_)))))
  (define __foldl*
    (lambda (_%f178372%_ _%iv178373%_ . _%rest178374%_)
      (let ((_%f178383%_ _%f178372%_))
        (let _%recur178395%_ ((_%iv178397%_ _%iv178373%_)
                              (_%rest178398%_ _%rest178374%_))
          (if (let* ((_%f178406%_ pair?) (_%lst178409%_ _%rest178398%_))
                (declare (not safe))
                (__andmap1 _%f178406%_ _%lst178409%_))
              (let ((__tmp183274
                     (let ((_g183248_ _%f178383%_)
                           (_g183249_
                            (let* ((_%f178425%_
                                    (lambda (_%xs178422%_ _%r178423%_)
                                      (cons (car _%xs178422%_) _%r178423%_)))
                                   (_%iv178428%_ (list _%iv178397%_))
                                   (_%lst178431%_ _%rest178398%_))
                              (declare (not safe))
                              (__foldr1
                               _%f178425%_
                               _%iv178428%_
                               _%lst178431%_))))
                       (if (list? _g183249_)
                           (##apply _g183248_ _g183249_)
                           (apply _g183248_ _g183249_))))
                    (__tmp183273 (map cdr _%rest178398%_)))
                (declare (not safe))
                (_%recur178395%_ __tmp183274 __tmp183273))
              _%iv178397%_)))))
  (define foldl*
    (lambda (_%f178346%_ _%iv178347%_ . _%rest178348%_)
      (let ((_%f178360%_
             (let ((_%val178357%_ _%f178346%_))
               (if (procedure? _%val178357%_)
                   _%val178357%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@337.15-337.16"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val178357%_))
                     '#!void)))))
        (##apply __foldl* _%f178360%_ _%iv178347%_ _%rest178348%_))))
  (define __foldr1
    (lambda (_%f178281%_ _%iv178282%_ _%lst178283%_)
      (let* ((_%f178293%_ _%f178281%_) (_%iv178298%_ _%iv178282%_))
        (let _%recur178309%_ ((_%rest178311%_ _%lst178283%_))
          (let* ((_%$%rest178312178320%_ _%rest178311%_)
                 (_%$%else178314178328%_ (lambda () _%iv178298%_))
                 (_%$%K178316178334%_
                  (lambda (_%rest178331%_ _%x178332%_)
                    (let ((__tmp183275
                           (let ()
                             (declare (not safe))
                             (_%recur178309%_ _%rest178331%_))))
                      (declare (not safe))
                      (_%f178293%_ _%x178332%_ __tmp183275)))))
            (if (pair? _%$%rest178312178320%_)
                (let ((_%$%hd178317178337%_ (##car _%$%rest178312178320%_))
                      (_%$%tl178318178339%_ (##cdr _%$%rest178312178320%_)))
                  (let* ((_%x178342%_ _%$%hd178317178337%_)
                         (_%rest178344%_ _%$%tl178318178339%_))
                    (declare (not safe))
                    (_%$%K178316178334%_ _%rest178344%_ _%x178342%_)))
                (let () (declare (not safe)) (_%$%else178314178328%_))))))))
  (define foldr1
    (lambda (_%f178248%_ _%iv178249%_ _%lst178250%_)
      (if (procedure? _%f178248%_)
          (let* ((_%f178261%_ _%f178248%_) (_%iv178267%_ _%iv178249%_))
            (declare (not safe))
            (__foldr1 _%f178261%_ _%iv178267%_ _%lst178250%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@347.23-347.24"
               'contract:
               'procedure?
               'value:
               _%f178248%_))
            '#!void))))
  (define __foldr2
    (lambda (_%f178144%_ _%iv178145%_ _%lst1178146%_ _%lst2178147%_)
      (let* ((_%f178157%_ _%f178144%_) (_%iv178162%_ _%iv178145%_))
        (let _%recur178173%_ ((_%rest1178175%_ _%lst1178146%_)
                              (_%rest2178176%_ _%lst2178147%_))
          (let* ((_%$%rest1178177178185%_ _%rest1178175%_)
                 (_%$%else178179178193%_ (lambda () _%iv178162%_))
                 (_%$%K178181178232%_
                  (lambda (_%rest1178196%_ _%x1178197%_)
                    (let* ((_%$%rest2178198178206%_ _%rest2178176%_)
                           (_%$%else178200178214%_ (lambda () _%iv178162%_))
                           (_%$%K178202178220%_
                            (lambda (_%rest2178217%_ _%x2178218%_)
                              (let ((__tmp183276
                                     (let ()
                                       (declare (not safe))
                                       (_%recur178173%_
                                        _%rest1178196%_
                                        _%rest2178217%_))))
                                (declare (not safe))
                                (_%f178157%_
                                 _%x1178197%_
                                 _%x2178218%_
                                 __tmp183276)))))
                      (if (pair? _%$%rest2178198178206%_)
                          (let ((_%$%hd178203178223%_
                                 (##car _%$%rest2178198178206%_))
                                (_%$%tl178204178225%_
                                 (##cdr _%$%rest2178198178206%_)))
                            (let* ((_%x2178228%_ _%$%hd178203178223%_)
                                   (_%rest2178230%_ _%$%tl178204178225%_))
                              (declare (not safe))
                              (_%$%K178202178220%_
                               _%rest2178230%_
                               _%x2178228%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else178200178214%_)))))))
            (if (pair? _%$%rest1178177178185%_)
                (let ((_%$%hd178182178235%_ (##car _%$%rest1178177178185%_))
                      (_%$%tl178183178237%_ (##cdr _%$%rest1178177178185%_)))
                  (let* ((_%x1178240%_ _%$%hd178182178235%_)
                         (_%rest1178242%_ _%$%tl178183178237%_))
                    (declare (not safe))
                    (_%$%K178181178232%_ _%rest1178242%_ _%x1178240%_)))
                (let () (declare (not safe)) (_%$%else178179178193%_))))))))
  (define foldr2
    (lambda (_%f178109%_ _%iv178110%_ _%lst1178111%_ _%lst2178112%_)
      (if (procedure? _%f178109%_)
          (let* ((_%f178123%_ _%f178109%_) (_%iv178129%_ _%iv178110%_))
            (declare (not safe))
            (__foldr2 _%f178123%_ _%iv178129%_ _%lst1178111%_ _%lst2178112%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@357.27-357.28"
               'contract:
               'procedure?
               'value:
               _%f178109%_))
            '#!void))))
  (define __foldr__case0
    (lambda (_%f178076%_ _%iv178077%_ _%lst178078%_)
      (let* ((_%f178088%_ _%f178076%_) (_%iv178093%_ _%iv178077%_))
        (declare (not safe))
        (__foldr1 _%f178088%_ _%iv178093%_ _%lst178078%_))))
  (define foldr__case0
    (lambda (_%f178040%_ _%iv178041%_ _%lst178042%_)
      (if (procedure? _%f178040%_)
          (let* ((_%f178053%_ _%f178040%_) (_%iv178059%_ _%iv178041%_))
            (declare (not safe))
            (__foldr__case0 _%f178053%_ _%iv178059%_ _%lst178042%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@372.6-372.7"
               'contract:
               'procedure?
               'value:
               _%f178040%_))
            '#!void))))
  (define __foldr__case1
    (lambda (_%f178004%_ _%iv178005%_ _%lst1178006%_ _%lst2178007%_)
      (let* ((_%f178017%_ _%f178004%_) (_%iv178022%_ _%iv178005%_))
        (declare (not safe))
        (__foldr2 _%f178017%_ _%iv178022%_ _%lst1178006%_ _%lst2178007%_))))
  (define foldr__case1
    (lambda (_%f177967%_ _%iv177968%_ _%lst1177969%_ _%lst2177970%_)
      (if (procedure? _%f177967%_)
          (let* ((_%f177981%_ _%f177967%_) (_%iv177987%_ _%iv177968%_))
            (declare (not safe))
            (__foldr__case1
             _%f177981%_
             _%iv177987%_
             _%lst1177969%_
             _%lst2177970%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@377.6-377.7"
               'contract:
               'procedure?
               'value:
               _%f177967%_))
            '#!void))))
  (define foldr__0
    (lambda (_%$%arg164448177835%_ _%$%arg164449177836%_ _%$%arg164450177837%_)
      (let* ((_%f177854%_ _%$%arg164448177835%_)
             (_%iv177857%_ _%$%arg164449177836%_)
             (_%lst177860%_ _%$%arg164450177837%_))
        (if (procedure? _%f177854%_)
            (let ()
              (declare (not safe))
              (__foldr__case0 _%f177854%_ _%iv177857%_ _%lst177860%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f177854%_))
              '#!void)))))
  (define foldr__1
    (lambda (_%$%arg164451177866%_
             _%$%arg164452177867%_
             _%$%arg164453177868%_
             _%$%arg164454177869%_)
      (let* ((_%f177885%_ _%$%arg164451177866%_)
             (_%iv177888%_ _%$%arg164452177867%_)
             (_%lst1177891%_ _%$%arg164453177868%_)
             (_%lst2177894%_ _%$%arg164454177869%_))
        (if (procedure? _%f177885%_)
            (let ()
              (declare (not safe))
              (__foldr__case1
               _%f177885%_
               _%iv177888%_
               _%lst1177891%_
               _%lst2177894%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f177885%_))
              '#!void)))))
  (define foldr__2
    (lambda (_%f177900%_
             _%iv177901%_
             _%lst1177902%_
             _%lst2177903%_
             _%lst3177904%_
             .
             _%rest177905%_)
      (if (procedure? _%f177900%_)
          (let* ((_%f177915%_ _%f177900%_) (_%iv177921%_ _%iv177901%_))
            (##apply __foldr*
                     _%f177915%_
                     _%iv177921%_
                     _%lst1177902%_
                     _%lst2177903%_
                     _%lst3177904%_
                     _%rest177905%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@383.6-383.7"
               'contract:
               'procedure?
               'value:
               _%f177900%_))
            '#!void))))
  (define foldr
    (lambda (_g183277_
             _g183278_
             _g183279_
             #!optional
             (_g183280_ '#!missing-argument)
             (_g183281_ '#!missing-argument)
             #!rest
             _g183282_)
      (cond ((##eq? _g183280_ '#!missing-argument)
             (foldr__0 _g183277_ _g183278_ _g183279_))
            ((##eq? _g183281_ '#!missing-argument)
             (foldr__1 _g183277_ _g183278_ _g183279_ _g183280_))
            (else
             ((lambda (_%f177900%_
                       _%iv177901%_
                       _%lst1177902%_
                       _%lst2177903%_
                       _%lst3177904%_
                       _%rest177905%_)
                (##apply foldr__2
                         _%f177900%_
                         _%iv177901%_
                         _%lst1177902%_
                         _%lst2177903%_
                         _%lst3177904%_
                         _%rest177905%_))
              _g183277_
              _g183278_
              _g183279_
              _g183280_
              _g183281_
              _g183282_)))))
  (define __foldr*
    (lambda (_%f177764%_ _%iv177765%_ . _%rest177766%_)
      (let ((_%f177775%_ _%f177764%_))
        (let _%recur177787%_ ((_%rest177789%_ _%rest177766%_))
          (if (let* ((_%f177797%_ pair?) (_%lst177800%_ _%rest177789%_))
                (declare (not safe))
                (__andmap1 _%f177797%_ _%lst177800%_))
              (let ((_g183250_ _%f177775%_)
                    (_g183251_
                     (let* ((_%f177816%_
                             (lambda (_%xs177813%_ _%r177814%_)
                               (cons (car _%xs177813%_) _%r177814%_)))
                            (_%iv177819%_
                             (list (let ((__tmp183283
                                          (map cdr _%rest177789%_)))
                                     (declare (not safe))
                                     (_%recur177787%_ __tmp183283))))
                            (_%lst177822%_ _%rest177789%_))
                       (declare (not safe))
                       (__foldr1 _%f177816%_ _%iv177819%_ _%lst177822%_))))
                (if (list? _g183251_)
                    (##apply _g183250_ _g183251_)
                    (apply _g183250_ _g183251_)))
              _%iv177765%_)))))
  (define foldr*
    (lambda (_%f177738%_ _%iv177739%_ . _%rest177740%_)
      (let ((_%f177752%_
             (let ((_%val177749%_ _%f177738%_))
               (if (procedure? _%val177749%_)
                   _%val177749%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@392.15-392.16"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val177749%_))
                     '#!void)))))
        (##apply __foldr* _%f177752%_ _%iv177739%_ _%rest177740%_))))
  (define remove-nulls!
    (lambda (_%lists177625%_)
      (letrec ((_%process-tails!177627%_
                (lambda (_%previous-cell177682%_ _%rest177683%_)
                  (let* ((_%$%rest177684177697%_ _%rest177683%_)
                         (_%$%E177688177701%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%rest177684177697%_
                                   '([[] . r])
                                   '([_ . r])
                                   '(_))
                            '#!void)))
                    (let ((_%$%K177693177728%_
                           (lambda (_%r177726%_)
                             (##set-cdr!
                              _%previous-cell177682%_
                              (remove-nulls! _%r177726%_))))
                          (_%$%K177690177715%_
                           (lambda (_%r177713%_)
                             (let ()
                               (declare (not safe))
                               (_%process-tails!177627%_
                                _%rest177683%_
                                _%r177713%_))))
                          (_%$%K177689177706%_ (lambda () '#!void)))
                      (if (pair? _%$%rest177684177697%_)
                          (let ((_%$%tl177695177733%_
                                 (##cdr _%$%rest177684177697%_))
                                (_%$%hd177694177731%_
                                 (##car _%$%rest177684177697%_)))
                            (if (null? _%$%hd177694177731%_)
                                (let ((_%r177736%_ _%$%tl177695177733%_))
                                  (declare (not safe))
                                  (_%$%K177693177728%_ _%r177736%_))
                                (let ((_%r177721%_ _%$%tl177695177733%_))
                                  (declare (not safe))
                                  (_%$%K177690177715%_ _%r177721%_))))
                          '#!void))))))
        (let* ((_%$%lists177628177641%_ _%lists177625%_)
               (_%$%E177632177645%_
                (lambda ()
                  (error '"No clause matching"
                         _%$%lists177628177641%_
                         '([[] . r])
                         '([_ . r])
                         '(_))
                  '#!void)))
          (let ((_%$%K177637177672%_
                 (lambda (_%r177670%_) (remove-nulls! _%r177670%_)))
                (_%$%K177634177659%_
                 (lambda (_%r177657%_)
                   (let ()
                     (declare (not safe))
                     (_%process-tails!177627%_ _%lists177625%_ _%r177657%_))
                   _%lists177625%_))
                (_%$%K177633177650%_ (lambda () _%lists177625%_)))
            (if (pair? _%$%lists177628177641%_)
                (let ((_%$%tl177639177677%_ (##cdr _%$%lists177628177641%_))
                      (_%$%hd177638177675%_ (##car _%$%lists177628177641%_)))
                  (if (null? _%$%hd177638177675%_)
                      (let ((_%r177680%_ _%$%tl177639177677%_))
                        (remove-nulls! _%r177680%_))
                      (let ((_%r177665%_ _%$%tl177639177677%_))
                        (declare (not safe))
                        (_%$%K177634177659%_ _%r177665%_))))
                (let () (declare (not safe)) (_%$%K177633177650%_))))))))
  (define append1!
    (lambda (_%l177619%_ _%x177620%_)
      (let ((_%l2177623%_ (cons _%x177620%_ '())))
        (if (pair? _%l177619%_)
            (begin
              (##set-cdr! (##last-pair _%l177619%_) _%l2177623%_)
              _%l177619%_)
            _%l2177623%_))))
  (define __append-reverse-until
    (lambda (_%pred177552%_ _%rhead177553%_ _%tail177554%_)
      (let ((_%pred177563%_ _%pred177552%_))
        (let _%loop177575%_ ((_%rhead177577%_ _%rhead177553%_)
                             (_%tail177578%_ _%tail177554%_))
          (let* ((_%$%rhead177580177589%_ _%rhead177577%_)
                 (_%$%E177583177593%_
                  (lambda ()
                    (error '"No clause matching"
                           _%$%rhead177580177589%_
                           '([])
                           '([a :: r]))
                    '#!void)))
            (let ((_%$%K177587177616%_ (lambda () (values '() _%tail177578%_)))
                  (_%$%K177584177600%_
                   (lambda (_%r177597%_ _%a177598%_)
                     (if (let ()
                           (declare (not safe))
                           (_%pred177563%_ _%a177598%_))
                         (values _%rhead177577%_ _%tail177578%_)
                         (let ((__tmp183284 (cons _%a177598%_ _%tail177578%_)))
                           (declare (not safe))
                           (_%loop177575%_ _%r177597%_ __tmp183284))))))
              (let ((_%$%try-match177582177612%_
                     (lambda ()
                       (if (pair? _%$%rhead177580177589%_)
                           (let ((_%$%tl177586177605%_
                                  (##cdr _%$%rhead177580177589%_))
                                 (_%$%hd177585177603%_
                                  (##car _%$%rhead177580177589%_)))
                             (let ((_%a177608%_ _%$%hd177585177603%_)
                                   (_%r177610%_ _%$%tl177586177605%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%K177584177600%_
                                  _%r177610%_
                                  _%a177608%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%E177583177593%_))))))
                (if (null? _%$%rhead177580177589%_)
                    (let () (declare (not safe)) (_%$%K177587177616%_))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match177582177612%_))))))))))
  (define append-reverse-until
    (lambda (_%pred177526%_ _%rhead177527%_ _%tail177528%_)
      (let ((_%pred177540%_
             (let ((_%val177537%_ _%pred177526%_))
               (if (procedure? _%val177537%_)
                   _%val177537%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@431.29-431.33"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val177537%_))
                     '#!void)))))
        (__append-reverse-until
         _%pred177540%_
         _%rhead177527%_
         _%tail177528%_))))
  (define __box-of?__case0
    (lambda (_%pred177484%_)
      (let ((_%pred177493%_ _%pred177484%_))
        (lambda (_%value177505%_)
          (let* ((_%pred177507%_ _%pred177493%_)
                 (_%value177510%_ _%value177505%_)
                 (_%pred177517%_
                  (let ((_%val177514%_ _%pred177507%_)) _%val177514%_)))
            (__box-of?__case1 _%pred177517%_ _%value177510%_))))))
  (define box-of?__case0
    (lambda (_%pred177460%_)
      (let ((_%pred177472%_
             (let ((_%val177469%_ _%pred177460%_))
               (if (procedure? _%val177469%_)
                   _%val177469%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@443.6-443.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val177469%_))
                     '#!void)))))
        (__box-of?__case0 _%pred177472%_))))
  (define __box-of?__case1
    (lambda (_%pred177438%_ _%value177439%_)
      (let ((_%pred177448%_ _%pred177438%_))
        (if (box? _%value177439%_)
            (if (let ((__tmp183285 (unbox _%value177439%_)))
                  (declare (not safe))
                  (_%pred177448%_ __tmp183285))
                '#t
                '#f)
            '#f))))
  (define box-of?__case1
    (lambda (_%pred177413%_ _%value177414%_)
      (let ((_%pred177426%_
             (let ((_%val177423%_ _%pred177413%_))
               (if (procedure? _%val177423%_)
                   _%val177423%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@445.6-445.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val177423%_))
                     '#!void)))))
        (__box-of?__case1 _%pred177426%_ _%value177414%_))))
  (define box-of?__0
    (lambda (_%$%arg164902177376%_)
      (let* ((_%pred177378%_ _%$%arg164902177376%_)
             (_%pred177385%_
              (let ((_%val177382%_ _%pred177378%_))
                (if (procedure? _%val177382%_)
                    _%val177382%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val177382%_))
                      '#!void)))))
        (__box-of?__case0 _%pred177385%_))))
  (define box-of?__1
    (lambda (_%$%arg164903177392%_ _%$%arg164904177393%_)
      (let* ((_%pred177395%_ _%$%arg164903177392%_)
             (_%value177398%_ _%$%arg164904177393%_)
             (_%pred177405%_
              (let ((_%val177402%_ _%pred177395%_))
                (if (procedure? _%val177402%_)
                    _%val177402%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val177402%_))
                      '#!void)))))
        (__box-of?__case1 _%pred177405%_ _%value177398%_))))
  (define box-of?
    (lambda (_g183286_ #!optional (_g183287_ '#!missing-argument))
      (cond ((##eq? _g183287_ '#!missing-argument) (box-of?__0 _g183286_))
            (else (box-of?__1 _g183286_ _g183287_)))))
  (define __pair-of?__case0
    (lambda (_%head?177320%_ _%tail?177321%_)
      (let* ((_%head?177330%_ _%head?177320%_)
             (_%tail?177335%_ _%tail?177321%_))
        (lambda (_%val177345%_)
          (let* ((_%head?177347%_ _%head?177330%_)
                 (_%tail?177350%_ _%tail?177335%_)
                 (_%val177353%_ _%val177345%_)
                 (_%head?177360%_
                  (let ((_%val177357%_ _%head?177347%_)) _%val177357%_))
                 (_%tail?177372%_
                  (let ((_%val177369%_ _%tail?177350%_)) _%val177369%_)))
            (__pair-of?__case1
             _%head?177360%_
             _%tail?177372%_
             _%val177353%_))))))
  (define pair-of?__case0
    (lambda (_%head?177289%_ _%tail?177290%_)
      (let* ((_%head?177302%_
              (let ((_%val177299%_ _%head?177289%_))
                (if (procedure? _%val177299%_)
                    _%val177299%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@450.6-450.11"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val177299%_))
                      '#!void))))
             (_%tail?177310%_
              (let ((_%val177307%_ _%tail?177290%_))
                (if (procedure? _%val177307%_)
                    _%val177307%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@450.27-450.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val177307%_))
                      '#!void)))))
        (__pair-of?__case0 _%head?177302%_ _%tail?177310%_))))
  (define __pair-of?__case1
    (lambda (_%head?177263%_ _%tail?177264%_ _%val177265%_)
      (let* ((_%head?177274%_ _%head?177263%_)
             (_%tail?177279%_ _%tail?177264%_))
        (if (pair? _%val177265%_)
            (if (let ((__tmp183288 (##car _%val177265%_)))
                  (declare (not safe))
                  (_%head?177274%_ __tmp183288))
                (if (let ((__tmp183289 (##cdr _%val177265%_)))
                      (declare (not safe))
                      (_%tail?177279%_ __tmp183289))
                    '#t
                    '#f)
                '#f)
            '#f))))
  (define pair-of?__case1
    (lambda (_%head?177231%_ _%tail?177232%_ _%val177233%_)
      (let* ((_%head?177245%_
              (let ((_%val177242%_ _%head?177231%_))
                (if (procedure? _%val177242%_)
                    _%val177242%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@452.6-452.11"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val177242%_))
                      '#!void))))
             (_%tail?177253%_
              (let ((_%val177250%_ _%tail?177232%_))
                (if (procedure? _%val177250%_)
                    _%val177250%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@452.27-452.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val177250%_))
                      '#!void)))))
        (__pair-of?__case1 _%head?177245%_ _%tail?177253%_ _%val177233%_))))
  (define pair-of?__0
    (lambda (_%$%arg165090177172%_ _%$%arg165091177173%_)
      (let* ((_%head?177175%_ _%$%arg165090177172%_)
             (_%tail?177178%_ _%$%arg165091177173%_)
             (_%head?177185%_
              (let ((_%val177182%_ _%head?177175%_))
                (if (procedure? _%val177182%_)
                    _%val177182%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val177182%_))
                      '#!void))))
             (_%tail?177195%_
              (let ((_%val177192%_ _%tail?177178%_))
                (if (procedure? _%val177192%_)
                    _%val177192%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val177192%_))
                      '#!void)))))
        (__pair-of?__case0 _%head?177185%_ _%tail?177195%_))))
  (define pair-of?__1
    (lambda (_%$%arg165092177199%_ _%$%arg165093177200%_ _%$%arg165094177201%_)
      (let* ((_%head?177203%_ _%$%arg165092177199%_)
             (_%tail?177206%_ _%$%arg165093177200%_)
             (_%val177209%_ _%$%arg165094177201%_)
             (_%head?177216%_
              (let ((_%val177213%_ _%head?177203%_))
                (if (procedure? _%val177213%_)
                    _%val177213%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val177213%_))
                      '#!void))))
             (_%tail?177227%_
              (let ((_%val177224%_ _%tail?177206%_))
                (if (procedure? _%val177224%_)
                    _%val177224%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val177224%_))
                      '#!void)))))
        (__pair-of?__case1 _%head?177216%_ _%tail?177227%_ _%val177209%_))))
  (define pair-of?
    (lambda (_g183290_ _g183291_ #!optional (_g183292_ '#!missing-argument))
      (cond ((##eq? _g183292_ '#!missing-argument)
             (pair-of?__0 _g183290_ _g183291_))
            (else (pair-of?__1 _g183290_ _g183291_ _g183292_)))))
  (define __list-of?__case0
    (lambda (_%pred177130%_)
      (let ((_%pred177139%_ _%pred177130%_))
        (lambda (_%xs177151%_)
          (let* ((_%pred177153%_ _%pred177139%_)
                 (_%xs177156%_ _%xs177151%_)
                 (_%pred177163%_
                  (let ((_%val177160%_ _%pred177153%_)) _%val177160%_)))
            (__list-of?__case1 _%pred177163%_ _%xs177156%_))))))
  (define list-of?__case0
    (lambda (_%pred177106%_)
      (let ((_%pred177118%_
             (let ((_%val177115%_ _%pred177106%_))
               (if (procedure? _%val177115%_)
                   _%val177115%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@459.6-459.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val177115%_))
                     '#!void)))))
        (__list-of?__case0 _%pred177118%_))))
  (define __list-of?__case1
    (lambda (_%pred177072%_ _%xs177073%_)
      (let ((_%pred177082%_ _%pred177072%_))
        (let _%loop177094%_ ((_%rest177096%_ _%xs177073%_)
                             (_%slow177097%_ _%xs177073%_)
                             (_%advance?177098%_ '#f))
          (if (pair? _%rest177096%_)
              (if (let ((__tmp183293 (##car _%rest177096%_)))
                    (declare (not safe))
                    (_%pred177082%_ __tmp183293))
                  (let ((_%next177102%_ (##cdr _%rest177096%_))
                        (_%slow177103%_
                         (if _%advance?177098%_
                             (cdr _%slow177097%_)
                             _%slow177097%_)))
                    (if (eq? _%next177102%_ _%slow177103%_)
                        '#f
                        (let ((__tmp183294 (not _%advance?177098%_)))
                          (declare (not safe))
                          (_%loop177094%_
                           _%next177102%_
                           _%slow177103%_
                           __tmp183294))))
                  '#f)
              (null? _%rest177096%_))))))
  (define list-of?__case1
    (lambda (_%pred177047%_ _%xs177048%_)
      (let ((_%pred177060%_
             (let ((_%val177057%_ _%pred177047%_))
               (if (procedure? _%val177057%_)
                   _%val177057%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@461.6-461.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val177057%_))
                     '#!void)))))
        (__list-of?__case1 _%pred177060%_ _%xs177048%_))))
  (define list-of?__0
    (lambda (_%$%arg165318177010%_)
      (let* ((_%pred177012%_ _%$%arg165318177010%_)
             (_%pred177019%_
              (let ((_%val177016%_ _%pred177012%_))
                (if (procedure? _%val177016%_)
                    _%val177016%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val177016%_))
                      '#!void)))))
        (__list-of?__case0 _%pred177019%_))))
  (define list-of?__1
    (lambda (_%$%arg165319177026%_ _%$%arg165320177027%_)
      (let* ((_%pred177029%_ _%$%arg165319177026%_)
             (_%xs177032%_ _%$%arg165320177027%_)
             (_%pred177039%_
              (let ((_%val177036%_ _%pred177029%_))
                (if (procedure? _%val177036%_)
                    _%val177036%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val177036%_))
                      '#!void)))))
        (__list-of?__case1 _%pred177039%_ _%xs177032%_))))
  (define list-of?
    (lambda (_g183295_ #!optional (_g183296_ '#!missing-argument))
      (cond ((##eq? _g183296_ '#!missing-argument) (list-of?__0 _g183295_))
            (else (list-of?__1 _g183295_ _g183296_)))))
  (define __vector-of?__case0
    (lambda (_%pred176968%_)
      (let ((_%pred176977%_ _%pred176968%_))
        (lambda (_%v176989%_)
          (let* ((_%pred176991%_ _%pred176977%_)
                 (_%v176994%_ _%v176989%_)
                 (_%pred177001%_
                  (let ((_%val176998%_ _%pred176991%_)) _%val176998%_)))
            (__vector-of?__case1 _%pred177001%_ _%v176994%_))))))
  (define vector-of?__case0
    (lambda (_%pred176944%_)
      (let ((_%pred176956%_
             (let ((_%val176953%_ _%pred176944%_))
               (if (procedure? _%val176953%_)
                   _%val176953%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@475.6-475.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val176953%_))
                     '#!void)))))
        (__vector-of?__case0 _%pred176956%_))))
  (define __vector-of?__case1
    (lambda (_%pred176913%_ _%v176914%_)
      (let ((_%pred176923%_ _%pred176913%_))
        (if (vector? _%v176914%_)
            (let ((_%n176935%_ (##vector-length _%v176914%_)))
              (let _%loop176937%_ ((_%i176939%_ '0))
                (let ((_%$e176941%_ (= _%i176939%_ _%n176935%_)))
                  (if _%$e176941%_
                      _%$e176941%_
                      (if (let ((__tmp183297
                                 (vector-ref _%v176914%_ _%i176939%_)))
                            (declare (not safe))
                            (_%pred176923%_ __tmp183297))
                          (let ((__tmp183298 (+ _%i176939%_ '1)))
                            (declare (not safe))
                            (_%loop176937%_ __tmp183298))
                          '#f)))))
            '#f))))
  (define vector-of?__case1
    (lambda (_%pred176888%_ _%v176889%_)
      (let ((_%pred176901%_
             (let ((_%val176898%_ _%pred176888%_))
               (if (procedure? _%val176898%_)
                   _%val176898%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@477.6-477.10"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val176898%_))
                     '#!void)))))
        (__vector-of?__case1 _%pred176901%_ _%v176889%_))))
  (define vector-of?__0
    (lambda (_%$%arg165506176851%_)
      (let* ((_%pred176853%_ _%$%arg165506176851%_)
             (_%pred176860%_
              (let ((_%val176857%_ _%pred176853%_))
                (if (procedure? _%val176857%_)
                    _%val176857%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val176857%_))
                      '#!void)))))
        (__vector-of?__case0 _%pred176860%_))))
  (define vector-of?__1
    (lambda (_%$%arg165507176867%_ _%$%arg165508176868%_)
      (let* ((_%pred176870%_ _%$%arg165507176867%_)
             (_%v176873%_ _%$%arg165508176868%_)
             (_%pred176880%_
              (let ((_%val176877%_ _%pred176870%_))
                (if (procedure? _%val176877%_)
                    _%val176877%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val176877%_))
                      '#!void)))))
        (__vector-of?__case1 _%pred176880%_ _%v176873%_))))
  (define vector-of?
    (lambda (_g183299_ #!optional (_g183300_ '#!missing-argument))
      (cond ((##eq? _g183300_ '#!missing-argument) (vector-of?__0 _g183299_))
            (else (vector-of?__1 _g183299_ _g183300_)))))
  (define __plist-of?__case0
    (lambda (_%key?176795%_ _%value?176796%_)
      (let* ((_%key?176805%_ _%key?176795%_)
             (_%value?176810%_ _%value?176796%_))
        (lambda (_%xs176820%_)
          (let* ((_%key?176822%_ _%key?176805%_)
                 (_%value?176825%_ _%value?176810%_)
                 (_%xs176828%_ _%xs176820%_)
                 (_%key?176835%_
                  (let ((_%val176832%_ _%key?176822%_)) _%val176832%_))
                 (_%value?176847%_
                  (let ((_%val176844%_ _%value?176825%_)) _%val176844%_)))
            (__plist-of?__case1
             _%key?176835%_
             _%value?176847%_
             _%xs176828%_))))))
  (define plist-of?__case0
    (lambda (_%key?176764%_ _%value?176765%_)
      (let* ((_%key?176777%_
              (let ((_%val176774%_ _%key?176764%_))
                (if (procedure? _%val176774%_)
                    _%val176774%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@487.6-487.10"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val176774%_))
                      '#!void))))
             (_%value?176785%_
              (let ((_%val176782%_ _%value?176765%_))
                (if (procedure? _%val176782%_)
                    _%val176782%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@487.26-487.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val176782%_))
                      '#!void)))))
        (__plist-of?__case0 _%key?176777%_ _%value?176785%_))))
  (define __plist-of?__case1
    (lambda (_%key?176725%_ _%value?176726%_ _%xs176727%_)
      (let* ((_%key?176736%_ _%key?176725%_)
             (_%value?176741%_ _%value?176726%_))
        (let _%loop176751%_ ((_%rest176753%_ _%xs176727%_)
                             (_%slow176754%_ _%xs176727%_))
          (if (pair? _%rest176753%_)
              (if (let ((__tmp183301 (##car _%rest176753%_)))
                    (declare (not safe))
                    (_%key?176736%_ __tmp183301))
                  (let ((_%entry176758%_ (##cdr _%rest176753%_)))
                    (if (pair? _%entry176758%_)
                        (if (let ((__tmp183302 (##car _%entry176758%_)))
                              (declare (not safe))
                              (_%value?176741%_ __tmp183302))
                            (let ((_%next176760%_ (##cdr _%entry176758%_))
                                  (_%slow176761%_ (cdr _%slow176754%_)))
                              (if (eq? _%next176760%_ _%slow176761%_)
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%loop176751%_
                                     _%next176760%_
                                     _%slow176761%_))))
                            '#f)
                        '#f))
                  '#f)
              (null? _%rest176753%_))))))
  (define plist-of?__case1
    (lambda (_%key?176693%_ _%value?176694%_ _%xs176695%_)
      (let* ((_%key?176707%_
              (let ((_%val176704%_ _%key?176693%_))
                (if (procedure? _%val176704%_)
                    _%val176704%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@489.6-489.10"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val176704%_))
                      '#!void))))
             (_%value?176715%_
              (let ((_%val176712%_ _%value?176694%_))
                (if (procedure? _%val176712%_)
                    _%val176712%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@489.26-489.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val176712%_))
                      '#!void)))))
        (__plist-of?__case1 _%key?176707%_ _%value?176715%_ _%xs176695%_))))
  (define plist-of?__0
    (lambda (_%$%arg165694176634%_ _%$%arg165695176635%_)
      (let* ((_%key?176637%_ _%$%arg165694176634%_)
             (_%value?176640%_ _%$%arg165695176635%_)
             (_%key?176647%_
              (let ((_%val176644%_ _%key?176637%_))
                (if (procedure? _%val176644%_)
                    _%val176644%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val176644%_))
                      '#!void))))
             (_%value?176657%_
              (let ((_%val176654%_ _%value?176640%_))
                (if (procedure? _%val176654%_)
                    _%val176654%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val176654%_))
                      '#!void)))))
        (__plist-of?__case0 _%key?176647%_ _%value?176657%_))))
  (define plist-of?__1
    (lambda (_%$%arg165696176661%_ _%$%arg165697176662%_ _%$%arg165698176663%_)
      (let* ((_%key?176665%_ _%$%arg165696176661%_)
             (_%value?176668%_ _%$%arg165697176662%_)
             (_%xs176671%_ _%$%arg165698176663%_)
             (_%key?176678%_
              (let ((_%val176675%_ _%key?176665%_))
                (if (procedure? _%val176675%_)
                    _%val176675%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val176675%_))
                      '#!void))))
             (_%value?176689%_
              (let ((_%val176686%_ _%value?176668%_))
                (if (procedure? _%val176686%_)
                    _%val176686%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/util
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val176686%_))
                      '#!void)))))
        (__plist-of?__case1 _%key?176678%_ _%value?176689%_ _%xs176671%_))))
  (define plist-of?
    (lambda (_g183303_ _g183304_ #!optional (_g183305_ '#!missing-argument))
      (cond ((##eq? _g183305_ '#!missing-argument)
             (plist-of?__0 _g183303_ _g183304_))
            (else (plist-of?__1 _g183303_ _g183304_ _g183305_)))))
  (define __andmap1
    (lambda (_%f176572%_ _%lst176573%_)
      (let ((_%f176583%_ _%f176572%_))
        (let _%lp176596%_ ((_%rest176598%_ _%lst176573%_))
          (let* ((_%$%rest176600176608%_ _%rest176598%_)
                 (_%$%else176602176616%_ (lambda () '#t))
                 (_%$%K176604176622%_
                  (lambda (_%rest176619%_ _%x176620%_)
                    (if (let () (declare (not safe)) (_%f176583%_ _%x176620%_))
                        (let ()
                          (declare (not safe))
                          (_%lp176596%_ _%rest176619%_))
                        '#f))))
            (if (pair? _%$%rest176600176608%_)
                (let ((_%$%hd176605176625%_ (##car _%$%rest176600176608%_))
                      (_%$%tl176606176627%_ (##cdr _%$%rest176600176608%_)))
                  (let* ((_%x176630%_ _%$%hd176605176625%_)
                         (_%rest176632%_ _%$%tl176606176627%_))
                    (declare (not safe))
                    (_%$%K176604176622%_ _%rest176632%_ _%x176630%_)))
                (let () (declare (not safe)) (_%$%else176602176616%_))))))))
  (define andmap1
    (lambda (_%f176545%_ _%lst176546%_)
      (if (procedure? _%f176545%_)
          (let ((_%f176557%_ _%f176545%_))
            (declare (not safe))
            (__andmap1 _%f176557%_ _%lst176546%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@502.20-502.21"
               'contract:
               'procedure?
               'value:
               _%f176545%_))
            '#!void))))
  (define __andmap2
    (lambda (_%f176446%_ _%lst1176447%_ _%lst2176448%_)
      (let ((_%f176458%_ _%f176446%_))
        (let _%lp176471%_ ((_%rest1176473%_ _%lst1176447%_)
                           (_%rest2176474%_ _%lst2176448%_))
          (let* ((_%$%rest1176476176484%_ _%rest1176473%_)
                 (_%$%else176478176492%_ (lambda () '#t))
                 (_%$%K176480176531%_
                  (lambda (_%rest1176495%_ _%x1176496%_)
                    (let* ((_%$%rest2176497176505%_ _%rest2176474%_)
                           (_%$%else176499176513%_ (lambda () '#t))
                           (_%$%K176501176519%_
                            (lambda (_%rest2176516%_ _%x2176517%_)
                              (if (let ()
                                    (declare (not safe))
                                    (_%f176458%_ _%x1176496%_ _%x2176517%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%lp176471%_
                                     _%rest1176495%_
                                     _%rest2176516%_))
                                  '#f))))
                      (if (pair? _%$%rest2176497176505%_)
                          (let ((_%$%hd176502176522%_
                                 (##car _%$%rest2176497176505%_))
                                (_%$%tl176503176524%_
                                 (##cdr _%$%rest2176497176505%_)))
                            (let* ((_%x2176527%_ _%$%hd176502176522%_)
                                   (_%rest2176529%_ _%$%tl176503176524%_))
                              (declare (not safe))
                              (_%$%K176501176519%_
                               _%rest2176529%_
                               _%x2176527%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else176499176513%_)))))))
            (if (pair? _%$%rest1176476176484%_)
                (let ((_%$%hd176481176534%_ (##car _%$%rest1176476176484%_))
                      (_%$%tl176482176536%_ (##cdr _%$%rest1176476176484%_)))
                  (let* ((_%x1176539%_ _%$%hd176481176534%_)
                         (_%rest1176541%_ _%$%tl176482176536%_))
                    (declare (not safe))
                    (_%$%K176480176531%_ _%rest1176541%_ _%x1176539%_)))
                (let () (declare (not safe)) (_%$%else176478176492%_))))))))
  (define andmap2
    (lambda (_%f176417%_ _%lst1176418%_ _%lst2176419%_)
      (if (procedure? _%f176417%_)
          (let ((_%f176430%_ _%f176417%_))
            (declare (not safe))
            (__andmap2 _%f176430%_ _%lst1176418%_ _%lst2176419%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@512.24-512.25"
               'contract:
               'procedure?
               'value:
               _%f176417%_))
            '#!void))))
  (define __andmap__case0
    (lambda (_%f176390%_ _%lst176391%_)
      (let ((_%f176401%_ _%f176390%_))
        (declare (not safe))
        (__andmap1 _%f176401%_ _%lst176391%_))))
  (define andmap__case0
    (lambda (_%f176360%_ _%lst176361%_)
      (if (procedure? _%f176360%_)
          (let ((_%f176372%_ _%f176360%_))
            (declare (not safe))
            (__andmap__case0 _%f176372%_ _%lst176361%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@527.6-527.7"
               'contract:
               'procedure?
               'value:
               _%f176360%_))
            '#!void))))
  (define __andmap__case1
    (lambda (_%f176330%_ _%lst1176331%_ _%lst2176332%_)
      (let ((_%f176342%_ _%f176330%_))
        (declare (not safe))
        (__andmap2 _%f176342%_ _%lst1176331%_ _%lst2176332%_))))
  (define andmap__case1
    (lambda (_%f176299%_ _%lst1176300%_ _%lst2176301%_)
      (if (procedure? _%f176299%_)
          (let ((_%f176312%_ _%f176299%_))
            (declare (not safe))
            (__andmap__case1 _%f176312%_ _%lst1176300%_ _%lst2176301%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@531.6-531.7"
               'contract:
               'procedure?
               'value:
               _%f176299%_))
            '#!void))))
  (define andmap__0
    (lambda (_%$%arg165922176189%_ _%$%arg165923176190%_)
      (let* ((_%f176203%_ _%$%arg165922176189%_)
             (_%lst176206%_ _%$%arg165923176190%_))
        (if (procedure? _%f176203%_)
            (let ()
              (declare (not safe))
              (__andmap__case0 _%f176203%_ _%lst176206%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f176203%_))
              '#!void)))))
  (define andmap__1
    (lambda (_%$%arg165924176212%_ _%$%arg165925176213%_ _%$%arg165926176214%_)
      (let* ((_%f176226%_ _%$%arg165924176212%_)
             (_%lst1176229%_ _%$%arg165925176213%_)
             (_%lst2176232%_ _%$%arg165926176214%_))
        (if (procedure? _%f176226%_)
            (let ()
              (declare (not safe))
              (__andmap__case1 _%f176226%_ _%lst1176229%_ _%lst2176232%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f176226%_))
              '#!void)))))
  (define andmap__2
    (lambda (_%f176238%_
             _%lst1176239%_
             _%lst2176240%_
             _%lst3176241%_
             .
             _%rest176242%_)
      (if (procedure? _%f176238%_)
          (let ((_%f176252%_ _%f176238%_))
            (##apply __andmap*
                     _%f176252%_
                     _%lst1176239%_
                     _%lst2176240%_
                     _%lst3176241%_
                     _%rest176242%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@536.6-536.7"
               'contract:
               'procedure?
               'value:
               _%f176238%_))
            '#!void))))
  (define andmap
    (lambda (_g183306_
             _g183307_
             #!optional
             (_g183308_ '#!missing-argument)
             (_g183309_ '#!missing-argument)
             #!rest
             _g183310_)
      (cond ((##eq? _g183308_ '#!missing-argument)
             (andmap__0 _g183306_ _g183307_))
            ((##eq? _g183309_ '#!missing-argument)
             (andmap__1 _g183306_ _g183307_ _g183308_))
            (else
             ((lambda (_%f176238%_
                       _%lst1176239%_
                       _%lst2176240%_
                       _%lst3176241%_
                       _%rest176242%_)
                (##apply andmap__2
                         _%f176238%_
                         _%lst1176239%_
                         _%lst2176240%_
                         _%lst3176241%_
                         _%rest176242%_))
              _g183306_
              _g183307_
              _g183308_
              _g183309_
              _g183310_)))))
  (define __andmap*
    (lambda (_%f176141%_ . _%rest176142%_)
      (let ((_%f176151%_ _%f176141%_))
        (let _%recur176163%_ ((_%rest176165%_ _%rest176142%_))
          (if (let* ((_%f176175%_ pair?) (_%lst176178%_ _%rest176165%_))
                (declare (not safe))
                (__andmap1 _%f176175%_ _%lst176178%_))
              (if (##apply _%f176151%_ (map car _%rest176165%_))
                  (let ((__tmp183311 (map cdr _%rest176165%_)))
                    (declare (not safe))
                    (_%recur176163%_ __tmp183311))
                  '#f)
              '#t)))))
  (define andmap*
    (lambda (_%f176116%_ . _%rest176117%_)
      (let ((_%f176129%_
             (let ((_%val176126%_ _%f176116%_))
               (if (procedure? _%val176126%_)
                   _%val176126%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@544.16-544.17"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val176126%_))
                     '#!void)))))
        (##apply __andmap* _%f176129%_ _%rest176117%_))))
  (define __ormap1
    (lambda (_%f176052%_ _%lst176053%_)
      (let ((_%f176063%_ _%f176052%_))
        (let _%lp176076%_ ((_%rest176078%_ _%lst176053%_))
          (let* ((_%$%rest176079176087%_ _%rest176078%_)
                 (_%$%else176081176095%_ (lambda () '#f))
                 (_%$%K176083176104%_
                  (lambda (_%rest176098%_ _%x176099%_)
                    (let ((_%$e176101%_
                           (let ()
                             (declare (not safe))
                             (_%f176063%_ _%x176099%_))))
                      (if _%$e176101%_
                          _%$e176101%_
                          (let ()
                            (declare (not safe))
                            (_%lp176076%_ _%rest176098%_)))))))
            (if (pair? _%$%rest176079176087%_)
                (let ((_%$%hd176084176107%_ (##car _%$%rest176079176087%_))
                      (_%$%tl176085176109%_ (##cdr _%$%rest176079176087%_)))
                  (let* ((_%x176112%_ _%$%hd176084176107%_)
                         (_%rest176114%_ _%$%tl176085176109%_))
                    (declare (not safe))
                    (_%$%K176083176104%_ _%rest176114%_ _%x176112%_)))
                (let () (declare (not safe)) (_%$%else176081176095%_))))))))
  (define ormap1
    (lambda (_%f176024%_ _%lst176025%_)
      (if (procedure? _%f176024%_)
          (let ((_%f176036%_ _%f176024%_))
            (declare (not safe))
            (__ormap1 _%f176036%_ _%lst176025%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@553.21-553.22"
               'contract:
               'procedure?
               'value:
               _%f176024%_))
            '#!void))))
  (define __ormap2
    (lambda (_%f175922%_ _%lst1175923%_ _%lst2175924%_)
      (let ((_%f175934%_ _%f175922%_))
        (let _%lp175947%_ ((_%rest1175949%_ _%lst1175923%_)
                           (_%rest2175950%_ _%lst2175924%_))
          (let* ((_%$%rest1175951175959%_ _%rest1175949%_)
                 (_%$%else175953175967%_ (lambda () '#f))
                 (_%$%K175955176009%_
                  (lambda (_%rest1175970%_ _%x1175971%_)
                    (let* ((_%$%rest2175972175980%_ _%rest2175950%_)
                           (_%$%else175974175988%_ (lambda () '#f))
                           (_%$%K175976175997%_
                            (lambda (_%rest2175991%_ _%x2175992%_)
                              (let ((_%$e175994%_
                                     (let ()
                                       (declare (not safe))
                                       (_%f175934%_
                                        _%x1175971%_
                                        _%x2175992%_))))
                                (if _%$e175994%_
                                    _%$e175994%_
                                    (let ()
                                      (declare (not safe))
                                      (_%lp175947%_
                                       _%rest1175970%_
                                       _%rest2175991%_)))))))
                      (if (pair? _%$%rest2175972175980%_)
                          (let ((_%$%hd175977176000%_
                                 (##car _%$%rest2175972175980%_))
                                (_%$%tl175978176002%_
                                 (##cdr _%$%rest2175972175980%_)))
                            (let* ((_%x2176005%_ _%$%hd175977176000%_)
                                   (_%rest2176007%_ _%$%tl175978176002%_))
                              (declare (not safe))
                              (_%$%K175976175997%_
                               _%rest2176007%_
                               _%x2176005%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else175974175988%_)))))))
            (if (pair? _%$%rest1175951175959%_)
                (let ((_%$%hd175956176012%_ (##car _%$%rest1175951175959%_))
                      (_%$%tl175957176014%_ (##cdr _%$%rest1175951175959%_)))
                  (let* ((_%x1176017%_ _%$%hd175956176012%_)
                         (_%rest1176019%_ _%$%tl175957176014%_))
                    (declare (not safe))
                    (_%$%K175955176009%_ _%rest1176019%_ _%x1176017%_)))
                (let () (declare (not safe)) (_%$%else175953175967%_))))))))
  (define ormap2
    (lambda (_%f175892%_ _%lst1175893%_ _%lst2175894%_)
      (if (procedure? _%f175892%_)
          (let ((_%f175905%_ _%f175892%_))
            (declare (not safe))
            (__ormap2 _%f175905%_ _%lst1175893%_ _%lst2175894%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@562.25-562.26"
               'contract:
               'procedure?
               'value:
               _%f175892%_))
            '#!void))))
  (define __ormap__case0
    (lambda (_%f175864%_ _%lst175865%_)
      (let ((_%f175875%_ _%f175864%_))
        (declare (not safe))
        (__ormap1 _%f175875%_ _%lst175865%_))))
  (define ormap__case0
    (lambda (_%f175833%_ _%lst175834%_)
      (if (procedure? _%f175833%_)
          (let ((_%f175845%_ _%f175833%_))
            (declare (not safe))
            (__ormap__case0 _%f175845%_ _%lst175834%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@576.6-576.7"
               'contract:
               'procedure?
               'value:
               _%f175833%_))
            '#!void))))
  (define __ormap__case1
    (lambda (_%f175802%_ _%lst1175803%_ _%lst2175804%_)
      (let ((_%f175814%_ _%f175802%_))
        (declare (not safe))
        (__ormap2 _%f175814%_ _%lst1175803%_ _%lst2175804%_))))
  (define ormap__case1
    (lambda (_%f175770%_ _%lst1175771%_ _%lst2175772%_)
      (if (procedure? _%f175770%_)
          (let ((_%f175783%_ _%f175770%_))
            (declare (not safe))
            (__ormap__case1 _%f175783%_ _%lst1175771%_ _%lst2175772%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@580.6-580.7"
               'contract:
               'procedure?
               'value:
               _%f175770%_))
            '#!void))))
  (define ormap__0
    (lambda (_%$%arg166316175655%_ _%$%arg166317175656%_)
      (let* ((_%f175671%_ _%$%arg166316175655%_)
             (_%lst175674%_ _%$%arg166317175656%_))
        (if (procedure? _%f175671%_)
            (let ()
              (declare (not safe))
              (__ormap__case0 _%f175671%_ _%lst175674%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f175671%_))
              '#!void)))))
  (define ormap__1
    (lambda (_%$%arg166318175680%_ _%$%arg166319175681%_ _%$%arg166320175682%_)
      (let* ((_%f175696%_ _%$%arg166318175680%_)
             (_%lst1175699%_ _%$%arg166319175681%_)
             (_%lst2175702%_ _%$%arg166320175682%_))
        (if (procedure? _%f175696%_)
            (let ()
              (declare (not safe))
              (__ormap__case1 _%f175696%_ _%lst1175699%_ _%lst2175702%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f175696%_))
              '#!void)))))
  (define ormap__2
    (lambda (_%f175708%_
             _%lst1175709%_
             _%lst2175710%_
             _%lst3175711%_
             .
             _%rest175712%_)
      (if (procedure? _%f175708%_)
          (let ((_%f175722%_ _%f175708%_))
            (##apply __ormap*
                     _%f175722%_
                     _%lst1175709%_
                     _%lst2175710%_
                     _%lst3175711%_
                     _%rest175712%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@585.6-585.7"
               'contract:
               'procedure?
               'value:
               _%f175708%_))
            '#!void))))
  (define ormap
    (lambda (_g183312_
             _g183313_
             #!optional
             (_g183314_ '#!missing-argument)
             (_g183315_ '#!missing-argument)
             #!rest
             _g183316_)
      (cond ((##eq? _g183314_ '#!missing-argument)
             (ormap__0 _g183312_ _g183313_))
            ((##eq? _g183315_ '#!missing-argument)
             (ormap__1 _g183312_ _g183313_ _g183314_))
            (else
             ((lambda (_%f175708%_
                       _%lst1175709%_
                       _%lst2175710%_
                       _%lst3175711%_
                       _%rest175712%_)
                (##apply ormap__2
                         _%f175708%_
                         _%lst1175709%_
                         _%lst2175710%_
                         _%lst3175711%_
                         _%rest175712%_))
              _g183312_
              _g183313_
              _g183314_
              _g183315_
              _g183316_)))))
  (define __ormap*
    (lambda (_%f175605%_ . _%rest175606%_)
      (let ((_%f175615%_ _%f175605%_))
        (let _%recur175627%_ ((_%rest175629%_ _%rest175606%_))
          (if (let* ((_%f175637%_ pair?) (_%lst175640%_ _%rest175629%_))
                (declare (not safe))
                (__andmap1 _%f175637%_ _%lst175640%_))
              (let ((_%$e175646%_
                     (##apply _%f175615%_ (map car _%rest175629%_))))
                (if _%$e175646%_
                    _%$e175646%_
                    (let ((__tmp183317 (map cdr _%rest175629%_)))
                      (declare (not safe))
                      (_%recur175627%_ __tmp183317))))
              '#f)))))
  (define ormap*
    (lambda (_%f175580%_ . _%rest175581%_)
      (let ((_%f175593%_
             (let ((_%val175590%_ _%f175580%_))
               (if (procedure? _%val175590%_)
                   _%val175590%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@593.15-593.16"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val175590%_))
                     '#!void)))))
        (##apply __ormap* _%f175593%_ _%rest175581%_))))
  (define __filter-map1
    (lambda (_%f175503%_ _%lst175504%_)
      (let ((_%f175514%_ _%f175503%_))
        (let _%recur175527%_ ((_%rest175529%_ _%lst175504%_))
          (let* ((_%$%rest175530175538%_ _%rest175529%_)
                 (_%$%else175532175546%_ (lambda () '()))
                 (_%$%K175534175568%_
                  (lambda (_%rest175549%_ _%x175550%_)
                    (let ((_%$e175552%_
                           (let ()
                             (declare (not safe))
                             (_%f175514%_ _%x175550%_))))
                      (if _%$e175552%_
                          (let ((_%r175564%_ _%$e175552%_))
                            (cons _%r175564%_
                                  (let ()
                                    (declare (not safe))
                                    (_%recur175527%_ _%rest175549%_))))
                          (let ()
                            (declare (not safe))
                            (_%recur175527%_ _%rest175549%_)))))))
            (if (pair? _%$%rest175530175538%_)
                (let ((_%$%hd175535175571%_ (##car _%$%rest175530175538%_))
                      (_%$%tl175536175573%_ (##cdr _%$%rest175530175538%_)))
                  (let* ((_%x175576%_ _%$%hd175535175571%_)
                         (_%rest175578%_ _%$%tl175536175573%_))
                    (declare (not safe))
                    (_%$%K175534175568%_ _%rest175578%_ _%x175576%_)))
                (let () (declare (not safe)) (_%$%else175532175546%_))))))))
  (define filter-map1
    (lambda (_%f175475%_ _%lst175476%_)
      (if (procedure? _%f175475%_)
          (let ((_%f175487%_ _%f175475%_))
            (declare (not safe))
            (__filter-map1 _%f175487%_ _%lst175476%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@600.26-600.27"
               'contract:
               'procedure?
               'value:
               _%f175475%_))
            '#!void))))
  (define __filter-map2
    (lambda (_%f175356%_ _%lst1175357%_ _%lst2175358%_)
      (let ((_%f175368%_ _%f175356%_))
        (let _%recur175381%_ ((_%rest1175383%_ _%lst1175357%_)
                              (_%rest2175384%_ _%lst2175358%_))
          (let* ((_%$%rest1175385175393%_ _%rest1175383%_)
                 (_%$%else175387175401%_ (lambda () '()))
                 (_%$%K175389175460%_
                  (lambda (_%rest1175404%_ _%x1175405%_)
                    (let* ((_%$%rest2175406175414%_ _%rest2175384%_)
                           (_%$%else175408175422%_ (lambda () '()))
                           (_%$%K175410175448%_
                            (lambda (_%rest2175425%_ _%x2175426%_)
                              (let ((_%$e175428%_
                                     (let ()
                                       (declare (not safe))
                                       (_%f175368%_
                                        _%x1175405%_
                                        _%x2175426%_))))
                                (if _%$e175428%_
                                    (let ((_%r175444%_ _%$e175428%_))
                                      (cons _%r175444%_
                                            (let ()
                                              (declare (not safe))
                                              (_%recur175381%_
                                               _%rest1175404%_
                                               _%rest2175425%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%recur175381%_
                                       _%rest1175404%_
                                       _%rest2175425%_)))))))
                      (if (pair? _%$%rest2175406175414%_)
                          (let ((_%$%hd175411175451%_
                                 (##car _%$%rest2175406175414%_))
                                (_%$%tl175412175453%_
                                 (##cdr _%$%rest2175406175414%_)))
                            (let* ((_%x2175456%_ _%$%hd175411175451%_)
                                   (_%rest2175458%_ _%$%tl175412175453%_))
                              (declare (not safe))
                              (_%$%K175410175448%_
                               _%rest2175458%_
                               _%x2175456%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else175408175422%_)))))))
            (if (pair? _%$%rest1175385175393%_)
                (let ((_%$%hd175390175463%_ (##car _%$%rest1175385175393%_))
                      (_%$%tl175391175465%_ (##cdr _%$%rest1175385175393%_)))
                  (let* ((_%x1175468%_ _%$%hd175390175463%_)
                         (_%rest1175470%_ _%$%tl175391175465%_))
                    (declare (not safe))
                    (_%$%K175389175460%_ _%rest1175470%_ _%x1175468%_)))
                (let () (declare (not safe)) (_%$%else175387175401%_))))))))
  (define filter-map2
    (lambda (_%f175326%_ _%lst1175327%_ _%lst2175328%_)
      (if (procedure? _%f175326%_)
          (let ((_%f175339%_ _%f175326%_))
            (declare (not safe))
            (__filter-map2 _%f175339%_ _%lst1175327%_ _%lst2175328%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@611.30-611.31"
               'contract:
               'procedure?
               'value:
               _%f175326%_))
            '#!void))))
  (define __filter-map__case0
    (lambda (_%f175298%_ _%lst175299%_)
      (let ((_%f175309%_ _%f175298%_))
        (declare (not safe))
        (__filter-map1 _%f175309%_ _%lst175299%_))))
  (define filter-map__case0
    (lambda (_%f175267%_ _%lst175268%_)
      (if (procedure? _%f175267%_)
          (let ((_%f175279%_ _%f175267%_))
            (declare (not safe))
            (__filter-map__case0 _%f175279%_ _%lst175268%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@627.6-627.7"
               'contract:
               'procedure?
               'value:
               _%f175267%_))
            '#!void))))
  (define __filter-map__case1
    (lambda (_%f175236%_ _%lst1175237%_ _%lst2175238%_)
      (let ((_%f175248%_ _%f175236%_))
        (declare (not safe))
        (__filter-map2 _%f175248%_ _%lst1175237%_ _%lst2175238%_))))
  (define filter-map__case1
    (lambda (_%f175204%_ _%lst1175205%_ _%lst2175206%_)
      (if (procedure? _%f175204%_)
          (let ((_%f175217%_ _%f175204%_))
            (declare (not safe))
            (__filter-map__case1 _%f175217%_ _%lst1175205%_ _%lst2175206%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@631.6-631.7"
               'contract:
               'procedure?
               'value:
               _%f175204%_))
            '#!void))))
  (define filter-map__0
    (lambda (_%$%arg166710175089%_ _%$%arg166711175090%_)
      (let* ((_%f175105%_ _%$%arg166710175089%_)
             (_%lst175108%_ _%$%arg166711175090%_))
        (if (procedure? _%f175105%_)
            (let ()
              (declare (not safe))
              (__filter-map__case0 _%f175105%_ _%lst175108%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f175105%_))
              '#!void)))))
  (define filter-map__1
    (lambda (_%$%arg166712175114%_ _%$%arg166713175115%_ _%$%arg166714175116%_)
      (let* ((_%f175130%_ _%$%arg166712175114%_)
             (_%lst1175133%_ _%$%arg166713175115%_)
             (_%lst2175136%_ _%$%arg166714175116%_))
        (if (procedure? _%f175130%_)
            (let ()
              (declare (not safe))
              (__filter-map__case1 _%f175130%_ _%lst1175133%_ _%lst2175136%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/util
                 'contract:
                 'procedure?
                 'value:
                 _%f175130%_))
              '#!void)))))
  (define filter-map__2
    (lambda (_%f175142%_
             _%lst1175143%_
             _%lst2175144%_
             _%lst3175145%_
             .
             _%rest175146%_)
      (if (procedure? _%f175142%_)
          (let ((_%f175156%_ _%f175142%_))
            (##apply __filter-map*
                     _%f175156%_
                     _%lst1175143%_
                     _%lst2175144%_
                     _%lst3175145%_
                     _%rest175146%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@636.6-636.7"
               'contract:
               'procedure?
               'value:
               _%f175142%_))
            '#!void))))
  (define filter-map
    (lambda (_g183318_
             _g183319_
             #!optional
             (_g183320_ '#!missing-argument)
             (_g183321_ '#!missing-argument)
             #!rest
             _g183322_)
      (cond ((##eq? _g183320_ '#!missing-argument)
             (filter-map__0 _g183318_ _g183319_))
            ((##eq? _g183321_ '#!missing-argument)
             (filter-map__1 _g183318_ _g183319_ _g183320_))
            (else
             ((lambda (_%f175142%_
                       _%lst1175143%_
                       _%lst2175144%_
                       _%lst3175145%_
                       _%rest175146%_)
                (##apply filter-map__2
                         _%f175142%_
                         _%lst1175143%_
                         _%lst2175144%_
                         _%lst3175145%_
                         _%rest175146%_))
              _g183318_
              _g183319_
              _g183320_
              _g183321_
              _g183322_)))))
  (define __filter-map*
    (lambda (_%f175036%_ . _%rest175037%_)
      (let ((_%f175046%_ _%f175036%_))
        (let _%recur175058%_ ((_%rest175060%_ _%rest175037%_))
          (if (let* ((_%f175068%_ pair?) (_%lst175071%_ _%rest175060%_))
                (declare (not safe))
                (__andmap1 _%f175068%_ _%lst175071%_))
              (let ((_%$e175077%_
                     (##apply _%f175046%_ (map car _%rest175060%_))))
                (if _%$e175077%_
                    (let ((_%r175080%_ _%$e175077%_))
                      (cons _%r175080%_
                            (let ((__tmp183323 (map cdr _%rest175060%_)))
                              (declare (not safe))
                              (_%recur175058%_ __tmp183323))))
                    (let ((__tmp183324 (map cdr _%rest175060%_)))
                      (declare (not safe))
                      (_%recur175058%_ __tmp183324))))
              '())))))
  (define filter-map*
    (lambda (_%f175011%_ . _%rest175012%_)
      (let ((_%f175024%_
             (let ((_%val175021%_ _%f175011%_))
               (if (procedure? _%val175021%_)
                   _%val175021%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@644.20-644.21"
                        'contract:
                        '(procedure? val)
                        'value:
                        _%val175021%_))
                     '#!void)))))
        (##apply __filter-map* _%f175024%_ _%rest175012%_))))
  (define agetq__case1
    (lambda (_%key174982%_ _%lst174983%_ _%default174984%_)
      (let* ((_%default174995%_ _%default174984%_)
             (_%$e175007%_
              (if (pair? _%lst174983%_)
                  (assq _%key174982%_ _%lst174983%_)
                  '#f)))
        (if _%$e175007%_ (##cdr _%$e175007%_) _%default174995%_))))
  (define agetq__0
    (lambda (_%key174950%_ _%lst174951%_)
      (let ((_%$e174970%_
             (if (pair? _%lst174951%_)
                 (assq _%key174950%_ _%lst174951%_)
                 '#f)))
        (if _%$e174970%_ (##cdr _%$e174970%_) '#f))))
  (define agetq
    (lambda (_g183325_ _g183326_ #!optional (_g183327_ '#!missing-argument))
      (cond ((##eq? _g183327_ '#!missing-argument)
             (agetq__0 _g183325_ _g183326_))
            (else
             ((lambda (_%$%arg167328174974%_
                       _%$%arg167329174975%_
                       _%$%arg167330174976%_)
                (let ()
                  (declare (not safe))
                  (agetq__case1
                   _%$%arg167328174974%_
                   _%$%arg167329174975%_
                   _%$%arg167330174976%_)))
              _g183325_
              _g183326_
              _g183327_)))))
  (define agetq/else
    (lambda (_%key174913%_ _%lst174915%_ _%on-miss174917%_)
      (if (procedure? _%on-miss174917%_)
          (let* ((_%on-miss174929%_ _%on-miss174917%_)
                 (_%$e174942%_
                  (if (pair? _%lst174915%_)
                      (assq _%key174913%_ _%lst174915%_)
                      '#f)))
            (if _%$e174942%_
                (##cdr _%$e174942%_)
                (let () (declare (not safe)) (_%on-miss174929%_))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               'gerbil/runtime/util
               'contract:
               'procedure?
               'value:
               _%on-miss174917%_))
            '#!void))))
  (define agetv__case1
    (lambda (_%key174877%_ _%lst174878%_ _%default174879%_)
      (let* ((_%default174890%_ _%default174879%_)
             (_%$e174902%_
              (if (pair? _%lst174878%_)
                  (assv _%key174877%_ _%lst174878%_)
                  '#f)))
        (if _%$e174902%_ (##cdr _%$e174902%_) _%default174890%_))))
  (define agetv__0
    (lambda (_%key174845%_ _%lst174846%_)
      (let ((_%$e174865%_
             (if (pair? _%lst174846%_)
                 (assv _%key174845%_ _%lst174846%_)
                 '#f)))
        (if _%$e174865%_ (##cdr _%$e174865%_) '#f))))
  (define agetv
    (lambda (_g183328_ _g183329_ #!optional (_g183330_ '#!missing-argument))
      (cond ((##eq? _g183330_ '#!missing-argument)
             (agetv__0 _g183328_ _g183329_))
            (else
             ((lambda (_%$%arg167556174869%_
                       _%$%arg167557174870%_
                       _%$%arg167558174871%_)
                (let ()
                  (declare (not safe))
                  (agetv__case1
                   _%$%arg167556174869%_
                   _%$%arg167557174870%_
                   _%$%arg167558174871%_)))
              _g183328_
              _g183329_
              _g183330_)))))
  (define agetv/else
    (lambda (_%key174808%_ _%lst174810%_ _%on-miss174812%_)
      (if (procedure? _%on-miss174812%_)
          (let* ((_%on-miss174824%_ _%on-miss174812%_)
                 (_%$e174837%_
                  (if (pair? _%lst174810%_)
                      (assv _%key174808%_ _%lst174810%_)
                      '#f)))
            (if _%$e174837%_
                (##cdr _%$e174837%_)
                (let () (declare (not safe)) (_%on-miss174824%_))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               'gerbil/runtime/util
               'contract:
               'procedure?
               'value:
               _%on-miss174812%_))
            '#!void))))
  (define aget__case1
    (lambda (_%key174772%_ _%lst174773%_ _%default174774%_)
      (let* ((_%default174785%_ _%default174774%_)
             (_%$e174797%_
              (if (pair? _%lst174773%_)
                  (assoc _%key174772%_ _%lst174773%_)
                  '#f)))
        (if _%$e174797%_ (##cdr _%$e174797%_) _%default174785%_))))
  (define aget__0
    (lambda (_%key174740%_ _%lst174741%_)
      (let ((_%$e174760%_
             (if (pair? _%lst174741%_)
                 (assoc _%key174740%_ _%lst174741%_)
                 '#f)))
        (if _%$e174760%_ (##cdr _%$e174760%_) '#f))))
  (define aget
    (lambda (_g183331_ _g183332_ #!optional (_g183333_ '#!missing-argument))
      (cond ((##eq? _g183333_ '#!missing-argument)
             (aget__0 _g183331_ _g183332_))
            (else
             ((lambda (_%$%arg167784174764%_
                       _%$%arg167785174765%_
                       _%$%arg167786174766%_)
                (let ()
                  (declare (not safe))
                  (aget__case1
                   _%$%arg167784174764%_
                   _%$%arg167785174765%_
                   _%$%arg167786174766%_)))
              _g183331_
              _g183332_
              _g183333_)))))
  (define aget/else
    (lambda (_%key174703%_ _%lst174705%_ _%on-miss174707%_)
      (if (procedure? _%on-miss174707%_)
          (let* ((_%on-miss174719%_ _%on-miss174707%_)
                 (_%$e174732%_
                  (if (pair? _%lst174705%_)
                      (assoc _%key174703%_ _%lst174705%_)
                      '#f)))
            (if _%$e174732%_
                (##cdr _%$e174732%_)
                (let () (declare (not safe)) (_%on-miss174719%_))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               'gerbil/runtime/util
               'contract:
               'procedure?
               'value:
               _%on-miss174707%_))
            '#!void))))
  (define assgetq agetq)
  (define assgetv agetv)
  (define assget aget)
  (define pgetq__case1
    (lambda (_%key174620%_ _%lst174621%_ _%default174622%_)
      (let ((_%default174633%_ _%default174622%_))
        (let _%lp174645%_ ((_%rest174648%_ _%lst174621%_))
          (let* ((_%$%rest174650174660%_ _%rest174648%_)
                 (_%$%else174652174668%_ (lambda () _%default174633%_))
                 (_%$%K174654174677%_
                  (lambda (_%rest174671%_ _%v174672%_ _%k174674%_)
                    (if (eq? _%k174674%_ _%key174620%_)
                        _%v174672%_
                        (let ()
                          (declare (not safe))
                          (_%lp174645%_ _%rest174671%_))))))
            (if (pair? _%$%rest174650174660%_)
                (let ((_%$%hd174655174680%_ (##car _%$%rest174650174660%_))
                      (_%$%tl174656174682%_ (##cdr _%$%rest174650174660%_)))
                  (let ((_%k174685%_ _%$%hd174655174680%_))
                    (if (pair? _%$%tl174656174682%_)
                        (let ((_%$%hd174657174687%_
                               (##car _%$%tl174656174682%_))
                              (_%$%tl174658174689%_
                               (##cdr _%$%tl174656174682%_)))
                          (let* ((_%v174692%_ _%$%hd174657174687%_)
                                 (_%rest174694%_ _%$%tl174658174689%_))
                            (declare (not safe))
                            (_%$%K174654174677%_
                             _%rest174694%_
                             _%v174692%_
                             _%k174685%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else174652174668%_)))))
                (let () (declare (not safe)) (_%$%else174652174668%_))))))))
  (define pgetq__0
    (lambda (_%key174541%_ _%lst174542%_)
      (let _%lp174561%_ ((_%rest174564%_ _%lst174542%_))
        (let* ((_%$%rest174566174576%_ _%rest174564%_)
               (_%$%else174568174584%_ (lambda () '#f))
               (_%$%K174570174593%_
                (lambda (_%rest174587%_ _%v174588%_ _%k174590%_)
                  (if (eq? _%k174590%_ _%key174541%_)
                      _%v174588%_
                      (let ()
                        (declare (not safe))
                        (_%lp174561%_ _%rest174587%_))))))
          (if (pair? _%$%rest174566174576%_)
              (let ((_%$%hd174571174596%_ (##car _%$%rest174566174576%_))
                    (_%$%tl174572174598%_ (##cdr _%$%rest174566174576%_)))
                (let ((_%k174601%_ _%$%hd174571174596%_))
                  (if (pair? _%$%tl174572174598%_)
                      (let ((_%$%hd174573174603%_ (##car _%$%tl174572174598%_))
                            (_%$%tl174574174605%_
                             (##cdr _%$%tl174572174598%_)))
                        (let* ((_%v174608%_ _%$%hd174573174603%_)
                               (_%rest174610%_ _%$%tl174574174605%_))
                          (declare (not safe))
                          (_%$%K174570174593%_
                           _%rest174610%_
                           _%v174608%_
                           _%k174601%_)))
                      (let () (declare (not safe)) (_%$%else174568174584%_)))))
              (let () (declare (not safe)) (_%$%else174568174584%_)))))))
  (define pgetq
    (lambda (_g183334_ _g183335_ #!optional (_g183336_ '#!missing-argument))
      (cond ((##eq? _g183336_ '#!missing-argument)
             (pgetq__0 _g183334_ _g183335_))
            (else
             ((lambda (_%$%arg168234174612%_
                       _%$%arg168235174613%_
                       _%$%arg168236174614%_)
                (let ()
                  (declare (not safe))
                  (pgetq__case1
                   _%$%arg168234174612%_
                   _%$%arg168235174613%_
                   _%$%arg168236174614%_)))
              _g183334_
              _g183335_
              _g183336_)))))
  (define pgetq/else
    (lambda (_%key174457%_ _%lst174459%_ _%on-miss174461%_)
      (if (procedure? _%on-miss174461%_)
          (let ((_%on-miss174473%_ _%on-miss174461%_))
            (let _%lp174486%_ ((_%rest174489%_ _%lst174459%_))
              (let* ((_%$%rest174491174501%_ _%rest174489%_)
                     (_%$%else174493174509%_
                      (lambda ()
                        (let () (declare (not safe)) (_%on-miss174473%_))))
                     (_%$%K174495174518%_
                      (lambda (_%rest174512%_ _%v174513%_ _%k174515%_)
                        (if (eq? _%k174515%_ _%key174457%_)
                            _%v174513%_
                            (let ()
                              (declare (not safe))
                              (_%lp174486%_ _%rest174512%_))))))
                (if (pair? _%$%rest174491174501%_)
                    (let ((_%$%hd174496174521%_ (##car _%$%rest174491174501%_))
                          (_%$%tl174497174523%_
                           (##cdr _%$%rest174491174501%_)))
                      (let ((_%k174526%_ _%$%hd174496174521%_))
                        (if (pair? _%$%tl174497174523%_)
                            (let ((_%$%hd174498174528%_
                                   (##car _%$%tl174497174523%_))
                                  (_%$%tl174499174530%_
                                   (##cdr _%$%tl174497174523%_)))
                              (let* ((_%v174533%_ _%$%hd174498174528%_)
                                     (_%rest174535%_ _%$%tl174499174530%_))
                                (declare (not safe))
                                (_%$%K174495174518%_
                                 _%rest174535%_
                                 _%v174533%_
                                 _%k174526%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else174493174509%_)))))
                    (let () (declare (not safe)) (_%$%else174493174509%_))))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               'gerbil/runtime/util
               'contract:
               'procedure?
               'value:
               _%on-miss174461%_))
            '#!void))))
  (define pgetv__case1
    (lambda (_%key174374%_ _%lst174375%_ _%default174376%_)
      (let ((_%default174387%_ _%default174376%_))
        (let _%lp174399%_ ((_%rest174402%_ _%lst174375%_))
          (let* ((_%$%rest174404174414%_ _%rest174402%_)
                 (_%$%else174406174422%_ (lambda () _%default174387%_))
                 (_%$%K174408174431%_
                  (lambda (_%rest174425%_ _%v174426%_ _%k174428%_)
                    (if (eqv? _%k174428%_ _%key174374%_)
                        _%v174426%_
                        (let ()
                          (declare (not safe))
                          (_%lp174399%_ _%rest174425%_))))))
            (if (pair? _%$%rest174404174414%_)
                (let ((_%$%hd174409174434%_ (##car _%$%rest174404174414%_))
                      (_%$%tl174410174436%_ (##cdr _%$%rest174404174414%_)))
                  (let ((_%k174439%_ _%$%hd174409174434%_))
                    (if (pair? _%$%tl174410174436%_)
                        (let ((_%$%hd174411174441%_
                               (##car _%$%tl174410174436%_))
                              (_%$%tl174412174443%_
                               (##cdr _%$%tl174410174436%_)))
                          (let* ((_%v174446%_ _%$%hd174411174441%_)
                                 (_%rest174448%_ _%$%tl174412174443%_))
                            (declare (not safe))
                            (_%$%K174408174431%_
                             _%rest174448%_
                             _%v174446%_
                             _%k174439%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else174406174422%_)))))
                (let () (declare (not safe)) (_%$%else174406174422%_))))))))
  (define pgetv__0
    (lambda (_%key174295%_ _%lst174296%_)
      (let _%lp174315%_ ((_%rest174318%_ _%lst174296%_))
        (let* ((_%$%rest174320174330%_ _%rest174318%_)
               (_%$%else174322174338%_ (lambda () '#f))
               (_%$%K174324174347%_
                (lambda (_%rest174341%_ _%v174342%_ _%k174344%_)
                  (if (eqv? _%k174344%_ _%key174295%_)
                      _%v174342%_
                      (let ()
                        (declare (not safe))
                        (_%lp174315%_ _%rest174341%_))))))
          (if (pair? _%$%rest174320174330%_)
              (let ((_%$%hd174325174350%_ (##car _%$%rest174320174330%_))
                    (_%$%tl174326174352%_ (##cdr _%$%rest174320174330%_)))
                (let ((_%k174355%_ _%$%hd174325174350%_))
                  (if (pair? _%$%tl174326174352%_)
                      (let ((_%$%hd174327174357%_ (##car _%$%tl174326174352%_))
                            (_%$%tl174328174359%_
                             (##cdr _%$%tl174326174352%_)))
                        (let* ((_%v174362%_ _%$%hd174327174357%_)
                               (_%rest174364%_ _%$%tl174328174359%_))
                          (declare (not safe))
                          (_%$%K174324174347%_
                           _%rest174364%_
                           _%v174362%_
                           _%k174355%_)))
                      (let () (declare (not safe)) (_%$%else174322174338%_)))))
              (let () (declare (not safe)) (_%$%else174322174338%_)))))))
  (define pgetv
    (lambda (_g183337_ _g183338_ #!optional (_g183339_ '#!missing-argument))
      (cond ((##eq? _g183339_ '#!missing-argument)
             (pgetv__0 _g183337_ _g183338_))
            (else
             ((lambda (_%$%arg168462174366%_
                       _%$%arg168463174367%_
                       _%$%arg168464174368%_)
                (let ()
                  (declare (not safe))
                  (pgetv__case1
                   _%$%arg168462174366%_
                   _%$%arg168463174367%_
                   _%$%arg168464174368%_)))
              _g183337_
              _g183338_
              _g183339_)))))
  (define pgetv/else
    (lambda (_%key174211%_ _%lst174213%_ _%on-miss174215%_)
      (if (procedure? _%on-miss174215%_)
          (let ((_%on-miss174227%_ _%on-miss174215%_))
            (let _%lp174240%_ ((_%rest174243%_ _%lst174213%_))
              (let* ((_%$%rest174245174255%_ _%rest174243%_)
                     (_%$%else174247174263%_
                      (lambda ()
                        (let () (declare (not safe)) (_%on-miss174227%_))))
                     (_%$%K174249174272%_
                      (lambda (_%rest174266%_ _%v174267%_ _%k174269%_)
                        (if (eqv? _%k174269%_ _%key174211%_)
                            _%v174267%_
                            (let ()
                              (declare (not safe))
                              (_%lp174240%_ _%rest174266%_))))))
                (if (pair? _%$%rest174245174255%_)
                    (let ((_%$%hd174250174275%_ (##car _%$%rest174245174255%_))
                          (_%$%tl174251174277%_
                           (##cdr _%$%rest174245174255%_)))
                      (let ((_%k174280%_ _%$%hd174250174275%_))
                        (if (pair? _%$%tl174251174277%_)
                            (let ((_%$%hd174252174282%_
                                   (##car _%$%tl174251174277%_))
                                  (_%$%tl174253174284%_
                                   (##cdr _%$%tl174251174277%_)))
                              (let* ((_%v174287%_ _%$%hd174252174282%_)
                                     (_%rest174289%_ _%$%tl174253174284%_))
                                (declare (not safe))
                                (_%$%K174249174272%_
                                 _%rest174289%_
                                 _%v174287%_
                                 _%k174280%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else174247174263%_)))))
                    (let () (declare (not safe)) (_%$%else174247174263%_))))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               'gerbil/runtime/util
               'contract:
               'procedure?
               'value:
               _%on-miss174215%_))
            '#!void))))
  (define pget__case1
    (lambda (_%key174128%_ _%lst174129%_ _%default174130%_)
      (let ((_%default174141%_ _%default174130%_))
        (let _%lp174153%_ ((_%rest174156%_ _%lst174129%_))
          (let* ((_%$%rest174158174168%_ _%rest174156%_)
                 (_%$%else174160174176%_ (lambda () _%default174141%_))
                 (_%$%K174162174185%_
                  (lambda (_%rest174179%_ _%v174180%_ _%k174182%_)
                    (if (equal? _%k174182%_ _%key174128%_)
                        _%v174180%_
                        (let ()
                          (declare (not safe))
                          (_%lp174153%_ _%rest174179%_))))))
            (if (pair? _%$%rest174158174168%_)
                (let ((_%$%hd174163174188%_ (##car _%$%rest174158174168%_))
                      (_%$%tl174164174190%_ (##cdr _%$%rest174158174168%_)))
                  (let ((_%k174193%_ _%$%hd174163174188%_))
                    (if (pair? _%$%tl174164174190%_)
                        (let ((_%$%hd174165174195%_
                               (##car _%$%tl174164174190%_))
                              (_%$%tl174166174197%_
                               (##cdr _%$%tl174164174190%_)))
                          (let* ((_%v174200%_ _%$%hd174165174195%_)
                                 (_%rest174202%_ _%$%tl174166174197%_))
                            (declare (not safe))
                            (_%$%K174162174185%_
                             _%rest174202%_
                             _%v174200%_
                             _%k174193%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else174160174176%_)))))
                (let () (declare (not safe)) (_%$%else174160174176%_))))))))
  (define pget__0
    (lambda (_%key174049%_ _%lst174050%_)
      (let _%lp174069%_ ((_%rest174072%_ _%lst174050%_))
        (let* ((_%$%rest174074174084%_ _%rest174072%_)
               (_%$%else174076174092%_ (lambda () '#f))
               (_%$%K174078174101%_
                (lambda (_%rest174095%_ _%v174096%_ _%k174098%_)
                  (if (equal? _%k174098%_ _%key174049%_)
                      _%v174096%_
                      (let ()
                        (declare (not safe))
                        (_%lp174069%_ _%rest174095%_))))))
          (if (pair? _%$%rest174074174084%_)
              (let ((_%$%hd174079174104%_ (##car _%$%rest174074174084%_))
                    (_%$%tl174080174106%_ (##cdr _%$%rest174074174084%_)))
                (let ((_%k174109%_ _%$%hd174079174104%_))
                  (if (pair? _%$%tl174080174106%_)
                      (let ((_%$%hd174081174111%_ (##car _%$%tl174080174106%_))
                            (_%$%tl174082174113%_
                             (##cdr _%$%tl174080174106%_)))
                        (let* ((_%v174116%_ _%$%hd174081174111%_)
                               (_%rest174118%_ _%$%tl174082174113%_))
                          (declare (not safe))
                          (_%$%K174078174101%_
                           _%rest174118%_
                           _%v174116%_
                           _%k174109%_)))
                      (let () (declare (not safe)) (_%$%else174076174092%_)))))
              (let () (declare (not safe)) (_%$%else174076174092%_)))))))
  (define pget
    (lambda (_g183340_ _g183341_ #!optional (_g183342_ '#!missing-argument))
      (cond ((##eq? _g183342_ '#!missing-argument)
             (pget__0 _g183340_ _g183341_))
            (else
             ((lambda (_%$%arg168690174120%_
                       _%$%arg168691174121%_
                       _%$%arg168692174122%_)
                (let ()
                  (declare (not safe))
                  (pget__case1
                   _%$%arg168690174120%_
                   _%$%arg168691174121%_
                   _%$%arg168692174122%_)))
              _g183340_
              _g183341_
              _g183342_)))))
  (define pget/else
    (lambda (_%key173965%_ _%lst173967%_ _%on-miss173969%_)
      (if (procedure? _%on-miss173969%_)
          (let ((_%on-miss173981%_ _%on-miss173969%_))
            (let _%lp173994%_ ((_%rest173997%_ _%lst173967%_))
              (let* ((_%$%rest173999174009%_ _%rest173997%_)
                     (_%$%else174001174017%_
                      (lambda ()
                        (let () (declare (not safe)) (_%on-miss173981%_))))
                     (_%$%K174003174026%_
                      (lambda (_%rest174020%_ _%v174021%_ _%k174023%_)
                        (if (equal? _%k174023%_ _%key173965%_)
                            _%v174021%_
                            (let ()
                              (declare (not safe))
                              (_%lp173994%_ _%rest174020%_))))))
                (if (pair? _%$%rest173999174009%_)
                    (let ((_%$%hd174004174029%_ (##car _%$%rest173999174009%_))
                          (_%$%tl174005174031%_
                           (##cdr _%$%rest173999174009%_)))
                      (let ((_%k174034%_ _%$%hd174004174029%_))
                        (if (pair? _%$%tl174005174031%_)
                            (let ((_%$%hd174006174036%_
                                   (##car _%$%tl174005174031%_))
                                  (_%$%tl174007174038%_
                                   (##cdr _%$%tl174005174031%_)))
                              (let* ((_%v174041%_ _%$%hd174006174036%_)
                                     (_%rest174043%_ _%$%tl174007174038%_))
                                (declare (not safe))
                                (_%$%K174003174026%_
                                 _%rest174043%_
                                 _%v174041%_
                                 _%k174034%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else174001174017%_)))))
                    (let () (declare (not safe)) (_%$%else174001174017%_))))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               'gerbil/runtime/util
               'contract:
               'procedure?
               'value:
               _%on-miss173969%_))
            '#!void))))
  (define __find
    (lambda (_%pred173916%_ _%lst173917%_)
      (let* ((_%pred173927%_ _%pred173916%_)
             (_%$e173954%_
              (let* ((_%proc173945%_ _%pred173927%_)
                     (_%lst173948%_ _%lst173917%_))
                (declare (not safe))
                (__memf _%proc173945%_ _%lst173948%_))))
        (if _%$e173954%_ (##car _%$e173954%_) '#f))))
  (define find
    (lambda (_%pred173889%_ _%lst173890%_)
      (if (procedure? _%pred173889%_)
          (let ((_%pred173901%_ _%pred173889%_))
            (declare (not safe))
            (__find _%pred173901%_ _%lst173890%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@716.17-716.21"
               'contract:
               'procedure?
               'value:
               _%pred173889%_))
            '#!void))))
  (define __memf
    (lambda (_%proc173826%_ _%lst173827%_)
      (let ((_%proc173837%_ _%proc173826%_))
        (let _%lp173850%_ ((_%rest173852%_ _%lst173827%_))
          (let* ((_%$%rest173853173861%_ _%rest173852%_)
                 (_%$%else173855173869%_ (lambda () '#f))
                 (_%$%K173857173875%_
                  (lambda (_%tl173872%_ _%hd173873%_)
                    (if (let ()
                          (declare (not safe))
                          (_%proc173837%_ _%hd173873%_))
                        _%rest173852%_
                        (let ()
                          (declare (not safe))
                          (_%lp173850%_ _%tl173872%_))))))
            (if (pair? _%$%rest173853173861%_)
                (let ((_%$%hd173858173878%_ (##car _%$%rest173853173861%_))
                      (_%$%tl173859173880%_ (##cdr _%$%rest173853173861%_)))
                  (let* ((_%hd173883%_ _%$%hd173858173878%_)
                         (_%tl173885%_ _%$%tl173859173880%_))
                    (declare (not safe))
                    (_%$%K173857173875%_ _%tl173885%_ _%hd173883%_)))
                (let () (declare (not safe)) (_%$%else173855173869%_))))))))
  (define memf
    (lambda (_%proc173799%_ _%lst173800%_)
      (if (procedure? _%proc173799%_)
          (let ((_%proc173811%_ _%proc173799%_))
            (declare (not safe))
            (__memf _%proc173811%_ _%lst173800%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@722.17-722.21"
               'contract:
               'procedure?
               'value:
               _%proc173799%_))
            '#!void))))
  (define remove1
    (lambda (_%el173707%_ _%lst173709%_)
      (let _%lp173729%_ ((_%rest173732%_ _%lst173709%_) (_%r173734%_ '()))
        (let* ((_%$%rest173736173744%_ _%rest173732%_)
               (_%$%else173738173752%_ (lambda () _%lst173709%_))
               (_%$%K173740173785%_
                (lambda (_%rest173755%_ _%hd173756%_)
                  (if (equal? _%el173707%_ _%hd173756%_)
                      (let* ((_%f173773%_ cons)
                             (_%iv173776%_ _%rest173755%_)
                             (_%lst173779%_ _%r173734%_))
                        (declare (not safe))
                        (__foldl1 _%f173773%_ _%iv173776%_ _%lst173779%_))
                      (let ((__tmp183343 (cons _%hd173756%_ _%r173734%_)))
                        (declare (not safe))
                        (_%lp173729%_ _%rest173755%_ __tmp183343))))))
          (if (pair? _%$%rest173736173744%_)
              (let ((_%$%hd173741173788%_ (##car _%$%rest173736173744%_))
                    (_%$%tl173742173790%_ (##cdr _%$%rest173736173744%_)))
                (let* ((_%hd173793%_ _%$%hd173741173788%_)
                       (_%rest173795%_ _%$%tl173742173790%_))
                  (declare (not safe))
                  (_%$%K173740173785%_ _%rest173795%_ _%hd173793%_)))
              (let () (declare (not safe)) (_%$%else173738173752%_)))))))
  (define remv1
    (lambda (_%el173614%_ _%lst173616%_)
      (let _%lp173636%_ ((_%rest173639%_ _%lst173616%_) (_%r173641%_ '()))
        (let* ((_%$%rest173643173651%_ _%rest173639%_)
               (_%$%else173645173659%_ (lambda () _%lst173616%_))
               (_%$%K173647173692%_
                (lambda (_%rest173662%_ _%hd173663%_)
                  (if (eqv? _%el173614%_ _%hd173663%_)
                      (let* ((_%f173680%_ cons)
                             (_%iv173683%_ _%rest173662%_)
                             (_%lst173686%_ _%r173641%_))
                        (declare (not safe))
                        (__foldl1 _%f173680%_ _%iv173683%_ _%lst173686%_))
                      (let ((__tmp183344 (cons _%hd173663%_ _%r173641%_)))
                        (declare (not safe))
                        (_%lp173636%_ _%rest173662%_ __tmp183344))))))
          (if (pair? _%$%rest173643173651%_)
              (let ((_%$%hd173648173695%_ (##car _%$%rest173643173651%_))
                    (_%$%tl173649173697%_ (##cdr _%$%rest173643173651%_)))
                (let* ((_%hd173700%_ _%$%hd173648173695%_)
                       (_%rest173702%_ _%$%tl173649173697%_))
                  (declare (not safe))
                  (_%$%K173647173692%_ _%rest173702%_ _%hd173700%_)))
              (let () (declare (not safe)) (_%$%else173645173659%_)))))))
  (define remq1
    (lambda (_%el173521%_ _%lst173523%_)
      (let _%lp173543%_ ((_%rest173546%_ _%lst173523%_) (_%r173548%_ '()))
        (let* ((_%$%rest173550173558%_ _%rest173546%_)
               (_%$%else173552173566%_ (lambda () _%lst173523%_))
               (_%$%K173554173599%_
                (lambda (_%rest173569%_ _%hd173570%_)
                  (if (eq? _%el173521%_ _%hd173570%_)
                      (let* ((_%f173587%_ cons)
                             (_%iv173590%_ _%rest173569%_)
                             (_%lst173593%_ _%r173548%_))
                        (declare (not safe))
                        (__foldl1 _%f173587%_ _%iv173590%_ _%lst173593%_))
                      (let ((__tmp183345 (cons _%hd173570%_ _%r173548%_)))
                        (declare (not safe))
                        (_%lp173543%_ _%rest173569%_ __tmp183345))))))
          (if (pair? _%$%rest173550173558%_)
              (let ((_%$%hd173555173602%_ (##car _%$%rest173550173558%_))
                    (_%$%tl173556173604%_ (##cdr _%$%rest173550173558%_)))
                (let* ((_%hd173607%_ _%$%hd173555173602%_)
                       (_%rest173609%_ _%$%tl173556173604%_))
                  (declare (not safe))
                  (_%$%K173554173599%_ _%rest173609%_ _%hd173607%_)))
              (let () (declare (not safe)) (_%$%else173552173566%_)))))))
  (define remf
    (lambda (_%proc173429%_ _%lst173430%_)
      (if (procedure? _%proc173429%_)
          (let ((_%proc173441%_ _%proc173429%_))
            (let _%lp173454%_ ((_%rest173456%_ _%lst173430%_)
                               (_%r173457%_ '()))
              (let* ((_%$%rest173458173466%_ _%rest173456%_)
                     (_%$%else173460173474%_ (lambda () _%lst173430%_))
                     (_%$%K173462173506%_
                      (lambda (_%rest173477%_ _%hd173478%_)
                        (if (let ()
                              (declare (not safe))
                              (_%proc173441%_ _%hd173478%_))
                            (let* ((_%f173494%_ cons)
                                   (_%iv173497%_ _%rest173477%_)
                                   (_%lst173500%_ _%r173457%_))
                              (declare (not safe))
                              (__foldl1
                               _%f173494%_
                               _%iv173497%_
                               _%lst173500%_))
                            (let ((__tmp183346
                                   (cons _%hd173478%_ _%r173457%_)))
                              (declare (not safe))
                              (_%lp173454%_ _%rest173477%_ __tmp183346))))))
                (if (pair? _%$%rest173458173466%_)
                    (let ((_%$%hd173463173509%_ (##car _%$%rest173458173466%_))
                          (_%$%tl173464173511%_
                           (##cdr _%$%rest173458173466%_)))
                      (let* ((_%hd173514%_ _%$%hd173463173509%_)
                             (_%rest173516%_ _%$%tl173464173511%_))
                        (declare (not safe))
                        (_%$%K173462173506%_ _%rest173516%_ _%hd173514%_)))
                    (let () (declare (not safe)) (_%$%else173460173474%_))))))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@748.17-748.21"
               'contract:
               'procedure?
               'value:
               _%proc173429%_))
            '#!void))))
  (define __1+
    (lambda (_%x173406%_)
      (let ((_%x173415%_ _%x173406%_)) (+ _%x173415%_ '1))))
  (define 1+
    (lambda (_%x173382%_)
      (let ((_%x173394%_
             (let ((_%val173391%_ _%x173382%_))
               (if (number? _%val173391%_)
                   _%val173391%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@760.11-760.12"
                        'contract:
                        '(number? val)
                        'value:
                        _%val173391%_))
                     '#!void)))))
        (__1+ _%x173394%_))))
  (define __1-
    (lambda (_%x173361%_)
      (let ((_%x173370%_ _%x173361%_)) (- _%x173370%_ '1))))
  (define 1-
    (lambda (_%x173337%_)
      (let ((_%x173349%_
             (let ((_%val173346%_ _%x173337%_))
               (if (number? _%val173346%_)
                   _%val173346%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@768.11-768.12"
                        'contract:
                        '(number? val)
                        'value:
                        _%val173346%_))
                     '#!void)))))
        (__1- _%x173349%_))))
  (define __fx1+
    (lambda (_%x173316%_)
      (let ((_%x173325%_ _%x173316%_))
        (let ((_g179990_ _%x173325%_) (_g179991_ '1))
          (let ((_g179992_ (##fx+? _g179990_ _g179991_)))
            (if _g179992_ _g179992_ (fx+ _g179990_ _g179991_)))))))
  (define fx1+
    (lambda (_%x173292%_)
      (let ((_%x173304%_
             (let ((_%val173301%_ _%x173292%_))
               (if (fixnum? _%val173301%_)
                   _%val173301%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@776.13-776.14"
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val173301%_))
                     '#!void)))))
        (__fx1+ _%x173304%_))))
  (define __fx1-
    (lambda (_%x173271%_)
      (let ((_%x173280%_ _%x173271%_))
        (let ((_g179993_ _%x173280%_) (_g179994_ '1))
          (let ((_g179995_ (##fx-? _g179993_ _g179994_)))
            (if _g179995_ _g179995_ (fx- _g179993_ _g179994_)))))))
  (define fx1-
    (lambda (_%x173247%_)
      (let ((_%x173259%_
             (let ((_%val173256%_ _%x173247%_))
               (if (fixnum? _%val173256%_)
                   _%val173256%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@784.13-784.14"
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val173256%_))
                     '#!void)))))
        (__fx1- _%x173259%_))))
  (define fxshift fxarithmetic-shift)
  (define fx/ fxquotient)
  (define fx% fxremainder)
  (define fx>=0?
    (lambda (_%x173244%_)
      (if (fixnum? _%x173244%_) (##fx>= _%x173244%_ '0) '#f)))
  (define nonnegative-fixnum? fx>=0?)
  (define fx>0?
    (lambda (_%x173241%_)
      (if (fixnum? _%x173241%_) (##fx> _%x173241%_ '0) '#f)))
  (define fx=0? (lambda (_%x173238%_) (##fx= _%x173238%_ '0)))
  (define fx<0?
    (lambda (_%x173235%_)
      (if (fixnum? _%x173235%_) (##fx< _%x173235%_ '0) '#f)))
  (define fx<=0?
    (lambda (_%x173232%_)
      (if (fixnum? _%x173232%_) (##fx<= _%x173232%_ '0) '#f)))
  (define interned-symbol?
    (lambda (_%x173229%_)
      (if (symbol? _%x173229%_) (not (uninterned-symbol? _%x173229%_)) '#f)))
  (define @contract-display-as-string-port-1
    (lambda (_%x173226%_ _%port173227%_) (output-port? _%port173227%_)))
  (define __display-as-string
    (lambda (_%x173091%_ _%port173092%_)
      (let ((_%port173101%_ _%port173092%_))
        (if (or (string? _%x173091%_)
                (symbol? _%x173091%_)
                (keyword? _%x173091%_)
                (number? _%x173091%_)
                (char? _%x173091%_))
            (display _%x173091%_ _%port173101%_)
            (if (pair? _%x173091%_)
                (let ()
                  (let* ((_%x173157%_ (##car _%x173091%_))
                         (_%port173160%_ _%port173101%_))
                    (if (output-port? _%port173160%_)
                        (let ((_%port173165%_ _%port173160%_))
                          (__display-as-string _%x173157%_ _%port173165%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/runtime/util
                             'contract:
                             'output-port?
                             'value:
                             _%port173160%_))
                          '#!void)))
                  (let* ((_%x173176%_ (##cdr _%x173091%_))
                         (_%port173179%_ _%port173101%_))
                    (if (output-port? _%port173179%_)
                        (let ((_%port173184%_ _%port173179%_))
                          (__display-as-string _%x173176%_ _%port173184%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/runtime/util
                             'contract:
                             'output-port?
                             'value:
                             _%port173179%_))
                          '#!void))))
                (if (vector? _%x173091%_)
                    (vector-for-each
                     (lambda (_%$%g173192173194%_)
                       (let* ((_%x173197%_ _%$%g173192173194%_)
                              (_%port173200%_ _%port173101%_))
                         (if (output-port? _%port173200%_)
                             (let ((_%port173205%_ _%port173200%_))
                               (__display-as-string
                                _%x173197%_
                                _%port173205%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (raise-contract-violation-error
                                  '"contract violation"
                                  'context:
                                  'gerbil/runtime/util
                                  'contract:
                                  'output-port?
                                  'value:
                                  _%port173200%_))
                               '#!void))))
                     _%x173091%_)
                    (if (or (null? _%x173091%_)
                            (eq? _%x173091%_ '#!void)
                            (eof-object? _%x173091%_)
                            (boolean? _%x173091%_))
                        '#!void
                        (let ()
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"cannot convert as string"
                             'value:
                             _%x173091%_))
                          '#!void))))))))
  (define display-as-string
    (lambda (_%x173038%_ _%port173039%_)
      (if (output-port? _%port173039%_)
          (let ((_%port173049%_ _%port173039%_))
            (__display-as-string _%x173038%_ _%port173049%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/util.ss\"@815.28-815.32"
               'contract:
               'output-port?
               'value:
               _%port173039%_))
            '#!void))))
  (define as-string__0
    (lambda (_%x172980%_)
      (if (string? _%x172980%_)
          _%x172980%_
          (if (symbol? _%x172980%_)
              (##symbol->string _%x172980%_)
              (if (keyword? _%x172980%_)
                  (##keyword->string _%x172980%_)
                  (if (number? _%x172980%_)
                      (##number->string _%x172980%_)
                      (call-with-output-string
                       '()
                       (lambda (_%$%g172987172989%_)
                         (let* ((_%x172992%_ _%x172980%_)
                                (_%port172995%_ _%$%g172987172989%_))
                           (if (output-port? _%port172995%_)
                               (let ((_%port173000%_ _%port172995%_))
                                 (__display-as-string
                                  _%x172992%_
                                  _%port173000%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (raise-contract-violation-error
                                    '"contract violation"
                                    'context:
                                    'gerbil/runtime/util
                                    'contract:
                                    'output-port?
                                    'value:
                                    _%port172995%_))
                                 '#!void)))))))))))
  (define as-string__1
    (lambda _%args173012%_
      (call-with-output-string
       '()
       (lambda (_%$%g173014173016%_)
         (let* ((_%x173019%_ _%args173012%_)
                (_%port173022%_ _%$%g173014173016%_))
           (if (output-port? _%port173022%_)
               (let ((_%port173027%_ _%port173022%_))
                 (__display-as-string _%x173019%_ _%port173027%_))
               (begin
                 (let ()
                   (declare (not safe))
                   (raise-contract-violation-error
                    '"contract violation"
                    'context:
                    'gerbil/runtime/util
                    'contract:
                    'output-port?
                    'value:
                    _%port173022%_))
                 '#!void)))))))
  (define as-string
    (lambda _g183347_
      (let ((_g183348_ (##length _g183347_)))
        (cond ((##fx= _g183348_ 1) (apply as-string__0 _g183347_))
              (#t
               (apply (lambda _%args173012%_
                        (##apply as-string__1 _%args173012%_))
                      _g183347_))
              (else
               (##raise-wrong-number-of-arguments-exception
                as-string
                _g183347_))))))
  (define string-template
    (lambda _%parts172966%_
      (let _%loop172969%_ ((_%rest172971%_ _%parts172966%_)
                           (_%strings172972%_ '()))
        (if (pair? _%rest172971%_)
            (let ((_%x172974%_ (##car _%rest172971%_)))
              (let ((__tmp183350 (##cdr _%rest172971%_))
                    (__tmp183349
                     (cons (if (string? _%x172974%_)
                               _%x172974%_
                               (call-with-output-string
                                '()
                                (lambda (_%$%g172975172977%_)
                                  (display _%x172974%_ _%$%g172975172977%_))))
                           _%strings172972%_)))
                (declare (not safe))
                (_%loop172969%_ __tmp183350 __tmp183349)))
            (##apply string-append (reverse! _%strings172972%_))))))
  (define make-symbol__0
    (lambda (_%x172957%_)
      (if (symbol? _%x172957%_)
          (if (uninterned-symbol? _%x172957%_)
              (##string->symbol (##symbol->string _%x172957%_))
              _%x172957%_)
          (##string->symbol (as-string__0 _%x172957%_)))))
  (define make-symbol__1
    (lambda _%args172963%_
      (##string->symbol (##apply as-string _%args172963%_))))
  (define make-symbol
    (lambda _g183351_
      (let ((_g183352_ (##length _g183351_)))
        (cond ((##fx= _g183352_ 1) (apply make-symbol__0 _g183351_))
              (#t
               (apply (lambda _%args172963%_
                        (##apply make-symbol__1 _%args172963%_))
                      _g183351_))
              (else
               (##raise-wrong-number-of-arguments-exception
                make-symbol
                _g183351_))))))
  (define make-keyword__0
    (lambda (_%x172948%_)
      (if (keyword? _%x172948%_)
          (if (uninterned-keyword? _%x172948%_)
              (##string->keyword (##keyword->string _%x172948%_))
              _%x172948%_)
          (##string->keyword (as-string__0 _%x172948%_)))))
  (define make-keyword__1
    (lambda _%args172954%_
      (##string->keyword (##apply as-string _%args172954%_))))
  (define make-keyword
    (lambda _g183353_
      (let ((_g183354_ (##length _g183353_)))
        (cond ((##fx= _g183354_ 1) (apply make-keyword__0 _g183353_))
              (#t
               (apply (lambda _%args172954%_
                        (##apply make-keyword__1 _%args172954%_))
                      _g183353_))
              (else
               (##raise-wrong-number-of-arguments-exception
                make-keyword
                _g183353_))))))
  (define interned-keyword?
    (lambda (_%x172945%_)
      (if (keyword? _%x172945%_) (not (uninterned-keyword? _%x172945%_)) '#f)))
  (define __symbol->keyword
    (lambda (_%sym172924%_)
      (let ((_%sym172933%_ _%sym172924%_))
        (if (uninterned-symbol? _%sym172933%_)
            (##string->uninterned-keyword (##symbol->string _%sym172933%_))
            (##string->keyword (##symbol->string _%sym172933%_))))))
  (define symbol->keyword
    (lambda (_%sym172900%_)
      (let ((_%sym172912%_
             (let ((_%val172909%_ _%sym172900%_))
               (if (symbol? _%val172909%_)
                   _%val172909%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@881.24-881.27"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val172909%_))
                     '#!void)))))
        (__symbol->keyword _%sym172912%_))))
  (define __keyword->symbol
    (lambda (_%sym172879%_)
      (let ((_%sym172888%_ _%sym172879%_))
        (if (uninterned-keyword? _%sym172888%_)
            (##string->uninterned-symbol (##keyword->string _%sym172888%_))
            (##string->symbol (##keyword->string _%sym172888%_))))))
  (define keyword->symbol
    (lambda (_%sym172855%_)
      (let ((_%sym172867%_
             (let ((_%val172864%_ _%sym172855%_))
               (if (keyword? _%val172864%_)
                   _%val172864%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@887.24-887.27"
                        'contract:
                        '(keyword? val)
                        'value:
                        _%val172864%_))
                     '#!void)))))
        (__keyword->symbol _%sym172867%_))))
  (define __bytes->string__%
    (lambda (_%bstr172811%_ _%enc172812%_)
      (let* ((_%bstr172821%_ _%bstr172811%_) (_%enc172826%_ _%enc172812%_))
        (if (eq? _%enc172826%_ 'UTF-8)
            (##utf8->string _%bstr172821%_)
            (let* ((_%in172836%_
                    (open-input-u8vector
                     (list 'char-encoding:
                           _%enc172826%_
                           'init:
                           _%bstr172821%_)))
                   (_%len172838%_ (##u8vector-length _%bstr172821%_))
                   (_%out172840%_ (##make-string _%len172838%_))
                   (_%n172842%_
                    (read-substring
                     _%out172840%_
                     '0
                     _%len172838%_
                     _%in172836%_)))
              (string-shrink! _%out172840%_ _%n172842%_)
              _%out172840%_)))))
  (define __bytes->string__0
    (lambda (_%bstr172848%_)
      (let ((_%enc172850%_ 'UTF-8))
        (__bytes->string__% _%bstr172848%_ _%enc172850%_))))
  (define __bytes->string
    (lambda (_g183355_ #!optional (_g183356_ '#!missing-argument))
      (cond ((##eq? _g183356_ '#!missing-argument)
             (__bytes->string__0 _g183355_))
            (else (__bytes->string__% _g183355_ _g183356_)))))
  (define bytes->string__%
    (lambda (_%bstr172769%_ _%enc172770%_)
      (let* ((_%bstr172782%_
              (let ((_%val172779%_ _%bstr172769%_))
                (if (u8vector? _%val172779%_)
                    _%val172779%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@893.22-893.26"
                         'contract:
                         '(u8vector? val)
                         'value:
                         _%val172779%_))
                      '#!void))))
             (_%enc172790%_
              (let ((_%val172787%_ _%enc172770%_))
                (if (symbol? _%val172787%_)
                    _%val172787%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@894.25-894.28"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val172787%_))
                      '#!void)))))
        (__bytes->string__% _%bstr172782%_ _%enc172790%_))))
  (define bytes->string__0
    (lambda (_%bstr172803%_)
      (let ((_%enc172805%_ 'UTF-8))
        (bytes->string__% _%bstr172803%_ _%enc172805%_))))
  (define bytes->string
    (lambda (_g183357_ #!optional (_g183358_ '#!missing-argument))
      (cond ((##eq? _g183358_ '#!missing-argument)
             (bytes->string__0 _g183357_))
            (else (bytes->string__% _g183357_ _g183358_)))))
  (define __string->bytes__%
    (lambda (_%str172697%_ _%enc172698%_)
      (let* ((_%str172707%_ _%str172697%_) (_%enc172712%_ _%enc172698%_))
        (if (eq? _%enc172712%_ 'UTF-8)
            (##string->utf8 _%str172707%_)
            (let* ((_%str172722%_ _%str172707%_)
                   (_%start172725%_ '0)
                   (_%end172728%_ (##string-length _%str172707%_))
                   (_%enc172731%_ _%enc172712%_)
                   (_%str172738%_
                    (let ((_%val172735%_ _%str172722%_)) _%val172735%_)))
              (if (fx>=0? _%start172725%_)
                  (let ((_%start172748%_ _%start172725%_))
                    (if (fx>=0? _%end172728%_)
                        (let ((_%end172753%_ _%end172728%_))
                          (__substring->bytes__%
                           _%str172738%_
                           _%start172748%_
                           _%end172753%_
                           _%enc172731%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/runtime/util
                             'contract:
                             'fx>=0?
                             'value:
                             _%end172728%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       'gerbil/runtime/util
                       'contract:
                       'fx>=0?
                       'value:
                       _%start172725%_))
                    '#!void)))))))
  (define __string->bytes__0
    (lambda (_%str172761%_)
      (let ((_%enc172763%_ 'UTF-8))
        (__string->bytes__% _%str172761%_ _%enc172763%_))))
  (define __string->bytes
    (lambda (_g183359_ #!optional (_g183360_ '#!missing-argument))
      (cond ((##eq? _g183360_ '#!missing-argument)
             (__string->bytes__0 _g183359_))
            (else (__string->bytes__% _g183359_ _g183360_)))))
  (define string->bytes__%
    (lambda (_%str172655%_ _%enc172656%_)
      (let* ((_%str172668%_
              (let ((_%val172665%_ _%str172655%_))
                (if (string? _%val172665%_)
                    _%val172665%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@905.22-905.25"
                         'contract:
                         '(string? val)
                         'value:
                         _%val172665%_))
                      '#!void))))
             (_%enc172676%_
              (let ((_%val172673%_ _%enc172656%_))
                (if (symbol? _%val172673%_)
                    _%val172673%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@906.25-906.28"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val172673%_))
                      '#!void)))))
        (__string->bytes__% _%str172668%_ _%enc172676%_))))
  (define string->bytes__0
    (lambda (_%str172689%_)
      (let ((_%enc172691%_ 'UTF-8))
        (string->bytes__% _%str172689%_ _%enc172691%_))))
  (define string->bytes
    (lambda (_g183361_ #!optional (_g183362_ '#!missing-argument))
      (cond ((##eq? _g183362_ '#!missing-argument)
             (string->bytes__0 _g183361_))
            (else (string->bytes__% _g183361_ _g183362_)))))
  (define @contract-substring->bytes-start-1
    (lambda (_%str172646%_ _%start172647%_)
      (let ((_%str172649%_ _%str172646%_)) (fx>=0? _%start172647%_))))
  (define @contract-substring->bytes-end-2
    (lambda (_%str172634%_ _%start172635%_ _%end172636%_)
      (let* ((_%str172638%_ _%str172634%_) (_%start172642%_ _%start172635%_))
        (fx>=0? _%end172636%_))))
  (define __substring->bytes__%
    (lambda (_%str172529%_ _%start172530%_ _%end172531%_ _%enc172532%_)
      (let* ((_%str172541%_ _%str172529%_)
             (_%start172546%_ _%start172530%_)
             (_%end172549%_ _%end172531%_))
        (if (eq? _%enc172532%_ 'UTF-8)
            (string->utf8 _%str172541%_ _%start172546%_ _%end172549%_)
            (let ((_%out172618%_
                   (open-output-u8vector
                    (list 'char-encoding: _%enc172532%_))))
              (write-substring
               _%str172541%_
               _%start172546%_
               _%end172549%_
               _%out172618%_)
              (get-output-u8vector _%out172618%_))))))
  (define __substring->bytes__0
    (lambda (_%str172623%_ _%start172624%_ _%end172625%_)
      (let ((_%enc172627%_ 'UTF-8))
        (__substring->bytes__%
         _%str172623%_
         _%start172624%_
         _%end172625%_
         _%enc172627%_))))
  (define __substring->bytes
    (lambda (_g183363_
             _g183364_
             _g183365_
             #!optional
             (_g183366_ '#!missing-argument))
      (cond ((##eq? _g183366_ '#!missing-argument)
             (__substring->bytes__0 _g183363_ _g183364_ _g183365_))
            (else
             (__substring->bytes__%
              _g183363_
              _g183364_
              _g183365_
              _g183366_)))))
  (define substring->bytes__%
    (lambda (_%str172419%_ _%start172420%_ _%end172421%_ _%enc172422%_)
      (let ((_%str172434%_
             (let ((_%val172431%_ _%str172419%_))
               (if (string? _%val172431%_)
                   _%val172431%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@912.25-912.28"
                        'contract:
                        '(string? val)
                        'value:
                        _%val172431%_))
                     '#!void)))))
        (if (fx>=0? _%start172420%_)
            (let ((_%start172440%_ _%start172420%_))
              (if (fx>=0? _%end172421%_)
                  (let ((_%end172445%_ _%end172421%_))
                    (__substring->bytes__%
                     _%str172434%_
                     _%start172440%_
                     _%end172445%_
                     _%enc172422%_))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@914.25-914.28"
                       'contract:
                       'fx>=0?
                       'value:
                       _%end172421%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@913.25-913.30"
                 'contract:
                 'fx>=0?
                 'value:
                 _%start172420%_))
              '#!void)))))
  (define substring->bytes__0
    (lambda (_%str172517%_ _%start172518%_ _%end172519%_)
      (let ((_%enc172521%_ 'UTF-8))
        (substring->bytes__%
         _%str172517%_
         _%start172518%_
         _%end172519%_
         _%enc172521%_))))
  (define substring->bytes
    (lambda (_g183367_
             _g183368_
             _g183369_
             #!optional
             (_g183370_ '#!missing-argument))
      (cond ((##eq? _g183370_ '#!missing-argument)
             (substring->bytes__0 _g183367_ _g183368_ _g183369_))
            (else
             (substring->bytes__% _g183367_ _g183368_ _g183369_ _g183370_)))))
  (define __string-empty?
    (lambda (_%str172397%_)
      (let ((_%str172406%_ _%str172397%_))
        (##fxzero? (##string-length _%str172406%_)))))
  (define string-empty?
    (lambda (_%str172373%_)
      (let ((_%str172385%_
             (let ((_%val172382%_ _%str172373%_))
               (if (string? _%val172382%_)
                   _%val172382%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@923.22-923.25"
                        'contract:
                        '(string? val)
                        'value:
                        _%val172382%_))
                     '#!void)))))
        (__string-empty? _%str172385%_))))
  (define @contract-string-index-criterion-1
    (lambda (_%str172359%_ _%criterion172360%_)
      (let* ((_%str172362%_ _%str172359%_)
             (_%$e172370%_ (char? _%criterion172360%_)))
        (if _%$e172370%_ _%$e172370%_ (procedure? _%criterion172360%_)))))
  (define @contract-string-index-start-2
    (lambda (_%str172347%_ _%criterion172348%_ _%start172349%_)
      (let* ((_%str172351%_ _%str172347%_)
             (_%criterion172355%_ _%criterion172348%_))
        (fx>=0? _%start172349%_))))
  (define @contract-string-index-end-3
    (lambda (_%str172322%_ _%criterion172323%_ _%start172324%_ _%end172325%_)
      (let* ((_%str172327%_ _%str172322%_)
             (_%criterion172331%_ _%criterion172323%_)
             (_%start172334%_ _%start172324%_)
             (_%$e172341%_ (not _%end172325%_)))
        (if _%$e172341%_
            _%$e172341%_
            (if (fixnum? _%end172325%_)
                (##fx<= _%end172325%_ (##string-length _%str172327%_))
                '#f)))))
  (define __string-index__%
    (lambda (_%str172110%_ _%criterion172111%_ _%start172112%_ _%end172113%_)
      (let* ((_%str172122%_ _%str172110%_)
             (_%criterion172127%_ _%criterion172111%_)
             (_%start172130%_ _%start172112%_)
             (_%end172133%_ _%end172113%_)
             (_%end172234%_
              (let ((_%$e172231%_ _%end172133%_))
                (if _%$e172231%_
                    _%$e172231%_
                    (##string-length _%str172122%_)))))
        (if (char? _%criterion172127%_)
            (let* ((_%str172236%_ _%str172122%_)
                   (_%char172239%_ _%criterion172127%_)
                   (_%start172242%_ _%start172130%_)
                   (_%end172245%_ _%end172234%_)
                   (_%str172249%_ _%str172236%_)
                   (_%char172260%_ _%char172239%_)
                   (_%start172263%_ _%start172242%_)
                   (_%end172266%_ _%end172245%_))
              (____string-index/char
               _%str172249%_
               _%char172260%_
               _%start172263%_
               _%end172266%_))
            (let* ((_%str172270%_ _%str172122%_)
                   (_%pred?172273%_ _%criterion172127%_)
                   (_%start172276%_ _%start172130%_)
                   (_%end172279%_ _%end172234%_)
                   (_%str172283%_ _%str172270%_)
                   (_%pred?172291%_ _%pred?172273%_)
                   (_%start172294%_ _%start172276%_)
                   (_%end172297%_ _%end172279%_))
              (____string-index/pred
               _%str172283%_
               _%pred?172291%_
               _%start172294%_
               _%end172297%_))))))
  (define __string-index__0
    (lambda (_%str172304%_ _%criterion172305%_)
      (let* ((_%start172307%_ '0) (_%end172309%_ '#f))
        (__string-index__%
         _%str172304%_
         _%criterion172305%_
         _%start172307%_
         _%end172309%_))))
  (define __string-index__1
    (lambda (_%str172311%_ _%criterion172312%_ _%start172313%_)
      (let ((_%end172315%_ '#f))
        (__string-index__%
         _%str172311%_
         _%criterion172312%_
         _%start172313%_
         _%end172315%_))))
  (define __string-index
    (lambda (_g183371_
             _g183372_
             #!optional
             (_g183373_ '#!missing-argument)
             (_g183374_ '#!missing-argument))
      (cond ((##eq? _g183373_ '#!missing-argument)
             (__string-index__0 _g183371_ _g183372_))
            ((##eq? _g183374_ '#!missing-argument)
             (__string-index__1 _g183371_ _g183372_ _g183373_))
            (else
             (__string-index__% _g183371_ _g183372_ _g183373_ _g183374_)))))
  (define string-index__%
    (lambda (_%str171944%_ _%criterion171945%_ _%start171946%_ _%end171947%_)
      (let ((_%str171959%_
             (let ((_%val171956%_ _%str171944%_))
               (if (string? _%val171956%_)
                   _%val171956%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@928.21-928.24"
                        'contract:
                        '(string? val)
                        'value:
                        _%val171956%_))
                     '#!void)))))
        (if (or (char? _%criterion171945%_) (procedure? _%criterion171945%_))
            (let ((_%criterion171971%_ _%criterion171945%_))
              (if (fx>=0? _%start171946%_)
                  (let ((_%start171976%_ _%start171946%_))
                    (if (or (not _%end171947%_)
                            (and (fixnum? _%end171947%_)
                                 (##fx<= _%end171947%_
                                         (##string-length _%str171959%_))))
                        (let ((_%end171990%_ _%end171947%_))
                          (__string-index__%
                           _%str171959%_
                           _%criterion171971%_
                           _%start171976%_
                           _%end171990%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             '"\"gerbil/runtime/util.ss\"@931.21-931.24"
                             'contract:
                             '(maybe (in-range-inclusive?
                                      #f
                                      (string-length str)))
                             'value:
                             _%end171947%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@930.21-930.26"
                       'contract:
                       'fx>=0?
                       'value:
                       _%start171946%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@929.21-929.30"
                 'contract:
                 '(? (or char? procedure?))
                 'value:
                 _%criterion171945%_))
              '#!void)))))
  (define string-index__0
    (lambda (_%str172091%_ _%criterion172092%_)
      (let* ((_%start172094%_ '0) (_%end172096%_ '#f))
        (string-index__%
         _%str172091%_
         _%criterion172092%_
         _%start172094%_
         _%end172096%_))))
  (define string-index__1
    (lambda (_%str172098%_ _%criterion172099%_ _%start172100%_)
      (let ((_%end172102%_ '#f))
        (string-index__%
         _%str172098%_
         _%criterion172099%_
         _%start172100%_
         _%end172102%_))))
  (define string-index
    (lambda (_g183375_
             _g183376_
             #!optional
             (_g183377_ '#!missing-argument)
             (_g183378_ '#!missing-argument))
      (cond ((##eq? _g183377_ '#!missing-argument)
             (string-index__0 _g183375_ _g183376_))
            ((##eq? _g183378_ '#!missing-argument)
             (string-index__1 _g183375_ _g183376_ _g183377_))
            (else (string-index__% _g183375_ _g183376_ _g183377_ _g183378_)))))
  (define ____string-index/char
    (lambda (_%str171906%_ _%char171907%_ _%start171908%_ _%end171909%_)
      (let* ((_%str171918%_ _%str171906%_)
             (_%char171923%_ _%char171907%_)
             (_%start171926%_ _%start171908%_)
             (_%end171929%_ _%end171909%_))
        (let _%lp171939%_ ((_%k171941%_ _%start171926%_))
          (if (##fx< _%k171941%_ _%end171929%_)
              (if (eq? _%char171923%_ (##string-ref _%str171918%_ _%k171941%_))
                  _%k171941%_
                  (let ((__tmp183379 (##fx+ _%k171941%_ '1)))
                    (declare (not safe))
                    (_%lp171939%_ __tmp183379)))
              '#f)))))
  (define __string-index/char
    (lambda (_%str171873%_ _%char171874%_ _%start171875%_ _%end171876%_)
      (let* ((_%str171885%_ _%str171873%_)
             (_%char171890%_ _%char171874%_)
             (_%start171893%_ _%start171875%_)
             (_%end171896%_ _%end171876%_))
        (____string-index/char
         _%str171885%_
         _%char171890%_
         _%start171893%_
         _%end171896%_))))
  (define ____string-index/pred
    (lambda (_%str171836%_ _%pred?171837%_ _%start171838%_ _%end171839%_)
      (let* ((_%str171848%_ _%str171836%_)
             (_%pred?171853%_ _%pred?171837%_)
             (_%start171856%_ _%start171838%_)
             (_%end171859%_ _%end171839%_))
        (let _%lp171869%_ ((_%k171871%_ _%start171856%_))
          (if (##fx< _%k171871%_ _%end171859%_)
              (if (let ((__tmp183380 (##string-ref _%str171848%_ _%k171871%_)))
                    (declare (not safe))
                    (_%pred?171853%_ __tmp183380))
                  _%k171871%_
                  (let ((__tmp183381 (##fx+ _%k171871%_ '1)))
                    (declare (not safe))
                    (_%lp171869%_ __tmp183381)))
              '#f)))))
  (define __string-index/pred
    (lambda (_%str171803%_ _%pred?171804%_ _%start171805%_ _%end171806%_)
      (let* ((_%str171815%_ _%str171803%_)
             (_%pred?171820%_ _%pred?171804%_)
             (_%start171823%_ _%start171805%_)
             (_%end171826%_ _%end171806%_))
        (____string-index/pred
         _%str171815%_
         _%pred?171820%_
         _%start171823%_
         _%end171826%_))))
  (define @contract-string-rindex-criterion-1
    (lambda (_%str171789%_ _%criterion171790%_)
      (let* ((_%str171792%_ _%str171789%_)
             (_%$e171800%_ (char? _%criterion171790%_)))
        (if _%$e171800%_ _%$e171800%_ (procedure? _%criterion171790%_)))))
  (define @contract-string-rindex-start-2
    (lambda (_%str171774%_ _%criterion171775%_ _%start171776%_)
      (let* ((_%str171778%_ _%str171774%_)
             (_%criterion171782%_ _%criterion171775%_))
        (if (fixnum? _%start171776%_)
            (##fx< _%start171776%_ (##string-length _%str171778%_))
            '#f))))
  (define @contract-string-rindex-end-3
    (lambda (_%str171758%_ _%criterion171759%_ _%start171760%_ _%end171761%_)
      (let* ((_%str171763%_ _%str171758%_)
             (_%criterion171767%_ _%criterion171759%_)
             (_%start171770%_ _%start171760%_))
        (fx>=0? _%end171761%_))))
  (define __string-rindex__%
    (lambda (_%str171552%_ _%criterion171553%_ _%start171554%_ _%end171555%_)
      (let* ((_%str171564%_ _%str171552%_)
             (_%criterion171569%_ _%criterion171553%_)
             (_%start171572%_ _%start171554%_)
             (_%end171575%_ _%end171555%_))
        (if (char? _%criterion171569%_)
            (let* ((_%str171673%_ _%str171564%_)
                   (_%char171676%_ _%criterion171569%_)
                   (_%start171679%_ _%start171572%_)
                   (_%end171682%_ _%end171575%_)
                   (_%str171686%_ _%str171673%_)
                   (_%char171696%_ _%char171676%_)
                   (_%start171699%_ _%start171679%_)
                   (_%end171702%_ _%end171682%_))
              (____string-rindex/char
               _%str171686%_
               _%char171696%_
               _%start171699%_
               _%end171702%_))
            (let* ((_%str171706%_ _%str171564%_)
                   (_%pred?171709%_ _%criterion171569%_)
                   (_%start171712%_ _%start171572%_)
                   (_%end171715%_ _%end171575%_)
                   (_%str171719%_ _%str171706%_)
                   (_%pred?171727%_ _%pred?171709%_)
                   (_%start171730%_ _%start171712%_)
                   (_%end171733%_ _%end171715%_))
              (____string-rindex/pred
               _%str171719%_
               _%pred?171727%_
               _%start171730%_
               _%end171733%_))))))
  (define __string-rindex__0
    (lambda (_%str171740%_ _%criterion171741%_)
      (let* ((_%start171743%_ (##fx- (string-length _%str171740%_) '1))
             (_%end171745%_ '0))
        (__string-rindex__%
         _%str171740%_
         _%criterion171741%_
         _%start171743%_
         _%end171745%_))))
  (define __string-rindex__1
    (lambda (_%str171747%_ _%criterion171748%_ _%start171749%_)
      (let ((_%end171751%_ '0))
        (__string-rindex__%
         _%str171747%_
         _%criterion171748%_
         _%start171749%_
         _%end171751%_))))
  (define __string-rindex
    (lambda (_g183382_
             _g183383_
             #!optional
             (_g183384_ '#!missing-argument)
             (_g183385_ '#!missing-argument))
      (cond ((##eq? _g183384_ '#!missing-argument)
             (__string-rindex__0 _g183382_ _g183383_))
            ((##eq? _g183385_ '#!missing-argument)
             (__string-rindex__1 _g183382_ _g183383_ _g183384_))
            (else
             (__string-rindex__% _g183382_ _g183383_ _g183384_ _g183385_)))))
  (define string-rindex__%
    (lambda (_%str171392%_ _%criterion171393%_ _%start171394%_ _%end171395%_)
      (let ((_%str171407%_
             (let ((_%val171404%_ _%str171392%_))
               (if (string? _%val171404%_)
                   _%val171404%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@960.22-960.25"
                        'contract:
                        '(string? val)
                        'value:
                        _%val171404%_))
                     '#!void)))))
        (if (or (char? _%criterion171393%_) (procedure? _%criterion171393%_))
            (let ((_%criterion171419%_ _%criterion171393%_))
              (if (and (fixnum? _%start171394%_)
                       (##fx< _%start171394%_ (##string-length _%str171407%_)))
                  (let ((_%start171427%_ _%start171394%_))
                    (if (fx>=0? _%end171395%_)
                        (let ((_%end171432%_ _%end171395%_))
                          (__string-rindex__%
                           _%str171407%_
                           _%criterion171419%_
                           _%start171427%_
                           _%end171432%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             '"\"gerbil/runtime/util.ss\"@964.22-964.25"
                             'contract:
                             'fx>=0?
                             'value:
                             _%end171395%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@962.22-962.27"
                       'contract:
                       '(in-range? #f (string-length str))
                       'value:
                       _%start171394%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@961.22-961.31"
                 'contract:
                 '(? (or char? procedure?))
                 'value:
                 _%criterion171393%_))
              '#!void)))))
  (define string-rindex__0
    (lambda (_%str171533%_ _%criterion171534%_)
      (let* ((_%start171536%_ (##fx- (string-length _%str171533%_) '1))
             (_%end171538%_ '0))
        (string-rindex__%
         _%str171533%_
         _%criterion171534%_
         _%start171536%_
         _%end171538%_))))
  (define string-rindex__1
    (lambda (_%str171540%_ _%criterion171541%_ _%start171542%_)
      (let ((_%end171544%_ '0))
        (string-rindex__%
         _%str171540%_
         _%criterion171541%_
         _%start171542%_
         _%end171544%_))))
  (define string-rindex
    (lambda (_g183386_
             _g183387_
             #!optional
             (_g183388_ '#!missing-argument)
             (_g183389_ '#!missing-argument))
      (cond ((##eq? _g183388_ '#!missing-argument)
             (string-rindex__0 _g183386_ _g183387_))
            ((##eq? _g183389_ '#!missing-argument)
             (string-rindex__1 _g183386_ _g183387_ _g183388_))
            (else
             (string-rindex__% _g183386_ _g183387_ _g183388_ _g183389_)))))
  (define ____string-rindex/char
    (lambda (_%str171333%_ _%char171334%_ _%start171335%_ _%end171336%_)
      (let* ((_%str171345%_ _%str171333%_)
             (_%char171350%_ _%char171334%_)
             (_%start171353%_ _%start171335%_)
             (_%end171356%_ _%end171336%_))
        (let _%lp171366%_ ((_%k171368%_ _%start171353%_))
          (let ((_%k171379%_ _%k171368%_))
            (if (##fx>= _%k171379%_ _%end171356%_)
                (if (eq? _%char171350%_
                         (##string-ref _%str171345%_ _%k171379%_))
                    _%k171379%_
                    (let ((__tmp183390 (##fx- _%k171379%_ '1)))
                      (declare (not safe))
                      (_%lp171366%_ __tmp183390)))
                '#f))))))
  (define __string-rindex/char
    (lambda (_%str171300%_ _%char171301%_ _%start171302%_ _%end171303%_)
      (let* ((_%str171312%_ _%str171300%_)
             (_%char171317%_ _%char171301%_)
             (_%start171320%_ _%start171302%_)
             (_%end171323%_ _%end171303%_))
        (____string-rindex/char
         _%str171312%_
         _%char171317%_
         _%start171320%_
         _%end171323%_))))
  (define ____string-rindex/pred
    (lambda (_%str171242%_ _%pred?171243%_ _%start171244%_ _%end171245%_)
      (let* ((_%str171254%_ _%str171242%_)
             (_%pred?171259%_ _%pred?171243%_)
             (_%start171262%_ _%start171244%_)
             (_%end171265%_ _%end171245%_))
        (let _%lp171275%_ ((_%k171277%_ _%start171262%_))
          (let ((_%k171288%_ _%k171277%_))
            (if (##fx>= _%k171288%_ _%end171265%_)
                (if (let ((__tmp183391
                           (##string-ref _%str171254%_ _%k171288%_)))
                      (declare (not safe))
                      (_%pred?171259%_ __tmp183391))
                    _%k171288%_
                    (let ((__tmp183392 (##fx- _%k171288%_ '1)))
                      (declare (not safe))
                      (_%lp171275%_ __tmp183392)))
                '#f))))))
  (define __string-rindex/pred
    (lambda (_%str171209%_ _%pred?171210%_ _%start171211%_ _%end171212%_)
      (let* ((_%str171221%_ _%str171209%_)
             (_%pred?171226%_ _%pred?171210%_)
             (_%start171229%_ _%start171211%_)
             (_%end171232%_ _%end171212%_))
        (____string-rindex/pred
         _%str171221%_
         _%pred?171226%_
         _%start171229%_
         _%end171232%_))))
  (define __string-split
    (lambda (_%str171046%_ _%char171047%_)
      (let* ((_%str171056%_ _%str171046%_)
             (_%char171061%_ _%char171047%_)
             (_%len171071%_ (##string-length _%str171056%_)))
        (let _%lp171073%_ ((_%start171075%_ '0) (_%r171076%_ '()))
          (let* ((_%start171088%_ _%start171075%_)
                 (_%$e171156%_
                  (let* ((_%str171100%_ _%str171056%_)
                         (_%criterion171103%_ _%char171061%_)
                         (_%start171106%_ _%start171088%_)
                         (_%end171109%_ '#f)
                         (_%str171116%_
                          (let ((_%val171113%_ _%str171100%_)) _%val171113%_)))
                    (if (let ((_%$e171128%_ '#t))
                          (and _%$e171128%_ _%$e171128%_))
                        (let ((_%criterion171132%_ _%criterion171103%_))
                          (if (fx>=0? _%start171106%_)
                              (let ((_%start171137%_ _%start171106%_))
                                (if (let ((_%$e171144%_ '#t))
                                      (and _%$e171144%_ _%$e171144%_))
                                    (let ((_%end171151%_ _%end171109%_))
                                      (__string-index__%
                                       _%str171116%_
                                       _%criterion171132%_
                                       _%start171137%_
                                       _%end171151%_))
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         'gerbil/runtime/util
                                         'contract:
                                         '(maybe (in-range-inclusive?
                                                  #f
                                                  (string-length str)))
                                         'value:
                                         _%end171109%_))
                                      '#!void)))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/util
                                   'contract:
                                   'fx>=0?
                                   'value:
                                   _%start171106%_))
                                '#!void)))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/runtime/util
                             'contract:
                             '(? (or char? procedure?))
                             'value:
                             _%criterion171103%_))
                          '#!void)))))
            (if _%$e171156%_
                (let ((_%end171169%_ _%$e171156%_))
                  (let ((__tmp183394 (##fx+ _%end171169%_ '1))
                        (__tmp183393
                         (cons (##substring
                                _%str171056%_
                                _%start171088%_
                                _%end171169%_)
                               _%r171076%_)))
                    (declare (not safe))
                    (_%lp171073%_ __tmp183394 __tmp183393)))
                (if (##fx< _%start171088%_ _%len171071%_)
                    (let* ((_%f171196%_ cons)
                           (_%iv171199%_
                            (list (##substring
                                   _%str171056%_
                                   _%start171088%_
                                   _%len171071%_)))
                           (_%lst171202%_ _%r171076%_))
                      (declare (not safe))
                      (__foldl__case0 _%f171196%_ _%iv171199%_ _%lst171202%_))
                    (reverse! _%r171076%_))))))))
  (define string-split
    (lambda (_%str171015%_ _%char171016%_)
      (let* ((_%str171028%_
              (let ((_%val171025%_ _%str171015%_))
                (if (string? _%val171025%_)
                    _%val171025%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@990.21-990.24"
                         'contract:
                         '(string? val)
                         'value:
                         _%val171025%_))
                      '#!void))))
             (_%char171036%_
              (let ((_%val171033%_ _%char171016%_))
                (if (char? _%val171033%_)
                    _%val171033%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/util.ss\"@990.37-990.41"
                         'contract:
                         '(char? val)
                         'value:
                         _%val171033%_))
                      '#!void)))))
        (__string-split _%str171028%_ _%char171036%_))))
  (define __string-join
    (lambda (_%strs170842%_ _%join170843%_)
      (let ((_%join170852%_ _%join170843%_))
        (letrec ((_%join-length170864%_
                  (lambda (_%strs170951%_ _%jlen170952%_)
                    (let _%lp170955%_ ((_%len170957%_ '0)
                                       (_%rest170958%_ _%strs170951%_))
                      (let* ((_%len170970%_ _%len170957%_)
                             (_%$%rest170981170989%_ _%rest170958%_)
                             (_%$%else170983170997%_ (lambda () '0))
                             (_%$%K170985171003%_
                              (lambda (_%rest171000%_ _%hd171001%_)
                                (if (string? _%hd171001%_)
                                    (if (pair? _%rest171000%_)
                                        (let ((__tmp183395
                                               (fx+ (##string-length
                                                     _%hd171001%_)
                                                    _%jlen170952%_
                                                    _%len170970%_)))
                                          (declare (not safe))
                                          (_%lp170955%_
                                           __tmp183395
                                           _%rest171000%_))
                                        (let ((_g179999_
                                               (##string-length _%hd171001%_))
                                              (_g180000_ _%len170970%_))
                                          (let ((_g180001_
                                                 (##fx+? _g179999_ _g180000_)))
                                            (if _g180001_
                                                _g180001_
                                                (fx+ _g179999_ _g180000_)))))
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"expected string"
                                         'value:
                                         _%hd171001%_))
                                      '#!void)))))
                        (if (pair? _%$%rest170981170989%_)
                            (let ((_%$%hd170986171006%_
                                   (##car _%$%rest170981170989%_))
                                  (_%$%tl170987171008%_
                                   (##cdr _%$%rest170981170989%_)))
                              (let* ((_%hd171011%_ _%$%hd170986171006%_)
                                     (_%rest171013%_ _%$%tl170987171008%_))
                                (declare (not safe))
                                (_%$%K170985171003%_
                                 _%rest171013%_
                                 _%hd171011%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else170983170997%_))))))))
          (let* ((_%join170868%_
                  (if (char? _%join170852%_)
                      (##string _%join170852%_)
                      _%join170852%_))
                 (_%jlen170870%_ (##string-length _%join170868%_))
                 (_%olen170872%_
                  (let ()
                    (declare (not safe))
                    (_%join-length170864%_ _%strs170842%_ _%jlen170870%_)))
                 (_%ostr170877%_ (##make-string _%olen170872%_)))
            (let _%lp170880%_ ((_%rest170882%_ _%strs170842%_)
                               (_%k170883%_ '0))
              (let* ((_%k170895%_ _%k170883%_)
                     (_%$%rest170906170914%_ _%rest170882%_)
                     (_%$%else170908170922%_ (lambda () '""))
                     (_%$%K170910170939%_
                      (lambda (_%rest170925%_ _%hd170926%_)
                        (let ((_%hdlen170928%_ (##string-length _%hd170926%_)))
                          (if (pair? _%rest170925%_)
                              (let ((_%end170930%_
                                     (##fx+ _%k170895%_ _%hdlen170928%_)))
                                (##substring-move!
                                 _%hd170926%_
                                 '0
                                 _%hdlen170928%_
                                 _%ostr170877%_
                                 _%k170895%_)
                                (##substring-move!
                                 _%join170868%_
                                 '0
                                 _%jlen170870%_
                                 _%ostr170877%_
                                 _%end170930%_)
                                (let ((__tmp183396
                                       (##fx+ _%end170930%_ _%jlen170870%_)))
                                  (declare (not safe))
                                  (_%lp170880%_ _%rest170925%_ __tmp183396)))
                              (begin
                                (##substring-move!
                                 _%hd170926%_
                                 '0
                                 _%hdlen170928%_
                                 _%ostr170877%_
                                 _%k170895%_)
                                _%ostr170877%_))))))
                (if (pair? _%$%rest170906170914%_)
                    (let ((_%$%hd170911170942%_ (##car _%$%rest170906170914%_))
                          (_%$%tl170912170944%_
                           (##cdr _%$%rest170906170914%_)))
                      (let* ((_%hd170947%_ _%$%hd170911170942%_)
                             (_%rest170949%_ _%$%tl170912170944%_))
                        (declare (not safe))
                        (_%$%K170910170939%_ _%rest170949%_ _%hd170947%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%else170908170922%_))))))))))
  (define string-join
    (lambda (_%strs170812%_ _%join170813%_)
      (let ((_%join170830%_
             (let ((_%val170822%_ _%join170813%_))
               (if (or (char? _%val170822%_) (string? _%val170822%_))
                   _%val170822%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@1004.20-1004.24"
                        'contract:
                        '((lambda (val) (or (char? val) (string? val))) val)
                        'value:
                        _%val170822%_))
                     '#!void)))))
        (__string-join _%strs170812%_ _%join170830%_))))
  (define __byte-input-port?
    (lambda (_%obj170810%_)
      (if (input-port? _%obj170810%_) (binary-port? _%obj170810%_) '#f)))
  (define __byte-output-port?
    (lambda (_%obj170808%_)
      (if (output-port? _%obj170808%_) (binary-port? _%obj170808%_) '#f)))
  (define @contract-read-u8vector-port-1
    (lambda (_%bytes170800%_ _%port170801%_)
      (let ((_%bytes170803%_ _%bytes170800%_))
        (__byte-input-port? _%port170801%_))))
  (define @contract-read-u8vector-start-2
    (lambda (_%bytes170785%_ _%port170786%_ _%start170787%_)
      (let* ((_%bytes170789%_ _%bytes170785%_) (_%port170793%_ _%port170786%_))
        (if (fixnum? _%start170787%_)
            (if (##fx>= _%start170787%_ '0)
                (##fx< _%start170787%_ (##u8vector-length _%bytes170789%_))
                '#f)
            '#f))))
  (define @contract-read-u8vector-end-3
    (lambda (_%bytes170766%_ _%port170767%_ _%start170768%_ _%end170769%_)
      (let* ((_%bytes170771%_ _%bytes170766%_)
             (_%port170775%_ _%port170767%_)
             (_%start170778%_ _%start170768%_))
        (if (fixnum? _%end170769%_)
            (##fx<= _%start170778%_
                    _%end170769%_
                    (##u8vector-length _%bytes170771%_))
            '#f))))
  (define __read-u8vector__%
    (lambda (_%bytes170624%_ _%port170625%_ _%start170626%_ _%end170627%_)
      (let* ((_%bytes170636%_ _%bytes170624%_)
             (_%port170641%_ _%port170625%_)
             (_%start170644%_ _%start170626%_)
             (_%end170647%_ _%end170627%_))
        (##read-subu8vector
         _%bytes170636%_
         _%start170644%_
         _%end170647%_
         _%port170641%_))))
  (define __read-u8vector__0
    (lambda (_%bytes170748%_ _%port170749%_)
      (let* ((_%start170751%_ '0)
             (_%end170753%_ (u8vector-length _%bytes170748%_)))
        (__read-u8vector__%
         _%bytes170748%_
         _%port170749%_
         _%start170751%_
         _%end170753%_))))
  (define __read-u8vector__1
    (lambda (_%bytes170755%_ _%port170756%_ _%start170757%_)
      (let ((_%end170759%_ (u8vector-length _%bytes170755%_)))
        (__read-u8vector__%
         _%bytes170755%_
         _%port170756%_
         _%start170757%_
         _%end170759%_))))
  (define __read-u8vector
    (lambda (_g183397_
             _g183398_
             #!optional
             (_g183399_ '#!missing-argument)
             (_g183400_ '#!missing-argument))
      (cond ((##eq? _g183399_ '#!missing-argument)
             (__read-u8vector__0 _g183397_ _g183398_))
            ((##eq? _g183400_ '#!missing-argument)
             (__read-u8vector__1 _g183397_ _g183398_ _g183399_))
            (else
             (__read-u8vector__% _g183397_ _g183398_ _g183399_ _g183400_)))))
  (define read-u8vector__%
    (lambda (_%bytes170467%_ _%port170468%_ _%start170469%_ _%end170470%_)
      (let ((_%bytes170482%_
             (let ((_%val170479%_ _%bytes170467%_))
               (if (u8vector? _%val170479%_)
                   _%val170479%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@1047.22-1047.27"
                        'contract:
                        '(u8vector? val)
                        'value:
                        _%val170479%_))
                     '#!void)))))
        (if (__byte-input-port? _%port170468%_)
            (let ((_%port170488%_ _%port170468%_))
              (if (and (fixnum? _%start170469%_)
                       (##fx>= _%start170469%_ '0)
                       (##fx< _%start170469%_
                              (##u8vector-length _%bytes170482%_)))
                  (let ((_%start170496%_ _%start170469%_))
                    (if (and (fixnum? _%end170470%_)
                             (##fx<= _%start170496%_
                                     _%end170470%_
                                     (##u8vector-length _%bytes170482%_)))
                        (let ((_%end170504%_ _%end170470%_))
                          (__read-u8vector__%
                           _%bytes170482%_
                           _%port170488%_
                           _%start170496%_
                           _%end170504%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             '"\"gerbil/runtime/util.ss\"@1051.22-1051.25"
                             'contract:
                             '(in-range-inclusive?
                               start
                               (u8vector-length bytes))
                             'value:
                             _%end170470%_))
                          '#!void)))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@1049.22-1049.27"
                       'contract:
                       '(in-range? 0 (u8vector-length bytes))
                       'value:
                       _%start170469%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@1048.22-1048.26"
                 'contract:
                 '__byte-input-port?
                 'value:
                 _%port170468%_))
              '#!void)))))
  (define read-u8vector__0
    (lambda (_%bytes170605%_ _%port170606%_)
      (let* ((_%start170608%_ '0)
             (_%end170610%_ (u8vector-length _%bytes170605%_)))
        (read-u8vector__%
         _%bytes170605%_
         _%port170606%_
         _%start170608%_
         _%end170610%_))))
  (define read-u8vector__1
    (lambda (_%bytes170612%_ _%port170613%_ _%start170614%_)
      (let ((_%end170616%_ (u8vector-length _%bytes170612%_)))
        (read-u8vector__%
         _%bytes170612%_
         _%port170613%_
         _%start170614%_
         _%end170616%_))))
  (define read-u8vector
    (lambda (_g183401_
             _g183402_
             #!optional
             (_g183403_ '#!missing-argument)
             (_g183404_ '#!missing-argument))
      (cond ((##eq? _g183403_ '#!missing-argument)
             (read-u8vector__0 _g183401_ _g183402_))
            ((##eq? _g183404_ '#!missing-argument)
             (read-u8vector__1 _g183401_ _g183402_ _g183403_))
            (else
             (read-u8vector__% _g183401_ _g183402_ _g183403_ _g183404_)))))
  (define @contract-write-u8vector-port-1
    (lambda (_%bytes170458%_ _%port170459%_)
      (let ((_%bytes170461%_ _%bytes170458%_))
        (__byte-output-port? _%port170459%_))))
  (define @contract-write-u8vector-end-2
    (lambda (_%bytes170439%_ _%port170440%_ _%start170441%_ _%end170442%_)
      (let* ((_%bytes170444%_ _%bytes170439%_)
             (_%port170448%_ _%port170440%_)
             (_%start170451%_ _%start170441%_))
        (if (fixnum? _%end170442%_)
            (##fx<= _%start170451%_
                    _%end170442%_
                    (##u8vector-length _%bytes170444%_))
            '#f))))
  (define __write-u8vector__%
    (lambda (_%bytes170326%_ _%port170327%_ _%start170328%_ _%end170329%_)
      (let* ((_%bytes170338%_ _%bytes170326%_)
             (_%port170343%_ _%port170327%_)
             (_%start170346%_ _%start170328%_)
             (_%end170349%_ _%end170329%_))
        (##write-subu8vector
         _%bytes170338%_
         _%start170346%_
         _%end170349%_
         _%port170343%_))))
  (define __write-u8vector__0
    (lambda (_%bytes170421%_ _%port170422%_)
      (let* ((_%start170424%_ '0)
             (_%end170426%_ (u8vector-length _%bytes170421%_)))
        (__write-u8vector__%
         _%bytes170421%_
         _%port170422%_
         _%start170424%_
         _%end170426%_))))
  (define __write-u8vector__1
    (lambda (_%bytes170428%_ _%port170429%_ _%start170430%_)
      (let ((_%end170432%_ (u8vector-length _%bytes170428%_)))
        (__write-u8vector__%
         _%bytes170428%_
         _%port170429%_
         _%start170430%_
         _%end170432%_))))
  (define __write-u8vector
    (lambda (_g183405_
             _g183406_
             #!optional
             (_g183407_ '#!missing-argument)
             (_g183408_ '#!missing-argument))
      (cond ((##eq? _g183407_ '#!missing-argument)
             (__write-u8vector__0 _g183405_ _g183406_))
            ((##eq? _g183408_ '#!missing-argument)
             (__write-u8vector__1 _g183405_ _g183406_ _g183407_))
            (else
             (__write-u8vector__% _g183405_ _g183406_ _g183407_ _g183408_)))))
  (define write-u8vector__%
    (lambda (_%bytes170203%_ _%port170204%_ _%start170205%_ _%end170206%_)
      (let ((_%bytes170218%_
             (let ((_%val170215%_ _%bytes170203%_))
               (if (u8vector? _%val170215%_)
                   _%val170215%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/util.ss\"@1056.23-1056.28"
                        'contract:
                        '(u8vector? val)
                        'value:
                        _%val170215%_))
                     '#!void)))))
        (if (__byte-output-port? _%port170204%_)
            (let* ((_%port170224%_ _%port170204%_)
                   (_%start170228%_ _%start170205%_))
              (if (and (fixnum? _%end170206%_)
                       (##fx<= _%start170228%_
                               _%end170206%_
                               (##u8vector-length _%bytes170218%_)))
                  (let ((_%end170235%_ _%end170206%_))
                    (__write-u8vector__%
                     _%bytes170218%_
                     _%port170224%_
                     _%start170228%_
                     _%end170235%_))
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/runtime/util.ss\"@1059.23-1059.26"
                       'contract:
                       '(in-range-inclusive? start (u8vector-length bytes))
                       'value:
                       _%end170206%_))
                    '#!void)))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/util.ss\"@1057.23-1057.27"
                 'contract:
                 '__byte-output-port?
                 'value:
                 _%port170204%_))
              '#!void)))))
  (define write-u8vector__0
    (lambda (_%bytes170307%_ _%port170308%_)
      (let* ((_%start170310%_ '0)
             (_%end170312%_ (u8vector-length _%bytes170307%_)))
        (write-u8vector__%
         _%bytes170307%_
         _%port170308%_
         _%start170310%_
         _%end170312%_))))
  (define write-u8vector__1
    (lambda (_%bytes170314%_ _%port170315%_ _%start170316%_)
      (let ((_%end170318%_ (u8vector-length _%bytes170314%_)))
        (write-u8vector__%
         _%bytes170314%_
         _%port170315%_
         _%start170316%_
         _%end170318%_))))
  (define write-u8vector
    (lambda (_g183409_
             _g183410_
             #!optional
             (_g183411_ '#!missing-argument)
             (_g183412_ '#!missing-argument))
      (cond ((##eq? _g183411_ '#!missing-argument)
             (write-u8vector__0 _g183409_ _g183410_))
            ((##eq? _g183412_ '#!missing-argument)
             (write-u8vector__1 _g183409_ _g183410_ _g183411_))
            (else
             (write-u8vector__% _g183409_ _g183410_ _g183411_ _g183412_)))))
  (define DBG-printer (make-parameter write))
  (define DBG-helper
    (lambda (_%tag170171%_
             _%dbg-exprs170172%_
             _%dbg-thunks170173%_
             _%expr170174%_
             _%thunk170175%_)
      (letrec ((_%o170177%_ (current-output-port))
               (_%e170178%_ (current-error-port))
               (_%p170179%_ (let () (declare (not safe)) (DBG-printer)))
               (_%f170180%_
                (lambda ()
                  (force-output _%o170177%_)
                  (force-output _%e170178%_)))
               (_%d170181%_
                (lambda (_%x170188%_) (display _%x170188%_ _%e170178%_)))
               (_%w170182%_
                (lambda (_%x170190%_) (_%p170179%_ _%x170190%_ _%e170178%_)))
               (_%n170183%_ (lambda () (newline _%e170178%_)))
               (_%v170184%_
                (lambda (_%l170193%_)
                  (for-each
                   (lambda (_%x170195%_)
                     (let () (declare (not safe)) (_%d170181%_ '" "))
                     (let () (declare (not safe)) (_%w170182%_ _%x170195%_)))
                   _%l170193%_)
                  (let () (declare (not safe)) (_%n170183%_))))
               (_%x170185%_
                (lambda (_%expr170197%_ _%thunk170198%_)
                  (call-with-values
                   _%thunk170198%_
                   (lambda _%x170200%_
                     (let () (declare (not safe)) (_%f170180%_))
                     (let () (declare (not safe)) (_%d170181%_ '"  "))
                     (let () (declare (not safe)) (_%w170182%_ _%expr170197%_))
                     (let () (declare (not safe)) (_%d170181%_ '" =>"))
                     (let () (declare (not safe)) (_%v170184%_ _%x170200%_))
                     (let () (declare (not safe)) (_%f170180%_))
                     (let ((_g183252_ values) (_g183253_ _%x170200%_))
                       (if (list? _g183253_)
                           (##apply _g183252_ _g183253_)
                           (apply _g183252_ _g183253_))))))))
        (if _%tag170171%_
            (begin
              (if (eq? _%tag170171%_ '#!void)
                  '#!void
                  (begin
                    (let () (declare (not safe)) (_%f170180%_))
                    (let () (declare (not safe)) (_%d170181%_ _%tag170171%_))
                    (let () (declare (not safe)) (_%n170183%_))))
              (for-each _%x170185%_ _%dbg-exprs170172%_ _%dbg-thunks170173%_)
              (if _%thunk170175%_
                  (let ()
                    (declare (not safe))
                    (_%x170185%_ _%expr170174%_ _%thunk170175%_))
                  '#!void))
            (if _%thunk170175%_ (_%thunk170175%_) '#!void))))))
