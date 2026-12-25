(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#default-gerbil-gsc
    (path-expand '"gsc" (path-expand '"bin" (path-expand '"~~"))))
  (define gxc#default-gerbil-ar '"ar")
  (define gxc#+driver-mutex+ (make-mutex 'compiler/driver))
  (define gxc#compile-timestamp
    (lambda () (inexact->exact (floor (##time->seconds (current-time))))))
  (define gxc#compile-timestamp-nanos
    (lambda () (##time->seconds (current-time))))
  (define gxc#scheme-file-settings
    '(permissions: 420 char-encoding: UTF-8 eol-encoding: lf))
  (define gxc#current-compile-output-collector (make-parameter '#f))
  (define gxc#current-compile-native-job-collector (make-parameter '#f))
  (define gxc#collect-compile-output!
    (lambda (_%path479126%_)
      (if (let () (declare (not safe)) (gxc#current-compile-output-collector))
          ((let () (declare (not safe)) (gxc#current-compile-output-collector))
           _%path479126%_)
          '#!void)))
  (define gxc#with-output-to-scheme-file
    (lambda (_%path479123%_ _%fun479124%_)
      (with-output-to-file
       (cons 'path: (cons _%path479123%_ gxc#scheme-file-settings))
       _%fun479124%_)
      (gxc#collect-compile-output! _%path479123%_)))
  (define gxc#copy-scheme-file
    (lambda (_%from479119%_ _%to479120%_)
      (copy-file _%from479119%_ _%to479120%_)))
  (define gxc#ModuleDependencies::t
    (let ((__tmp479301 (list))
          (__tmp479300
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#ModuleDependencies::t
       'ModuleDependencies
       __tmp479301
       '(id imports)
       __tmp479300
       '#f)))
  (define gxc#ModuleDependencies?
    (let () (##fast-call __make-class-predicate gxc#ModuleDependencies::t)))
  (define gxc#make-ModuleDependencies
    (lambda _%$args479116%_
      (##apply make-instance gxc#ModuleDependencies::t _%$args479116%_)))
  (define gxc#ModuleDependencies-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#ModuleDependencies::t 'id)))
  (define gxc#ModuleDependencies-imports
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#ModuleDependencies::t
       'imports)))
  (define gxc#ModuleDependencies-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#ModuleDependencies::t 'id)))
  (define gxc#ModuleDependencies-imports-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#ModuleDependencies::t
       'imports)))
  (define gxc#&ModuleDependencies-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#ModuleDependencies::t
       'id)))
  (define gxc#&ModuleDependencies-imports
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#ModuleDependencies::t
       'imports)))
  (define gxc#&ModuleDependencies-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#ModuleDependencies::t
       'id)))
  (define gxc#&ModuleDependencies-imports-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#ModuleDependencies::t
       'imports)))
  (define gxc#__module-file-id
    (lambda (_%id479087%_)
      (let* ((_%id479096%_ _%id479087%_)
             (_%name479108%_ (##symbol->string _%id479096%_))
             (_%$e479110%_
              (let () (##fast-call string-index__0 _%name479108%_ '#\~))))
        (if _%$e479110%_
            (let* ((_%ix479113%_ _%$e479110%_)
                   (__tmp479302 (substring _%name479108%_ '0 _%ix479113%_)))
              (##fast-call make-symbol__0 __tmp479302))
            _%id479096%_))))
  (define gxc#module-file-id
    (lambda (_%id479063%_)
      (let ((_%id479075%_
             (let ((_%val479072%_ _%id479063%_))
               (if (symbol? _%val479072%_)
                   _%val479072%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@68.23-68.25"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val479072%_))
                     '#!void)))))
        (gxc#__module-file-id _%id479075%_))))
  (define gxc#dependency-source-contents
    (let () (declare (not safe)) (make-hash-table-eq 'weak-keys: '#t)))
  (define gxc#for-each-module-dependency
    (lambda (_%ctx478919%_ _%proc478920%_)
      (let ((_%id478936%_
             (let* ((_%id478922%_
                     (##structure-ref
                      _%ctx478919%_
                      '1
                      gx#expander-context::t
                      '#f))
                    (_%id478929%_
                     (let ((_%val478926%_ _%id478922%_))
                       (if (symbol? _%val478926%_)
                           _%val478926%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/compiler/driver
                                'contract:
                                '(symbol? val)
                                'value:
                                _%val478926%_))
                             '#!void)))))
               (gxc#__module-file-id _%id478929%_)))
            (_%seen478938%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (letrec ((_%visit-module478940%_
                  (lambda (_%mod478979%_)
                    (if (let* ((_%h478987%_ _%seen478938%_)
                               (_%key478990%_ _%mod478979%_)
                               (_%key479011%_
                                (let ((_%owner479003%_ _%h478987%_)
                                      (_%candidate479005%_ _%key478990%_))
                                  _%candidate479005%_)))
                          (##fast-call __hash-get _%h478987%_ _%key479011%_))
                        '#!void
                        (begin
                          (let* ((_%h479018%_ _%seen478938%_)
                                 (_%key479021%_ _%mod478979%_)
                                 (_%value479024%_ '#t)
                                 (_%key479046%_
                                  (let ((_%owner479038%_ _%h479018%_)
                                        (_%candidate479040%_ _%key479021%_))
                                    _%candidate479040%_))
                                 (_%value479056%_
                                  (let ((_%owner479048%_ _%h479018%_)
                                        (_%candidate479050%_ _%value479024%_))
                                    _%candidate479050%_)))
                            (##fast-call
                             __hash-put!
                             _%h479018%_
                             _%key479046%_
                             _%value479056%_))
                          (let ((_%$%prelude479057479059%_
                                 (let ()
                                   (##fast-call
                                    gx#core-context-prelude__%
                                    _%mod478979%_))))
                            (if _%$%prelude479057479059%_
                                (let ((_%prelude479061%_
                                       _%$%prelude479057479059%_))
                                  (declare (not safe))
                                  (_%visit478941%_ _%prelude479061%_))
                                '#f))
                          (for-each
                           _%visit478941%_
                           (##structure-ref
                            _%mod478979%_
                            '8
                            gx#module-context::t
                            '#f))
                          (for-each
                           _%visit-module478940%_
                           (##structure-ref
                            _%mod478979%_
                            '12
                            gx#module-context::t
                            '#f))))))
                 (_%visit478941%_
                  (lambda (_%in478943%_)
                    (if (or (##structure-instance-of?
                             _%in478943%_
                             'gx#module-context::t)
                            (##structure-instance-of?
                             _%in478943%_
                             'gx#prelude-context::t))
                        (let ((_%$%dependency478948478950%_
                               (##structure-ref
                                _%in478943%_
                                '1
                                gx#expander-context::t
                                '#f)))
                          (if _%$%dependency478948478950%_
                              (let* ((_%dependency478952%_
                                      _%$%dependency478948478950%_)
                                     (_%owner478972%_
                                      (let* ((_%id478954%_
                                              _%dependency478952%_)
                                             (_%id478961%_
                                              (let ((_%val478958%_
                                                     _%id478954%_))
                                                (if (symbol? _%val478958%_)
                                                    _%val478958%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (raise-contract-violation-error
                                                         '"contract violation"
                                                         'context:
                                                         'gerbil/compiler/driver
                                                         'contract:
                                                         '(symbol? val)
                                                         'value:
                                                         _%val478958%_))
                                                      '#!void)))))
                                        (gxc#__module-file-id _%id478961%_))))
                                (if (eq? _%owner478972%_ _%id478936%_)
                                    (if (##structure-instance-of?
                                         _%in478943%_
                                         'gx#module-context::t)
                                        (let ()
                                          (declare (not safe))
                                          (_%visit-module478940%_
                                           _%in478943%_))
                                        '#!void)
                                    (_%proc478920%_
                                     _%owner478972%_
                                     _%in478943%_)))
                              '#f))
                        (if (##structure-direct-instance-of?
                             _%in478943%_
                             'gx#module-import::t)
                            (let ((__tmp479303
                                   (##unchecked-structure-ref
                                    _%in478943%_
                                    '1
                                    '#f
                                    '#f)))
                              (declare (not safe))
                              (_%visit478941%_ __tmp479303))
                            (if (##structure-direct-instance-of?
                                 _%in478943%_
                                 'gx#module-export::t)
                                (let ((__tmp479304
                                       (##unchecked-structure-ref
                                        _%in478943%_
                                        '1
                                        '#f
                                        '#f)))
                                  (declare (not safe))
                                  (_%visit478941%_ __tmp479304))
                                (if (##structure-direct-instance-of?
                                     _%in478943%_
                                     'gx#import-set::t)
                                    (let ((__tmp479305
                                           (##unchecked-structure-ref
                                            _%in478943%_
                                            '1
                                            '#f
                                            '#f)))
                                      (declare (not safe))
                                      (_%visit478941%_ __tmp479305))
                                    (let ()
                                      (declare (not safe))
                                      (gxc#raise-compile-error
                                       '"unexpected module import"
                                       _%in478943%_)))))))))
          (let ()
            (declare (not safe))
            (_%visit-module478940%_ _%ctx478919%_))))))
  (define gxc#__module-source-file?
    (lambda (_%path478893%_)
      (let* ((_%path478902%_ _%path478893%_)
             (_%ext478914%_ (path-extension _%path478902%_))
             (_%$e478916%_ (equal? _%ext478914%_ '".ss")))
        (if _%$e478916%_ _%$e478916%_ (equal? _%ext478914%_ '".sld")))))
  (define gxc#module-source-file?
    (lambda (_%path478869%_)
      (let ((_%path478881%_
             (let ((_%val478878%_ _%path478869%_))
               (if (string? _%val478878%_)
                   _%val478878%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@105.28-105.32"
                        'contract:
                        '(string? val)
                        'value:
                        _%val478878%_))
                     '#!void)))))
        (gxc#__module-source-file? _%path478881%_))))
  (define gxc#__module-source-changed?
    (lambda (_%ctx478754%_ _%file478755%_)
      (let* ((_%file478764%_ _%file478755%_)
             (_%text478780%_
              (if (##file-exists? _%file478764%_)
                  (let ((__tmp479306
                         (lambda (_%$%g478775478777%_)
                           (read-line _%$%g478775478777%_ '#f))))
                    (##fast-call
                     gx#call-with-input-source-file
                     _%file478764%_
                     __tmp479306))
                  '#f)))
        (if _%text478780%_
            (let ((_%$e478816%_
                   (let* ((_%h478790%_ gxc#dependency-source-contents)
                          (_%key478793%_ _%ctx478754%_)
                          (_%key478814%_
                           (let ((_%owner478806%_ _%h478790%_)
                                 (_%candidate478808%_ _%key478793%_))
                             _%candidate478808%_)))
                     (##fast-call __hash-get _%h478790%_ _%key478814%_))))
              (if _%$e478816%_
                  (let ((_%old478819%_ _%$e478816%_))
                    (not (equal? _%old478819%_ _%text478780%_)))
                  (let ()
                    (let* ((_%h478829%_ gxc#dependency-source-contents)
                           (_%key478832%_ _%ctx478754%_)
                           (_%value478835%_ _%text478780%_)
                           (_%key478857%_
                            (let ((_%owner478849%_ _%h478829%_)
                                  (_%candidate478851%_ _%key478832%_))
                              _%candidate478851%_))
                           (_%value478867%_
                            (let ((_%owner478859%_ _%h478829%_)
                                  (_%candidate478861%_ _%value478835%_))
                              _%candidate478861%_)))
                      (##fast-call
                       __hash-put!
                       _%h478829%_
                       _%key478857%_
                       _%value478867%_))
                    '#f)))
            '#t))))
  (define gxc#module-source-changed?
    (lambda (_%ctx478729%_ _%file478730%_)
      (let ((_%file478742%_
             (let ((_%val478739%_ _%file478730%_))
               (if (string? _%val478739%_)
                   _%val478739%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@112.35-112.39"
                        'contract:
                        '(string? val)
                        'value:
                        _%val478739%_))
                     '#!void)))))
        (gxc#__module-source-changed? _%ctx478729%_ _%file478742%_))))
  (define gxc#__module-stale-source
    (lambda (_%ctx478475%_
             _%path478476%_
             _%checked478477%_
             _%import-source478478%_)
      (let ((_%val478713%_
             (let ((_%path478487%_ _%path478476%_))
               (letrec ((_%visit478499%_
                         (lambda (_%ctx478501%_)
                           (if (let* ((_%h478511%_ _%checked478477%_)
                                      (_%key478514%_ _%ctx478501%_))
                                 (if (##structure-instance-of?
                                      _%h478511%_
                                      'Table::template::t)
                                     (let ((_%key478535%_
                                            (let ((_%owner478527%_ _%h478511%_)
                                                  (_%candidate478529%_
                                                   _%key478514%_))
                                              ((let* ((_%obj478532%_
                                                       _%owner478527%_)
                                                      (__method479286
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj478532%_
                                                          '|[:0:]#Table::check-argument-0|))))
                                                 (if __method479286
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method479286
                                                        _%obj478532%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj478532%_
                                                                '|[:0:]#Table::check-argument-0|))
                                                       '#!void)))
                                               _%candidate478529%_))))
                                       (##fast-call
                                        __hash-key?
                                        _%h478511%_
                                        _%key478535%_))
                                     (begin
                                       (let ()
                                         (declare (not safe))
                                         (raise-contract-violation-error
                                          '"contract violation"
                                          'context:
                                          'gerbil/compiler/driver
                                          'contract:
                                          '(Table::template? h)
                                          'value:
                                          _%h478511%_))
                                       '#!void)))
                               (let* ((_%h478544%_ _%checked478477%_)
                                      (_%key478547%_ _%ctx478501%_))
                                 (if (##structure-instance-of?
                                      _%h478544%_
                                      'Table::template::t)
                                     (let ((_%key478568%_
                                            (let ((_%owner478560%_ _%h478544%_)
                                                  (_%candidate478562%_
                                                   _%key478547%_))
                                              ((let* ((_%obj478565%_
                                                       _%owner478560%_)
                                                      (__method479291
                                                       (let ()
                                                         (##fast-call
                                                          method-ref
                                                          _%obj478565%_
                                                          '|[:0:]#Table::check-argument-0|))))
                                                 (if __method479291
                                                     (let ()
                                                       (declare (not safe))
                                                       (__method479291
                                                        _%obj478565%_))
                                                     (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (error '"Missing method"
                                                                _%obj478565%_
                                                                '|[:0:]#Table::check-argument-0|))
                                                       '#!void)))
                                               _%candidate478562%_))))
                                       (##fast-call
                                        __hash-ref__case0
                                        _%h478544%_
                                        _%key478568%_))
                                     (begin
                                       (let ()
                                         (declare (not safe))
                                         (raise-contract-violation-error
                                          '"contract violation"
                                          'context:
                                          'gerbil/compiler/driver
                                          'contract:
                                          '(Table::template? h)
                                          'value:
                                          _%h478544%_))
                                       '#!void)))
                               (let ((_%file478570%_
                                      (if (##structure-instance-of?
                                           _%ctx478501%_
                                           'gx#prelude-context::t)
                                          (##unchecked-structure-ref
                                           _%ctx478501%_
                                           '6
                                           '#f
                                           '#f)
                                          (let ()
                                            (##fast-call
                                             gx#module-source-path
                                             _%ctx478501%_)))))
                                 (let* ((_%h478578%_ _%checked478477%_)
                                        (_%key478581%_ _%ctx478501%_)
                                        (_%value478584%_ '#f))
                                   (if (##structure-instance-of?
                                        _%h478578%_
                                        'Table::template::t)
                                       (let* ((_%key478606%_
                                               (let ((_%owner478598%_
                                                      _%h478578%_)
                                                     (_%candidate478600%_
                                                      _%key478581%_))
                                                 ((let* ((_%obj478603%_
                                                          _%owner478598%_)
                                                         (__method479287
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%obj478603%_
                                                             '|[:0:]#Table::check-argument-0|))))
                                                    (if __method479287
                                                        (let ()
                                                          (declare (not safe))
                                                          (__method479287
                                                           _%obj478603%_))
                                                        (begin
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%obj478603%_
                           '|[:0:]#Table::check-argument-0|))
                  '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%candidate478600%_)))
                                              (_%value478616%_
                                               (let ((_%owner478608%_
                                                      _%h478578%_)
                                                     (_%candidate478610%_
                                                      _%value478584%_))
                                                 ((let* ((_%obj478613%_
                                                          _%owner478608%_)
                                                         (__method479288
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%obj478613%_
                                                             '|[:0:]#Table::check-argument-1|))))
                                                    (if __method479288
                                                        (let ()
                                                          (declare (not safe))
                                                          (__method479288
                                                           _%obj478613%_))
                                                        (begin
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%obj478613%_
                           '|[:0:]#Table::check-argument-1|))
                  '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%candidate478610%_))))
                                         (##fast-call
                                          __hash-put!
                                          _%h478578%_
                                          _%key478606%_
                                          _%value478616%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (raise-contract-violation-error
                                            '"contract violation"
                                            'context:
                                            'gerbil/compiler/driver
                                            'contract:
                                            '(Table::template? h)
                                            'value:
                                            _%h478578%_))
                                         '#!void)))
                                 (if (string? _%file478570%_)
                                     (if (or (equal? _%file478570%_
                                                     _%path478487%_)
                                             (let* ((_%path478621%_
                                                     _%file478570%_)
                                                    (_%path478628%_
                                                     (let ((_%val478625%_
                                                            _%path478621%_))
                                                       _%val478625%_)))
                                               (gxc#__module-source-file?
                                                _%path478628%_)))
                                         (let ((_%changed478665%_
                                                (if (let* ((_%ctx478635%_
                                                            _%ctx478501%_)
                                                           (_%file478638%_
                                                            _%file478570%_)
                                                           (_%file478645%_
                                                            (let ((_%val478642%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%file478638%_))
                      _%val478642%_)))
              (gxc#__module-source-changed? _%ctx478635%_ _%file478645%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%file478570%_
                                                    (if (##structure-instance-of?
                                                         _%ctx478501%_
                                                         'gx#prelude-context::t)
                                                        (let ((__tmp479307
                                                               (_%import-source478478%_
                                                                _%file478570%_
                                                                '#f)))
                                                          (declare (not safe))
                                                          (_%visit478499%_
                                                           __tmp479307))
                                                        (##call-with-current-continuation
                                                         (lambda (_%return478655%_)
                                                           (gxc#for-each-module-dependency
                                                            _%ctx478501%_
                                                            (lambda (_%_478657%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%dep478658%_)
                      (let ((_%$%source478659478661%_
                             (let ()
                               (declare (not safe))
                               (_%visit478499%_ _%dep478658%_))))
                        (if _%$%source478659478661%_
                            (let ((_%source478663%_ _%$%source478659478661%_))
                              (_%return478655%_ _%source478663%_))
                            '#f))))
                   '#f))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let* ((_%h478673%_
                                                   _%checked478477%_)
                                                  (_%key478676%_ _%ctx478501%_)
                                                  (_%value478679%_
                                                   _%changed478665%_))
                                             (if (##structure-instance-of?
                                                  _%h478673%_
                                                  'Table::template::t)
                                                 (let* ((_%key478701%_
                                                         (let ((_%owner478693%_
                                                                _%h478673%_)
                                                               (_%candidate478695%_
                                                                _%key478676%_))
                                                           ((let* ((_%obj478698%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%owner478693%_)
                           (__method479289
                            (let ()
                              (##fast-call
                               method-ref
                               _%obj478698%_
                               '|[:0:]#Table::check-argument-0|))))
                      (if __method479289
                          (let ()
                            (declare (not safe))
                            (__method479289 _%obj478698%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (error '"Missing method"
                                     _%obj478698%_
                                     '|[:0:]#Table::check-argument-0|))
                            '#!void)))
                    _%candidate478695%_)))
                (_%value478711%_
                 (let ((_%owner478703%_ _%h478673%_)
                       (_%candidate478705%_ _%value478679%_))
                   ((let* ((_%obj478708%_ _%owner478703%_)
                           (__method479290
                            (let ()
                              (##fast-call
                               method-ref
                               _%obj478708%_
                               '|[:0:]#Table::check-argument-1|))))
                      (if __method479290
                          (let ()
                            (declare (not safe))
                            (__method479290 _%obj478708%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (error '"Missing method"
                                     _%obj478708%_
                                     '|[:0:]#Table::check-argument-1|))
                            '#!void)))
                    _%candidate478705%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    __hash-put!
                                                    _%h478673%_
                                                    _%key478701%_
                                                    _%value478711%_))
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      'gerbil/compiler/driver
                                                      'contract:
                                                      '(Table::template? h)
                                                      'value:
                                                      _%h478673%_))
                                                   '#!void)))
                                           _%changed478665%_)
                                         '#f)
                                     '#f))))))
                 (let ()
                   (declare (not safe))
                   (_%visit478499%_ _%ctx478475%_))))))
        (if (or (not _%val478713%_) (string? _%val478713%_))
            _%val478713%_
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/compiler/driver
                 'contract:
                 '((lambda (val) (or (not val) (string? val))) val)
                 'value:
                 _%val478713%_))
              '#!void)))))
  (define gxc#module-stale-source
    (lambda (_%ctx478440%_
             _%path478441%_
             _%checked478442%_
             _%import-source478443%_)
      (let ((_%path478455%_
             (let ((_%val478452%_ _%path478441%_))
               (if (string? _%val478452%_)
                   _%val478452%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@122.32-122.36"
                        'contract:
                        '(string? val)
                        'value:
                        _%val478452%_))
                     '#!void)))))
        (gxc#__module-stale-source
         _%ctx478440%_
         _%path478455%_
         _%checked478442%_
         _%import-source478443%_))))
  (define gxc#__module-build-dependencies__%
    (lambda (_%path478265%_ _%checked478266%_)
      (let* ((_%path478275%_ _%path478265%_)
             (_%checked478280%_ _%checked478266%_))
        (if (or (let* ((_%path478290%_ _%path478275%_)
                       (_%path478297%_
                        (let ((_%val478294%_ _%path478290%_)) _%val478294%_)))
                  (gxc#__module-source-file? _%path478297%_))
                (equal? (path-extension _%path478275%_) '".ssi"))
            (let ((_%import478307%_
                   (let ()
                     (declare (not safe))
                     (gx#current-expander-module-import)))
                  (_%imports478308%_
                   (let () (declare (not safe)) (make-hash-table-eq))))
              (letrec ((_%stale?478310%_
                        (lambda (_%ctx478402%_)
                          (let* ((_%ctx478404%_ _%ctx478402%_)
                                 (_%path478407%_ _%path478275%_)
                                 (_%checked478410%_ _%checked478280%_)
                                 (_%import-source478413%_ _%import478307%_)
                                 (_%path478420%_
                                  (let ((_%val478417%_ _%path478407%_))
                                    _%val478417%_)))
                            (gxc#__module-stale-source
                             _%ctx478404%_
                             _%path478420%_
                             _%checked478410%_
                             _%import-source478413%_))))
                       (_%fresh-import478311%_
                        (lambda (_%source478392%_ _%reload?478393%_)
                          (let ((_%ctx478395%_
                                 (_%import478307%_
                                  _%source478392%_
                                  _%reload?478393%_)))
                            (if (and (string? _%source478392%_)
                                     (if _%reload?478393%_
                                         '#f
                                         (let ()
                                           (declare (not safe))
                                           (_%stale?478310%_ _%ctx478395%_))))
                                (begin
                                  (let ((_%$%prelude478396478398%_
                                         (let ()
                                           (##fast-call
                                            gx#core-context-prelude__%
                                            _%ctx478395%_))))
                                    (if _%$%prelude478396478398%_
                                        (let ((_%prelude478400%_
                                               _%$%prelude478396478398%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (_%stale?478310%_
                                                 _%prelude478400%_))
                                              (let ((__tmp479308
                                                     (##unchecked-structure-ref
                                                      _%prelude478400%_
                                                      '6
                                                      '#f
                                                      '#f)))
                                                (declare (not safe))
                                                (_%fresh-import478311%_
                                                 __tmp479308
                                                 '#f))
                                              '#!void))
                                        '#f))
                                  (_%import478307%_ _%source478392%_ '#t))
                                _%ctx478395%_)))))
                (let ((_%id478369%_
                       (let ((__tmp479309
                              (lambda ()
                                (let ((_%ctx478314%_
                                       (let ()
                                         (##fast-call
                                          gx#import-module__0
                                          _%path478275%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%stale?478310%_ _%ctx478314%_))
                                  (gxc#for-each-module-dependency
                                   _%ctx478314%_
                                   (lambda (_%owner478316%_ _%_478317%_)
                                     (let* ((_%h478329%_ _%imports478308%_)
                                            (_%key478332%_ _%owner478316%_)
                                            (_%value478335%_ '#t)
                                            (_%key478357%_
                                             (let ((_%owner478349%_
                                                    _%h478329%_)
                                                   (_%candidate478351%_
                                                    _%key478332%_))
                                               _%candidate478351%_))
                                            (_%value478367%_
                                             (let ((_%owner478359%_
                                                    _%h478329%_)
                                                   (_%candidate478361%_
                                                    _%value478335%_))
                                               _%candidate478361%_)))
                                       (##fast-call
                                        __hash-put!
                                        _%h478329%_
                                        _%key478357%_
                                        _%value478367%_))))
                                  (##structure-ref
                                   _%ctx478314%_
                                   '1
                                   gx#expander-context::t
                                   '#f)))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp479309
                          gx#current-expander-module-import
                          _%fresh-import478311%_))))
                  (##structure
                   gxc#ModuleDependencies::t
                   _%id478369%_
                   (list-sort
                    (lambda (_%a478371%_ _%b478372%_)
                      (##string<?
                       (symbol->string _%a478371%_)
                       (symbol->string _%b478372%_)))
                    (let ((_%h478380%_ _%imports478308%_))
                      (##fast-call __hash-keys _%h478380%_)))))))
            (##structure
             gxc#ModuleDependencies::t
             (let () (##fast-call make-symbol__0 _%path478275%_))
             '())))))
  (define gxc#__module-build-dependencies__0
    (lambda (_%path478433%_)
      (let ((_%checked478435%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#__module-build-dependencies__%
         _%path478433%_
         _%checked478435%_))))
  (define gxc#__module-build-dependencies
    (lambda (_g479310_ #!optional (_g479311_ '#!missing-argument))
      (cond ((##eq? _g479311_ '#!missing-argument)
             (gxc#__module-build-dependencies__0 _g479310_))
            (else (gxc#__module-build-dependencies__% _g479310_ _g479311_)))))
  (define gxc#module-build-dependencies__%
    (lambda (_%path478226%_ _%checked478227%_)
      (let* ((_%path478239%_
              (let ((_%val478236%_ _%path478226%_))
                (if (string? _%val478236%_)
                    _%val478236%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/driver.ss\"@144.34-144.38"
                         'contract:
                         '(string? val)
                         'value:
                         _%val478236%_))
                      '#!void))))
             (_%checked478244%_
              (let ((_g479292_ _%checked478227%_))
                (if (##structure-direct-instance-of? _g479292_ 'HashTable::t)
                    _g479292_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g479292_))))))
        (gxc#__module-build-dependencies__%
         _%path478239%_
         _%checked478244%_))))
  (define gxc#module-build-dependencies__0
    (lambda (_%path478257%_)
      (let ((_%checked478259%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#module-build-dependencies__% _%path478257%_ _%checked478259%_))))
  (define gxc#module-build-dependencies
    (lambda (_g479312_ #!optional (_g479313_ '#!missing-argument))
      (cond ((##eq? _g479313_ '#!missing-argument)
             (gxc#module-build-dependencies__0 _g479312_))
            (else (gxc#module-build-dependencies__% _g479312_ _g479313_)))))
  (define gxc#__module-dependencies->datum
    (lambda (_%dependencies478194%_)
      (let ((_%dependencies478203%_ _%dependencies478194%_))
        (cons 'module-dependencies
              (cons '1
                    (cons (##unchecked-structure-ref
                           _%dependencies478203%_
                           '1
                           '#f
                           '#f)
                          (cons (##unchecked-structure-ref
                                 _%dependencies478203%_
                                 '2
                                 '#f
                                 '#f)
                                '())))))))
  (define gxc#module-dependencies->datum
    (lambda (_%dependencies478165%_)
      (let ((_%dependencies478177%_
             (let ((_%val478174%_ _%dependencies478165%_))
               (if (##structure-direct-instance-of?
                    _%val478174%_
                    'gxc#ModuleDependencies::t)
                   _%val478174%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@168.35-168.47"
                        'contract:
                        '(ModuleDependencies? val)
                        'value:
                        _%val478174%_))
                     '#!void)))))
        (gxc#__module-dependencies->datum _%dependencies478177%_))))
  (define gxc#datum->module-dependencies
    (lambda (_%datum478109%_)
      (let* ((_%$%datum478110478124%_ _%datum478109%_)
             (_%$%else478112478132%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid module dependencies" _%datum478109%_))))
             (_%$%K478114478138%_
              (lambda (_%imports478135%_ _%id478136%_)
                (if (let () (##fast-call andmap__0 symbol? _%imports478135%_))
                    '#!void
                    (let ()
                      (declare (not safe))
                      (error '"invalid module dependencies" _%datum478109%_)))
                (##structure
                 gxc#ModuleDependencies::t
                 _%id478136%_
                 _%imports478135%_))))
        (if (pair? _%$%datum478110478124%_)
            (let ((_%$%hd478115478141%_ (##car _%$%datum478110478124%_))
                  (_%$%tl478116478143%_ (##cdr _%$%datum478110478124%_)))
              (if (##eq? _%$%hd478115478141%_ 'module-dependencies)
                  (if (pair? _%$%tl478116478143%_)
                      (let ((_%$%hd478117478146%_ (##car _%$%tl478116478143%_))
                            (_%$%tl478118478148%_
                             (##cdr _%$%tl478116478143%_)))
                        (if (##eq? _%$%hd478117478146%_ '1)
                            (if (pair? _%$%tl478118478148%_)
                                (let ((_%$%hd478119478151%_
                                       (##car _%$%tl478118478148%_))
                                      (_%$%tl478120478153%_
                                       (##cdr _%$%tl478118478148%_)))
                                  (if (symbol? _%$%hd478119478151%_)
                                      (let ((_%id478156%_
                                             _%$%hd478119478151%_))
                                        (if (pair? _%$%tl478120478153%_)
                                            (let ((_%$%hd478121478158%_
                                                   (##car _%$%tl478120478153%_))
                                                  (_%$%tl478122478160%_
                                                   (##cdr _%$%tl478120478153%_)))
                                              (if (list? _%$%hd478121478158%_)
                                                  (let ((_%imports478163%_
                                                         _%$%hd478121478158%_))
                                                    (if (null? _%$%tl478122478160%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K478114478138%_
                                                           _%imports478163%_
                                                           _%id478156%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else478112478132%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else478112478132%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else478112478132%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else478112478132%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else478112478132%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else478112478132%_))))
                      (let () (declare (not safe)) (_%$%else478112478132%_)))
                  (let () (declare (not safe)) (_%$%else478112478132%_))))
            (let () (declare (not safe)) (_%$%else478112478132%_))))))
  (define gxc#__compile-dependency-graph__%
    (lambda (_%paths478019%_ _%opts478020%_)
      (let ((_%paths478029%_ _%paths478019%_))
        (cons 'dependency-graph
              (cons '1
                    (cons (let ((__tmp479315
                                 (lambda ()
                                   (let ((__tmp479317
                                          (lambda ()
                                            (let ((__tmp479318
                                                   (lambda ()
                                                     (let ((_%checked478044%_
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (make-hash-table-eq))))
                                                       (map (lambda (_%path478046%_)
                                                              (let* ((_%dependencies478076%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (let* ((_%path478056%_ _%path478046%_)
                                     (_%checked478059%_ _%checked478044%_)
                                     (_%path478066%_
                                      (let ((_%val478063%_ _%path478056%_))
                                        (if (string? _%val478063%_)
                                            _%val478063%_
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (raise-contract-violation-error
                                                 '"contract violation"
                                                 'context:
                                                 'gerbil/compiler/driver
                                                 'contract:
                                                 '(string? val)
                                                 'value:
                                                 _%val478063%_))
                                              '#!void))))
                                     (_%checked478072%_ _%checked478059%_))
                                (gxc#__module-build-dependencies__%
                                 _%path478066%_
                                 _%checked478072%_)))
                             (_%dependencies478083%_
                              (let ((_%val478080%_ _%dependencies478076%_))
                                _%val478080%_)))
                        (gxc#__module-dependencies->datum
                         _%dependencies478083%_)))
                    _%paths478029%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp479318
                                               gx#current-expander-compiling?
                                               '#t))))
                                         (__tmp479316
                                          (gxc#option-portable-fixnums?
                                           _%opts478020%_)))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp479317
                                      gx#current-portable-fixnums?
                                      __tmp479316))))
                                (__tmp479314
                                 (gxc#option-compilation-target
                                  _%opts478020%_)))
                            (##fast-call
                             call-with-parameters__1
                             __tmp479315
                             gx#current-compilation-target
                             __tmp479314))
                          '()))))))
  (define gxc#__compile-dependency-graph__0
    (lambda (_%paths478102%_)
      (let ((_%opts478104%_ '()))
        (gxc#__compile-dependency-graph__% _%paths478102%_ _%opts478104%_))))
  (define gxc#__compile-dependency-graph
    (lambda (_g479319_ #!optional (_g479320_ '#!missing-argument))
      (cond ((##eq? _g479320_ '#!missing-argument)
             (gxc#__compile-dependency-graph__0 _g479319_))
            (else (gxc#__compile-dependency-graph__% _g479319_ _g479320_)))))
  (define gxc#compile-dependency-graph__%
    (lambda (_%paths477976%_ _%opts477977%_)
      (let ((_%paths477991%_
             (let ((_%val477986%_ _%paths477976%_))
               (if (let () (##fast-call list-of?__1 true _%val477986%_))
                   _%val477986%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@187.33-187.38"
                        'contract:
                        '((lambda (val) (and (true val) (list-of? true val)))
                          val)
                        'value:
                        _%val477986%_))
                     '#!void)))))
        (gxc#__compile-dependency-graph__% _%paths477991%_ _%opts477977%_))))
  (define gxc#compile-dependency-graph__0
    (lambda (_%paths478011%_)
      (let ((_%opts478013%_ '()))
        (gxc#compile-dependency-graph__% _%paths478011%_ _%opts478013%_))))
  (define gxc#compile-dependency-graph
    (lambda (_g479321_ #!optional (_g479322_ '#!missing-argument))
      (cond ((##eq? _g479322_ '#!missing-argument)
             (gxc#compile-dependency-graph__0 _g479321_))
            (else (gxc#compile-dependency-graph__% _g479321_ _g479322_)))))
  (define gxc#dependency-graph-modules
    (lambda (_%packet477929%_)
      (let* ((_%$%packet477930477942%_ _%packet477929%_)
             (_%$%else477932477950%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid dependency graph from worker"
                         _%packet477929%_))))
             (_%$%K477934477955%_
              (lambda (_%records477953%_)
                (map gxc#datum->module-dependencies _%records477953%_))))
        (if (pair? _%$%packet477930477942%_)
            (let ((_%$%hd477935477958%_ (##car _%$%packet477930477942%_))
                  (_%$%tl477936477960%_ (##cdr _%$%packet477930477942%_)))
              (if (##eq? _%$%hd477935477958%_ 'dependency-graph)
                  (if (pair? _%$%tl477936477960%_)
                      (let ((_%$%hd477937477963%_ (##car _%$%tl477936477960%_))
                            (_%$%tl477938477965%_
                             (##cdr _%$%tl477936477960%_)))
                        (if (##eq? _%$%hd477937477963%_ '1)
                            (if (pair? _%$%tl477938477965%_)
                                (let ((_%$%hd477939477968%_
                                       (##car _%$%tl477938477965%_))
                                      (_%$%tl477940477970%_
                                       (##cdr _%$%tl477938477965%_)))
                                  (if (list? _%$%hd477939477968%_)
                                      (let ((_%records477973%_
                                             _%$%hd477939477968%_))
                                        (if (null? _%$%tl477940477970%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K477934477955%_
                                               _%records477973%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else477932477950%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else477932477950%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else477932477950%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else477932477950%_))))
                      (let () (declare (not safe)) (_%$%else477932477950%_)))
                  (let () (declare (not safe)) (_%$%else477932477950%_))))
            (let () (declare (not safe)) (_%$%else477932477950%_))))))
  (define gxc#__compile-module-source__%
    (lambda (_%srcpath477878%_ _%opts477879%_)
      (let ((_%val477909%_
             (let ((_%srcpath477888%_ _%srcpath477878%_))
               (let ((_%outputs477900%_ '()) (_%jobs477901%_ '()))
                 (let ((__tmp479324
                        (lambda ()
                          (let ((__tmp479326
                                 (lambda ()
                                   (gxc#compile-module__%
                                    _%srcpath477888%_
                                    (cons 'invoke-gsc:
                                          (cons '#f
                                                (cons 'keep-scm:
                                                      (cons '#t
                                                            _%opts477879%_)))))))
                                (__tmp479325
                                 (lambda (_%job477905%_)
                                   (set! _%jobs477901%_
                                         (cons _%job477905%_
                                               _%jobs477901%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp479326
                             gxc#current-compile-native-job-collector
                             __tmp479325))))
                       (__tmp479323
                        (lambda (_%path477907%_)
                          (set! _%outputs477900%_
                                (cons _%path477907%_ _%outputs477900%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp479324
                    gxc#current-compile-output-collector
                    __tmp479323))
                 (cons 'source-build
                       (cons '1
                             (cons (reverse _%outputs477900%_)
                                   (cons (reverse _%jobs477901%_) '()))))))))
        (if (let () (##fast-call list-of?__1 true _%val477909%_))
            _%val477909%_
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/compiler/driver
                 'contract:
                 '((lambda (val) (and (true val) (list-of? true val))) val)
                 'value:
                 _%val477909%_))
              '#!void)))))
  (define gxc#__compile-module-source__0
    (lambda (_%srcpath477922%_)
      (let ((_%opts477924%_ '()))
        (gxc#__compile-module-source__% _%srcpath477922%_ _%opts477924%_))))
  (define gxc#__compile-module-source
    (lambda (_g479327_ #!optional (_g479328_ '#!missing-argument))
      (cond ((##eq? _g479328_ '#!missing-argument)
             (gxc#__compile-module-source__0 _g479327_))
            (else (gxc#__compile-module-source__% _g479327_ _g479328_)))))
  (define gxc#compile-module-source__%
    (lambda (_%srcpath477837%_ _%opts477838%_)
      (let ((_%srcpath477850%_
             (let ((_%val477847%_ _%srcpath477837%_))
               (if (string? _%val477847%_)
                   _%val477847%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@205.30-205.37"
                        'contract:
                        '(string? val)
                        'value:
                        _%val477847%_))
                     '#!void)))))
        (gxc#__compile-module-source__% _%srcpath477850%_ _%opts477838%_))))
  (define gxc#compile-module-source__0
    (lambda (_%srcpath477870%_)
      (let ((_%opts477872%_ '()))
        (gxc#compile-module-source__% _%srcpath477870%_ _%opts477872%_))))
  (define gxc#compile-module-source
    (lambda (_g479329_ #!optional (_g479330_ '#!missing-argument))
      (cond ((##eq? _g479330_ '#!missing-argument)
             (gxc#compile-module-source__0 _g479329_))
            (else (gxc#compile-module-source__% _g479329_ _g479330_)))))
  (define gxc#source-build-outputs
    (lambda (_%result477780%_)
      (let* ((_%$%result477781477795%_ _%result477780%_)
             (_%$%else477783477803%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid source build result" _%result477780%_))))
             (_%$%K477785477813%_
              (lambda (_%outputs477806%_)
                (let ((_%val477808%_ _%outputs477806%_))
                  (if (let () (##fast-call list-of?__1 true _%val477808%_))
                      _%val477808%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (raise-contract-violation-error
                           '"contract violation"
                           'context:
                           '"\"gerbil/compiler/driver.ss\"@215.37-215.44"
                           'contract:
                           '((lambda (val)
                               (and (true val) (list-of? true val)))
                             val)
                           'value:
                           _%val477808%_))
                        '#!void))))))
        (if (pair? _%$%result477781477795%_)
            (let ((_%$%hd477786477816%_ (##car _%$%result477781477795%_))
                  (_%$%tl477787477818%_ (##cdr _%$%result477781477795%_)))
              (if (##eq? _%$%hd477786477816%_ 'source-build)
                  (if (pair? _%$%tl477787477818%_)
                      (let ((_%$%hd477788477821%_ (##car _%$%tl477787477818%_))
                            (_%$%tl477789477823%_
                             (##cdr _%$%tl477787477818%_)))
                        (if (##eq? _%$%hd477788477821%_ '1)
                            (if (pair? _%$%tl477789477823%_)
                                (let ((_%$%hd477790477826%_
                                       (##car _%$%tl477789477823%_))
                                      (_%$%tl477791477828%_
                                       (##cdr _%$%tl477789477823%_)))
                                  (let ((_%outputs477831%_
                                         _%$%hd477790477826%_))
                                    (if (pair? _%$%tl477791477828%_)
                                        (let ((_%$%tl477793477833%_
                                               (##cdr _%$%tl477791477828%_)))
                                          (if (null? _%$%tl477793477833%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K477785477813%_
                                                 _%outputs477831%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else477783477803%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else477783477803%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else477783477803%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else477783477803%_))))
                      (let () (declare (not safe)) (_%$%else477783477803%_)))
                  (let () (declare (not safe)) (_%$%else477783477803%_))))
            (let () (declare (not safe)) (_%$%else477783477803%_))))))
  (define gxc#source-build-native-jobs
    (lambda (_%result477724%_)
      (let* ((_%$%result477725477739%_ _%result477724%_)
             (_%$%else477727477747%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"invalid source build result" _%result477724%_))))
             (_%$%K477729477757%_
              (lambda (_%jobs477750%_)
                (let ((_%val477752%_ _%jobs477750%_))
                  (if (let () (##fast-call list-of?__1 true _%val477752%_))
                      _%val477752%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (raise-contract-violation-error
                           '"contract violation"
                           'context:
                           '"\"gerbil/compiler/driver.ss\"@220.34-220.38"
                           'contract:
                           '((lambda (val)
                               (and (true val) (list-of? true val)))
                             val)
                           'value:
                           _%val477752%_))
                        '#!void))))))
        (if (pair? _%$%result477725477739%_)
            (let ((_%$%hd477730477760%_ (##car _%$%result477725477739%_))
                  (_%$%tl477731477762%_ (##cdr _%$%result477725477739%_)))
              (if (##eq? _%$%hd477730477760%_ 'source-build)
                  (if (pair? _%$%tl477731477762%_)
                      (let ((_%$%hd477732477765%_ (##car _%$%tl477731477762%_))
                            (_%$%tl477733477767%_
                             (##cdr _%$%tl477731477762%_)))
                        (if (##eq? _%$%hd477732477765%_ '1)
                            (if (pair? _%$%tl477733477767%_)
                                (let ((_%$%tl477735477770%_
                                       (##cdr _%$%tl477733477767%_)))
                                  (if (pair? _%$%tl477735477770%_)
                                      (let ((_%$%hd477736477773%_
                                             (##car _%$%tl477735477770%_))
                                            (_%$%tl477737477775%_
                                             (##cdr _%$%tl477735477770%_)))
                                        (let ((_%jobs477778%_
                                               _%$%hd477736477773%_))
                                          (if (null? _%$%tl477737477775%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K477729477757%_
                                                 _%jobs477778%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else477727477747%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else477727477747%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else477727477747%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else477727477747%_))))
                      (let () (declare (not safe)) (_%$%else477727477747%_)))
                  (let () (declare (not safe)) (_%$%else477727477747%_))))
            (let () (declare (not safe)) (_%$%else477727477747%_))))))
  (define gxc#+gerbil-gsc+ '#f)
  (define gxc#gerbil-gsc
    (lambda ()
      (if gxc#+gerbil-gsc+
          '#!void
          (set! gxc#+gerbil-gsc+
                (##getenv '"GERBIL_GSC" gxc#default-gerbil-gsc)))
      gxc#+gerbil-gsc+))
  (define gxc#+gerbil-gcc+ '#f)
  (define gxc#gerbil-gcc
    (lambda ()
      (if gxc#+gerbil-gcc+
          '#!void
          (set! gxc#+gerbil-gcc+
                (let ((_%$e477720%_ (##getenv '"GERBIL_GCC" '#f)))
                  (if _%$e477720%_ _%$e477720%_ (gxc#gambit-c-compiler__0)))))
      gxc#+gerbil-gcc+))
  (define gxc#gambit-c-compiler__%
    (lambda (_%gsc477706%_)
      (let ((_%$e477708%_
             (gxc#gambuild-c-compiler
              (path-expand '"gambuild-C" (path-directory _%gsc477706%_)))))
        (if _%$e477708%_ _%$e477708%_ '"gcc"))))
  (define gxc#gambit-c-compiler__0
    (lambda ()
      (let ((_%gsc477715%_ (gxc#gerbil-gsc)))
        (gxc#gambit-c-compiler__% _%gsc477715%_))))
  (define gxc#gambit-c-compiler
    (lambda (#!optional (_g479331_ '#!missing-argument))
      (cond ((##eq? _g479331_ '#!missing-argument) (gxc#gambit-c-compiler__0))
            (else (gxc#gambit-c-compiler__% _g479331_)))))
  (define gxc#gambuild-c-compiler
    (lambda (_%script477684%_)
      (letrec* ((_%prefix477686%_ '"C_COMPILER=\""))
        (if (file-exists? _%script477684%_)
            (##call-with-input-file
             _%script477684%_
             (lambda (_%port477688%_)
               (let _%lp477695%_ ()
                 (let ((_%line477698%_ (read-line _%port477688%_)))
                   (if (eof-object? _%line477698%_)
                       '#f
                       (if (and (string-prefix?
                                 _%prefix477686%_
                                 _%line477698%_)
                                (string-suffix? '"\"" _%line477698%_))
                           (let ((_%cc477702%_
                                  (substring
                                   _%line477698%_
                                   (##string-length _%prefix477686%_)
                                   (let ((_g479145_
                                          (string-length _%line477698%_))
                                         (_g479146_ '1))
                                     (let ((_g479147_
                                            (##fx-? _g479145_ _g479146_)))
                                       (if _g479147_
                                           _g479147_
                                           (fx- _g479145_ _g479146_)))))))
                             (if (let ()
                                   (##fast-call __string-empty? _%cc477702%_))
                                 '#f
                                 (if (let ()
                                       (##fast-call
                                        string-index__0
                                        _%cc477702%_
                                        '#\space))
                                     '#f
                                     _%cc477702%_)))
                           (let () (declare (not safe)) (_%lp477695%_))))))))
            '#f))))
  (define gxc#+gerbil-ar+ '#f)
  (define gxc#gerbil-ar
    (lambda ()
      (if gxc#+gerbil-ar+
          '#!void
          (set! gxc#+gerbil-ar+ (##getenv '"GERBIL_AR" gxc#default-gerbil-ar)))
      gxc#+gerbil-ar+))
  (define gxc#gerbil-rpath
    (lambda (_%gerbil-libdir477681%_)
      (string-append '"-Wl,-rpath=" _%gerbil-libdir477681%_)))
  (define gxc#gerbil-configured-ld-options__%
    (lambda (_%command477634%_)
      (let _%loop477636%_ ((_%parts477638%_
                            (let ()
                              (##fast-call
                               string-split
                               _%command477634%_
                               '#\'))))
        (let* ((_%$%parts477639477647%_ _%parts477638%_)
               (_%$%else477641477655%_ (lambda () '()))
               (_%$%K477643477661%_
                (lambda (_%rest477658%_ _%part477659%_)
                  (if (and (##fx> (string-length _%part477659%_) '8)
                           (##string=?
                            (substring _%part477659%_ '0 '8)
                            '"LDFLAGS="))
                      (filter gxc#not-string-empty?
                              (let ((__tmp479332
                                     (substring
                                      _%part477659%_
                                      '8
                                      (string-length _%part477659%_))))
                                (##fast-call
                                 __string-split
                                 __tmp479332
                                 '#\space)))
                      (let ()
                        (declare (not safe))
                        (_%loop477636%_ _%rest477658%_))))))
          (if (pair? _%$%parts477639477647%_)
              (let ((_%$%hd477644477664%_ (##car _%$%parts477639477647%_))
                    (_%$%tl477645477666%_ (##cdr _%$%parts477639477647%_)))
                (let* ((_%part477669%_ _%$%hd477644477664%_)
                       (_%rest477671%_ _%$%tl477645477666%_))
                  (declare (not safe))
                  (_%$%K477643477661%_ _%rest477671%_ _%part477669%_)))
              (let () (declare (not safe)) (_%$%else477641477655%_)))))))
  (define gxc#gerbil-configured-ld-options__0
    (lambda ()
      (let ((_%command477677%_ (configure-command-string)))
        (gxc#gerbil-configured-ld-options__% _%command477677%_))))
  (define gxc#gerbil-configured-ld-options
    (lambda (#!optional (_g479333_ '#!missing-argument))
      (cond ((##eq? _g479333_ '#!missing-argument)
             (gxc#gerbil-configured-ld-options__0))
            (else (gxc#gerbil-configured-ld-options__% _g479333_)))))
  (define gxc#compiler-obj-suffix '".o")
  (define gxc#include-source
    (lambda (_%path477631%_)
      (##string-append '"(include " (object->string _%path477631%_) '")")))
  (define gxc#gerbil-runtime-modules
    '("gerbil/runtime/gambit"
      "gerbil/runtime/util"
      "gerbil/runtime/table"
      "gerbil/runtime/control"
      "gerbil/runtime/system"
      "gerbil/runtime/c3"
      "gerbil/runtime/mop"
      "gerbil/runtime/mop-system-classes"
      "gerbil/runtime/error"
      "gerbil/runtime/interface"
      "gerbil/runtime/hash"
      "gerbil/runtime/thread"
      "gerbil/runtime/readtable"
      "gerbil/runtime/repl"
      "gerbil/runtime/loader"
      "gerbil/runtime/init"
      "gerbil/runtime"))
  (define gxc#delete-directory*
    (lambda (_%dir477629%_) (delete-file-or-directory _%dir477629%_ '#t)))
  (define gxc#compilation-targets '(C js))
  (define gxc#option-compilation-target
    (lambda (_%opts477622%_)
      (let ((_%target477627%_
             (let ((_%$e477624%_
                    (let () (##fast-call pgetq__0 'target: _%opts477622%_))))
               (if _%$e477624%_ _%$e477624%_ 'C))))
        (if (memq _%target477627%_ gxc#compilation-targets)
            _%target477627%_
            (let ()
              (declare (not safe))
              (gxc#raise-compile-error
               '"unsupported compilation target"
               _%target477627%_))))))
  (define gxc#option-portable-fixnums?
    (lambda (_%opts477617%_)
      (if (or (let () (##fast-call pgetq__0 'portable: _%opts477617%_))
              (let ()
                (##fast-call pgetq__0 'portable-fixnums: _%opts477617%_)))
          '#t
          '#f)))
  (define gxc#target-fixnum-bounds
    (lambda (_%target477611%_ _%opts477612%_)
      (if (and (eq? _%target477611%_ 'C)
               (not (or (let ()
                          (##fast-call pgetq__0 'portable: _%opts477612%_))
                        (let ()
                          (##fast-call
                           pgetq__0
                           'portable-fixnums:
                           _%opts477612%_)))))
          gxc#native-fixnum-bounds
          gxc#portable-fixnum-bounds)))
  (define gxc#compile-module__%
    (lambda (_%srcpath477552%_ _%opts477553%_)
      (if (string? _%srcpath477552%_)
          '#!void
          (let ()
            (declare (not safe))
            (gxc#raise-compile-error
             '"Invalid module source path"
             _%srcpath477552%_)))
      (let* ((_%outdir477555%_
              (let () (##fast-call pgetq__0 'output-dir: _%opts477553%_)))
             (_%invoke-gsc?477557%_
              (let () (##fast-call pgetq__0 'invoke-gsc: _%opts477553%_)))
             (_%target477559%_ (gxc#option-compilation-target _%opts477553%_))
             (_%gsc-options477564%_
              (append (cons '"-target"
                            (cons (symbol->string _%target477559%_) '()))
                      (let ((_%$e477561%_
                             (let ()
                               (##fast-call
                                pgetq__0
                                'gsc-options:
                                _%opts477553%_))))
                        (if _%$e477561%_ _%$e477561%_ '()))))
             (_%keep-scm?477566%_
              (let () (##fast-call pgetq__0 'keep-scm: _%opts477553%_)))
             (_%verbosity477568%_
              (let () (##fast-call pgetq__0 'verbose: _%opts477553%_)))
             (_%optimize477570%_
              (let ()
                (##fast-call pgetq__case1 'optimize: _%opts477553%_ '#t)))
             (_%fast-call477572%_
              (let ((__tmp479334
                     (let ()
                       (declare (not safe))
                       (gxc#current-compile-fast-call))))
                (##fast-call
                 pgetq__case1
                 'fast-call:
                 _%opts477553%_
                 __tmp479334)))
             (_%debug477574%_
              (let () (##fast-call pgetq__0 'debug: _%opts477553%_)))
             (_%parallel?477576%_
              (let () (##fast-call pgetq__0 'parallel: _%opts477553%_))))
        (if _%outdir477555%_
            (let ((__tmp479335
                   (lambda ()
                     (let ()
                       (##fast-call create-directory*__0 _%outdir477555%_)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp479335))
            '#!void)
        (if _%optimize477570%_
            (let ((__tmp479336
                   (lambda ()
                     (let () (##fast-call gxc#optimizer-info-init!)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp479336))
            '#!void)
        (let ((__tmp479337
               (lambda ()
                 (let ((__tmp479338
                        (lambda ()
                          (let ((__tmp479339
                                 (lambda ()
                                   (let ((__tmp479340
                                          (lambda ()
                                            (let ((__tmp479341
                                                   (lambda ()
                                                     (let ((__tmp479343
                                                            (lambda ()
                                                              (let ((__tmp479345
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda ()
                               (let ((__tmp479347
                                      (lambda ()
                                        (let ((__tmp479348
                                               (lambda ()
                                                 (let ((__tmp479349
                                                        (lambda ()
                                                          (let ((__tmp479351
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda ()
                           (let ((__tmp479352
                                  (lambda ()
                                    (let ((__tmp479354
                                           (lambda ()
                                             (let ((__tmp479356
                                                    (lambda ()
                                                      (let ((__tmp479358
                                                             (lambda ()
                                                               (let ((__tmp479359
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda ()
                                (let ((__tmp479360
                                       (lambda ()
                                         (let ((__tmp479362
                                                (lambda ()
                                                  (let ((__tmp479363
                                                         (lambda ()
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gxc#verbose
                                                              '"compile "
                                                              _%srcpath477552%_))
                                                           (gxc#compile-top-module
                                                            (let ((__tmp479364
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda ()
                             (let ()
                               (##fast-call
                                gx#import-module__0
                                _%srcpath477552%_)))))
                      (##fast-call with-lock gxc#+driver-mutex+ __tmp479364))
                    _%opts477553%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     call-with-parameters__1
                                                     __tmp479363
                                                     gx#current-expander-compiling?
                                                     '#t))))
                                               (__tmp479361
                                                (gxc#option-portable-fixnums?
                                                 _%opts477553%_)))
                                           (##fast-call
                                            call-with-parameters__1
                                            __tmp479362
                                            gx#current-portable-fixnums?
                                            __tmp479361)))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp479360
                                   gx#current-compilation-target
                                   _%target477559%_)))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp479359
                          gxc#current-compile-parallel
                          _%parallel?477576%_))))
                    (__tmp479357
                     (let () (##fast-call gxc#make-bound-identifier-table))))
                (##fast-call
                 call-with-parameters__1
                 __tmp479358
                 gxc#current-compile-identifiers
                 __tmp479357))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp479355
                                                    (list (list 'compile-module
                                                                _%srcpath477552%_))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp479356
                                                gxc#current-compile-context
                                                __tmp479355))))
                                          (__tmp479353
                                           (gxc#compile-timestamp)))
                                      (##fast-call
                                       call-with-parameters__1
                                       __tmp479354
                                       gxc#current-compile-timestamp
                                       __tmp479353)))))
                             (##fast-call
                              call-with-parameters__1
                              __tmp479352
                              gxc#current-compile-debug
                              _%debug477574%_))))
                        (__tmp479350
                         (gxc#target-fixnum-bounds
                          _%target477559%_
                          _%opts477553%_)))
                    (##fast-call
                     call-with-parameters__1
                     __tmp479351
                     gxc#current-compile-fixnum-bounds
                     __tmp479350)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    call-with-parameters__1
                                                    __tmp479349
                                                    gxc#current-compile-fast-call
                                                    _%fast-call477572%_)))))
                                          (##fast-call
                                           call-with-parameters__1
                                           __tmp479348
                                           gxc#current-compile-optimize
                                           _%optimize477570%_))))
                                     (__tmp479346
                                      (append (map gxc#compiler-warning-option
                                                   (let ()
                                                     (##fast-call
                                                      pgetq__case1
                                                      'warning-groups:
                                                      _%opts477553%_
                                                      '())))
                                              gxc#compiler-warning-groups)))
                                 (##fast-call
                                  call-with-parameters__1
                                  __tmp479347
                                  gxc#current-compile-warning-groups
                                  __tmp479346))))
                            (__tmp479344
                             (let ()
                               (##fast-call
                                pgetq__0
                                'warnings-as-errors:
                                _%opts477553%_))))
                        (##fast-call
                         call-with-parameters__1
                         __tmp479345
                         gxc#current-compile-warnings-as-errors
                         __tmp479344))))
                   (__tmp479342
                    (let ()
                      (##fast-call gxc#compiler-budgets _%opts477553%_))))
               (##fast-call
                call-with-parameters__1
                __tmp479343
                gxc#current-compile-budgets
                __tmp479342)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp479341
                                               gxc#current-compile-verbose
                                               _%verbosity477568%_)))))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp479340
                                      gxc#current-compile-keep-scm
                                      _%keep-scm?477566%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp479339
                             gxc#current-compile-gsc-options
                             _%gsc-options477564%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp479338
                    gxc#current-compile-invoke-gsc
                    _%invoke-gsc?477557%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp479337
           gxc#current-compile-output-dir
           _%outdir477555%_)))))
  (define gxc#compile-module__0
    (lambda (_%srcpath477604%_)
      (let ((_%opts477606%_ '()))
        (gxc#compile-module__% _%srcpath477604%_ _%opts477606%_))))
  (define gxc#compile-module
    (lambda (_g479365_ #!optional (_g479366_ '#!missing-argument))
      (cond ((##eq? _g479366_ '#!missing-argument)
             (gxc#compile-module__0 _g479365_))
            (else (gxc#compile-module__% _g479365_ _g479366_)))))
  (define gxc#compile-exe__%
    (lambda (_%srcpath477499%_ _%opts477500%_)
      (if (string? _%srcpath477499%_)
          '#!void
          (let ()
            (declare (not safe))
            (gxc#raise-compile-error
             '"Invalid module source path"
             _%srcpath477499%_)))
      (let* ((_%outdir477502%_
              (let () (##fast-call pgetq__0 'output-dir: _%opts477500%_)))
             (_%invoke-gsc?477504%_
              (let () (##fast-call pgetq__0 'invoke-gsc: _%opts477500%_)))
             (_%target477506%_ (gxc#option-compilation-target _%opts477500%_))
             (_%gsc-options477511%_
              (append (cons '"-target"
                            (cons (symbol->string _%target477506%_) '()))
                      (let ((_%$e477508%_
                             (let ()
                               (##fast-call
                                pgetq__0
                                'gsc-options:
                                _%opts477500%_))))
                        (if _%$e477508%_ _%$e477508%_ '()))))
             (_%keep-scm?477513%_
              (let () (##fast-call pgetq__0 'keep-scm: _%opts477500%_)))
             (_%verbosity477515%_
              (let () (##fast-call pgetq__0 'verbose: _%opts477500%_)))
             (_%debug477517%_
              (let () (##fast-call pgetq__0 'debug: _%opts477500%_)))
             (_%parallel?477519%_
              (let () (##fast-call pgetq__0 'parallel: _%opts477500%_))))
        (if _%outdir477502%_
            (let ((__tmp479367
                   (lambda ()
                     (let ()
                       (##fast-call create-directory*__0 _%outdir477502%_)))))
              (##fast-call with-lock gxc#+driver-mutex+ __tmp479367))
            '#!void)
        (let ((__tmp479368
               (lambda ()
                 (let ((__tmp479369
                        (lambda ()
                          (let ((__tmp479370
                                 (lambda ()
                                   (let ((__tmp479372
                                          (lambda ()
                                            (let ((__tmp479374
                                                   (lambda ()
                                                     (let ((__tmp479375
                                                            (lambda ()
                                                              (let ((__tmp479376
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (lambda ()
                               (let ((__tmp479377
                                      (lambda ()
                                        (let ((__tmp479379
                                               (lambda ()
                                                 (let ((__tmp479381
                                                        (lambda ()
                                                          (let ((__tmp479383
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda ()
                           (let ((__tmp479384
                                  (lambda ()
                                    (let ((__tmp479386
                                           (lambda ()
                                             (let ((__tmp479388
                                                    (lambda ()
                                                      (let ((__tmp479390
                                                             (lambda ()
                                                               (let ((__tmp479391
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda ()
                                (let ((__tmp479392
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gxc#verbose
                                            '"compile exe "
                                            _%srcpath477499%_))
                                         (gxc#compile-executable-module
                                          (let ((__tmp479393
                                                 (lambda ()
                                                   (let ()
                                                     (##fast-call
                                                      gx#import-module__0
                                                      _%srcpath477499%_)))))
                                            (##fast-call
                                             with-lock
                                             gxc#+driver-mutex+
                                             __tmp479393))
                                          _%opts477500%_))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp479392
                                   gx#current-expander-compiling?
                                   '#t)))))
                         (##fast-call
                          call-with-parameters__1
                          __tmp479391
                          gxc#current-compile-parallel
                          _%parallel?477519%_))))
                    (__tmp479389
                     (let () (##fast-call gxc#make-bound-identifier-table))))
                (##fast-call
                 call-with-parameters__1
                 __tmp479390
                 gxc#current-compile-identifiers
                 __tmp479389))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp479387
                                                    (list (list 'compile-exe
                                                                _%srcpath477499%_))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp479388
                                                gxc#current-compile-context
                                                __tmp479387))))
                                          (__tmp479385
                                           (gxc#compile-timestamp)))
                                      (##fast-call
                                       call-with-parameters__1
                                       __tmp479386
                                       gxc#current-compile-timestamp
                                       __tmp479385)))))
                             (##fast-call
                              call-with-parameters__1
                              __tmp479384
                              gxc#current-compile-debug
                              _%debug477517%_))))
                        (__tmp479382
                         (append (map gxc#compiler-warning-option
                                      (let ()
                                        (##fast-call
                                         pgetq__case1
                                         'warning-groups:
                                         _%opts477500%_
                                         '())))
                                 gxc#compiler-warning-groups)))
                    (##fast-call
                     call-with-parameters__1
                     __tmp479383
                     gxc#current-compile-warning-groups
                     __tmp479382))))
               (__tmp479380
                (let ()
                  (##fast-call pgetq__0 'warnings-as-errors: _%opts477500%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    call-with-parameters__1
                                                    __tmp479381
                                                    gxc#current-compile-warnings-as-errors
                                                    __tmp479380))))
                                              (__tmp479378
                                               (let ()
                                                 (##fast-call
                                                  gxc#compiler-budgets
                                                  _%opts477500%_))))
                                          (##fast-call
                                           call-with-parameters__1
                                           __tmp479379
                                           gxc#current-compile-budgets
                                           __tmp479378)))))
                                 (##fast-call
                                  call-with-parameters__1
                                  __tmp479377
                                  gxc#current-compile-verbose
                                  _%verbosity477515%_)))))
                        (##fast-call
                         call-with-parameters__1
                         __tmp479376
                         gxc#current-compile-keep-scm
                         _%keep-scm?477513%_)))))
               (##fast-call
                call-with-parameters__1
                __tmp479375
                gxc#current-compile-gsc-options
                _%gsc-options477511%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp479373
                                                   (gxc#target-fixnum-bounds
                                                    _%target477506%_
                                                    _%opts477500%_)))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp479374
                                               gxc#current-compile-fixnum-bounds
                                               __tmp479373))))
                                         (__tmp479371
                                          (gxc#option-portable-fixnums?
                                           _%opts477500%_)))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp479372
                                      gx#current-portable-fixnums?
                                      __tmp479371)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp479370
                             gx#current-compilation-target
                             _%target477506%_)))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp479369
                    gxc#current-compile-invoke-gsc
                    _%invoke-gsc?477504%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp479368
           gxc#current-compile-output-dir
           _%outdir477502%_)))))
  (define gxc#compile-exe__0
    (lambda (_%srcpath477544%_)
      (let ((_%opts477546%_ '()))
        (gxc#compile-exe__% _%srcpath477544%_ _%opts477546%_))))
  (define gxc#compile-exe
    (lambda (_g479394_ #!optional (_g479395_ '#!missing-argument))
      (cond ((##eq? _g479395_ '#!missing-argument)
             (gxc#compile-exe__0 _g479394_))
            (else (gxc#compile-exe__% _g479394_ _g479395_)))))
  (define gxc#compile-executable-module
    (lambda (_%ctx477495%_ _%opts477496%_)
      (if (let ()
            (##fast-call pgetq__0 'full-program-optimization: _%opts477496%_))
          (gxc#compile-executable-module/full-program-optimization
           _%ctx477495%_
           _%opts477496%_)
          (gxc#compile-executable-module/separate
           _%ctx477495%_
           _%opts477496%_))))
  (define gxc#__module-build-options
    (lambda (_%modules477396%_)
      (let ((_%modules477405%_ _%modules477396%_))
        (letrec* ((_%system-options477417%_ (cons '"-ldl" (cons '"-lm" '()))))
          (let _%loop477421%_ ((_%rest477423%_ _%modules477405%_)
                               (_%cc477424%_ '())
                               (_%ld477425%_ _%system-options477417%_))
            (let* ((_%$%rest477426477434%_ _%rest477423%_)
                   (_%$%else477428477462%_
                    (lambda ()
                      (values (reverse _%cc477424%_)
                              (let* ((_%options477442%_ _%ld477425%_)
                                     (_%options477451%_
                                      (let ((_%val477446%_ _%options477442%_))
                                        (if (let ()
                                              (##fast-call
                                               list-of?__1
                                               true
                                               _%val477446%_))
                                            _%val477446%_
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (raise-contract-violation-error
                                                 '"contract violation"
                                                 'context:
                                                 'gerbil/compiler/driver
                                                 'contract:
                                                 '((lambda (val)
                                                     (and (true val)
                                                          (list-of? true val)))
                                                   val)
                                                 'value:
                                                 _%val477446%_))
                                              '#!void)))))
                                (gxc#__order-link-options
                                 _%options477451%_)))))
                   (_%$%K477430477483%_
                    (lambda (_%rest477465%_ _%scm477466%_)
                      (let ((_%path477468%_
                             (##string-append
                              (path-strip-extension _%scm477466%_)
                              '".ldd")))
                        (if (##file-exists? _%path477468%_)
                            (let ((_g479396_
                                   (##call-with-input-file
                                    _%path477468%_
                                    (lambda (_%port477470%_)
                                      (let ((_%libs477478%_
                                             (read _%port477470%_)))
                                        (values _%libs477478%_
                                                (read _%port477470%_)))))))
                              (begin
                                #!void
                                (let ((_%libs477480%_
                                       (##values-ref _g479396_ 0))
                                      (_%flags477481%_
                                       (##values-ref _g479396_ 1)))
                                  (let ((__tmp479398
                                         (if (eof-object? _%flags477481%_)
                                             _%cc477424%_
                                             (cons _%flags477481%_
                                                   (cons '"-cc-options"
                                                         _%cc477424%_))))
                                        (__tmp479397
                                         (append _%libs477480%_ _%ld477425%_)))
                                    (declare (not safe))
                                    (_%loop477421%_
                                     _%rest477465%_
                                     __tmp479398
                                     __tmp479397)))))
                            (let ()
                              (declare (not safe))
                              (_%loop477421%_
                               _%rest477465%_
                               _%cc477424%_
                               _%ld477425%_)))))))
              (if (pair? _%$%rest477426477434%_)
                  (let ((_%$%hd477431477486%_ (##car _%$%rest477426477434%_))
                        (_%$%tl477432477488%_ (##cdr _%$%rest477426477434%_)))
                    (let* ((_%scm477491%_ _%$%hd477431477486%_)
                           (_%rest477493%_ _%$%tl477432477488%_))
                      (declare (not safe))
                      (_%$%K477430477483%_ _%rest477493%_ _%scm477491%_)))
                  (let () (declare (not safe)) (_%$%else477428477462%_)))))))))
  (define gxc#module-build-options
    (lambda (_%modules477370%_)
      (let ((_%modules477384%_
             (let ((_%val477379%_ _%modules477370%_))
               (if (let () (##fast-call list-of?__1 true _%val477379%_))
                   _%val477379%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@433.29-433.36"
                        'contract:
                        '((lambda (val) (and (true val) (list-of? true val)))
                          val)
                        'value:
                        _%val477379%_))
                     '#!void)))))
        (gxc#__module-build-options _%modules477384%_))))
  (define gxc#module-link-options
    (lambda (_%modules477349%_)
      (let ((_g479399_
             (let* ((_%modules477351%_ _%modules477349%_)
                    (_%modules477360%_
                     (let ((_%val477355%_ _%modules477351%_))
                       (if (let ()
                             (##fast-call list-of?__1 true _%val477355%_))
                           _%val477355%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/compiler/driver
                                'contract:
                                '((lambda (val)
                                    (and (true val) (list-of? true val)))
                                  val)
                                'value:
                                _%val477355%_))
                             '#!void)))))
               (gxc#__module-build-options _%modules477360%_))))
        (begin
          #!void
          (let ((_%cc477367%_ (##values-ref _g479399_ 0))
                (_%ld477368%_ (##values-ref _g479399_ 1)))
            _%ld477368%_)))))
  (define gxc#__order-link-options
    (lambda (_%options477258%_)
      (let ((_%options477267%_ _%options477258%_))
        (if (let ((__tmp479400
                   (lambda (_%opt477279%_)
                     (let ((_%opt477292%_
                            (let ((_%val477289%_ _%opt477279%_))
                              (if (string? _%val477289%_)
                                  _%val477289%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (raise-contract-violation-error
                                       '"contract violation"
                                       'context:
                                       '"\"gerbil/compiler/driver.ss\"@464.25-464.28"
                                       'contract:
                                       '(string? val)
                                       'value:
                                       _%val477289%_))
                                    '#!void)))))
                       (or (##string-prefix? '"-l" _%opt477292%_)
                           (##string-prefix? '"-L" _%opt477292%_))))))
              (##fast-call andmap__0 __tmp479400 _%options477267%_))
            (let _%loop477307%_ ((_%rest477309%_ _%options477267%_)
                                 (_%dirs477310%_ '())
                                 (_%result477311%_ '()))
              (let* ((_%$%rest477312477320%_ _%rest477309%_)
                     (_%$%else477314477328%_
                      (lambda () (reverse _%result477311%_)))
                     (_%$%K477316477337%_
                      (lambda (_%rest477331%_ _%opt477332%_)
                        (if (string-prefix? '"-L" _%opt477332%_)
                            (if (member _%opt477332%_ _%dirs477310%_)
                                (let ()
                                  (declare (not safe))
                                  (_%loop477307%_
                                   _%rest477331%_
                                   _%dirs477310%_
                                   _%result477311%_))
                                (let ((__tmp479402
                                       (cons _%opt477332%_ _%dirs477310%_))
                                      (__tmp479401
                                       (cons _%opt477332%_ _%result477311%_)))
                                  (declare (not safe))
                                  (_%loop477307%_
                                   _%rest477331%_
                                   __tmp479402
                                   __tmp479401)))
                            (if (member _%opt477332%_ _%rest477331%_)
                                (let ()
                                  (declare (not safe))
                                  (_%loop477307%_
                                   _%rest477331%_
                                   _%dirs477310%_
                                   _%result477311%_))
                                (let ((__tmp479403
                                       (cons _%opt477332%_ _%result477311%_)))
                                  (declare (not safe))
                                  (_%loop477307%_
                                   _%rest477331%_
                                   _%dirs477310%_
                                   __tmp479403)))))))
                (if (pair? _%$%rest477312477320%_)
                    (let ((_%$%hd477317477340%_ (##car _%$%rest477312477320%_))
                          (_%$%tl477318477342%_
                           (##cdr _%$%rest477312477320%_)))
                      (let* ((_%opt477345%_ _%$%hd477317477340%_)
                             (_%rest477347%_ _%$%tl477318477342%_))
                        (declare (not safe))
                        (_%$%K477316477337%_ _%rest477347%_ _%opt477345%_)))
                    (let () (declare (not safe)) (_%$%else477314477328%_)))))
            _%options477267%_))))
  (define gxc#order-link-options
    (lambda (_%options477232%_)
      (let ((_%options477246%_
             (let ((_%val477241%_ _%options477232%_))
               (if (let () (##fast-call list-of?__1 true _%val477241%_))
                   _%val477241%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/driver.ss\"@460.27-460.34"
                        'contract:
                        '((lambda (val) (and (true val) (list-of? true val)))
                          val)
                        'value:
                        _%val477241%_))
                     '#!void)))))
        (gxc#__order-link-options _%options477246%_))))
  (define gxc#object-file-lock-command
    (let ((__tmp479404
           (lambda ()
             (if (zero? (##shell-command '"command -v flock >/dev/null 2>&1"))
                 '("flock")
                 (if (zero? (##shell-command
                             '"command -v lockf >/dev/null 2>&1"))
                     '("lockf" "-k")
                     (let ()
                       (declare (not safe))
                       (gxc#raise-compile-error
                        '"Object compilation requires flock or lockf on PATH"
                        '#f)))))))
      (##fast-call make-atomic-promise __tmp479404)))
  (define gxc#make-atomic-temp-path
    (lambda (_%target477226%_)
      (##string-append
       (path-strip-extension _%target477226%_)
       '".tmp."
       (number->string (##os-getpid))
       '"."
       (##symbol->string (##gensym))
       (path-extension _%target477226%_))))
  (define gxc#invoke-with-object-file-lock
    (lambda (_%lock-path477217%_
             _%target477218%_
             _%source477219%_
             _%program477220%_
             _%arguments477221%_)
      (let ((_%command477223%_ (force gxc#object-file-lock-command))
            (_%tmp477224%_ (gxc#make-atomic-temp-path _%target477218%_)))
        (gxc#invoke__%
         '#f
         absent-value
         absent-value
         (##car _%command477223%_)
         (append (##cdr _%command477223%_)
                 (cons _%lock-path477217%_
                       (cons '"/bin/sh"
                             (cons '"-c"
                                   (cons '"src=$1; dst=$2; tmp=$3; shift 3\n        [ ! -f \"$dst\" ] || [ \"$src\" -nt \"$dst\" ] || exit 0\n        trap 'rm -f \"$tmp\"' EXIT\n        \"$@\" && mv -f \"$tmp\" \"$dst\""
                                         (cons '"sh"
                                               (cons _%source477219%_
                                                     (cons _%target477218%_
                                                           (cons _%tmp477224%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%program477220%_
                               (_%arguments477221%_
                                _%tmp477224%_)))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gxc#writable-lock-path?
    (lambda (_%lock-path477188%_)
      (let* ((_%handler477202%_ (lambda (_%_477196%_) '#f))
             (_%thunk477210%_
              (lambda ()
                (let ((_%dir477206%_ (path-directory _%lock-path477188%_)))
                  (if (##fxzero?
                       (##fxand (##file-info-mode (##file-info _%dir477206%_))
                                '146))
                      '#f
                      (let ((_%port477208%_
                             (open-output-file
                              (cons 'path:
                                    (cons _%lock-path477188%_
                                          (cons 'append:
                                                (cons '#t
                                                      (cons 'create:
                                                            (cons 'maybe
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                        (close-output-port _%port477208%_)
                        '#t))))))
        (##fast-call __with-catch _%handler477202%_ _%thunk477210%_))))
  (define gxc#__delete-exe-stub-files
    (lambda (_%output-scm477156%_ _%keep-scm?477157%_ _%files477158%_)
      (let* ((_%output-scm477167%_ _%output-scm477156%_)
             (_%files477172%_ _%files477158%_))
        (for-each
         (lambda (_%file477182%_)
           (if (file-exists? _%file477182%_)
               (delete-file _%file477182%_)
               '#!void))
         _%files477172%_)
        (if _%keep-scm?477157%_
            '#!void
            (##delete-file _%output-scm477167%_)))))
  (define gxc#delete-exe-stub-files
    (lambda (_%output-scm477122%_ _%keep-scm?477123%_ _%files477124%_)
      (let* ((_%output-scm477136%_
              (let ((_%val477133%_ _%output-scm477122%_))
                (if (string? _%val477133%_)
                    _%val477133%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/driver.ss\"@524.30-524.40"
                         'contract:
                         '(string? val)
                         'value:
                         _%val477133%_))
                      '#!void))))
             (_%files477146%_
              (let ((_%val477141%_ _%files477124%_))
                (if (let () (##fast-call list-of?__1 true _%val477141%_))
                    _%val477141%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/driver.ss\"@524.63-524.68"
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val477141%_))
                      '#!void)))))
        (gxc#__delete-exe-stub-files
         _%output-scm477136%_
         _%keep-scm?477123%_
         _%files477146%_))))
  (define gxc#compile-executable-module/separate
    (lambda (_%ctx476896%_ _%opts476897%_)
      (letrec ((_%generate-stub476899%_
                (lambda (_%builtin-modules477118%_)
                  (let ((_%mod-main477120%_
                         (gxc#find-runtime-symbol _%ctx476896%_ 'main)))
                    (##write (list 'define
                                   'builtin-modules
                                   (list 'quote _%builtin-modules477118%_)))
                    (##write (list 'define
                                   '(gerbil-main)
                                   (cons 'with-unwind-protect
                                         (cons (list 'lambda
                                                     '()
                                                     '(gerbil-runtime-init!
                                                       builtin-modules)
                                                     (cons 'apply
                                                           (cons _%mod-main477120%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '((cdr (command-line))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '((lambda ()
                                                   (with-catch
                                                    void
                                                    (lambda ()
                                                      (force-output
                                                       (current-output-port))))
                                                   (with-catch
                                                    void
                                                    (lambda ()
                                                      (force-output
                                                       (current-error-port))))))))))
                    (##write '(gerbil-main))
                    (newline))))
               (_%replace-extension476900%_
                (lambda (_%path477115%_ _%ext477116%_)
                  (string-append
                   (path-strip-extension _%path477115%_)
                   _%ext477116%_)))
               (_%replace-extension-with-c476901%_
                (lambda (_%path477113%_)
                  (let ()
                    (declare (not safe))
                    (_%replace-extension476900%_ _%path477113%_ '".c"))))
               (_%replace-extension-with-object476902%_
                (lambda (_%path477111%_)
                  (let ()
                    (declare (not safe))
                    (_%replace-extension476900%_
                     _%path477111%_
                     gxc#compiler-obj-suffix))))
               (_%compile-stub476903%_
                (lambda (_%output-scm476910%_ _%output-bin476911%_)
                  (let* ((_%keep-scm?476913%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-keep-scm)))
                         (_%gerbil-home476915%_
                          (##getenv
                           '"GERBIL_BUILD_PREFIX"
                           (let () (##fast-call gerbil-home))))
                         (_%gerbil-libdir476917%_
                          (path-expand '"lib" _%gerbil-home476915%_))
                         (_%gerbil-staticdir476919%_
                          (path-expand '"static" _%gerbil-libdir476917%_))
                         (_%modules476921%_
                          (gxc#resolve-link-modules
                           _%ctx476896%_
                           _%gerbil-libdir476917%_
                           '#t))
                         (_%link-modules476923%_
                          (let ()
                            (##fast-call filter-map__0 cdr _%modules476921%_)))
                         (_%output-bin476925%_
                          (path-expand _%output-bin476911%_))
                         (_%output-scm476927%_
                          (path-expand _%output-scm476910%_))
                         (_%output-c476929%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-c476901%_
                             _%output-scm476927%_)))
                         (_%output-o476931%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension-with-object476902%_
                             _%output-scm476927%_)))
                         (_%output_-c476933%_
                          (let ()
                            (declare (not safe))
                            (_%replace-extension476900%_
                             _%output-scm476927%_
                             '"_.c")))
                         (_%output_-o476935%_
                          (let ((__tmp479405
                                 (##string-append
                                  '"_"
                                  gxc#compiler-obj-suffix)))
                            (declare (not safe))
                            (_%replace-extension476900%_
                             _%output-scm476927%_
                             __tmp479405)))
                         (_%gsc-link-opts476937%_ (gxc#gsc-link-options__0))
                         (_%gambit-sharp476939%_
                          (path-expand
                           '"lib/_gambit#.scm"
                           _%gerbil-home476915%_))
                         (_%include-gambit-sharp476941%_
                          (gxc#include-source _%gambit-sharp476939%_))
                         (_%gsc-gx-macros476945%_
                          (let ((_%base476943%_
                                 (cons '"-e"
                                       (cons _%include-gambit-sharp476941%_
                                             (cons '"-e"
                                                   (cons '"(define-cond-expand-feature|gerbil-separate-compilation|)"
                                                         '()))))))
                            (if (let () (##fast-call gerbil-runtime-smp?))
                                (cons '"-e"
                                      (cons '"(define-cond-expand-feature|enable-smp|)"
                                            _%base476943%_))
                                _%base476943%_)))
                         (_%gsc-c-opts476947%_
                          (append _%gsc-link-opts476937%_
                                  _%gsc-gx-macros476945%_))
                         (_%gsc-cc-opts476949%_
                          (gxc#gsc-cc-options__%__0 '#f '#f))
                         (_%gsc-static-opts476951%_
                          (gxc#gsc-static-include-options
                           _%gerbil-staticdir476919%_))
                         (_%output-ld-opts476953%_ (gxc#gcc-ld-options))
                         (_%configured-ld-opts476955%_
                          (gxc#gerbil-configured-ld-options__0))
                         (_%rpath476957%_
                          (gxc#gerbil-rpath _%gerbil-libdir476917%_))
                         (_%builtin-modules476959%_
                          (map car _%modules476921%_)))
                    (letrec ((_%compile-stub-obj476962%_
                              (lambda (_%c-path477109%_)
                                (gxc#invoke__%
                                 '#f
                                 absent-value
                                 absent-value
                                 (gxc#gerbil-gsc)
                                 (cons '"-obj"
                                       (append _%gsc-cc-opts476949%_
                                               (append _%gsc-static-opts476951%_
                                                       (cons _%c-path477109%_
                                                             '()))))))))
                      (let ((__tmp479406
                             (lambda ()
                               (let ((__tmp479407
                                      (path-directory _%output-bin476925%_)))
                                 (##fast-call
                                  create-directory*__0
                                  __tmp479407)))))
                        (##fast-call with-lock gxc#+driver-mutex+ __tmp479406))
                      (gxc#with-output-to-scheme-file
                       _%output-scm476927%_
                       (lambda ()
                         (let ()
                           (declare (not safe))
                           (_%generate-stub476899%_
                            _%builtin-modules476959%_))))
                      (if (let ()
                            (declare (not safe))
                            (gxc#current-compile-invoke-gsc))
                          (let ((_%compile-it477107%_
                                 (lambda ()
                                   (let ((_%private476967%_ '#f))
                                     (letrec ((_%ensure-private!476999%_
                                               (lambda ()
                                                 (if _%private476967%_
                                                     '#!void
                                                     (set! _%private476967%_
                                                           (create-temporary-directory
                                                            (cons 'path:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (##string-append
                                 _%output-scm476927%_
                                 '".objects")
                                (cons 'permissions: (cons '448 '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%private476967%_))
                                              (_%prepare-module477000%_
                                               (lambda (_%scm477049%_)
                                                 (let* ((_%c477051%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%replace-extension-with-c476901%_
                                                            _%scm477049%_)))
                                                        (_%o477053%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%replace-extension-with-object476902%_
                                                            _%scm477049%_)))
                                                        (_%lock477055%_
                                                         (##string-append
                                                          _%o477053%_
                                                          '".lock"))
                                                        (_%ref477057%_
                                                         (path-strip-directory
                                                          (path-strip-extension
                                                           _%scm477049%_))))
                                                   (letrec ((_%compile-c477060%_
                                                             (lambda (_%output477104%_)
                                                               (cons '"-c"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons '"-o"
                                   (cons _%output477104%_
                                         (cons '"-module-ref"
                                               (cons _%ref477057%_
                                                     (cons '"-linker-name"
                                                           (cons _%ref477057%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (append _%gsc-c-opts476947%_
                                 (cons _%scm477049%_ '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    (_%compile-object477061%_
                     (lambda (_%input477075%_ _%output477076%_)
                       (let ((_g479408_
                              (let* ((_%modules477078%_
                                      (cons _%scm477049%_ '()))
                                     (_%modules477087%_ _%modules477078%_))
                                (gxc#__module-build-options
                                 _%modules477087%_))))
                         (begin
                           #!void
                           (let ((_%cc477101%_ (##values-ref _g479408_ 0))
                                 (_%_477102%_ (##values-ref _g479408_ 1)))
                             (cons '"-obj"
                                   (cons '"-o"
                                         (cons _%output477076%_
                                               (append _%cc477101%_
                                                       (append _%gsc-cc-opts476949%_
                                                               (append _%gsc-static-opts476951%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons _%input477075%_ '())))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (and (##file-exists?
                                                               _%c477051%_)
                                                              (##file-exists?
                                                               _%o477053%_)
                                                              (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##fast-call
                             file-newer?
                             _%scm477049%_
                             _%c477051%_))
                          '#f
                          (not (let ()
                                 (##fast-call
                                  __file-newer?
                                  _%c477051%_
                                  _%o477053%_)))))
                 (cons _%scm477049%_ (cons _%c477051%_ (cons _%o477053%_ '())))
                 (if (gxc#writable-lock-path? _%lock477055%_)
                     (let ()
                       (gxc#invoke-with-object-file-lock
                        _%lock477055%_
                        _%c477051%_
                        _%scm477049%_
                        (gxc#gerbil-gsc)
                        _%compile-c477060%_)
                       (gxc#invoke-with-object-file-lock
                        _%lock477055%_
                        _%o477053%_
                        _%c477051%_
                        (gxc#gerbil-gsc)
                        (lambda (_%$%g477064477066%_)
                          (let ()
                            (declare (not safe))
                            (_%compile-object477061%_
                             _%c477051%_
                             _%$%g477064477066%_))))
                       (cons _%scm477049%_
                             (cons _%c477051%_ (cons _%o477053%_ '()))))
                     (let* ((_%tmp477070%_
                             (path-expand
                              (path-strip-directory _%c477051%_)
                              (let ()
                                (declare (not safe))
                                (_%ensure-private!476999%_))))
                            (_%obj477072%_
                             (let ()
                               (declare (not safe))
                               (_%replace-extension-with-object476902%_
                                _%tmp477070%_))))
                       (gxc#invoke__%
                        '#f
                        absent-value
                        absent-value
                        (gxc#gerbil-gsc)
                        (let ()
                          (declare (not safe))
                          (_%compile-c477060%_ _%tmp477070%_)))
                       (gxc#invoke__%
                        '#f
                        absent-value
                        absent-value
                        (gxc#gerbil-gsc)
                        (let ()
                          (declare (not safe))
                          (_%compile-object477061%_
                           _%tmp477070%_
                           _%obj477072%_)))
                       (cons _%scm477049%_
                             (cons _%tmp477070%_
                                   (cons _%obj477072%_ '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ((__tmp479410
                                              (lambda ()
                                                (let* ((_%resolved477003%_
                                                        (map _%prepare-module477000%_
                                                             _%link-modules476923%_))
                                                       (_%all-scm477005%_
                                                        (map car
                                                             _%resolved477003%_))
                                                       (_%all-c477007%_
                                                        (map cadr
                                                             _%resolved477003%_))
                                                       (_%all-o477009%_
                                                        (map caddr
                                                             _%resolved477003%_)))
                                                  (gxc#invoke__%
                                                   '#f
                                                   absent-value
                                                   absent-value
                                                   (gxc#gerbil-gsc)
                                                   (cons '"-link"
                                                         (append _%gsc-link-opts476937%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (append _%all-c477007%_
                                 (cons _%output-scm476927%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (for-each
                                                   _%compile-stub-obj476962%_
                                                   (cons _%output-c476929%_
                                                         (cons _%output_-c476933%_
                                                               '())))
                                                  (gxc#invoke__%
                                                   '#f
                                                   absent-value
                                                   absent-value
                                                   (gxc#gerbil-gcc)
                                                   (cons '"-w"
                                                         (cons '"-o"
                                                               (cons _%output-bin476925%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (append _%all-o477009%_
                                     (cons _%output-o476931%_
                                           (cons _%output_-o476935%_
                                                 (append _%output-ld-opts476953%_
                                                         (append _%configured-ld-opts476955%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (append (if (gxc#gerbil-enable-shared?)
                                     (cons _%rpath476957%_ '())
                                     '())
                                 (cons '"-L"
                                       (cons _%gerbil-libdir476917%_
                                             (cons '"-lgambit"
                                                   (gxc#module-link-options
                                                    _%all-scm477005%_))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (for-each
                                                   delete-file
                                                   (cons _%output-c476929%_
                                                         (cons _%output_-c476933%_
                                                               (cons _%output-o476931%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%output_-o476935%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%output-scm477012%_
                                                          _%output-scm476927%_)
                                                         (_%keep-scm?477015%_
                                                          _%keep-scm?476913%_)
                                                         (_%files477018%_ '())
                                                         (_%output-scm477025%_
                                                          (let ((_%val477022%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%output-scm477012%_))
                    _%val477022%_))
                 (_%files477044%_ _%files477018%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (gxc#__delete-exe-stub-files
                                                     _%output-scm477025%_
                                                     _%keep-scm?477015%_
                                                     _%files477044%_)))))
                                             (__tmp479409
                                              (lambda ()
                                                (if (and _%private476967%_
                                                         (file-exists?
                                                          _%private476967%_))
                                                    (gxc#delete-directory*
                                                     _%private476967%_)
                                                    '#!void))))
                                         (##fast-call
                                          with-unwind-protect
                                          __tmp479410
                                          __tmp479409)))))))
                            (if (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-parallel))
                                (let ()
                                  (##fast-call
                                   gxc#add-compile-job!__0
                                   _%compile-it477107%_))
                                (let ()
                                  (declare (not safe))
                                  (_%compile-it477107%_))))
                          '#!void))))))
        (let* ((_%output-bin476905%_
                (gxc#compile-exe-output-file _%ctx476896%_ _%opts476897%_))
               (_%output-scm476907%_
                (string-append _%output-bin476905%_ '"__exe.scm")))
          (declare (not safe))
          (_%compile-stub476903%_
           _%output-scm476907%_
           _%output-bin476905%_)))))
  (define gxc#compile-executable-module/full-program-optimization
    (lambda (_%ctx476660%_ _%opts476661%_)
      (letrec ((_%reset-declare476663%_
                (lambda ()
                  '(declare
                     (gambit-scheme)
                     (block)
                     (core)
                     (inline)
                     (inline-primitives)
                     (inlining-limit 350)
                     (constant-fold)
                     (lambda-lift)
                     (standard-bindings)
                     (extended-bindings)
                     (run-time-bindings)
                     (safe)
                     (interrupts-enabled)
                     (proper-tail-calls)
                     (not generative-lambda)
                     (optimize-dead-local-variables)
                     (optimize-dead-definitions)
                     (generic)
                     (mostly-fixnum-flonum))))
               (_%generate-stub476664%_
                (lambda (_%deps476887%_)
                  (let ((_%mod-main476889%_
                         (gxc#find-runtime-symbol _%ctx476660%_ 'main))
                        (_%reset-decl476890%_
                         (let ()
                           (declare (not safe))
                           (_%reset-declare476663%_)))
                        (_%user-decl476891%_
                         (let ()
                           (declare (not safe))
                           (_%user-declare476665%_))))
                    (for-each
                     (lambda (_%dep476893%_)
                       (##write '(##namespace ("")))
                       (newline)
                       (##write _%reset-decl476890%_)
                       (newline)
                       (if _%user-decl476891%_
                           (begin (##write _%user-decl476891%_) (newline))
                           '#!void)
                       (##write (list 'include _%dep476893%_))
                       (newline))
                     _%deps476887%_)
                    (##write (list 'define
                                   '(gerbil-main)
                                   '(gerbil-runtime-init! '())
                                   (cons 'apply
                                         (cons _%mod-main476889%_
                                               '((cdr (command-line)))))))
                    (##write '(gerbil-main))
                    (newline))))
               (_%user-declare476665%_
                (lambda ()
                  (let* ((_%gsc-opts476792%_
                          (let ()
                            (##fast-call
                             pgetq__0
                             'gsc-options:
                             _%opts476661%_)))
                         (_%gsc-prelude476794%_
                          (if _%gsc-opts476792%_
                              (member '"-prelude" _%gsc-opts476792%_)
                              '#f))
                         (_%gsc-prelude476796%_
                          (if _%gsc-prelude476794%_
                              (read (open-input-string
                                     (cadr _%gsc-prelude476794%_)))
                              '#f)))
                    (let _%lp476799%_ ((_%rest476801%_
                                        (cons _%gsc-prelude476796%_ '()))
                                       (_%user-decls476802%_ '()))
                      (let* ((_%$%rest476803476811%_ _%rest476801%_)
                             (_%$%else476805476819%_
                              (lambda ()
                                (if (null? _%user-decls476802%_)
                                    '#f
                                    (cons 'declare
                                          (reverse _%user-decls476802%_)))))
                             (_%$%K476807476875%_
                              (lambda (_%rest476822%_ _%expr476823%_)
                                (let* ((_%$%expr476824476836%_ _%expr476823%_)
                                       (_%$%else476827476844%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (_%lp476799%_
                                             _%rest476822%_
                                             _%user-decls476802%_)))))
                                  (let ((_%$%K476832476865%_
                                         (lambda (_%decls476863%_)
                                           (let ((__tmp479411
                                                  (let ()
                                                    (##fast-call
                                                     foldl__0
                                                     cons
                                                     _%user-decls476802%_
                                                     _%decls476863%_))))
                                             (declare (not safe))
                                             (_%lp476799%_
                                              _%rest476822%_
                                              __tmp479411))))
                                        (_%$%K476829476850%_
                                         (lambda (_%exprs476848%_)
                                           (let ((__tmp479412
                                                  (append _%exprs476848%_
                                                          _%rest476822%_)))
                                             (declare (not safe))
                                             (_%lp476799%_
                                              __tmp479412
                                              _%user-decls476802%_)))))
                                    (if (pair? _%$%expr476824476836%_)
                                        (let ((_%$%tl476834476870%_
                                               (##cdr _%$%expr476824476836%_))
                                              (_%$%hd476833476868%_
                                               (##car _%$%expr476824476836%_)))
                                          (if (##eq? _%$%hd476833476868%_
                                                     'declare)
                                              (let ((_%decls476873%_
                                                     _%$%tl476834476870%_))
                                                (declare (not safe))
                                                (_%$%K476832476865%_
                                                 _%decls476873%_))
                                              (if (##eq? _%$%hd476833476868%_
                                                         'begin)
                                                  (let ((_%exprs476858%_
                                                         _%$%tl476834476870%_))
                                                    (declare (not safe))
                                                    (_%$%K476829476850%_
                                                     _%exprs476858%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else476827476844%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else476827476844%_))))))))
                        (if (pair? _%$%rest476803476811%_)
                            (let ((_%$%hd476808476878%_
                                   (##car _%$%rest476803476811%_))
                                  (_%$%tl476809476880%_
                                   (##cdr _%$%rest476803476811%_)))
                              (let* ((_%expr476883%_ _%$%hd476808476878%_)
                                     (_%rest476885%_ _%$%tl476809476880%_))
                                (declare (not safe))
                                (_%$%K476807476875%_
                                 _%rest476885%_
                                 _%expr476883%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else476805476819%_))))))))
               (_%compile-stub476666%_
                (lambda (_%output-scm476673%_ _%output-bin476674%_)
                  (let* ((_%keep-scm?476676%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-keep-scm)))
                         (_%gerbil-home476678%_
                          (##getenv
                           '"GERBIL_BUILD_PREFIX"
                           (let () (##fast-call gerbil-home))))
                         (_%gerbil-libdir476680%_
                          (path-expand '"lib" _%gerbil-home476678%_))
                         (_%sources476682%_
                          (let ((__tmp479413
                                 (gxc#resolve-link-modules
                                  _%ctx476660%_
                                  _%gerbil-libdir476680%_
                                  '#f)))
                            (##fast-call filter-map__0 cdr __tmp479413)))
                         (_%gambit-sharp476684%_
                          (path-expand
                           '"lib/_gambit#.scm"
                           _%gerbil-home476678%_))
                         (_%include-gambit-sharp476686%_
                          (gxc#include-source _%gambit-sharp476684%_))
                         (_%output-base476688%_
                          (##string-append
                           (path-strip-extension _%output-scm476673%_)))
                         (_%output-c476690%_
                          (##string-append _%output-base476688%_ '".c"))
                         (_%output-o476692%_
                          (##string-append
                           _%output-base476688%_
                           gxc#compiler-obj-suffix))
                         (_%output-c_476694%_
                          (##string-append _%output-base476688%_ '"_.c"))
                         (_%output-o_476696%_
                          (##string-append
                           _%output-base476688%_
                           (##string-append '"_" gxc#compiler-obj-suffix)))
                         (_%gsc-link-opts476698%_ (gxc#gsc-link-options__0))
                         (_%gsc-cc-opts476700%_
                          (gxc#gsc-cc-options__%__0 '#f '#t))
                         (_%gsc-static-opts476702%_
                          (gxc#gsc-static-include-options
                           (path-expand '"static" _%gerbil-libdir476680%_)))
                         (_%output-ld-opts476704%_ (gxc#gcc-ld-options))
                         (_%configured-ld-opts476706%_
                          (gxc#gerbil-configured-ld-options__0))
                         (_%gsc-gx-macros476708%_
                          (if (let () (##fast-call gerbil-runtime-smp?))
                              (cons '"-e"
                                    (cons '"(define-cond-expand-feature|enable-smp|)"
                                          (cons '"-e"
                                                (cons _%include-gambit-sharp476686%_
                                                      '()))))
                              (cons '"-e"
                                    (cons _%include-gambit-sharp476686%_
                                          '()))))
                         (_%gsc-link-opts476710%_
                          (append _%gsc-link-opts476698%_
                                  _%gsc-gx-macros476708%_))
                         (_%rpath476712%_
                          (gxc#gerbil-rpath _%gerbil-libdir476680%_)))
                    (let ((__tmp479414
                           (lambda ()
                             (let ((__tmp479415
                                    (path-directory _%output-bin476674%_)))
                               (##fast-call
                                create-directory*__0
                                __tmp479415)))))
                      (##fast-call with-lock gxc#+driver-mutex+ __tmp479414))
                    (gxc#with-output-to-scheme-file
                     _%output-scm476673%_
                     (lambda ()
                       (let ()
                         (declare (not safe))
                         (_%generate-stub476664%_ _%sources476682%_))))
                    (if (let ()
                          (declare (not safe))
                          (gxc#current-compile-invoke-gsc))
                        (let ((_%compile-it476789%_
                               (lambda ()
                                 (gxc#invoke__%
                                  '#f
                                  absent-value
                                  absent-value
                                  (gxc#gerbil-gsc)
                                  (cons '"-link"
                                        (cons '"-o"
                                              (cons _%output-c_476694%_
                                                    (append _%gsc-link-opts476710%_
                                                            (cons _%output-scm476673%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ((_g479416_
                                        (let* ((_%modules476718%_
                                                _%sources476682%_)
                                               (_%modules476727%_
                                                (let ((_%val476722%_
                                                       _%modules476718%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         list-of?__1
                                                         true
                                                         _%val476722%_))
                                                      _%val476722%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (raise-contract-violation-error
                                                           '"contract violation"
                                                           'context:
                                                           'gerbil/compiler/driver
                                                           'contract:
                                                           '((lambda (val)
                                                               (and (true val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (list-of? true val)))
                     val)
                   'value:
                   _%val476722%_))
                '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (gxc#__module-build-options
                                           _%modules476727%_))))
                                   (begin
                                     #!void
                                     (let ((_%cc476757%_
                                            (##values-ref _g479416_ 0))
                                           (_%ld476758%_
                                            (##values-ref _g479416_ 1)))
                                       (begin
                                         (gxc#invoke__%
                                          '#f
                                          absent-value
                                          absent-value
                                          (gxc#gerbil-gsc)
                                          (cons '"-obj"
                                                (append _%cc476757%_
                                                        (append _%gsc-cc-opts476700%_
                                                                (append _%gsc-static-opts476702%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons _%output-c476690%_
                                      (cons _%output-c_476694%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (gxc#invoke__%
                                          '#f
                                          absent-value
                                          absent-value
                                          (gxc#gerbil-gcc)
                                          (cons '"-w"
                                                (cons '"-o"
                                                      (cons _%output-bin476674%_
                                                            (cons _%output-o476692%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%output-o_476696%_
                                (append _%output-ld-opts476704%_
                                        (append _%configured-ld-opts476706%_
                                                (append (if (gxc#gerbil-enable-shared?)
                                                            (cons _%rpath476712%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())
                    '())
                (cons '"-L"
                      (cons _%gerbil-libdir476680%_
                            (cons '"-lgambit" _%ld476758%_))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let* ((_%output-scm476760%_
                                         _%output-scm476673%_)
                                        (_%keep-scm?476763%_
                                         _%keep-scm?476676%_)
                                        (_%files476766%_
                                         (cons _%output-c476690%_
                                               (cons _%output-c_476694%_
                                                     (cons _%output-o476692%_
                                                           (cons _%output-o_476696%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (_%output-scm476773%_
                                         (let ((_%val476770%_
                                                _%output-scm476760%_))
                                           (if (string? _%val476770%_)
                                               _%val476770%_
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (raise-contract-violation-error
                                                    '"contract violation"
                                                    'context:
                                                    'gerbil/compiler/driver
                                                    'contract:
                                                    '(string? val)
                                                    'value:
                                                    _%val476770%_))
                                                 '#!void))))
                                        (_%files476785%_ _%files476766%_))
                                   (gxc#__delete-exe-stub-files
                                    _%output-scm476773%_
                                    _%keep-scm?476763%_
                                    _%files476785%_)))))
                          (if (let ()
                                (declare (not safe))
                                (gxc#current-compile-parallel))
                              (let ()
                                (##fast-call
                                 gxc#add-compile-job!__0
                                 _%compile-it476789%_))
                              (let ()
                                (declare (not safe))
                                (_%compile-it476789%_))))
                        '#!void)))))
        (let* ((_%output-bin476668%_
                (gxc#compile-exe-output-file _%ctx476660%_ _%opts476661%_))
               (_%output-scm476670%_
                (string-append _%output-bin476668%_ '"__exe.scm")))
          (declare (not safe))
          (_%compile-stub476666%_
           _%output-scm476670%_
           _%output-bin476668%_)))))
  (define gxc#find-export-binding
    (lambda (_%ctx476609%_ _%id476610%_)
      (let ((_%$e476656%_
             (let ((__tmp479418
                    (lambda (_%$%e476611476613%_)
                      (let* ((_%$%$%e476611476615476625%_ _%$%e476611476613%_)
                             (_%$%else476617476633%_ (lambda () '#f))
                             (_%$%K476619476637%_ (lambda () '#t)))
                        (if (##structure-direct-instance-of?
                             _%$%$%e476611476615476625%_
                             'gx#module-export::t)
                            (let* ((_%$%e476620476640%_
                                    (##unchecked-structure-ref
                                     _%$%$%e476611476615476625%_
                                     '1
                                     '#f
                                     '#f))
                                   (_%$%e476621476643%_
                                    (##unchecked-structure-ref
                                     _%$%$%e476611476615476625%_
                                     '2
                                     '#f
                                     '#f))
                                   (_%$%e476622476646%_
                                    (##unchecked-structure-ref
                                     _%$%$%e476611476615476625%_
                                     '3
                                     '#f
                                     '#f)))
                              (if (##eq? _%$%e476622476646%_ '0)
                                  (let ((_%$%e476623476649%_
                                         (##unchecked-structure-ref
                                          _%$%$%e476611476615476625%_
                                          '4
                                          '#f
                                          '#f)))
                                    (if (eq? _%$%e476623476649%_ _%id476610%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K476619476637%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else476617476633%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else476617476633%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%else476617476633%_))))))
                   (__tmp479417
                    (##structure-ref
                     _%ctx476609%_
                     '9
                     gx#module-context::t
                     '#f)))
               (##fast-call find __tmp479418 __tmp479417))))
        (if _%$e476656%_
            (let () (##fast-call gx#core-resolve-module-export _%$e476656%_))
            '#f))))
  (define gxc#find-runtime-symbol
    (lambda (_%ctx476600%_ _%id476601%_)
      (let ((_%$e476603%_
             (gxc#find-export-binding _%ctx476600%_ _%id476601%_)))
        (if _%$e476603%_
            (let ((_%bind476606%_ _%$e476603%_))
              (if (##structure-instance-of?
                   _%bind476606%_
                   'gx#runtime-binding::t)
                  '#!void
                  (let ()
                    (declare (not safe))
                    (gxc#raise-compile-error
                     '"export is not a runtime binding"
                     _%id476601%_)))
              (##unchecked-structure-ref _%bind476606%_ '1 '#f '#f))
            (let ((__tmp479419
                   (##structure-ref
                    _%ctx476600%_
                    '1
                    gx#expander-context::t
                    '#f)))
              (declare (not safe))
              (gxc#raise-compile-error
               '"module does not export symbol"
               __tmp479419
               _%id476601%_))))))
  (define gxc#static-module-search-path
    (lambda (_%staticdir476573%_)
      (let* ((_%dirs476575%_ (let () (##fast-call load-path)))
             (_%dirs476581%_
              (let ((_%user-libpath476577%_ (##getenv '"GERBIL_PATH" '#f)))
                (if _%user-libpath476577%_
                    (let ((_%user-libpath476579%_
                           (path-expand '"lib" _%user-libpath476577%_)))
                      (if (member _%user-libpath476579%_ _%dirs476575%_)
                          _%dirs476575%_
                          (cons _%user-libpath476579%_ _%dirs476575%_)))
                    _%dirs476575%_)))
             (_%dirs476591%_
              (let ((_%$e476583%_
                     (let ()
                       (declare (not safe))
                       (gxc#current-compile-output-dir))))
                (if _%$e476583%_
                    (cons _%$e476583%_ _%dirs476581%_)
                    _%dirs476581%_)))
             (_%dirs476597%_
              (map (lambda (_%$%g476592476594%_)
                     (path-expand '"static" _%$%g476592476594%_))
                   _%dirs476591%_)))
        (if (member _%staticdir476573%_ _%dirs476597%_)
            _%dirs476597%_
            (append _%dirs476597%_ (cons _%staticdir476573%_ '()))))))
  (define gxc#resolve-link-modules
    (lambda (_%ctx476375%_ _%libdir476376%_ _%separate?476377%_)
      (letrec* ((_%staticdir476379%_ (path-expand '"static" _%libdir476376%_))
                (_%dirs476382%_
                 (gxc#static-module-search-path _%staticdir476379%_))
                (_%seen476383%_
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
                (_%result476384%_ '())
                (_%check-origin476385%_
                 (lambda (_%id476558%_ _%selected476559%_ _%installed476560%_)
                   (letrec ((_%same-file?476562%_
                             (lambda ()
                               (if (file-exists? _%installed476560%_)
                                   (equal? (path-normalize _%selected476559%_)
                                           (path-normalize
                                            _%installed476560%_))
                                   '#f))))
                     (if (equal? _%selected476559%_ _%installed476560%_)
                         '#!void
                         (if (or (equal? _%id476558%_ '"gerbil")
                                 (string-prefix? '"gerbil/" _%id476558%_))
                             (if (let ()
                                   (declare (not safe))
                                   (_%same-file?476562%_))
                                 '#!void
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"the :gerbil namespace is reserved"
                                    _%id476558%_
                                    _%selected476559%_
                                    _%installed476560%_)))
                             (if (or (equal? _%id476558%_ '"std")
                                     (string-prefix? '"std/" _%id476558%_))
                                 (if (and (file-exists? _%installed476560%_)
                                          (not (let ()
                                                 (declare (not safe))
                                                 (_%same-file?476562%_))))
                                     (let ()
                                       (declare (not safe))
                                       (gxc#raise-compile-error
                                        '"cannot replace an installed :std module"
                                        _%id476558%_
                                        _%selected476559%_
                                        _%installed476560%_))
                                     '#!void)
                                 '#!void))))))
                (_%resolve476386%_
                 (lambda (_%id476515%_)
                   (let ((_%file476517%_
                          (##string-append
                           (gxc#static-module-name _%id476515%_)
                           '".scm")))
                     (let _%lp476519%_ ((_%rest476521%_ _%dirs476382%_))
                       (let* ((_%$%rest476522476530%_ _%rest476521%_)
                              (_%$%else476524476538%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"cannot find static module"
                                    _%id476515%_
                                    _%file476517%_))))
                              (_%$%K476526476546%_
                               (lambda (_%rest476541%_ _%dir476542%_)
                                 (let ((_%path476544%_
                                        (path-expand
                                         _%file476517%_
                                         _%dir476542%_)))
                                   (if (##file-exists? _%path476544%_)
                                       (begin
                                         (let ((__tmp479420
                                                (path-expand
                                                 _%file476517%_
                                                 _%staticdir476379%_)))
                                           (declare (not safe))
                                           (_%check-origin476385%_
                                            _%id476515%_
                                            _%path476544%_
                                            __tmp479420))
                                         _%path476544%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%lp476519%_ _%rest476541%_)))))))
                         (if (pair? _%$%rest476522476530%_)
                             (let ((_%$%hd476527476549%_
                                    (##car _%$%rest476522476530%_))
                                   (_%$%tl476528476551%_
                                    (##cdr _%$%rest476522476530%_)))
                               (let* ((_%dir476554%_ _%$%hd476527476549%_)
                                      (_%rest476556%_ _%$%tl476528476551%_))
                                 (declare (not safe))
                                 (_%$%K476526476546%_
                                  _%rest476556%_
                                  _%dir476554%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else476524476538%_))))))))
                (_%add!476387%_
                 (lambda (_%mod476389%_)
                   (let* ((_%runtime?476391%_ (string? _%mod476389%_))
                          (_%id476393%_
                           (if _%runtime?476391%_
                               _%mod476389%_
                               (symbol->string
                                (##structure-ref
                                 _%mod476389%_
                                 '1
                                 gx#expander-context::t
                                 '#f)))))
                     (if (##structure-instance-of?
                          _%mod476389%_
                          'gx#module-context::t)
                         (let ((_%$%path476395476397%_
                                (let ()
                                  (##fast-call
                                   gx#module-source-path
                                   _%mod476389%_))))
                           (if _%$%path476395476397%_
                               (let ((_%path476399%_ _%$%path476395476397%_))
                                 (if (equal? (path-extension _%path476399%_)
                                             '".ssi")
                                     (let* ((_%owner476420%_
                                             (let* ((_%id476401%_
                                                     (##unchecked-structure-ref
                                                      _%mod476389%_
                                                      '1
                                                      '#f
                                                      '#f))
                                                    (_%id476408%_
                                                     (let ((_%val476405%_
                                                            _%id476401%_))
                                                       (if (symbol? _%val476405%_)
                                                           _%val476405%_
                                                           (begin
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/driver
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val476405%_))
                     '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (gxc#__module-file-id
                                                _%id476408%_)))
                                            (_%ssi476423%_
                                             (##string-append
                                              (let ()
                                                (##fast-call
                                                 gxc#module-id->path-string
                                                 _%owner476420%_))
                                              '".ssi"))
                                            (__tmp479421
                                             (path-expand
                                              _%ssi476423%_
                                              _%libdir476376%_)))
                                       (declare (not safe))
                                       (_%check-origin476385%_
                                        _%id476393%_
                                        _%path476399%_
                                        __tmp479421))
                                     '#!void))
                               '#f))
                         '#!void)
                     (if (let* ((_%h476431%_ _%seen476383%_)
                                (_%key476434%_ _%id476393%_)
                                (_%key476455%_
                                 (let ((_%owner476447%_ _%h476431%_)
                                       (_%candidate476449%_ _%key476434%_))
                                   _%candidate476449%_)))
                           (##fast-call __hash-get _%h476431%_ _%key476455%_))
                         '#!void
                         (begin
                           (let* ((_%h476462%_ _%seen476383%_)
                                  (_%key476465%_ _%id476393%_)
                                  (_%value476468%_ '#t)
                                  (_%key476490%_
                                   (let ((_%owner476482%_ _%h476462%_)
                                         (_%candidate476484%_ _%key476465%_))
                                     _%candidate476484%_))
                                  (_%value476500%_
                                   (let ((_%owner476492%_ _%h476462%_)
                                         (_%candidate476494%_ _%value476468%_))
                                     _%candidate476494%_)))
                             (##fast-call
                              __hash-put!
                              _%h476462%_
                              _%key476490%_
                              _%value476500%_))
                           (let* ((_%scm476502%_
                                   (let ()
                                     (declare (not safe))
                                     (_%resolve476386%_ _%id476393%_)))
                                  (_%core?476504%_
                                   (if _%separate?476377%_
                                       (string-prefix?
                                        '"gerbil/core"
                                        _%id476393%_)
                                       '#f))
                                  (_%source476512%_
                                   (if _%core?476504%_
                                       '#f
                                       (if (or _%runtime?476391%_
                                               (eq? _%ctx476375%_
                                                    _%mod476389%_)
                                               (not (gxc#file-empty?
                                                     _%scm476502%_)))
                                           _%scm476502%_
                                           '#f))))
                             (set! _%result476384%_
                                   (cons (cons _%id476393%_ _%source476512%_)
                                         _%result476384%_)))))))))
        (for-each _%add!476387%_ gxc#gerbil-runtime-modules)
        (for-each
         _%add!476387%_
         (let () (##fast-call gx#core-runtime-module-deps _%ctx476375%_)))
        (let () (declare (not safe)) (_%add!476387%_ _%ctx476375%_))
        (reverse! _%result476384%_))))
  (define gxc#file-empty?
    (lambda (_%path476373%_)
      (zero? (##file-info-size (file-info _%path476373%_ '#t)))))
  (define gxc#compile-top-module
    (lambda (_%ctx476300%_ _%opts476301%_)
      (let ((__tmp479422
             (lambda ()
               (let ((__tmp479423
                      (lambda ()
                        (let ((__tmp479425
                               (lambda ()
                                 (let ((__tmp479426
                                        (lambda ()
                                          (let ((__tmp479428
                                                 (lambda ()
                                                   (let ((__tmp479430
                                                          (lambda ()
                                                            (let ((__tmp479432
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda ()
                             (let ((__tmp479434
                                    (lambda ()
                                      (letrec* ((_%method-modules476311%_
                                                 (if (eq? (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#current-compilation-target))
                                                          'C)
                                                     (if gxc#hybrid-hosts?
                                                         (if (let ()
                                                               (##fast-call
                                                                pgetq__0
                                                                'portable:
                                                                _%opts476301%_))
                                                             '#f
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (make-hash-table-eq)))
                 '#f)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f))
                                                (_%source-records476322%_
                                                 (begin
                                                   (let ((__tmp479435
                                                          (##structure-ref
                                                           _%ctx476300%_
                                                           '1
                                                           gx#expander-context::t
                                                           '#f)))
                                                     (declare (not safe))
                                                     (gxc#verbose
                                                      '"compile "
                                                      __tmp479435))
                                                   (let ((__tmp479436
                                                          (lambda ()
                                                            (let ((__tmp479437
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gxc#current-compile-optimize))))
                      (##fast-call
                       gxc#optimize!__%
                       _%ctx476300%_
                       __tmp479437
                       _%method-modules476311%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      with-lock
                                                      gxc#+driver-mutex+
                                                      __tmp479436)))))
                                        (gxc#collect-bindings _%ctx476300%_)
                                        (gxc#compile-runtime-code
                                         _%ctx476300%_
                                         _%method-modules476311%_)
                                        (let ((_%path476324%_
                                               (gxc#compile-output-file
                                                _%ctx476300%_
                                                '#f
                                                '".ssxi")))
                                          (let* ((_%h476332%_
                                                  gxc#compiled-ssxi-sources)
                                                 (_%key476335%_
                                                  (path-expand _%path476324%_))
                                                 (_%key476356%_
                                                  (let ((_%owner476348%_
                                                         _%h476332%_)
                                                        (_%candidate476350%_
                                                         _%key476335%_))
                                                    _%candidate476350%_)))
                                            (##fast-call
                                             __hash-remove!
                                             _%h476332%_
                                             _%key476356%_))
                                          (if (##file-exists? _%path476324%_)
                                              (##delete-file _%path476324%_)
                                              '#!void))
                                        (gxc#compile-meta-code _%ctx476300%_)
                                        (let* ((_%ctx476358%_ _%ctx476300%_)
                                               (_%records476361%_
                                                (cons 'begin
                                                      (cons (let ((__tmp479438
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##structure-ref
                            _%ctx476300%_
                            '11
                            gx#module-context::t
                            '#f)))
                      (##fast-call gxc#apply-generate-ssxi __tmp479438))
                    _%source-records476322%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%ctx476365%_ _%ctx476358%_))
                                          (gxc#__compile-ssxi-code
                                           _%ctx476365%_
                                           _%records476361%_)))))
                                   (__tmp479433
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
                                       absent-value))))
                               (##fast-call
                                call-with-parameters__1
                                __tmp479434
                                gxc#current-compile-runtime-names
                                __tmp479433))))
                          (__tmp479431
                           (if (eq? (let ()
                                      (declare (not safe))
                                      (gx#current-compilation-target))
                                    'C)
                               (let ()
                                 (declare (not safe))
                                 (make-hash-table-eq))
                               '#f)))
                      (##fast-call
                       call-with-parameters__1
                       __tmp479432
                       gxc#current-compile-keyword-entries
                       __tmp479431))))
                 (__tmp479429
                  (let () (declare (not safe)) (make-hash-table-eq))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      call-with-parameters__1
                                                      __tmp479430
                                                      gxc#current-compile-runtime-sections
                                                      __tmp479429))))
                                                (__tmp479427
                                                 (let ((__obj479293
                                                        (##structure
                                                         gxc#symbol-table::t
                                                         '#f
                                                         '#f
                                                         '#f
                                                         '#f)))
                                                   (let ()
                                                     (##fast-call
                                                      gxc#symbol-table:::init!
                                                      __obj479293))
                                                   __obj479293)))
                                            (##fast-call
                                             call-with-parameters__1
                                             __tmp479428
                                             gxc#current-compile-symbol-table
                                             __tmp479427)))))
                                   (##fast-call
                                    call-with-parameters__1
                                    __tmp479426
                                    gx#current-expander-marks
                                    '()))))
                              (__tmp479424
                               (if (let ()
                                     (declare (not safe))
                                     (gxc#current-compile-optimize))
                                   (let ()
                                     (declare (not safe))
                                     (gxc#current-compile-optimizer-info))
                                   (let ((__obj479294
                                          (##structure
                                           gxc#optimizer-info::t
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f
                                           '#f)))
                                     (let ()
                                       (##fast-call
                                        gxc#optimizer-info:::init!
                                        __obj479294))
                                     __obj479294))))
                          (##fast-call
                           call-with-parameters__1
                           __tmp479425
                           gxc#current-compile-optimizer-info
                           __tmp479424)))))
                 (##fast-call
                  call-with-parameters__1
                  __tmp479423
                  gx#current-expander-phi
                  '0)))))
        (##fast-call
         call-with-parameters__1
         __tmp479422
         gx#current-expander-context
         _%ctx476300%_))))
  (define gxc#collect-bindings
    (lambda (_%ctx476298%_)
      (let ((__tmp479439
             (##structure-ref _%ctx476298%_ '11 gx#module-context::t '#f)))
        (##fast-call gxc#apply-collect-bindings __tmp479439))))
  (define gxc#hybrid-hosts?
    (not (let ((__tmp479442
                (lambda (_%arg476290%_)
                  (let ((_%$e476292%_
                         (equal? _%arg476290%_ '"--disable-single-host")))
                    (if _%$e476292%_
                        _%$e476292%_
                        (let ((_%$e476295%_
                               (equal? _%arg476290%_ '"--enable-single-host")))
                          (if _%$e476295%_
                              _%$e476295%_
                              (##string-prefix?
                               '"--enable-single-host="
                               _%arg476290%_)))))))
               (__tmp479440
                (let ((__tmp479441 (configure-command-string)))
                  (##fast-call __string-split __tmp479441 '#\'))))
           (##fast-call find __tmp479442 __tmp479440))))
  (define gxc#single-entry-module?
    (lambda (_%ctx476242%_)
      (let _%lp476244%_ ((_%rest476246%_
                          (##structure-ref
                           _%ctx476242%_
                           '9
                           gx#module-context::t
                           '#f))
                         (_%entry476247%_ '#f))
        (let* ((_%$%rest476248476256%_ _%rest476246%_)
               (_%$%else476250476264%_ (lambda () '#t))
               (_%$%K476252476278%_
                (lambda (_%rest476267%_ _%out476268%_)
                  (let ((_%bind476270%_
                         (if (fxzero? (##direct-structure-ref
                                       _%out476268%_
                                       '3
                                       gx#module-export::t
                                       '#f))
                             (let ()
                               (##fast-call
                                gx#core-resolve-module-export
                                _%out476268%_))
                             '#f)))
                    (if (and (##structure-instance-of?
                              _%bind476270%_
                              'gx#module-binding::t)
                             (eq? _%ctx476242%_
                                  (##unchecked-structure-ref
                                   _%bind476270%_
                                   '8
                                   '#f
                                   '#f)))
                        (if (or (not _%entry476247%_)
                                (eq? _%entry476247%_ _%bind476270%_))
                            (let ()
                              (declare (not safe))
                              (_%lp476244%_ _%rest476267%_ _%bind476270%_))
                            '#f)
                        (let ()
                          (declare (not safe))
                          (_%lp476244%_ _%rest476267%_ _%entry476247%_)))))))
          (if (pair? _%$%rest476248476256%_)
              (let ((_%$%hd476253476281%_ (##car _%$%rest476248476256%_))
                    (_%$%tl476254476283%_ (##cdr _%$%rest476248476256%_)))
                (let* ((_%out476286%_ _%$%hd476253476281%_)
                       (_%rest476288%_ _%$%tl476254476283%_))
                  (declare (not safe))
                  (_%$%K476252476278%_ _%rest476288%_ _%out476286%_)))
              (let () (declare (not safe)) (_%$%else476250476264%_)))))))
  (define gxc#compile-runtime-code
    (lambda (_%ctx476096%_ _%method-modules476097%_)
      (letrec ((_%compile1476099%_
                (lambda (_%ctx476181%_)
                  (let* ((_%code476183%_
                          (##structure-ref
                           _%ctx476181%_
                           '11
                           gx#module-context::t
                           '#f))
                         (_%rtm476187%_
                          (let ((_%idstr476185%_
                                 (let ((__tmp479443
                                        (##structure-ref
                                         _%ctx476181%_
                                         '1
                                         gx#expander-context::t
                                         '#f)))
                                   (##fast-call
                                    gxc#module-id->path-string
                                    __tmp479443))))
                            (##string-append _%idstr476185%_ '"~0")))
                         (_%rtc?476189%_
                          (let ()
                            (##fast-call
                             gxc#apply-find-runtime-code
                             _%code476183%_))))
                    (if _%rtc?476189%_
                        (let* ((_%h476202%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-runtime-sections)))
                               (_%key476205%_ _%ctx476181%_)
                               (_%value476208%_ _%rtm476187%_))
                          (if (##structure-instance-of?
                               _%h476202%_
                               'Table::template::t)
                              (let* ((_%key476230%_
                                      (let ((_%owner476222%_ _%h476202%_)
                                            (_%candidate476224%_
                                             _%key476205%_))
                                        ((let* ((_%obj476227%_ _%owner476222%_)
                                                (__method479295
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%obj476227%_
                                                    '|[:0:]#Table::check-argument-0|))))
                                           (if __method479295
                                               (let ()
                                                 (declare (not safe))
                                                 (__method479295
                                                  _%obj476227%_))
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Missing method"
                                                          _%obj476227%_
                                                          '|[:0:]#Table::check-argument-0|))
                                                 '#!void)))
                                         _%candidate476224%_)))
                                     (_%value476240%_
                                      (let ((_%owner476232%_ _%h476202%_)
                                            (_%candidate476234%_
                                             _%value476208%_))
                                        ((let* ((_%obj476237%_ _%owner476232%_)
                                                (__method479296
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%obj476237%_
                                                    '|[:0:]#Table::check-argument-1|))))
                                           (if __method479296
                                               (let ()
                                                 (declare (not safe))
                                                 (__method479296
                                                  _%obj476237%_))
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Missing method"
                                                          _%obj476237%_
                                                          '|[:0:]#Table::check-argument-1|))
                                                 '#!void)))
                                         _%candidate476234%_))))
                                (##fast-call
                                 __hash-put!
                                 _%h476202%_
                                 _%key476230%_
                                 _%value476240%_))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/compiler/driver
                                   'contract:
                                   '(Table::template? h)
                                   'value:
                                   _%h476202%_))
                                '#!void)))
                        '#!void)
                    (let ((__tmp479444 (if _%rtc?476189%_ _%rtm476187%_ '#f)))
                      (declare (not safe))
                      (_%generate-runtime-code476100%_
                       _%ctx476181%_
                       _%code476183%_
                       __tmp479444)))))
               (_%generate-runtime-code476100%_
                (lambda (_%ctx476107%_ _%code476108%_ _%rtm476109%_)
                  (let* ((_%runtime-code?476111%_ (if _%rtm476109%_ '#t '#f))
                         (_%lifts476113%_ (box '()))
                         (_%runtime-code476120%_
                          (if _%runtime-code?476111%_
                              (let ((__tmp479445
                                     (lambda ()
                                       (let ((__tmp479446
                                              (lambda ()
                                                (let ((__tmp479447
                                                       (lambda ()
                                                         (let ((__tmp479449
                                                                (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp479451
                                 (lambda ()
                                   (let ()
                                     (##fast-call
                                      gxc#apply-generate-runtime
                                      _%code476108%_))))
                                (__tmp479450
                                 (if (let ()
                                       (declare (not safe))
                                       (gxc#current-compile-optimize))
                                     (if (let ()
                                           (declare (not safe))
                                           (gxc#current-compile-fast-call))
                                         (if (eq? (let ()
                                                    (declare (not safe))
                                                    (gx#current-compilation-target))
                                                  'C)
                                             (##structure-ref
                                              (let ()
                                                (declare (not safe))
                                                (gxc#current-compile-optimizer-info))
                                              '8
                                              gxc#optimizer-info::t
                                              '#f)
                                             '#f)
                                         '#f)
                                     '#f)))
                            (##fast-call
                             call-with-parameters__1
                             __tmp479451
                             gxc#current-compile-fixed-entries
                             __tmp479450))))
                       (__tmp479448
                        (let () (declare (not safe)) (make-hash-table-eq))))
                   (##fast-call
                    call-with-parameters__1
                    __tmp479449
                    gxc#current-compile-marks
                    __tmp479448)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   call-with-parameters__1
                                                   __tmp479447
                                                   gxc#current-compile-lift
                                                   _%lifts476113%_)))))
                                         (##fast-call
                                          call-with-parameters__1
                                          __tmp479446
                                          gx#current-expander-phi
                                          '0)))))
                                (##fast-call
                                 call-with-parameters__1
                                 __tmp479445
                                 gx#current-expander-context
                                 _%ctx476107%_))
                              '#f))
                         (_%runtime-code476122%_
                          (if _%runtime-code?476111%_
                              (if (null? (unbox _%lifts476113%_))
                                  _%runtime-code476120%_
                                  (cons 'begin
                                        (##append
                                         (reverse (unbox _%lifts476113%_))
                                         (cons _%runtime-code476120%_ '()))))
                              '#f))
                         (_%loader-code476125%_
                          (let ((__tmp479452
                                 (lambda ()
                                   (let ()
                                     (##fast-call
                                      gxc#apply-generate-loader
                                      _%code476108%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp479452
                             gx#current-expander-context
                             _%ctx476107%_)))
                         (_%loader-code476127%_
                          (cons 'begin
                                (cons _%loader-code476125%_
                                      (cons (if _%runtime-code?476111%_
                                                (cons 'load-module
                                                      (cons _%rtm476109%_ '()))
                                                '(begin))
                                            '()))))
                         (_%scm0476129%_
                          (gxc#compile-output-file _%ctx476107%_ '0 '".scm"))
                         (_%scmrt476131%_
                          (gxc#compile-output-file _%ctx476107%_ '#f '".scm"))
                         (_%scms476133%_
                          (gxc#compile-static-output-file _%ctx476107%_)))
                    (if _%runtime-code?476111%_
                        (gxc#compile-scm-file__0
                         _%scm0476129%_
                         (if (and _%method-modules476097%_
                                  (if (let* ((_%h476154%_
                                              _%method-modules476097%_)
                                             (_%key476157%_ _%ctx476107%_))
                                        (if (##structure-instance-of?
                                             _%h476154%_
                                             'Table::template::t)
                                            (let ((_%key476178%_
                                                   (let ((_%owner476170%_
                                                          _%h476154%_)
                                                         (_%candidate476172%_
                                                          _%key476157%_))
                                                     ((let* ((_%obj476175%_
                                                              _%owner476170%_)
                                                             (__method479297
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         method-ref
                         _%obj476175%_
                         '|[:0:]#Table::check-argument-0|))))
                (if __method479297
                    (let ()
                      (declare (not safe))
                      (__method479297 _%obj476175%_))
                    (begin
                      (let ()
                        (declare (not safe))
                        (error '"Missing method"
                               _%obj476175%_
                               '|[:0:]#Table::check-argument-0|))
                      '#!void)))
              _%candidate476172%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               __hash-get
                                               _%h476154%_
                                               _%key476178%_))
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (raise-contract-violation-error
                                                 '"contract violation"
                                                 'context:
                                                 'gerbil/compiler/driver
                                                 'contract:
                                                 '(Table::template? h)
                                                 'value:
                                                 _%h476154%_))
                                              '#!void)))
                                      '#f
                                      (gxc#single-entry-module?
                                       _%ctx476107%_)))
                             (cons 'begin
                                   (cons '(##meta-info
                                           cc-options
                                           "-D___SINGLE_HOST -D___SINGLE_HOST_LIMIT=4096")
                                         (cons _%runtime-code476122%_ '())))
                             _%runtime-code476122%_))
                        '#!void)
                    (let ((__tmp479453
                           (lambda ()
                             (gxc#compile-scm-file__0
                              _%scmrt476131%_
                              _%loader-code476127%_))))
                      (##fast-call
                       call-with-parameters__1
                       __tmp479453
                       gxc#current-compile-gsc-options
                       '#f))
                    (if (##file-exists? _%scms476133%_)
                        (##delete-file _%scms476133%_)
                        '#!void)
                    (if _%runtime-code?476111%_
                        (##copy-file _%scm0476129%_ _%scms476133%_)
                        (##call-with-output-file _%scms476133%_ void))
                    (gxc#collect-compile-output! _%scms476133%_)))))
        (let ((_%all-modules476102%_
               (cons _%ctx476096%_ (gxc#lift-nested-modules _%ctx476096%_))))
          (for-each
           (lambda (_%ctx476104%_)
             (let ((__tmp479454
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (_%compile1476099%_ _%ctx476104%_)))))
               (##fast-call
                call-with-parameters__1
                __tmp479454
                gxc#current-compile-decls
                '())))
           _%all-modules476102%_)))))
  (define gxc#compile-meta-code
    (lambda (_%ctx475954%_)
      (letrec ((_%compile-ssi475956%_
                (lambda (_%code476025%_)
                  (let* ((_%path476027%_
                          (gxc#compile-output-file _%ctx475954%_ '#f '".ssi"))
                         (_%prelude476039%_
                          (let* ((_%super476029%_
                                  (##structure-ref
                                   _%ctx475954%_
                                   '3
                                   gx#phi-context::t
                                   '#f))
                                 (_%$e476031%_
                                  (##structure-ref
                                   _%super476029%_
                                   '1
                                   gx#expander-context::t
                                   '#f)))
                            (if _%$e476031%_
                                (let ()
                                  (declare (not safe))
                                  (make-symbol__1 '":" _%$e476031%_))
                                ':<root>)))
                         (_%ns476041%_
                          (##structure-ref
                           _%ctx475954%_
                           '6
                           gx#module-context::t
                           '#f))
                         (_%idstr476043%_
                          (symbol->string
                           (##structure-ref
                            _%ctx475954%_
                            '1
                            gx#expander-context::t
                            '#f)))
                         (_%pkg476051%_
                          (let ((_%$e476045%_
                                 (let ()
                                   (##fast-call
                                    string-rindex__0
                                    _%idstr476043%_
                                    '#\/))))
                            (if _%$e476045%_
                                (let ((_%x476048%_ _%$e476045%_))
                                  (##string->symbol
                                   (substring _%idstr476043%_ '0 _%x476048%_)))
                                '#f)))
                         (_%rt476092%_
                          (let* ((_%h476066%_
                                  (let ()
                                    (declare (not safe))
                                    (gxc#current-compile-runtime-sections)))
                                 (_%key476069%_ _%ctx475954%_))
                            (if (##structure-instance-of?
                                 _%h476066%_
                                 'Table::template::t)
                                (let ((_%key476090%_
                                       (let ((_%owner476082%_ _%h476066%_)
                                             (_%candidate476084%_
                                              _%key476069%_))
                                         ((let* ((_%obj476087%_
                                                  _%owner476082%_)
                                                 (__method479298
                                                  (let ()
                                                    (##fast-call
                                                     method-ref
                                                     _%obj476087%_
                                                     '|[:0:]#Table::check-argument-0|))))
                                            (if __method479298
                                                (let ()
                                                  (declare (not safe))
                                                  (__method479298
                                                   _%obj476087%_))
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"Missing method"
                                                           _%obj476087%_
                                                           '|[:0:]#Table::check-argument-0|))
                                                  '#!void)))
                                          _%candidate476084%_))))
                                  (##fast-call
                                   __hash-get
                                   _%h476066%_
                                   _%key476090%_))
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (raise-contract-violation-error
                                     '"contract violation"
                                     'context:
                                     'gerbil/compiler/driver
                                     'contract:
                                     '(Table::template? h)
                                     'value:
                                     _%h476066%_))
                                  '#!void)))))
                    (let ()
                      (declare (not safe))
                      (gxc#verbose '"compile " _%path476027%_))
                    (gxc#with-output-to-scheme-file
                     _%path476027%_
                     (lambda ()
                       (let ()
                         (declare (not safe))
                         (displayln '"prelude:" '" " _%prelude476039%_))
                       (if _%pkg476051%_
                           (let ()
                             (declare (not safe))
                             (displayln '"package:" '" " _%pkg476051%_))
                           '#!void)
                       (let ()
                         (declare (not safe))
                         (displayln '"namespace:" '" " _%ns476041%_))
                       (newline)
                       (pretty-print _%code476025%_)
                       (if _%rt476092%_
                           (pretty-print
                            (cons '%#call
                                  (cons (cons '%#ref (cons 'load-module '()))
                                        (cons (cons '%#quote
                                                    (cons _%rt476092%_ '()))
                                              '()))))
                           '#!void))))))
               (_%compile-phi475957%_
                (lambda (_%part475962%_)
                  (let* ((_%$%part475963475976%_ _%part475962%_)
                         (_%$%E475965475980%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%part475963475976%_
                                     '([phi-ctx phi n code])))
                            '#!void))
                         (_%$%K475966475994%_
                          (lambda (_%code475983%_
                                   _%n475984%_
                                   _%phi475985%_
                                   _%phi-ctx475986%_)
                            (let ((_%code475990%_
                                   (let ((__tmp479455
                                          (lambda ()
                                            (let ((__tmp479456
                                                   (lambda ()
                                                     (let ()
                                                       (##fast-call
                                                        gxc#generate-runtime-phi
                                                        _%code475983%_)))))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp479456
                                               gx#current-expander-phi
                                               _%phi475985%_)))))
                                     (##fast-call
                                      call-with-parameters__1
                                      __tmp479455
                                      gx#current-expander-context
                                      _%phi-ctx475986%_)))
                                  (_%types?475991%_ (string? _%n475984%_)))
                              (if _%types?475991%_
                                  (let ((__tmp479458
                                         (lambda ()
                                           (gxc#compile-scm-file__%
                                            (gxc#compile-output-file
                                             _%phi-ctx475986%_
                                             _%n475984%_
                                             '".scm")
                                            _%code475990%_
                                            '#t
                                            '#f)))
                                        (__tmp479457
                                         (cons '"-target"
                                               (cons (symbol->string
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#current-compilation-target)))
                                                     '()))))
                                    (##fast-call
                                     call-with-parameters__1
                                     __tmp479458
                                     gxc#current-compile-gsc-options
                                     __tmp479457))
                                  (gxc#compile-scm-file__1
                                   (gxc#compile-output-file
                                    _%ctx475954%_
                                    _%n475984%_
                                    '".scm")
                                   _%code475990%_
                                   '#t))))))
                    (if (pair? _%$%part475963475976%_)
                        (let ((_%$%hd475967475997%_
                               (##car _%$%part475963475976%_))
                              (_%$%tl475968475999%_
                               (##cdr _%$%part475963475976%_)))
                          (let ((_%phi-ctx476002%_ _%$%hd475967475997%_))
                            (if (pair? _%$%tl475968475999%_)
                                (let ((_%$%hd475969476004%_
                                       (##car _%$%tl475968475999%_))
                                      (_%$%tl475970476006%_
                                       (##cdr _%$%tl475968475999%_)))
                                  (let ((_%phi476009%_ _%$%hd475969476004%_))
                                    (if (pair? _%$%tl475970476006%_)
                                        (let ((_%$%hd475971476011%_
                                               (##car _%$%tl475970476006%_))
                                              (_%$%tl475972476013%_
                                               (##cdr _%$%tl475970476006%_)))
                                          (let ((_%n476016%_
                                                 _%$%hd475971476011%_))
                                            (if (pair? _%$%tl475972476013%_)
                                                (let ((_%$%hd475973476018%_
                                                       (##car _%$%tl475972476013%_))
                                                      (_%$%tl475974476020%_
                                                       (##cdr _%$%tl475972476013%_)))
                                                  (let ((_%code476023%_
                                                         _%$%hd475973476018%_))
                                                    (if (null? _%$%tl475974476020%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K475966475994%_
                                                           _%code476023%_
                                                           _%n476016%_
                                                           _%phi476009%_
                                                           _%phi-ctx476002%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%E475965475980%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%E475965475980%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E475965475980%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%E475965475980%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%E475965475980%_)))))))
        (let ((_g479459_ (gxc#generate-meta-code _%ctx475954%_)))
          (begin
            #!void
            (let ((_%ssi-code475959%_ (##values-ref _g479459_ 0))
                  (_%phi-code475960%_ (##values-ref _g479459_ 1)))
              (begin
                (let ()
                  (declare (not safe))
                  (_%compile-ssi475956%_ _%ssi-code475959%_))
                (for-each _%compile-phi475957%_ _%phi-code475960%_))))))))
  (define gxc#__compile-ssxi-code
    (lambda (_%ctx475852%_ _%records475853%_)
      (let* ((_%ctx475862%_ _%ctx475852%_)
             (_%path475874%_
              (gxc#compile-output-file _%ctx475862%_ '#f '".ssxi"))
             (_%tmp475876%_
              (##string-append
               _%path475874%_
               '"."
               (number->string (##current-time-point)))))
        (let () (declare (not safe)) (gxc#verbose '"compile " _%path475874%_))
        (let ((__tmp479461
               (lambda ()
                 (##call-with-output-file
                  (cons 'path: (cons _%tmp475876%_ gxc#scheme-file-settings))
                  (lambda (_%port475880%_)
                    (let* ((_%id475890%_
                            (##unchecked-structure-ref
                             _%ctx475862%_
                             '1
                             '#f
                             '#f))
                           (_%records475893%_ _%records475853%_)
                           (_%port475896%_ _%port475880%_)
                           (_%id475900%_ _%id475890%_))
                      (##fast-call
                       gxc#__write-ssxi
                       _%id475900%_
                       _%records475893%_
                       _%port475896%_))))
                 (##rename-file _%tmp475876%_ _%path475874%_ '#t)
                 (let* ((_%h475913%_ gxc#compiled-ssxi-sources)
                        (_%key475916%_ (path-expand _%path475874%_))
                        (_%value475919%_ _%ctx475862%_)
                        (_%key475941%_
                         (let ((_%owner475933%_ _%h475913%_)
                               (_%candidate475935%_ _%key475916%_))
                           _%candidate475935%_))
                        (_%value475951%_
                         (let ((_%owner475943%_ _%h475913%_)
                               (_%candidate475945%_ _%value475919%_))
                           _%candidate475945%_)))
                   (##fast-call
                    __hash-put!
                    _%h475913%_
                    _%key475941%_
                    _%value475951%_))
                 (gxc#collect-compile-output! _%path475874%_)))
              (__tmp479460
               (lambda ()
                 (if (##file-exists? _%tmp475876%_)
                     (##delete-file _%tmp475876%_)
                     '#!void))))
          (##fast-call with-unwind-protect __tmp479461 __tmp479460)))))
  (define gxc#compile-ssxi-code
    (lambda (_%ctx475830%_ _%records475831%_)
      (let ((_%ctx475840%_ _%ctx475830%_))
        (gxc#__compile-ssxi-code _%ctx475840%_ _%records475831%_))))
  (define gxc#generate-meta-code
    (lambda (_%ctx475797%_)
      (let* ((_%state475799%_
              (let ((__obj479299
                     (##structure gxc#meta-state::t '#f '#f '#f '#f)))
                (let ()
                  (##fast-call
                   gxc#meta-state:::init!
                   __obj479299
                   _%ctx475797%_))
                __obj479299))
             (_%ssi-code475827%_
              (let* ((_%state475803%_ _%state475799%_)
                     (_%generate475807%_
                      (lambda ()
                        (let ((__tmp479462
                               (##structure-ref
                                _%ctx475797%_
                                '11
                                gx#module-context::t
                                '#f)))
                          (##fast-call
                           gxc#apply-generate-meta__%
                           '#f
                           _%state475799%_
                           __tmp479462))))
                     (_%state475814%_
                      (let ((_%val475811%_ _%state475803%_)) _%val475811%_))
                     (_%generate475823%_
                      (let ((_%val475820%_ _%generate475807%_))
                        _%val475820%_)))
                (##fast-call
                 gxc#__generate-meta-type-section
                 _%state475814%_
                 _%generate475823%_))))
        (values _%ssi-code475827%_
                (let () (##fast-call gxc#meta-state-end! _%state475799%_))))))
  (define gxc#lift-nested-modules
    (lambda (_%ctx475793%_)
      (let ((_%modules475795%_ (box '())))
        (let ((__tmp479463
               (##structure-ref _%ctx475793%_ '11 gx#module-context::t '#f)))
          (##fast-call
           gxc#apply-lift-modules__%
           '#f
           _%modules475795%_
           __tmp479463))
        (reverse (unbox _%modules475795%_)))))
  (define gxc#compile-scm-file__%
    (lambda (_%path475752%_ _%code475753%_ _%phi?475754%_ _%inline?475755%_)
      (let () (declare (not safe)) (gxc#verbose '"compile " _%path475752%_))
      (gxc#with-output-to-scheme-file
       _%path475752%_
       (lambda ()
         (pretty-print
          (cons 'declare
                (cons '(block)
                      (cons '(standard-bindings)
                            (cons '(extended-bindings)
                                  (if _%inline?475755%_
                                      '((inlining-limit 200))
                                      '()))))))
         (pretty-print _%code475753%_)))
      (if (or (let ()
                (declare (not safe))
                (gxc#current-compile-native-job-collector))
              (let () (declare (not safe)) (gxc#current-compile-invoke-gsc)))
          (let* ((_%job475761%_
                  (gxc#make-native-compile-job _%path475752%_ _%phi?475754%_))
                 (_%$e475763%_
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-native-job-collector))))
            (if _%$e475763%_
                (_%$e475763%_ _%job475761%_)
                (if (let ()
                      (declare (not safe))
                      (gxc#current-compile-parallel))
                    (gxc#queue-native-compile-job! _%job475761%_)
                    (gxc#execute-native-compile-job!__0 _%job475761%_))))
          '#!void)))
  (define gxc#compile-scm-file__0
    (lambda (_%path475775%_ _%code475776%_)
      (let* ((_%phi?475778%_ '#f) (_%inline?475780%_ _%phi?475778%_))
        (gxc#compile-scm-file__%
         _%path475775%_
         _%code475776%_
         _%phi?475778%_
         _%inline?475780%_))))
  (define gxc#compile-scm-file__1
    (lambda (_%path475782%_ _%code475783%_ _%phi?475784%_)
      (let ((_%inline?475786%_ _%phi?475784%_))
        (gxc#compile-scm-file__%
         _%path475782%_
         _%code475783%_
         _%phi?475784%_
         _%inline?475786%_))))
  (define gxc#compile-scm-file
    (lambda (_g479464_
             _g479465_
             #!optional
             (_g479466_ '#!missing-argument)
             (_g479467_ '#!missing-argument))
      (cond ((##eq? _g479466_ '#!missing-argument)
             (gxc#compile-scm-file__0 _g479464_ _g479465_))
            ((##eq? _g479467_ '#!missing-argument)
             (gxc#compile-scm-file__1 _g479464_ _g479465_ _g479466_))
            (else
             (gxc#compile-scm-file__%
              _g479464_
              _g479465_
              _g479466_
              _g479467_)))))
  (define gxc#gsc-link-options__%
    (lambda (_%phi?475653%_)
      (let _%lp475655%_ ((_%rest475657%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-gsc-options)))
                         (_%opts475658%_ '()))
        (let* ((_%$%rest475659475679%_ _%rest475657%_)
               (_%$%else475663475687%_
                (lambda ()
                  (if (let () (declare (not safe)) (gxc#current-compile-debug))
                      (cons '"-debug-source"
                            (cons '"-track-scheme" (reverse _%opts475658%_)))
                      (reverse _%opts475658%_)))))
          (let ((_%$%K475673475730%_
                 (lambda (_%rest475728%_)
                   (let ()
                     (declare (not safe))
                     (_%lp475655%_ _%rest475728%_ _%opts475658%_))))
                (_%$%K475668475712%_
                 (lambda (_%rest475710%_)
                   (let ()
                     (declare (not safe))
                     (_%lp475655%_ _%rest475710%_ _%opts475658%_))))
                (_%$%K475665475694%_
                 (lambda (_%rest475691%_ _%opt475692%_)
                   (let ((__tmp479468 (cons _%opt475692%_ _%opts475658%_)))
                     (declare (not safe))
                     (_%lp475655%_ _%rest475691%_ __tmp479468)))))
            (if (pair? _%$%rest475659475679%_)
                (let ((_%$%tl475675475735%_ (##cdr _%$%rest475659475679%_))
                      (_%$%hd475674475733%_ (##car _%$%rest475659475679%_)))
                  (if (equal? _%$%hd475674475733%_ '"-cc-options")
                      (if (pair? _%$%tl475675475735%_)
                          (let* ((_%$%tl475677475738%_
                                  (##cdr _%$%tl475675475735%_))
                                 (_%rest475741%_ _%$%tl475677475738%_))
                            (declare (not safe))
                            (_%$%K475673475730%_ _%rest475741%_))
                          (let ((_%opt475702%_ _%$%hd475674475733%_)
                                (_%rest475704%_ _%$%tl475675475735%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K475665475694%_
                               _%rest475704%_
                               _%opt475702%_))))
                      (if (equal? _%$%hd475674475733%_ '"-ld-options")
                          (if (pair? _%$%tl475675475735%_)
                              (let* ((_%$%tl475672475720%_
                                      (##cdr _%$%tl475675475735%_))
                                     (_%rest475723%_ _%$%tl475672475720%_))
                                (declare (not safe))
                                (_%$%K475668475712%_ _%rest475723%_))
                              (let ((_%opt475702%_ _%$%hd475674475733%_)
                                    (_%rest475704%_ _%$%tl475675475735%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K475665475694%_
                                   _%rest475704%_
                                   _%opt475702%_))))
                          (let ((_%opt475702%_ _%$%hd475674475733%_)
                                (_%rest475704%_ _%$%tl475675475735%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K475665475694%_
                               _%rest475704%_
                               _%opt475702%_))))))
                (let () (declare (not safe)) (_%$%else475663475687%_))))))))
  (define gxc#gsc-link-options__0
    (lambda ()
      (let ((_%phi?475747%_ '#f)) (gxc#gsc-link-options__% _%phi?475747%_))))
  (define gxc#gsc-link-options
    (lambda (#!optional (_g479469_ '#!missing-argument))
      (cond ((##eq? _g479469_ '#!missing-argument) (gxc#gsc-link-options__0))
            (else (gxc#gsc-link-options__% _g479469_)))))
  (define gxc#gsc-cc-options__%__%
    (lambda (_%@@keywords475503%_ _%$%static?475499475504%_ _%phi?475505%_)
      (let ((_%static?475507%_
             (if (eq? _%$%static?475499475504%_ absent-value)
                 '#f
                 _%$%static?475499475504%_)))
        (if _%phi?475505%_
            (if (let () (declare (not safe)) (gxc#current-compile-debug))
                (cons '"-cc-options" (cons '"-g" '()))
                '())
            (let _%lp475509%_ ((_%rest475511%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-gsc-options)))
                               (_%opts475512%_ '()))
              (let* ((_%$%rest475513475539%_ _%rest475511%_)
                     (_%$%else475518475547%_
                      (lambda ()
                        (if (let ()
                              (declare (not safe))
                              (gxc#current-compile-debug))
                            (cons '"-cc-options"
                                  (cons '"-g" (reverse! _%opts475512%_)))
                            (reverse! _%opts475512%_)))))
                (let ((_%$%K475533475610%_
                       (lambda (_%rest475607%_ _%opt475608%_)
                         (if _%static?475507%_
                             (let ((__tmp479470
                                    (cons _%opt475608%_
                                          (cons '"-cc-options"
                                                _%opts475512%_))))
                               (declare (not safe))
                               (_%lp475509%_ _%rest475607%_ __tmp479470))
                             (let ()
                               (declare (not safe))
                               (_%lp475509%_ _%rest475607%_ _%opts475512%_)))))
                      (_%$%K475528475587%_
                       (lambda (_%rest475584%_ _%opt475585%_)
                         (let ((__tmp479471
                                (cons _%opt475585%_
                                      (cons '"-cc-options" _%opts475512%_))))
                           (declare (not safe))
                           (_%lp475509%_ _%rest475584%_ __tmp479471))))
                      (_%$%K475523475567%_
                       (lambda (_%rest475565%_)
                         (let ()
                           (declare (not safe))
                           (_%lp475509%_ _%rest475565%_ _%opts475512%_))))
                      (_%$%K475520475553%_
                       (lambda (_%rest475551%_)
                         (let ()
                           (declare (not safe))
                           (_%lp475509%_ _%rest475551%_ _%opts475512%_)))))
                  (if (pair? _%$%rest475513475539%_)
                      (let ((_%$%tl475535475615%_
                             (##cdr _%$%rest475513475539%_))
                            (_%$%hd475534475613%_
                             (##car _%$%rest475513475539%_)))
                        (if (equal? _%$%hd475534475613%_ '"-cc-options")
                            (if (pair? _%$%tl475535475615%_)
                                (let ((_%$%tl475537475620%_
                                       (##cdr _%$%tl475535475615%_))
                                      (_%$%hd475536475618%_
                                       (##car _%$%tl475535475615%_)))
                                  (if (equal? _%$%hd475536475618%_ '"-Bstatic")
                                      (let ((_%opt475623%_
                                             _%$%hd475536475618%_)
                                            (_%rest475625%_
                                             _%$%tl475537475620%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K475533475610%_
                                           _%rest475625%_
                                           _%opt475623%_)))
                                      (let ((_%opt475600%_
                                             _%$%hd475536475618%_)
                                            (_%rest475602%_
                                             _%$%tl475537475620%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K475528475587%_
                                           _%rest475602%_
                                           _%opt475600%_)))))
                                (let ((_%rest475559%_ _%$%tl475535475615%_))
                                  (declare (not safe))
                                  (_%$%K475520475553%_ _%rest475559%_)))
                            (if (equal? _%$%hd475534475613%_ '"-ld-options")
                                (if (pair? _%$%tl475535475615%_)
                                    (let* ((_%$%tl475527475575%_
                                            (##cdr _%$%tl475535475615%_))
                                           (_%rest475578%_
                                            _%$%tl475527475575%_))
                                      (declare (not safe))
                                      (_%$%K475523475567%_ _%rest475578%_))
                                    (let ((_%rest475559%_
                                           _%$%tl475535475615%_))
                                      (declare (not safe))
                                      (_%$%K475520475553%_ _%rest475559%_)))
                                (let ((_%rest475559%_ _%$%tl475535475615%_))
                                  (declare (not safe))
                                  (_%$%K475520475553%_ _%rest475559%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%else475518475547%_))))))))))
  (define gxc#gsc-cc-options__%__0
    (lambda (_%@@keywords475630%_ _%$%static?475499475631%_)
      (let ((_%phi?475633%_ '#f))
        (gxc#gsc-cc-options__%__%
         _%@@keywords475630%_
         _%$%static?475499475631%_
         _%phi?475633%_))))
  (define gxc#gsc-cc-options__%
    (lambda (_g479472_ _g479473_ #!optional (_g479474_ '#!missing-argument))
      (cond ((##eq? _g479474_ '#!missing-argument)
             (gxc#gsc-cc-options__%__0 _g479472_ _g479473_))
            (else (gxc#gsc-cc-options__%__% _g479472_ _g479473_ _g479474_)))))
  (define gxc#gsc-cc-options__@
    (letrec ((_g479476_
              (lambda (_g479477_
                       #!optional
                       (_g479479_ '#!missing-argument)
                       #!rest
                       _g479478_)
                (if (##vector? _g479477_)
                    (let _g479480_ ((_g479482_ _g479479_) (_g479483_ #f))
                      (cond ((##not (##pair? _g479482_))
                             (##apply gxc#gsc-cc-options__%
                                      #f
                                      absent-value
                                      _g479479_))
                            ((##keyword? (##car _g479482_))
                             (let _g479481_ ((_g479482_ _g479482_)
                                             (_g479475_ absent-value))
                               (if (##pair? _g479482_)
                                   (let ((_g479484_ (##car _g479482_))
                                         (_g479485_ (##cdr _g479482_)))
                                     (cond ((##not (##pair? _g479485_))
                                            (##apply keyword-dispatch
                                                     _g479477_
                                                     _g479476_
                                                     _g479479_))
                                           ((and (##eq? _g479484_ 'static:)
                                                 (##eq? _g479475_
                                                        absent-value))
                                            (_g479481_
                                             (##cdr _g479485_)
                                             (##car _g479485_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g479477_
                                                     _g479476_
                                                     _g479479_))))
                                   (if _g479483_
                                       (begin
                                         (##set-cdr! _g479483_ '())
                                         (##apply gxc#gsc-cc-options__%
                                                  #f
                                                  _g479475_
                                                  _g479479_))
                                       (gxc#gsc-cc-options__% #f _g479475_)))))
                            ((or (##eq? (##car _g479482_) '#!key)
                                 (##eq? (##car _g479482_) '#!rest))
                             (##apply keyword-dispatch
                                      _g479477_
                                      _g479476_
                                      _g479479_))
                            (else (_g479480_ (##cdr _g479482_) _g479482_))))
                    (##apply gxc#gsc-cc-options__%
                             _g479477_
                             (symbolic-table-ref
                              _g479477_
                              'static:
                              absent-value)
                             (if (##eq? _g479479_ '#!missing-argument)
                                 _g479478_
                                 (##cons _g479479_ _g479478_)))))))
      _g479476_))
  (define gxc#gsc-cc-options
    (lambda _%$%args475500475649%_
      (gxc#gsc-cc-options__@ '#(static:) _%$%args475500475649%_)))
  (define gxc#gsc-ld-options__%__%
    (lambda (_%@@keywords475349%_ _%$%static?475345475350%_ _%phi?475351%_)
      (let ((_%static?475353%_
             (if (eq? _%$%static?475345475350%_ absent-value)
                 '#f
                 _%$%static?475345475350%_)))
        (if _%phi?475351%_
            '()
            (let _%lp475355%_ ((_%rest475357%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-compile-gsc-options)))
                               (_%opts475358%_ '()))
              (let* ((_%$%rest475359475385%_ _%rest475357%_)
                     (_%$%else475364475393%_
                      (lambda () (reverse! _%opts475358%_))))
                (let ((_%$%K475379475456%_
                       (lambda (_%rest475453%_ _%opt475454%_)
                         (if _%static?475353%_
                             (let ((__tmp479486
                                    (cons _%opt475454%_
                                          (cons '"-ld-options"
                                                _%opts475358%_))))
                               (declare (not safe))
                               (_%lp475355%_ _%rest475453%_ __tmp479486))
                             (let ()
                               (declare (not safe))
                               (_%lp475355%_ _%rest475453%_ _%opts475358%_)))))
                      (_%$%K475374475433%_
                       (lambda (_%rest475430%_ _%opt475431%_)
                         (let ((__tmp479487
                                (cons _%opt475431%_
                                      (cons '"-ld-options" _%opts475358%_))))
                           (declare (not safe))
                           (_%lp475355%_ _%rest475430%_ __tmp479487))))
                      (_%$%K475369475413%_
                       (lambda (_%rest475411%_)
                         (let ()
                           (declare (not safe))
                           (_%lp475355%_ _%rest475411%_ _%opts475358%_))))
                      (_%$%K475366475399%_
                       (lambda (_%rest475397%_)
                         (let ()
                           (declare (not safe))
                           (_%lp475355%_ _%rest475397%_ _%opts475358%_)))))
                  (if (pair? _%$%rest475359475385%_)
                      (let ((_%$%tl475381475461%_
                             (##cdr _%$%rest475359475385%_))
                            (_%$%hd475380475459%_
                             (##car _%$%rest475359475385%_)))
                        (if (equal? _%$%hd475380475459%_ '"-ld-options")
                            (if (pair? _%$%tl475381475461%_)
                                (let ((_%$%tl475383475466%_
                                       (##cdr _%$%tl475381475461%_))
                                      (_%$%hd475382475464%_
                                       (##car _%$%tl475381475461%_)))
                                  (if (equal? _%$%hd475382475464%_ '"-static")
                                      (let ((_%opt475469%_
                                             _%$%hd475382475464%_)
                                            (_%rest475471%_
                                             _%$%tl475383475466%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K475379475456%_
                                           _%rest475471%_
                                           _%opt475469%_)))
                                      (let ((_%opt475446%_
                                             _%$%hd475382475464%_)
                                            (_%rest475448%_
                                             _%$%tl475383475466%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K475374475433%_
                                           _%rest475448%_
                                           _%opt475446%_)))))
                                (let ((_%rest475405%_ _%$%tl475381475461%_))
                                  (declare (not safe))
                                  (_%$%K475366475399%_ _%rest475405%_)))
                            (if (equal? _%$%hd475380475459%_ '"-cc-options")
                                (if (pair? _%$%tl475381475461%_)
                                    (let* ((_%$%tl475373475421%_
                                            (##cdr _%$%tl475381475461%_))
                                           (_%rest475424%_
                                            _%$%tl475373475421%_))
                                      (declare (not safe))
                                      (_%$%K475369475413%_ _%rest475424%_))
                                    (let ((_%rest475405%_
                                           _%$%tl475381475461%_))
                                      (declare (not safe))
                                      (_%$%K475366475399%_ _%rest475405%_)))
                                (let ((_%rest475405%_ _%$%tl475381475461%_))
                                  (declare (not safe))
                                  (_%$%K475366475399%_ _%rest475405%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%else475364475393%_))))))))))
  (define gxc#gsc-ld-options__%__0
    (lambda (_%@@keywords475476%_ _%$%static?475345475477%_)
      (let ((_%phi?475479%_ '#f))
        (gxc#gsc-ld-options__%__%
         _%@@keywords475476%_
         _%$%static?475345475477%_
         _%phi?475479%_))))
  (define gxc#gsc-ld-options__%
    (lambda (_g479488_ _g479489_ #!optional (_g479490_ '#!missing-argument))
      (cond ((##eq? _g479490_ '#!missing-argument)
             (gxc#gsc-ld-options__%__0 _g479488_ _g479489_))
            (else (gxc#gsc-ld-options__%__% _g479488_ _g479489_ _g479490_)))))
  (define gxc#gsc-ld-options__@
    (letrec ((_g479492_
              (lambda (_g479493_
                       #!optional
                       (_g479495_ '#!missing-argument)
                       #!rest
                       _g479494_)
                (if (##vector? _g479493_)
                    (let _g479496_ ((_g479498_ _g479495_) (_g479499_ #f))
                      (cond ((##not (##pair? _g479498_))
                             (##apply gxc#gsc-ld-options__%
                                      #f
                                      absent-value
                                      _g479495_))
                            ((##keyword? (##car _g479498_))
                             (let _g479497_ ((_g479498_ _g479498_)
                                             (_g479491_ absent-value))
                               (if (##pair? _g479498_)
                                   (let ((_g479500_ (##car _g479498_))
                                         (_g479501_ (##cdr _g479498_)))
                                     (cond ((##not (##pair? _g479501_))
                                            (##apply keyword-dispatch
                                                     _g479493_
                                                     _g479492_
                                                     _g479495_))
                                           ((and (##eq? _g479500_ 'static:)
                                                 (##eq? _g479491_
                                                        absent-value))
                                            (_g479497_
                                             (##cdr _g479501_)
                                             (##car _g479501_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g479493_
                                                     _g479492_
                                                     _g479495_))))
                                   (if _g479499_
                                       (begin
                                         (##set-cdr! _g479499_ '())
                                         (##apply gxc#gsc-ld-options__%
                                                  #f
                                                  _g479491_
                                                  _g479495_))
                                       (gxc#gsc-ld-options__% #f _g479491_)))))
                            ((or (##eq? (##car _g479498_) '#!key)
                                 (##eq? (##car _g479498_) '#!rest))
                             (##apply keyword-dispatch
                                      _g479493_
                                      _g479492_
                                      _g479495_))
                            (else (_g479496_ (##cdr _g479498_) _g479498_))))
                    (##apply gxc#gsc-ld-options__%
                             _g479493_
                             (symbolic-table-ref
                              _g479493_
                              'static:
                              absent-value)
                             (if (##eq? _g479495_ '#!missing-argument)
                                 _g479494_
                                 (##cons _g479495_ _g479494_)))))))
      _g479492_))
  (define gxc#gsc-ld-options
    (lambda _%$%args475346475495%_
      (gxc#gsc-ld-options__@ '#(static:) _%$%args475346475495%_)))
  (define gxc#gsc-static-include-options
    (lambda (_%staticdir475340%_)
      (let ((_%user-staticdir475342%_
             (path-expand
              (path-expand '"lib/static" (let () (##fast-call gerbil-path))))))
        (cons '"-cc-options"
              (cons (string-append
                     '"-I "
                     _%staticdir475340%_
                     '" -I "
                     _%user-staticdir475342%_)
                    '())))))
  (define gxc#gcc-ld-options
    (lambda ()
      (let _%lp475252%_ ((_%rest475254%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-gsc-options)))
                         (_%opts475255%_ '()))
        (let* ((_%$%rest475256475276%_ _%rest475254%_)
               (_%$%else475260475284%_ (lambda () _%opts475255%_)))
          (let ((_%$%K475270475327%_
                 (lambda (_%rest475325%_)
                   (let ()
                     (declare (not safe))
                     (_%lp475252%_ _%rest475325%_ _%opts475255%_))))
                (_%$%K475265475305%_
                 (lambda (_%rest475302%_ _%opt475303%_)
                   (let ((__tmp479502
                          (append _%opts475255%_
                                  (filter gxc#not-string-empty?
                                          (let ()
                                            (##fast-call
                                             string-split
                                             _%opt475303%_
                                             '#\space))))))
                     (declare (not safe))
                     (_%lp475252%_ _%rest475302%_ __tmp479502))))
                (_%$%K475262475290%_
                 (lambda (_%rest475288%_)
                   (let ()
                     (declare (not safe))
                     (_%lp475252%_ _%rest475288%_ _%opts475255%_)))))
            (if (pair? _%$%rest475256475276%_)
                (let ((_%$%tl475272475332%_ (##cdr _%$%rest475256475276%_))
                      (_%$%hd475271475330%_ (##car _%$%rest475256475276%_)))
                  (if (equal? _%$%hd475271475330%_ '"-cc-options")
                      (if (pair? _%$%tl475272475332%_)
                          (let* ((_%$%tl475274475335%_
                                  (##cdr _%$%tl475272475332%_))
                                 (_%rest475338%_ _%$%tl475274475335%_))
                            (declare (not safe))
                            (_%$%K475270475327%_ _%rest475338%_))
                          (let ((_%rest475296%_ _%$%tl475272475332%_))
                            (declare (not safe))
                            (_%$%K475262475290%_ _%rest475296%_)))
                      (if (equal? _%$%hd475271475330%_ '"-ld-options")
                          (if (pair? _%$%tl475272475332%_)
                              (let ((_%$%tl475269475315%_
                                     (##cdr _%$%tl475272475332%_))
                                    (_%$%hd475268475313%_
                                     (##car _%$%tl475272475332%_)))
                                (let ((_%opt475318%_ _%$%hd475268475313%_)
                                      (_%rest475320%_ _%$%tl475269475315%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K475265475305%_
                                     _%rest475320%_
                                     _%opt475318%_))))
                              (let ((_%rest475296%_ _%$%tl475272475332%_))
                                (declare (not safe))
                                (_%$%K475262475290%_ _%rest475296%_)))
                          (let ((_%rest475296%_ _%$%tl475272475332%_))
                            (declare (not safe))
                            (_%$%K475262475290%_ _%rest475296%_)))))
                (let () (declare (not safe)) (_%$%else475260475284%_))))))))
  (define gxc#not-string-empty?
    (lambda (_%str475249%_)
      (not (let () (##fast-call string-empty? _%str475249%_)))))
  (define gxc#make-native-compile-job
    (lambda (_%path475242%_ _%phi?475243%_)
      (let ((_%gsc-link-opts475245%_ (gxc#gsc-link-options__% _%phi?475243%_))
            (_%gsc-cc-opts475246%_
             (gxc#gsc-cc-options__%__% '#f absent-value _%phi?475243%_))
            (_%gsc-ld-opts475247%_
             (gxc#gsc-ld-options__%__% '#f absent-value _%phi?475243%_)))
        (cons 'gsc
              (cons '1
                    (cons _%path475242%_
                          (cons (current-directory)
                                (cons (gxc#gerbil-gsc)
                                      (cons (append _%gsc-cc-opts475246%_
                                                    (append _%gsc-ld-opts475247%_
                                                            _%gsc-link-opts475245%_))
                                            '())))))))))
  (define gxc#execute-native-compile-job!__%
    (lambda (_%job475153%_ _%run475154%_)
      (let ()
        (let* ((_%$%job475156475174%_ _%job475153%_)
               (_%$%else475158475182%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"invalid native compile job" _%job475153%_))))
               (_%$%K475160475191%_
                (lambda (_%options475185%_
                         _%program475186%_
                         _%directory475187%_
                         _%path475188%_)
                  (let ((__tmp479503
                         (lambda ()
                           (_%run475154%_
                            _%program475186%_
                            (append _%options475185%_
                                    (cons _%path475188%_ '()))))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp479503
                     current-directory
                     _%directory475187%_)))))
          (if (pair? _%$%job475156475174%_)
              (let ((_%$%hd475161475194%_ (##car _%$%job475156475174%_))
                    (_%$%tl475162475196%_ (##cdr _%$%job475156475174%_)))
                (if (##eq? _%$%hd475161475194%_ 'gsc)
                    (if (pair? _%$%tl475162475196%_)
                        (let ((_%$%hd475163475199%_
                               (##car _%$%tl475162475196%_))
                              (_%$%tl475164475201%_
                               (##cdr _%$%tl475162475196%_)))
                          (if (##eq? _%$%hd475163475199%_ '1)
                              (if (pair? _%$%tl475164475201%_)
                                  (let ((_%$%hd475165475204%_
                                         (##car _%$%tl475164475201%_))
                                        (_%$%tl475166475206%_
                                         (##cdr _%$%tl475164475201%_)))
                                    (let ((_%path475209%_
                                           _%$%hd475165475204%_))
                                      (if (pair? _%$%tl475166475206%_)
                                          (let ((_%$%hd475167475211%_
                                                 (##car _%$%tl475166475206%_))
                                                (_%$%tl475168475213%_
                                                 (##cdr _%$%tl475166475206%_)))
                                            (let ((_%directory475216%_
                                                   _%$%hd475167475211%_))
                                              (if (pair? _%$%tl475168475213%_)
                                                  (let ((_%$%hd475169475218%_
                                                         (##car _%$%tl475168475213%_))
                                                        (_%$%tl475170475220%_
                                                         (##cdr _%$%tl475168475213%_)))
                                                    (let ((_%program475223%_
                                                           _%$%hd475169475218%_))
                                                      (if (pair? _%$%tl475170475220%_)
                                                          (let ((_%$%hd475171475225%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%tl475170475220%_))
                        (_%$%tl475172475227%_ (##cdr _%$%tl475170475220%_)))
                    (let ((_%options475230%_ _%$%hd475171475225%_))
                      (if (null? _%$%tl475172475227%_)
                          (let ()
                            (declare (not safe))
                            (_%$%K475160475191%_
                             _%options475230%_
                             _%program475223%_
                             _%directory475216%_
                             _%path475209%_))
                          (let ()
                            (declare (not safe))
                            (_%$%else475158475182%_)))))
                  (let () (declare (not safe)) (_%$%else475158475182%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else475158475182%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else475158475182%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else475158475182%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else475158475182%_))))
                        (let () (declare (not safe)) (_%$%else475158475182%_)))
                    (let () (declare (not safe)) (_%$%else475158475182%_))))
              (let () (declare (not safe)) (_%$%else475158475182%_))))
        '#!void)))
  (define gxc#execute-native-compile-job!__0
    (lambda (_%job475235%_)
      (let ((_%run475237%_ gxc#invoke))
        (gxc#execute-native-compile-job!__% _%job475235%_ _%run475237%_))))
  (define gxc#execute-native-compile-job!
    (lambda (_g479504_ #!optional (_g479505_ '#!missing-argument))
      (cond ((##eq? _g479505_ '#!missing-argument)
             (gxc#execute-native-compile-job!__0 _g479504_))
            (else (gxc#execute-native-compile-job!__% _g479504_ _g479505_)))))
  (define gxc#queue-native-compile-job!
    (lambda (_%job475084%_)
      (let ()
        (let* ((_%$%job475086475104%_ _%job475084%_)
               (_%$%else475088475112%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"invalid native compile job" _%job475084%_))))
               (_%$%K475090475119%_
                (lambda (_%directory475115%_ _%path475116%_)
                  (let ((__tmp479507
                         (lambda ()
                           (gxc#execute-native-compile-job!__0 _%job475084%_)))
                        (__tmp479506
                         (file-size
                          (path-expand _%path475116%_ _%directory475115%_))))
                    (##fast-call
                     gxc#queue-compile-job!
                     __tmp479507
                     _%job475084%_
                     __tmp479506)))))
          (if (pair? _%$%job475086475104%_)
              (let ((_%$%hd475091475122%_ (##car _%$%job475086475104%_))
                    (_%$%tl475092475124%_ (##cdr _%$%job475086475104%_)))
                (if (##eq? _%$%hd475091475122%_ 'gsc)
                    (if (pair? _%$%tl475092475124%_)
                        (let ((_%$%hd475093475127%_
                               (##car _%$%tl475092475124%_))
                              (_%$%tl475094475129%_
                               (##cdr _%$%tl475092475124%_)))
                          (if (##eq? _%$%hd475093475127%_ '1)
                              (if (pair? _%$%tl475094475129%_)
                                  (let ((_%$%hd475095475132%_
                                         (##car _%$%tl475094475129%_))
                                        (_%$%tl475096475134%_
                                         (##cdr _%$%tl475094475129%_)))
                                    (let ((_%path475137%_
                                           _%$%hd475095475132%_))
                                      (if (pair? _%$%tl475096475134%_)
                                          (let ((_%$%hd475097475139%_
                                                 (##car _%$%tl475096475134%_))
                                                (_%$%tl475098475141%_
                                                 (##cdr _%$%tl475096475134%_)))
                                            (let ((_%directory475144%_
                                                   _%$%hd475097475139%_))
                                              (if (pair? _%$%tl475098475141%_)
                                                  (let ((_%$%tl475100475146%_
                                                         (##cdr _%$%tl475098475141%_)))
                                                    (if (pair? _%$%tl475100475146%_)
                                                        (let ((_%$%tl475102475149%_
                                                               (##cdr _%$%tl475100475146%_)))
                                                          (if (null? _%$%tl475102475149%_)
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (_%$%K475090475119%_
                         _%directory475144%_
                         _%path475137%_))
                      (let () (declare (not safe)) (_%$%else475088475112%_))))
                (let () (declare (not safe)) (_%$%else475088475112%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else475088475112%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else475088475112%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else475088475112%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else475088475112%_))))
                        (let () (declare (not safe)) (_%$%else475088475112%_)))
                    (let () (declare (not safe)) (_%$%else475088475112%_))))
              (let () (declare (not safe)) (_%$%else475088475112%_))))
        '#!void)))
  (define gxc#gsc-compile-file
    (lambda (_%path475081%_ _%phi?475082%_)
      (gxc#execute-native-compile-job!__0
       (gxc#make-native-compile-job _%path475081%_ _%phi?475082%_))))
  (define gxc#compile-output-file
    (lambda (_%ctx475063%_ _%n475064%_ _%ext475065%_)
      (letrec ((_%section-string475067%_
                (lambda (_%n475075%_)
                  (if (number? _%n475075%_)
                      (##number->string _%n475075%_)
                      (if (symbol? _%n475075%_)
                          (##symbol->string _%n475075%_)
                          (if (string? _%n475075%_)
                              _%n475075%_
                              (let ()
                                (declare (not safe))
                                (gxc#raise-compile-error
                                 '"Unexpected section"
                                 _%n475075%_))))))))
        (let* ((_%base475069%_
                (let ()
                  (##fast-call gxc#compile-module-output-base _%ctx475063%_)))
               (_%path475071%_
                (if _%n475064%_
                    (string-append
                     _%base475069%_
                     '"~"
                     (let ()
                       (declare (not safe))
                       (_%section-string475067%_ _%n475064%_))
                     _%ext475065%_)
                    (string-append _%base475069%_ _%ext475065%_))))
          (let ((__tmp479508
                 (lambda ()
                   (let ((__tmp479509 (path-directory _%path475071%_)))
                     (##fast-call create-directory*__0 __tmp479509)))))
            (##fast-call with-lock gxc#+driver-mutex+ __tmp479508))
          _%path475071%_))))
  (define gxc#compile-static-output-file
    (lambda (_%ctx475044%_)
      (letrec ((_%file-name475046%_
                (lambda (_%id475061%_)
                  (##string-append
                   (gxc#static-module-name _%id475061%_)
                   '".scm")))
               (_%file-path475047%_
                (lambda ()
                  (let* ((_%file475053%_
                          (let ((__tmp479510
                                 (##structure-ref
                                  _%ctx475044%_
                                  '1
                                  gx#expander-context::t
                                  '#f)))
                            (declare (not safe))
                            (_%file-name475046%_ __tmp479510)))
                         (_%$e475055%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-output-dir))))
                    (if _%$e475055%_
                        (let ((_%outdir475058%_ _%$e475055%_))
                          (path-expand
                           _%file475053%_
                           (path-expand '"static" _%outdir475058%_)))
                        (path-expand _%file475053%_ '"static"))))))
        (let ((_%path475049%_
               (let () (declare (not safe)) (_%file-path475047%_))))
          (let ((__tmp479511
                 (lambda ()
                   (let ((__tmp479512 (path-directory _%path475049%_)))
                     (##fast-call create-directory*__0 __tmp479512)))))
            (##fast-call with-lock gxc#+driver-mutex+ __tmp479511))
          _%path475049%_))))
  (define gxc#compile-exe-output-file
    (lambda (_%ctx475037%_ _%opts475038%_)
      (let ((_%$e475040%_
             (let () (##fast-call pgetq__0 'output-file: _%opts475038%_))))
        (if _%$e475040%_
            _%$e475040%_
            (path-strip-directory
             (symbol->string
              (##structure-ref
               _%ctx475037%_
               '1
               gx#expander-context::t
               '#f)))))))
  (define gxc#static-module-name
    (lambda (_%idstr475027%_)
      (if (string? _%idstr475027%_)
          (let* ((_%str475030%_
                  (let ()
                    (##fast-call gxc#module-id->path-string _%idstr475027%_)))
                 (_%strs475032%_
                  (let () (##fast-call __string-split _%str475030%_ '#\/))))
            (##fast-call __string-join _%strs475032%_ '"__"))
          (if (symbol? _%idstr475027%_)
              (gxc#static-module-name (##symbol->string _%idstr475027%_))
              (let ()
                (declare (not safe))
                (error '"Bad module id" _%idstr475027%_))))))
  (define gxc#gerbil-enable-shared?
    (lambda ()
      (member '"--enable-shared"
              (let ((__tmp479513 (configure-command-string)))
                (##fast-call __string-split __tmp479513 '#\')))))
  (define gxc#invoke__%
    (lambda (_%@@keywords474993%_
             _%$%stdout-redirection474989474994%_
             _%$%stderr-redirection474990474995%_
             _%program474996%_
             _%args474997%_)
      (let* ((_%stdout-redirection474999%_
              (if (eq? _%$%stdout-redirection474989474994%_ absent-value)
                  '#f
                  _%$%stdout-redirection474989474994%_))
             (_%stderr-redirection475001%_
              (if (eq? _%$%stderr-redirection474990474995%_ absent-value)
                  '#f
                  _%$%stderr-redirection474990474995%_)))
        (let ((__tmp479514 (cons _%program474996%_ _%args474997%_)))
          (declare (not safe))
          (gxc#verbose '"invoke " __tmp479514))
        (let* ((_%proc475003%_
                (open-process
                 (cons 'path:
                       (cons _%program474996%_
                             (cons 'arguments:
                                   (cons _%args474997%_
                                         (cons 'stdout-redirection:
                                               (cons _%stdout-redirection474999%_
                                                     (cons 'stderr-redirection:
                                                           (cons _%stderr-redirection475001%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
               (_%output475008%_
                (if (or _%stdout-redirection474999%_
                        _%stderr-redirection475001%_)
                    (read-line _%proc475003%_ '#f)
                    '#f))
               (_%status475011%_ (process-status _%proc475003%_)))
          (##close-port _%proc475003%_)
          (if (##fxzero? _%status475011%_)
              '#!void
              (begin
                (display _%output475008%_)
                (let ((__tmp479515 (cons _%program474996%_ _%args474997%_)))
                  (declare (not safe))
                  (gxc#raise-compile-error
                   '"Compilation error; process exit with nonzero status"
                   __tmp479515
                   _%status475011%_))))))))
  (define gxc#invoke__@
    (letrec ((_g479518_
              (lambda (_g479519_
                       #!optional
                       (_g479521_ '#!missing-argument)
                       #!rest
                       _g479520_)
                (if (##vector? _g479519_)
                    (let _g479522_ ((_g479524_ _g479521_) (_g479525_ #f))
                      (cond ((##not (##pair? _g479524_))
                             (##apply gxc#invoke__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g479521_))
                            ((##keyword? (##car _g479524_))
                             (let _g479523_ ((_g479524_ _g479524_)
                                             (_g479516_ absent-value)
                                             (_g479517_ absent-value))
                               (if (##pair? _g479524_)
                                   (let ((_g479526_ (##car _g479524_))
                                         (_g479527_ (##cdr _g479524_)))
                                     (cond ((##not (##pair? _g479527_))
                                            (##apply keyword-dispatch
                                                     _g479519_
                                                     _g479518_
                                                     _g479521_))
                                           ((and (##eq? _g479526_
                                                        'stdout-redirection:)
                                                 (##eq? _g479516_
                                                        absent-value))
                                            (_g479523_
                                             (##cdr _g479527_)
                                             (##car _g479527_)
                                             _g479517_))
                                           ((and (##eq? _g479526_
                                                        'stderr-redirection:)
                                                 (##eq? _g479517_
                                                        absent-value))
                                            (_g479523_
                                             (##cdr _g479527_)
                                             _g479516_
                                             (##car _g479527_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g479519_
                                                     _g479518_
                                                     _g479521_))))
                                   (if _g479525_
                                       (begin
                                         (##set-cdr! _g479525_ '())
                                         (##apply gxc#invoke__%
                                                  #f
                                                  _g479516_
                                                  _g479517_
                                                  _g479521_))
                                       (gxc#invoke__%
                                        #f
                                        _g479516_
                                        _g479517_)))))
                            ((or (##eq? (##car _g479524_) '#!key)
                                 (##eq? (##car _g479524_) '#!rest))
                             (##apply keyword-dispatch
                                      _g479519_
                                      _g479518_
                                      _g479521_))
                            (else (_g479522_ (##cdr _g479524_) _g479524_))))
                    (##apply gxc#invoke__%
                             _g479519_
                             (symbolic-table-ref
                              _g479519_
                              'stdout-redirection:
                              absent-value)
                             (symbolic-table-ref
                              _g479519_
                              'stderr-redirection:
                              absent-value)
                             (if (##eq? _g479521_ '#!missing-argument)
                                 _g479520_
                                 (##cons _g479521_ _g479520_)))))))
      _g479518_))
  (define gxc#invoke
    (lambda _%$%args474991475023%_
      (gxc#invoke__@
       '#(stderr-redirection: stdout-redirection:)
       _%$%args474991475023%_))))
