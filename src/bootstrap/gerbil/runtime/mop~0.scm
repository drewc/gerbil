(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define type-flag-opaque '1)
  (define type-flag-extensible '2)
  (define type-flag-macros '4)
  (define type-flag-concrete '8)
  (define type-flag-id '16)
  (define class-type-flag-struct '1024)
  (define class-type-flag-sealed '2048)
  (define class-type-flag-metaclass '4096)
  (define class-type-flag-system '8192)
  (define class-type-flag-acyclic '16384)
  (define t::t
    (let ((_%flags201097%_
           (##fxior type-flag-extensible type-flag-id class-type-flag-system))
          (_%properties201098%_ '((direct-slots:) (system: . #t)))
          (_%slot-table201099%_
           (let () (##fast-call make-symbolic-table__% '#f '0))))
      (##structure
       '#f
       't
       't
       _%flags201097%_
       '#f
       '#()
       '()
       '#(#f)
       _%slot-table201099%_
       _%properties201098%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define class::t
    (let* ((_%slots201056%_
            '(id name
                 flags
                 super
                 fields
                 precedence-list
                 slot-vector
                 slot-table
                 properties
                 constructor
                 methods
                 specializer
                 interface
                 initializer))
           (_%slot-vector201058%_ (list->vector (cons '#f _%slots201056%_)))
           (_%slot-table201082%_
            (let ((_%slot-table201060%_
                   (let () (##fast-call make-symbolic-table__% '#f '0))))
              (for-each
               (lambda (_%slot201062%_ _%field201063%_)
                 (let ()
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table201060%_
                    _%slot201062%_
                    _%field201063%_))
                 (let ((__tmp202690
                        (let* ((_%sym201065%_ _%slot201062%_)
                               (_%sym201072%_
                                (let ((_%val201069%_ _%sym201065%_))
                                  (if (symbol? _%val201069%_)
                                      _%val201069%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           'gerbil/runtime/mop
                                           'contract:
                                           '(symbol? val)
                                           'value:
                                           _%val201069%_))
                                        '#!void)))))
                          (##fast-call __symbol->keyword _%sym201072%_))))
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table201060%_
                    __tmp202690
                    _%field201063%_)))
               _%slots201056%_
               (##iota (length _%slots201056%_) '1))
              _%slot-table201060%_))
           (_%flags201084%_
            (##fxior type-flag-extensible
                     type-flag-concrete
                     type-flag-id
                     class-type-flag-struct))
           (_%fields201090%_
            (list->vector
             (let ((_g202679_ append)
                   (_g202680_
                    (map (lambda (_%$%g201085201087%_)
                           (list _%$%g201085201087%_ '5 '#f))
                         (drop _%slots201056%_ '5))))
               (if (list? _g202680_)
                   (##apply _g202679_ _g202680_)
                   (apply _g202679_ _g202680_)))))
           (_%properties201092%_
            (cons (cons 'direct-slots: _%slots201056%_) '((struct: . #t))))
           (_%t201094%_
            (##structure
             '#f
             'class
             'class
             _%flags201084%_
             ##type-type
             _%fields201090%_
             (cons t::t '())
             _%slot-vector201058%_
             _%slot-table201082%_
             _%properties201092%_
             '#f
             '#f
             '#f
             '#f
             '#f)))
      (##structure-type-set! _%t201094%_ _%t201094%_)
      _%t201094%_))
  (##structure-type-set! t::t class::t)
  (define object::t
    (let ((_%flags201052%_
           (##fxior type-flag-extensible type-flag-id class-type-flag-system))
          (_%properties201053%_ '((direct-slots:) (system: . #t)))
          (_%slot-table201054%_
           (let () (##fast-call make-symbolic-table__% '#f '0))))
      (##structure
       class::t
       'object
       'object
       _%flags201052%_
       '#f
       '#()
       (cons t::t '())
       '#(#f)
       _%slot-table201054%_
       _%properties201053%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define __class-type
    (lambda (_%klass201031%_)
      (let ((_%klass201040%_ _%klass201031%_))
        (##structure-type _%klass201040%_))))
  (define class-type
    (lambda (_%klass201007%_)
      (let ((_%klass201019%_
             (let ((_%val201016%_ _%klass201007%_))
               (if (##structure-instance-of? _%val201016%_ 'class)
                   _%val201016%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@170.19-170.24"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val201016%_))
                     '#!void)))))
        (__class-type _%klass201019%_))))
  (define class-type?
    (lambda (_%obj201005%_) (##structure-instance-of? _%obj201005%_ 'class)))
  (define __class-type=?
    (lambda (_%x200980%_ _%y200981%_)
      (let* ((_%x200990%_ _%x200980%_) (_%y200995%_ _%y200981%_))
        (eq? (##unchecked-structure-ref _%x200990%_ '1 '#f '#f)
             (##unchecked-structure-ref _%y200995%_ '1 '#f '#f)))))
  (define class-type=?
    (lambda (_%x200949%_ _%y200950%_)
      (let* ((_%x200962%_
              (let ((_%val200959%_ _%x200949%_))
                (if (##structure-instance-of? _%val200959%_ 'class)
                    _%val200959%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@179.21-179.22"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val200959%_))
                      '#!void))))
             (_%y200970%_
              (let ((_%val200967%_ _%y200950%_))
                (if (##structure-instance-of? _%val200967%_ 'class)
                    _%val200967%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@179.34-179.35"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val200967%_))
                      '#!void)))))
        (__class-type=? _%x200962%_ _%y200970%_))))
  (define @contract-type-opaque?-type-1
    (lambda (_%type200947%_) (##type? _%type200947%_)))
  (define __type-opaque?
    (lambda (_%type200896%_)
      (let ((_%type200905%_ _%type200896%_))
        (##fx= (##fxand (##type-flags _%type200905%_) type-flag-opaque)
               type-flag-opaque))))
  (define type-opaque?
    (lambda (_%type200844%_)
      (if (##type? _%type200844%_)
          (let ((_%type200854%_ _%type200844%_))
            (__type-opaque? _%type200854%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/mop.ss\"@193.21-193.25"
               'contract:
               '##type?
               'value:
               _%type200844%_))
            '#!void))))
  (define __class-type-opaque?
    (lambda (_%klass200823%_)
      (let ((_%klass200832%_ _%klass200823%_))
        (##fx= (##fxand (##type-flags _%klass200832%_) type-flag-opaque)
               type-flag-opaque))))
  (define class-type-opaque?
    (lambda (_%klass200799%_)
      (let ((_%klass200811%_
             (let ((_%val200808%_ _%klass200799%_))
               (if (##structure-instance-of? _%val200808%_ 'class)
                   _%val200808%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@195.27-195.32"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val200808%_))
                     '#!void)))))
        (__class-type-opaque? _%klass200811%_))))
  (define @contract-type-extensible?-type-1
    (lambda (_%type200797%_) (##type? _%type200797%_)))
  (define __type-extensible?
    (lambda (_%type200746%_)
      (let ((_%type200755%_ _%type200746%_))
        (##fx= (##fxand (##type-flags _%type200755%_) type-flag-extensible)
               type-flag-extensible))))
  (define type-extensible?
    (lambda (_%type200694%_)
      (if (##type? _%type200694%_)
          (let ((_%type200704%_ _%type200694%_))
            (__type-extensible? _%type200704%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/mop.ss\"@197.25-197.29"
               'contract:
               '##type?
               'value:
               _%type200694%_))
            '#!void))))
  (define __class-type-final?
    (lambda (_%type200673%_)
      (let ((_%type200682%_ _%type200673%_))
        (##fx= (##fxand (##type-flags _%type200682%_) type-flag-extensible)
               '0))))
  (define class-type-final?
    (lambda (_%type200649%_)
      (let ((_%type200661%_
             (let ((_%val200658%_ _%type200649%_))
               (if (##structure-instance-of? _%val200658%_ 'class)
                   _%val200658%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@199.26-199.30"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val200658%_))
                     '#!void)))))
        (__class-type-final? _%type200661%_))))
  (define __class-type-abstract?
    (lambda (_%klass200628%_)
      (let ((_%klass200637%_ _%klass200628%_))
        (##fx= (##fxand (##type-flags _%klass200637%_) type-flag-concrete)
               '0))))
  (define class-type-abstract?
    (lambda (_%klass200604%_)
      (let ((_%klass200616%_
             (let ((_%val200613%_ _%klass200604%_))
               (if (##structure-instance-of? _%val200613%_ 'class)
                   _%val200613%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@201.35-201.40"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val200613%_))
                     '#!void)))))
        (__class-type-abstract? _%klass200616%_))))
  (define __class-type-struct?
    (lambda (_%klass200583%_)
      (let ((_%klass200592%_ _%klass200583%_))
        (##fx= (##fxand (##type-flags _%klass200592%_) class-type-flag-struct)
               class-type-flag-struct))))
  (define class-type-struct?
    (lambda (_%klass200559%_)
      (let ((_%klass200571%_
             (let ((_%val200568%_ _%klass200559%_))
               (if (##structure-instance-of? _%val200568%_ 'class)
                   _%val200568%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@203.27-203.32"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val200568%_))
                     '#!void)))))
        (__class-type-struct? _%klass200571%_))))
  (define __class-type-sealed?
    (lambda (_%klass200538%_)
      (let ((_%klass200547%_ _%klass200538%_))
        (##fx= (##fxand (##type-flags _%klass200547%_) class-type-flag-sealed)
               class-type-flag-sealed))))
  (define class-type-sealed?
    (lambda (_%klass200514%_)
      (let ((_%klass200526%_
             (let ((_%val200523%_ _%klass200514%_))
               (if (##structure-instance-of? _%val200523%_ 'class)
                   _%val200523%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@205.27-205.32"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val200523%_))
                     '#!void)))))
        (__class-type-sealed? _%klass200526%_))))
  (define __class-type-metaclass?
    (lambda (_%klass200493%_)
      (let ((_%klass200502%_ _%klass200493%_))
        (##fx= (##fxand (##type-flags _%klass200502%_)
                        class-type-flag-metaclass)
               class-type-flag-metaclass))))
  (define class-type-metaclass?
    (lambda (_%klass200469%_)
      (let ((_%klass200481%_
             (let ((_%val200478%_ _%klass200469%_))
               (if (##structure-instance-of? _%val200478%_ 'class)
                   _%val200478%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@207.30-207.35"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val200478%_))
                     '#!void)))))
        (__class-type-metaclass? _%klass200481%_))))
  (define __class-type-system?
    (lambda (_%klass200448%_)
      (let ((_%klass200457%_ _%klass200448%_))
        (##fx= (##fxand (##type-flags _%klass200457%_) class-type-flag-system)
               class-type-flag-system))))
  (define class-type-system?
    (lambda (_%klass200424%_)
      (let ((_%klass200436%_
             (let ((_%val200433%_ _%klass200424%_))
               (if (##structure-instance-of? _%val200433%_ 'class)
                   _%val200433%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@209.27-209.32"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val200433%_))
                     '#!void)))))
        (__class-type-system? _%klass200436%_))))
  (define __class-type-acyclic?
    (lambda (_%klass200403%_)
      (let ((_%klass200412%_ _%klass200403%_))
        (##fx= (##fxand (##type-flags _%klass200412%_) class-type-flag-acyclic)
               class-type-flag-acyclic))))
  (define class-type-acyclic?
    (lambda (_%klass200379%_)
      (let ((_%klass200391%_
             (let ((_%val200388%_ _%klass200379%_))
               (if (##structure-instance-of? _%val200388%_ 'class)
                   _%val200388%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@211.28-211.33"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val200388%_))
                     '#!void)))))
        (__class-type-acyclic? _%klass200391%_))))
  (define make-class-type-descriptor
    (lambda (_%type-id200134%_
             _%type-name200135%_
             _%type-super200136%_
             _%precedence-list200137%_
             _%slot-vector200138%_
             _%properties200139%_
             _%constructor200140%_
             _%slot-table200141%_
             _%methods200142%_)
      (letrec ((_%make-props!200145%_
                (lambda (_%key200304%_ _%transparent?200305%_)
                  (letrec* ((_%ht200307%_
                             (let ()
                               (##fast-call make-symbolic-table__% '#f '0)))
                            (_%put-slots!200310%_
                             (lambda (_%ht200372%_ _%slots200373%_)
                               (for-each
                                (lambda (_%$%g200374200376%_)
                                  (let ()
                                    (##fast-call
                                     symbolic-table-set!
                                     _%ht200372%_
                                     _%$%g200374200376%_
                                     '#t)))
                                _%slots200373%_)))
                            (_%put-all-new-slots!200311%_
                             (lambda (_%ht200342%_)
                               (let ((_%first200344%_
                                      (if (##structure-instance-of?
                                           _%type-super200136%_
                                           'class)
                                          (##vector-length
                                           (##unchecked-structure-ref
                                            _%type-super200136%_
                                            '7
                                            '#f
                                            '#f))
                                          '1)))
                                 (let _%lp200346%_ ((_%i200348%_
                                                     _%first200344%_))
                                   (let ((_%i200360%_ _%i200348%_))
                                     (if (##fx< _%i200360%_
                                                (##vector-length
                                                 _%slot-vector200138%_))
                                         (begin
                                           (let ((__tmp202691
                                                  (##vector-ref
                                                   _%slot-vector200138%_
                                                   _%i200360%_)))
                                             (##fast-call
                                              symbolic-table-set!
                                              _%ht200342%_
                                              __tmp202691
                                              '#t))
                                           (let ((__tmp202692
                                                  (##fx+ _%i200360%_ '1)))
                                             (declare (not safe))
                                             (_%lp200346%_ __tmp202692)))
                                         '#!void))))))
                            (_%put-alist!200312%_
                             (lambda (_%ht200333%_
                                      _%key200334%_
                                      _%alist200335%_)
                               (let ((_%$e200337%_
                                      (let ()
                                        (##fast-call
                                         agetq__case1
                                         _%key200334%_
                                         _%alist200335%_
                                         _%transparent?200305%_))))
                                 (if _%$e200337%_
                                     (let ((_%v200340%_ _%$e200337%_))
                                       (if (eq? _%v200340%_ '#t)
                                           (let ()
                                             (declare (not safe))
                                             (_%put-all-new-slots!200311%_
                                              _%ht200333%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%put-slots!200310%_
                                              _%ht200333%_
                                              _%v200340%_))))
                                     '#!void)))))
                    (let ()
                      (declare (not safe))
                      (_%put-alist!200312%_
                       _%ht200307%_
                       _%key200304%_
                       _%properties200139%_))
                    (for-each
                     (lambda (_%mixin200314%_)
                       (let ((_%alist200316%_
                              (##structure-ref
                               _%mixin200314%_
                               '9
                               class::t
                               '#f)))
                         (if (eq? '#t
                                  (let ()
                                    (##fast-call
                                     agetq__case1
                                     _%key200304%_
                                     _%alist200316%_
                                     _%transparent?200305%_)))
                             (let ((__tmp202693
                                    (let* ((_%klass200318%_ _%mixin200314%_)
                                           (_%klass200325%_
                                            (let ((_%val200322%_
                                                   _%klass200318%_))
                                              (if (##structure-instance-of?
                                                   _%val200322%_
                                                   'class)
                                                  _%val200322%_
                                                  (begin
                                                    (let ()
                                                      (declare (not safe))
                                                      (raise-contract-violation-error
                                                       '"contract violation"
                                                       'context:
                                                       'gerbil/runtime/mop
                                                       'contract:
                                                       '(class-type? val)
                                                       'value:
                                                       _%val200322%_))
                                                    '#!void)))))
                                      (__class-type-slot-list
                                       _%klass200325%_))))
                               (declare (not safe))
                               (_%put-slots!200310%_ _%ht200307%_ __tmp202693))
                             (let ()
                               (declare (not safe))
                               (_%put-alist!200312%_
                                _%ht200307%_
                                _%key200304%_
                                _%alist200316%_)))))
                     _%precedence-list200137%_)
                    _%ht200307%_)))
               (_%all-slots-property?200146%_
                (lambda (_%key200299%_ _%transparent?200300%_)
                  (let ((_%entry200302%_
                         (assq _%key200299%_ _%properties200139%_)))
                    (if _%entry200302%_
                        (eq? (##cdr _%entry200302%_) '#t)
                        _%transparent?200300%_)))))
        (let* ((_%transparent?200163%_
                (let ((__tmp202694
                       (if _%type-super200136%_
                           (not (let ((_%type200148%_ _%type-super200136%_))
                                  (if (##type? _%type200148%_)
                                      (let ((_%type200153%_ _%type200148%_))
                                        (__type-opaque? _%type200153%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           'gerbil/runtime/mop
                                           'contract:
                                           '##type?
                                           'value:
                                           _%type200148%_))
                                        '#!void))))
                           '#t)))
                  (##fast-call
                   agetq__case1
                   'transparent:
                   _%properties200139%_
                   __tmp202694)))
               (_%all-slots-printable?200165%_
                (let ()
                  (declare (not safe))
                  (_%all-slots-property?200146%_
                   'print:
                   _%transparent?200163%_)))
               (_%printable200167%_
                (if _%all-slots-printable?200165%_
                    '#f
                    (let ()
                      (declare (not safe))
                      (_%make-props!200145%_ 'print: _%transparent?200163%_))))
               (_%all-slots-equalable?200169%_
                (let ()
                  (declare (not safe))
                  (_%all-slots-property?200146%_
                   'equal:
                   _%transparent?200163%_)))
               (_%equalable200171%_
                (if _%all-slots-equalable?200169%_
                    '#f
                    (let ()
                      (declare (not safe))
                      (_%make-props!200145%_ 'equal: _%transparent?200163%_))))
               (_%first-new-field200173%_
                (if (##structure-instance-of? _%type-super200136%_ 'class)
                    (##vector-length
                     (##unchecked-structure-ref
                      _%type-super200136%_
                      '7
                      '#f
                      '#f))
                    '1))
               (_%field-info-length200175%_
                (##fx* '3
                       (##fx- (##vector-length _%slot-vector200138%_)
                              _%first-new-field200173%_)))
               (_%field-info200177%_
                (##make-vector _%field-info-length200175%_ '#f))
               (_%_200226%_
                (let _%loop200179%_ ((_%i200181%_ _%first-new-field200173%_)
                                     (_%j200182%_ '0))
                  (let* ((_%i200200%_ _%i200181%_) (_%j200205%_ _%j200182%_))
                    (if (##fx< _%j200205%_ _%field-info-length200175%_)
                        (let* ((_%slot200215%_
                                (##vector-ref
                                 _%slot-vector200138%_
                                 _%i200200%_))
                               (_%flags200223%_
                                (##fxior (if (or _%all-slots-printable?200165%_
                                                 (let ()
                                                   (##fast-call
                                                    symbolic-table-ref
                                                    _%printable200167%_
                                                    _%slot200215%_
                                                    '#f)))
                                             '0
                                             '1)
                                         (if (or _%all-slots-equalable?200169%_
                                                 (let ()
                                                   (##fast-call
                                                    symbolic-table-ref
                                                    _%equalable200171%_
                                                    _%slot200215%_
                                                    '#f)))
                                             '0
                                             '4))))
                          (vector-set!
                           _%field-info200177%_
                           _%j200205%_
                           _%slot200215%_)
                          (vector-set!
                           _%field-info200177%_
                           (##fx+ _%j200205%_ '1)
                           _%flags200223%_)
                          (let ((__tmp202696 (##fx+ _%i200200%_ '1))
                                (__tmp202695 (##fx+ _%j200205%_ '3)))
                            (declare (not safe))
                            (_%loop200179%_ __tmp202696 __tmp202695)))
                        '#!void))))
               (_%struct?200228%_
                (let () (##fast-call agetq__0 'struct: _%properties200139%_)))
               (_%final?200230%_
                (let () (##fast-call agetq__0 'final: _%properties200139%_)))
               (_%metaclass200237%_
                (let ((_%$%metaclass200231200233%_
                       (let ()
                         (##fast-call
                          agetq__0
                          'metaclass:
                          _%properties200139%_))))
                  (if _%$%metaclass200231200233%_
                      (let ((_%metaclass200235%_ _%$%metaclass200231200233%_))
                        (if (##structure-instance-of?
                             _%metaclass200235%_
                             'class)
                            '#!void
                            (error '"metaclass is not a class type"
                                   'class:
                                   _%type-id200134%_
                                   'metaclass:
                                   _%metaclass200235%_))
                        _%metaclass200235%_)
                      '#f)))
               (_%system?200239%_
                (let () (##fast-call agetq__0 'system: _%properties200139%_)))
               (_%opaque?200274%_
                (let ((_%$e200245%_
                       (let ((_%eq-entry200241%_
                              (assq 'equal: _%properties200139%_)))
                         (if _%eq-entry200241%_
                             (not (##cdr _%eq-entry200241%_))
                             (let ((_%tr-entry200243%_
                                    (assq 'transparent: _%properties200139%_)))
                               (if _%tr-entry200243%_
                                   (not (##cdr _%tr-entry200243%_))
                                   '#f))))))
                  (if _%$e200245%_
                      _%$e200245%_
                      (let* ((_%f200265%_ type-opaque?)
                             (_%lst200268%_
                              (let ()
                                (##fast-call
                                 agetq__case1
                                 'direct-supers:
                                 _%properties200139%_
                                 '()))))
                        (##fast-call
                         __ormap__case0
                         _%f200265%_
                         _%lst200268%_)))))
               (_%acyclic?200276%_
                (let () (##fast-call agetq__0 'acyclic: _%properties200139%_)))
               (_%type-flags200281%_
                (##fxior type-flag-id
                         (if (or _%system?200239%_
                                 (let ()
                                   (##fast-call
                                    agetq__0
                                    'abstract:
                                    _%properties200139%_)))
                             '0
                             type-flag-concrete)
                         (if _%final?200230%_ '0 type-flag-extensible)
                         (if _%opaque?200274%_ type-flag-opaque '0)
                         (if _%struct?200228%_ class-type-flag-struct '0)
                         (if _%metaclass200237%_ class-type-flag-metaclass '0)
                         (if _%system?200239%_ class-type-flag-system '0)
                         (if _%acyclic?200276%_ class-type-flag-acyclic '0)))
               (_%precedence-list200289%_
                (let ((_%$e200283%_ (memq t::t _%precedence-list200137%_)))
                  (if _%$e200283%_
                      (let ((_%tail200286%_ _%$e200283%_))
                        (if (null? (cdr _%tail200286%_))
                            _%precedence-list200137%_
                            (error '"BUG: t::t is not last in the precedence list"
                                   'precedence-list:
                                   _%precedence-list200137%_)))
                      (append _%precedence-list200137%_ (cons t::t '())))))
               (_%klass200294%_
                (if _%metaclass200237%_
                    (let ((_%val200291%_
                           (make-instance
                            _%metaclass200237%_
                            _%type-id200134%_
                            _%type-name200135%_
                            _%type-flags200281%_
                            _%type-super200136%_
                            _%field-info200177%_
                            _%precedence-list200289%_
                            _%slot-vector200138%_
                            _%slot-table200141%_
                            _%properties200139%_
                            _%constructor200140%_
                            _%methods200142%_
                            '#f
                            '#f
                            '#f)))
                      (if (##structure-instance-of? _%val200291%_ 'class)
                          _%val200291%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               '"\"gerbil/runtime/mop.ss\"@332.16-335.40"
                               'contract:
                               '(class-type? val)
                               'value:
                               _%val200291%_))
                            '#!void)))
                    (##structure
                     class::t
                     _%type-id200134%_
                     _%type-name200135%_
                     _%type-flags200281%_
                     _%type-super200136%_
                     _%field-info200177%_
                     _%precedence-list200289%_
                     _%slot-vector200138%_
                     _%slot-table200141%_
                     _%properties200139%_
                     _%constructor200140%_
                     _%methods200142%_
                     '#f
                     '#f
                     '#f))))
          (for-each
           (lambda (_%super200297%_)
             (__register-subclass! _%super200297%_ _%klass200294%_))
           (let ()
             (##fast-call
              agetq__case1
              'direct-supers:
              _%properties200139%_
              '())))
          _%klass200294%_))))
  (define __register-subclass!
    (lambda (_%parent200101%_ _%klass200102%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again200106%_ ((_%spin200109%_ '0))
          (if (##fx= (##vector-cas! __class-type-properties-lock '0 '1 '0) '0)
              (##vector-set! __class-type-properties-lock '1 (current-thread))
              (if (##fx< _%spin200109%_ '10)
                  (let ()
                    (##thread-yield!)
                    (let ((__tmp202697 (##fx+ _%spin200109%_ '1)))
                      (declare (not safe))
                      (_%again200106%_ __tmp202697)))
                  (let ((_%owner200115%_
                         (##vector-ref __class-type-properties-lock '1)))
                    (if (eq? _%owner200115%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner200115%_)
                            (let ()
                              (##thread-yield!)
                              (let ()
                                (declare (not safe))
                                (_%again200106%_ '0)))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r200129%_
             (let* ((_%props200121%_
                     (##unchecked-structure-ref _%parent200101%_ '9 '#f '#f))
                    (_%$e200123%_ (assq 'subclasses: _%props200121%_)))
               (if _%$e200123%_
                   (let ((_%entry200126%_ _%$e200123%_))
                     (##set-cdr!
                      _%entry200126%_
                      (cons _%klass200102%_ (##cdr _%entry200126%_))))
                   (##unchecked-structure-set!
                    _%parent200101%_
                    (cons (cons 'subclasses: (cons _%klass200102%_ '()))
                          _%props200121%_)
                    '9
                    '#f
                    '#f)))))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! __class-type-properties-lock '1 '#f)
            (##vector-cas! __class-type-properties-lock '0 '0 '1)))
        _%$r200129%_)))
  (define class-type-id
    (lambda (_%klass200099%_)
      (##structure-ref _%klass200099%_ '1 class::t 'id)))
  (define &class-type-id
    (lambda (_%klass200097%_)
      (##unchecked-structure-ref _%klass200097%_ '1 class::t 'id)))
  (define class-type-id-set!
    (lambda (_%klass200094%_ _%val200095%_)
      (##structure-set! _%klass200094%_ _%val200095%_ '1 class::t 'id)))
  (define &class-type-id-set!
    (lambda (_%klass200089%_ _%val200091%_)
      (##unchecked-structure-set!
       _%klass200089%_
       _%val200091%_
       '1
       class::t
       'id)))
  (define class-type-name
    (lambda (_%klass200087%_)
      (##structure-ref _%klass200087%_ '2 class::t 'name)))
  (define &class-type-name
    (lambda (_%klass200085%_)
      (##unchecked-structure-ref _%klass200085%_ '2 class::t 'name)))
  (define class-type-name-set!
    (lambda (_%klass200082%_ _%val200083%_)
      (##structure-set! _%klass200082%_ _%val200083%_ '2 class::t 'name)))
  (define &class-type-name-set!
    (lambda (_%klass200077%_ _%val200079%_)
      (##unchecked-structure-set!
       _%klass200077%_
       _%val200079%_
       '2
       class::t
       'name)))
  (define class-type-flags
    (lambda (_%klass200075%_)
      (##structure-ref _%klass200075%_ '3 class::t 'flags)))
  (define &class-type-flags
    (lambda (_%klass200073%_)
      (##unchecked-structure-ref _%klass200073%_ '3 class::t 'flags)))
  (define class-type-flags-set!
    (lambda (_%klass200070%_ _%val200071%_)
      (##structure-set! _%klass200070%_ _%val200071%_ '3 class::t 'flags)))
  (define &class-type-flags-set!
    (lambda (_%klass200065%_ _%val200067%_)
      (##unchecked-structure-set!
       _%klass200065%_
       _%val200067%_
       '3
       class::t
       'flags)))
  (define class-type-super
    (lambda (_%klass200063%_)
      (##structure-ref _%klass200063%_ '4 class::t 'super)))
  (define &class-type-super
    (lambda (_%klass200061%_)
      (##unchecked-structure-ref _%klass200061%_ '4 class::t 'super)))
  (define class-type-super-set!
    (lambda (_%klass200058%_ _%val200059%_)
      (##structure-set! _%klass200058%_ _%val200059%_ '4 class::t 'super)))
  (define &class-type-super-set!
    (lambda (_%klass200053%_ _%val200055%_)
      (##unchecked-structure-set!
       _%klass200053%_
       _%val200055%_
       '4
       class::t
       'super)))
  (define class-type-fields
    (lambda (_%klass200051%_)
      (##structure-ref _%klass200051%_ '5 class::t 'fields)))
  (define &class-type-fields
    (lambda (_%klass200049%_)
      (##unchecked-structure-ref _%klass200049%_ '5 class::t 'fields)))
  (define class-type-fields-set!
    (lambda (_%klass200046%_ _%val200047%_)
      (##structure-set! _%klass200046%_ _%val200047%_ '5 class::t 'fields)))
  (define &class-type-fields-set!
    (lambda (_%klass200041%_ _%val200043%_)
      (##unchecked-structure-set!
       _%klass200041%_
       _%val200043%_
       '5
       class::t
       'fields)))
  (define class-type-precedence-list
    (lambda (_%klass200039%_)
      (##structure-ref _%klass200039%_ '6 class::t 'precedence-list)))
  (define &class-type-precedence-list
    (lambda (_%klass200037%_)
      (##unchecked-structure-ref
       _%klass200037%_
       '6
       class::t
       'precedence-list)))
  (define class-type-precedence-list-set!
    (lambda (_%klass200034%_ _%val200035%_)
      (##structure-set!
       _%klass200034%_
       _%val200035%_
       '6
       class::t
       'precedence-list)))
  (define &class-type-precedence-list-set!
    (lambda (_%klass200029%_ _%val200031%_)
      (##unchecked-structure-set!
       _%klass200029%_
       _%val200031%_
       '6
       class::t
       'precedence-list)))
  (define class-type-slot-vector
    (lambda (_%klass200027%_)
      (##structure-ref _%klass200027%_ '7 class::t 'slot-vector)))
  (define &class-type-slot-vector
    (lambda (_%klass200025%_)
      (##unchecked-structure-ref _%klass200025%_ '7 class::t 'slot-vector)))
  (define class-type-slot-vector-set!
    (lambda (_%klass200022%_ _%val200023%_)
      (##structure-set!
       _%klass200022%_
       _%val200023%_
       '7
       class::t
       'slot-vector)))
  (define &class-type-slot-vector-set!
    (lambda (_%klass200017%_ _%val200019%_)
      (##unchecked-structure-set!
       _%klass200017%_
       _%val200019%_
       '7
       class::t
       'slot-vector)))
  (define class-type-slot-table
    (lambda (_%klass200015%_)
      (##structure-ref _%klass200015%_ '8 class::t 'slot-table)))
  (define &class-type-slot-table
    (lambda (_%klass200013%_)
      (##unchecked-structure-ref _%klass200013%_ '8 class::t 'slot-table)))
  (define class-type-slot-table-set!
    (lambda (_%klass200010%_ _%val200011%_)
      (##structure-set!
       _%klass200010%_
       _%val200011%_
       '8
       class::t
       'slot-table)))
  (define &class-type-slot-table-set!
    (lambda (_%klass200005%_ _%val200007%_)
      (##unchecked-structure-set!
       _%klass200005%_
       _%val200007%_
       '8
       class::t
       'slot-table)))
  (define class-type-properties
    (lambda (_%klass200003%_)
      (##structure-ref _%klass200003%_ '9 class::t 'properties)))
  (define &class-type-properties
    (lambda (_%klass200001%_)
      (##unchecked-structure-ref _%klass200001%_ '9 class::t 'properties)))
  (define class-type-properties-set!
    (lambda (_%klass199998%_ _%val199999%_)
      (##structure-set!
       _%klass199998%_
       _%val199999%_
       '9
       class::t
       'properties)))
  (define &class-type-properties-set!
    (lambda (_%klass199993%_ _%val199995%_)
      (##unchecked-structure-set!
       _%klass199993%_
       _%val199995%_
       '9
       class::t
       'properties)))
  (define class-type-constructor
    (lambda (_%klass199991%_)
      (##structure-ref _%klass199991%_ '10 class::t 'constructor)))
  (define &class-type-constructor
    (lambda (_%klass199989%_)
      (##unchecked-structure-ref _%klass199989%_ '10 class::t 'constructor)))
  (define class-type-constructor-set!
    (lambda (_%klass199986%_ _%val199987%_)
      (##structure-set!
       _%klass199986%_
       _%val199987%_
       '10
       class::t
       'constructor)))
  (define &class-type-constructor-set!
    (lambda (_%klass199981%_ _%val199983%_)
      (##unchecked-structure-set!
       _%klass199981%_
       _%val199983%_
       '10
       class::t
       'constructor)))
  (define class-type-methods
    (lambda (_%klass199979%_)
      (##structure-ref _%klass199979%_ '11 class::t 'methods)))
  (define &class-type-methods
    (lambda (_%klass199977%_)
      (##unchecked-structure-ref _%klass199977%_ '11 class::t 'methods)))
  (define class-type-methods-set!
    (lambda (_%klass199974%_ _%val199975%_)
      (##structure-set! _%klass199974%_ _%val199975%_ '11 class::t 'methods)))
  (define &class-type-methods-set!
    (lambda (_%klass199969%_ _%val199971%_)
      (##unchecked-structure-set!
       _%klass199969%_
       _%val199971%_
       '11
       class::t
       'methods)))
  (define class-type-specializer
    (lambda (_%klass199967%_)
      (##structure-ref _%klass199967%_ '12 class::t 'specializer)))
  (define &class-type-specializer
    (lambda (_%klass199965%_)
      (##unchecked-structure-ref _%klass199965%_ '12 class::t 'specializer)))
  (define class-type-specializer-set!
    (lambda (_%klass199962%_ _%val199963%_)
      (##structure-set!
       _%klass199962%_
       _%val199963%_
       '12
       class::t
       'specializer)))
  (define &class-type-specializer-set!
    (lambda (_%klass199957%_ _%val199959%_)
      (##unchecked-structure-set!
       _%klass199957%_
       _%val199959%_
       '12
       class::t
       'specializer)))
  (define class-type-interface
    (lambda (_%klass199955%_)
      (##structure-ref _%klass199955%_ '13 class::t 'interface)))
  (define &class-type-interface
    (lambda (_%klass199953%_)
      (##unchecked-structure-ref _%klass199953%_ '13 class::t 'interface)))
  (define class-type-interface-set!
    (lambda (_%klass199950%_ _%val199951%_)
      (##structure-set!
       _%klass199950%_
       _%val199951%_
       '13
       class::t
       'interface)))
  (define &class-type-interface-set!
    (lambda (_%klass199945%_ _%val199947%_)
      (##unchecked-structure-set!
       _%klass199945%_
       _%val199947%_
       '13
       class::t
       'interface)))
  (define class-type-initializer
    (lambda (_%klass199943%_)
      (##structure-ref _%klass199943%_ '14 class::t 'initializer)))
  (define &class-type-initializer
    (lambda (_%klass199941%_)
      (##unchecked-structure-ref _%klass199941%_ '14 class::t 'initializer)))
  (define class-type-initializer-set!
    (lambda (_%klass199938%_ _%val199939%_)
      (##structure-set!
       _%klass199938%_
       _%val199939%_
       '14
       class::t
       'initializer)))
  (define &class-type-initializer-set!
    (lambda (_%klass199933%_ _%val199935%_)
      (##unchecked-structure-set!
       _%klass199933%_
       _%val199935%_
       '14
       class::t
       'initializer)))
  (define type-field-list
    (lambda (_%type199813%_)
      (letrec ((_%__fields->list199820%_
                (lambda (_%fields199883%_)
                  (let* ((_%fields199892%_ _%fields199883%_)
                         (_%fields-len199904%_
                          (##vector-length _%fields199892%_)))
                    (let _%loop199906%_ ((_%i199908%_ '0) (_%r199909%_ '()))
                      (let ((_%i199921%_ _%i199908%_))
                        (if (##fx< _%i199921%_ _%fields-len199904%_)
                            (let ((__tmp202699 (##fx+ _%i199921%_ '3))
                                  (__tmp202698
                                   (cons (vector-ref
                                          _%fields199892%_
                                          _%i199921%_)
                                         _%r199909%_)))
                              (declare (not safe))
                              (_%loop199906%_ __tmp202699 __tmp202698))
                            (reverse! _%r199909%_)))))))
               (_%fields->list199821%_
                (lambda (_%fields199862%_)
                  (let ((_%fields199871%_ _%fields199862%_))
                    (declare (not safe))
                    (_%__fields->list199820%_ _%fields199871%_)))))
        (let _%loop199823%_ ((_%type199825%_ _%type199813%_))
          (if (##type? _%type199825%_)
              (if (eq? _%type199825%_ ##type-type)
                  '()
                  (let ((_%$e199829%_ (##type-super _%type199825%_)))
                    (if _%$e199829%_
                        (let ((_%super199832%_ _%$e199829%_))
                          (append (let ()
                                    (declare (not safe))
                                    (_%loop199823%_ _%super199832%_))
                                  (let* ((_%fields199834%_
                                          (##type-fields _%type199825%_))
                                         (_%fields199838%_ _%fields199834%_))
                                    (declare (not safe))
                                    (_%__fields->list199820%_
                                     _%fields199838%_))))
                        (let* ((_%fields199850%_
                                (##type-fields _%type199825%_))
                               (_%fields199854%_ _%fields199850%_))
                          (declare (not safe))
                          (_%__fields->list199820%_ _%fields199854%_)))))
              '())))))
  (define __class-type-field-list
    (lambda (_%klass199768%_)
      (let ((_%klass199777%_ _%klass199768%_))
        (letrec ((_%get-fields!199789%_
                  (lambda (_%klass199804%_ _%type199805%_)
                    (let ((_%fields199807%_ (type-field-list _%type199805%_)))
                      (##structure-set!
                       _%klass199804%_
                       (cons (cons 'fields: _%fields199807%_)
                             (##structure-ref _%klass199804%_ '9 class::t '#f))
                       '9
                       class::t
                       '#f)
                      _%fields199807%_))))
          (let* ((_%props199791%_
                  (##unchecked-structure-ref _%klass199777%_ '9 '#f '#f))
                 (_%$e199793%_
                  (let () (##fast-call agetq__0 'fields: _%props199791%_))))
            (if _%$e199793%_
                _%$e199793%_
                (let ((_%$e199796%_
                       (let ()
                         (##fast-call
                          agetq__0
                          'system-type:
                          _%props199791%_))))
                  (if _%$e199796%_
                      (let ()
                        (declare (not safe))
                        (_%get-fields!199789%_ _%klass199777%_ _%$e199796%_))
                      (let ()
                        (declare (not safe))
                        (_%get-fields!199789%_
                         _%klass199777%_
                         _%klass199777%_))))))))))
  (define class-type-field-list
    (lambda (_%klass199744%_)
      (let ((_%klass199756%_
             (let ((_%val199753%_ _%klass199744%_))
               (if (##structure-instance-of? _%val199753%_ 'class)
                   _%val199753%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@429.30-429.35"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val199753%_))
                     '#!void)))))
        (__class-type-field-list _%klass199756%_))))
  (define __class-type-slot-list
    (lambda (_%klass199723%_)
      (let ((_%klass199732%_ _%klass199723%_))
        (vector->list
         (##unchecked-structure-ref _%klass199732%_ '7 '#f '#f)
         '1))))
  (define class-type-slot-list
    (lambda (_%klass199699%_)
      (let ((_%klass199711%_
             (let ((_%val199708%_ _%klass199699%_))
               (if (##structure-instance-of? _%val199708%_ 'class)
                   _%val199708%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@445.29-445.34"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val199708%_))
                     '#!void)))))
        (__class-type-slot-list _%klass199711%_))))
  (define __class-type-field-count
    (lambda (_%klass199678%_)
      (let ((_%klass199687%_ _%klass199678%_))
        (##fx- (##vector-length
                (##unchecked-structure-ref _%klass199687%_ '7 '#f '#f))
               '1))))
  (define class-type-field-count
    (lambda (_%klass199654%_)
      (let ((_%klass199666%_
             (let ((_%val199663%_ _%klass199654%_))
               (if (##structure-instance-of? _%val199663%_ 'class)
                   _%val199663%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@448.31-448.36"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val199663%_))
                     '#!void)))))
        (__class-type-field-count _%klass199666%_))))
  (define __class-type-seal!
    (lambda (_%klass199611%_)
      (let ((_%klass199620%_ _%klass199611%_))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again199634%_ ((_%spin199637%_ '0))
            (if (##fx= (##vector-cas! __class-type-properties-lock '0 '1 '0)
                       '0)
                (##vector-set!
                 __class-type-properties-lock
                 '1
                 (current-thread))
                (if (##fx< _%spin199637%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp202700 (##fx+ _%spin199637%_ '1)))
                        (declare (not safe))
                        (_%again199634%_ __tmp202700)))
                    (let ((_%owner199643%_
                           (##vector-ref __class-type-properties-lock '1)))
                      (if (eq? _%owner199643%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner199643%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again199634%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r199649%_
               (begin
                 (##unchecked-structure-set!
                  _%klass199620%_
                  (##fxior class-type-flag-sealed
                           (##type-flags _%klass199620%_))
                  '3
                  class::t
                  class-type-seal!)
                 (##unchecked-structure-set!
                  _%klass199620%_
                  '#f
                  '14
                  '#f
                  '#f))))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! __class-type-properties-lock '1 '#f)
              (##vector-cas! __class-type-properties-lock '0 '0 '1)))
          _%$r199649%_)
        '#!void)))
  (define class-type-seal!
    (lambda (_%klass199587%_)
      (let ((_%klass199599%_
             (let ((_%val199596%_ _%klass199587%_))
               (if (##structure-instance-of? _%val199596%_ 'class)
                   _%val199596%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@450.25-450.30"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val199596%_))
                     '#!void)))))
        (__class-type-seal! _%klass199599%_))))
  (define __class-type-properties-lock (vector '0 '#f))
  (define __class-type-properties-put!
    (lambda (_%klass199537%_ _%key199538%_ _%val199539%_)
      (let* ((_%klass199548%_ _%klass199537%_) (_%key199553%_ _%key199538%_))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again199565%_ ((_%spin199568%_ '0))
            (if (##fx= (##vector-cas! __class-type-properties-lock '0 '1 '0)
                       '0)
                (##vector-set!
                 __class-type-properties-lock
                 '1
                 (current-thread))
                (if (##fx< _%spin199568%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp202701 (##fx+ _%spin199568%_ '1)))
                        (declare (not safe))
                        (_%again199565%_ __tmp202701)))
                    (let ((_%owner199574%_
                           (##vector-ref __class-type-properties-lock '1)))
                      (if (eq? _%owner199574%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner199574%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again199565%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r199582%_
               (let ((_%props199580%_
                      (##unchecked-structure-ref _%klass199548%_ '9 '#f '#f)))
                 (if (assq _%key199553%_ _%props199580%_)
                     '#!void
                     (##unchecked-structure-set!
                      _%klass199548%_
                      (cons (cons _%key199553%_ _%val199539%_) _%props199580%_)
                      '9
                      '#f
                      '#f)))))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! __class-type-properties-lock '1 '#f)
              (##vector-cas! __class-type-properties-lock '0 '0 '1)))
          _%$r199582%_))))
  (define class-type-properties-put!
    (lambda (_%klass199505%_ _%key199506%_ _%val199507%_)
      (let* ((_%klass199519%_
              (let ((_%val199516%_ _%klass199505%_))
                (if (##structure-instance-of? _%val199516%_ 'class)
                    _%val199516%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@462.35-462.40"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val199516%_))
                      '#!void))))
             (_%key199527%_
              (let ((_%val199524%_ _%key199506%_))
                (if (keyword? _%val199524%_)
                    _%val199524%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@462.52-462.55"
                         'contract:
                         '(keyword? val)
                         'value:
                         _%val199524%_))
                      '#!void)))))
        (__class-type-properties-put!
         _%klass199519%_
         _%key199527%_
         _%val199507%_))))
  (define __class-type-printable-slots
    (lambda (_%klass199369%_)
      (let ((_%klass199378%_ _%klass199369%_))
        (letrec ((_%get-field-vector199390%_
                  (lambda (_%type199489%_)
                    (let _%loop199491%_ ((_%type199493%_ _%type199489%_))
                      (let* ((_%fields199495%_ (##type-fields _%type199493%_))
                             (_%$e199497%_ (##type-super _%type199493%_)))
                        (if _%$e199497%_
                            (let* ((_%super199500%_ _%$e199497%_)
                                   (_%super-fields199502%_
                                    (let ()
                                      (declare (not safe))
                                      (_%loop199491%_ _%super199500%_))))
                              (vector-append
                               _%super-fields199502%_
                               _%fields199495%_))
                            _%fields199495%_)))))
                 (_%get-printable-slot-alist199391%_
                  (lambda (_%type199443%_)
                    (let* ((_%fields199445%_
                            (let ()
                              (declare (not safe))
                              (_%get-field-vector199390%_ _%type199443%_)))
                           (_%count199447%_ (vector-length _%fields199445%_)))
                      (let _%loop199450%_ ((_%i199452%_ '0)
                                           (_%offset199453%_ '1)
                                           (_%r199454%_ '()))
                        (let* ((_%i199468%_ _%i199452%_)
                               (_%offset199473%_ _%offset199453%_))
                          (if (##fx< _%i199468%_ _%count199447%_)
                              (let ((_%slot-name199483%_
                                     (vector-ref _%fields199445%_ _%i199468%_))
                                    (_%slot-flags199484%_
                                     (vector-ref
                                      _%fields199445%_
                                      (##fx+ _%i199468%_ '1)))
                                    (_%next-i199485%_ (##fx+ _%i199468%_ '3)))
                                (if (##fx= (fxand _%slot-flags199484%_ '1) '0)
                                    (let ((__tmp202703
                                           (##fx+ _%offset199473%_ '1))
                                          (__tmp202702
                                           (cons (cons _%slot-name199483%_
                                                       _%offset199473%_)
                                                 _%r199454%_)))
                                      (declare (not safe))
                                      (_%loop199450%_
                                       _%next-i199485%_
                                       __tmp202703
                                       __tmp202702))
                                    (let ((__tmp202704
                                           (##fx+ _%offset199473%_ '1)))
                                      (declare (not safe))
                                      (_%loop199450%_
                                       _%next-i199485%_
                                       __tmp202704
                                       _%r199454%_))))
                              (reverse! _%r199454%_)))))))
                 (_%get-printable-slots!199392%_
                  (lambda (_%klass199407%_ _%type199408%_)
                    (let ((_%printable199410%_
                           (let ()
                             (declare (not safe))
                             (_%get-printable-slot-alist199391%_
                              _%type199408%_))))
                      (let* ((_%klass199412%_ _%klass199407%_)
                             (_%key199415%_ 'printable-slots:)
                             (_%val199418%_ _%printable199410%_)
                             (_%klass199425%_
                              (let ((_%val199422%_ _%klass199412%_))
                                (if (##structure-instance-of?
                                     _%val199422%_
                                     'class)
                                    _%val199422%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         'gerbil/runtime/mop
                                         'contract:
                                         '(class-type? val)
                                         'value:
                                         _%val199422%_))
                                      '#!void))))
                             (_%key199439%_
                              (let ((_%val199436%_ _%key199415%_))
                                _%val199436%_)))
                        (__class-type-properties-put!
                         _%klass199425%_
                         _%key199439%_
                         _%val199418%_))
                      _%printable199410%_))))
          (let* ((_%props199394%_
                  (##unchecked-structure-ref _%klass199378%_ '9 '#f '#f))
                 (_%$e199396%_
                  (let ()
                    (##fast-call agetq__0 'printable-slots: _%props199394%_))))
            (if _%$e199396%_
                _%$e199396%_
                (let ((_%$e199399%_
                       (let ()
                         (##fast-call
                          agetq__0
                          'system-type:
                          _%props199394%_))))
                  (if _%$e199399%_
                      (let ()
                        (declare (not safe))
                        (_%get-printable-slots!199392%_
                         _%klass199378%_
                         _%$e199399%_))
                      (let ()
                        (declare (not safe))
                        (_%get-printable-slots!199392%_
                         _%klass199378%_
                         _%klass199378%_))))))))))
  (define class-type-printable-slots
    (lambda (_%klass199345%_)
      (let ((_%klass199357%_
             (let ((_%val199354%_ _%klass199345%_))
               (if (##structure-instance-of? _%val199354%_ 'class)
                   _%val199354%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@471.35-471.40"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val199354%_))
                     '#!void)))))
        (__class-type-printable-slots _%klass199357%_))))
  (define __substruct?
    (lambda (_%maybe-sub-struct199310%_ _%maybe-super-struct199311%_)
      (let* ((_%maybe-sub-struct199320%_ _%maybe-sub-struct199310%_)
             (_%maybe-super-struct199325%_ _%maybe-super-struct199311%_)
             (_%maybe-super-struct-id199335%_
              (##type-id _%maybe-super-struct199325%_)))
        (let _%lp199337%_ ((_%super-struct199339%_ _%maybe-sub-struct199320%_))
          (if _%super-struct199339%_
              (if (eq? _%maybe-super-struct-id199335%_
                       (##type-id _%super-struct199339%_))
                  '#t
                  (let ((__tmp202705 (##type-super _%super-struct199339%_)))
                    (declare (not safe))
                    (_%lp199337%_ __tmp202705)))
              '#f)))))
  (define substruct?
    (lambda (_%maybe-sub-struct199279%_ _%maybe-super-struct199280%_)
      (let* ((_%maybe-sub-struct199292%_
              (let ((_%val199289%_ _%maybe-sub-struct199279%_))
                (if (##structure-instance-of? _%val199289%_ 'class)
                    _%val199289%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@517.19-517.35"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val199289%_))
                      '#!void))))
             (_%maybe-super-struct199300%_
              (let ((_%val199297%_ _%maybe-super-struct199280%_))
                (if (##structure-instance-of? _%val199297%_ 'class)
                    _%val199297%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@517.47-517.65"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val199297%_))
                      '#!void)))))
        (__substruct?
         _%maybe-sub-struct199292%_
         _%maybe-super-struct199300%_))))
  (define base-struct/1
    (lambda (_%klass199259%_)
      (if (##structure-instance-of? _%klass199259%_ 'class)
          (if (let* ((_%klass199262%_ _%klass199259%_)
                     (_%klass199269%_
                      (let ((_%val199266%_ _%klass199262%_)) _%val199266%_)))
                (__class-type-struct? _%klass199269%_))
              _%klass199259%_
              (##type-super _%klass199259%_))
          (if _%klass199259%_
              (error '"not a class or false" _%klass199259%_)
              '#f))))
  (define base-struct/2
    (lambda (_%klass1199194%_ _%klass2199195%_)
      (let ((_%s1199197%_ (base-struct/1 _%klass1199194%_))
            (_%s2199198%_ (base-struct/1 _%klass2199195%_)))
        (if (or (not _%s1199197%_)
                (and _%s2199198%_
                     (let* ((_%maybe-sub-struct199203%_ _%s1199197%_)
                            (_%maybe-super-struct199206%_ _%s2199198%_)
                            (_%maybe-sub-struct199213%_
                             (let ((_%val199210%_ _%maybe-sub-struct199203%_))
                               (if (##structure-instance-of?
                                    _%val199210%_
                                    'class)
                                   _%val199210%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        'gerbil/runtime/mop
                                        'contract:
                                        '(class-type? val)
                                        'value:
                                        _%val199210%_))
                                     '#!void))))
                            (_%maybe-super-struct199225%_
                             (let ((_%val199222%_
                                    _%maybe-super-struct199206%_))
                               (if (##structure-instance-of?
                                    _%val199222%_
                                    'class)
                                   _%val199222%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        'gerbil/runtime/mop
                                        'contract:
                                        '(class-type? val)
                                        'value:
                                        _%val199222%_))
                                     '#!void)))))
                       (__substruct?
                        _%maybe-sub-struct199213%_
                        _%maybe-super-struct199225%_))))
            _%s2199198%_
            (if (or (not _%s2199198%_)
                    (and _%s1199197%_
                         (let* ((_%maybe-sub-struct199233%_ _%s2199198%_)
                                (_%maybe-super-struct199236%_ _%s1199197%_)
                                (_%maybe-sub-struct199243%_
                                 (let ((_%val199240%_
                                        _%maybe-sub-struct199233%_))
                                   (if (##structure-instance-of?
                                        _%val199240%_
                                        'class)
                                       _%val199240%_
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (raise-contract-violation-error
                                            '"contract violation"
                                            'context:
                                            'gerbil/runtime/mop
                                            'contract:
                                            '(class-type? val)
                                            'value:
                                            _%val199240%_))
                                         '#!void))))
                                (_%maybe-super-struct199253%_
                                 (let ((_%val199250%_
                                        _%maybe-super-struct199236%_))
                                   (if (##structure-instance-of?
                                        _%val199250%_
                                        'class)
                                       _%val199250%_
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (raise-contract-violation-error
                                            '"contract violation"
                                            'context:
                                            'gerbil/runtime/mop
                                            'contract:
                                            '(class-type? val)
                                            'value:
                                            _%val199250%_))
                                         '#!void)))))
                           (__substruct?
                            _%maybe-sub-struct199243%_
                            _%maybe-super-struct199253%_))))
                _%s1199197%_
                (error '"bad mixin: incompatible struct bases"
                       _%klass1199194%_
                       _%klass2199195%_
                       _%s1199197%_
                       _%s2199198%_))))))
  (define base-struct/list
    (lambda (_%all-supers199049%_)
      (let* ((_%$%all-supers199050199075%_ _%all-supers199049%_)
             (_%$%E199055199079%_
              (lambda ()
                (error '"No clause matching"
                       _%$%all-supers199050199075%_
                       '([])
                       '([x])
                       '([x y])
                       '([x y ...]))
                '#!void)))
        (let ((_%$%K199073199191%_ (lambda () '#f))
              (_%$%K199070199177%_
               (lambda (_%x199175%_) (base-struct/1 _%x199175%_)))
              (_%$%K199065199154%_
               (lambda (_%y199151%_ _%x199152%_)
                 (base-struct/2 _%x199152%_ _%y199151%_)))
              (_%$%K199056199116%_
               (lambda (_%y199083%_ _%x199084%_)
                 (let* ((_%f199104%_ base-struct/2)
                        (_%iv199107%_ _%x199084%_)
                        (_%lst199110%_ _%y199083%_))
                   (##fast-call
                    __foldr__case0
                    _%f199104%_
                    _%iv199107%_
                    _%lst199110%_)))))
          (let* ((_%__match202533202534%_
                  (lambda (_%$%hd199057199119%_ _%$%tl199058199121%_)
                    (let ((_%x199124%_ _%$%hd199057199119%_))
                      (letrec ((_%$%splice-rest199060199126%_
                                (lambda (_%$%rest199064199133%_ _%y199135%_)
                                  (if (null? _%$%rest199064199133%_)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K199056199116%_
                                         _%y199135%_
                                         _%x199124%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E199055199079%_)))))
                               (_%$%splice-try199062199128%_
                                (lambda (_%$%hd199063199137%_
                                         _%$%rest199064199139%_
                                         _%$%y199059199140%_)
                                  (let ((_%y199142%_ _%$%hd199063199137%_))
                                    (let ((__tmp202707
                                           (##cdr _%$%rest199064199139%_))
                                          (__tmp202706
                                           (cons _%y199142%_
                                                 _%$%y199059199140%_)))
                                      (declare (not safe))
                                      (_%$%splice-loop199061199130%_
                                       __tmp202707
                                       __tmp202706)))))
                               (_%$%splice-loop199061199130%_
                                (lambda (_%$%rest199064199144%_
                                         _%$%y199059199145%_)
                                  (if (pair? _%$%rest199064199144%_)
                                      (let ((__tmp202708
                                             (##car _%$%rest199064199144%_)))
                                        (declare (not safe))
                                        (_%$%splice-try199062199128%_
                                         __tmp202708
                                         _%$%rest199064199144%_
                                         _%$%y199059199145%_))
                                      (let ((__tmp202709
                                             (reverse _%$%y199059199145%_)))
                                        (declare (not safe))
                                        (_%$%splice-rest199060199126%_
                                         _%$%rest199064199144%_
                                         __tmp202709))))))
                        (let ()
                          (declare (not safe))
                          (_%$%splice-loop199061199130%_
                           _%$%tl199058199121%_
                           '()))))))
                 (_%$%try-match199052199187%_
                  (lambda ()
                    (if (pair? _%$%all-supers199050199075%_)
                        (let ((_%$%tl199072199182%_
                               (##cdr _%$%all-supers199050199075%_))
                              (_%$%hd199071199180%_
                               (##car _%$%all-supers199050199075%_)))
                          (if (null? _%$%tl199072199182%_)
                              (let ((_%x199185%_ _%$%hd199071199180%_))
                                (base-struct/1 _%x199185%_))
                              (if (pair? _%$%tl199072199182%_)
                                  (let ((_%$%tl199069199166%_
                                         (##cdr _%$%tl199072199182%_))
                                        (_%$%hd199068199164%_
                                         (##car _%$%tl199072199182%_)))
                                    (if (null? _%$%tl199069199166%_)
                                        (let ((_%x199162%_
                                               _%$%hd199071199180%_)
                                              (_%y199169%_
                                               _%$%hd199068199164%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K199065199154%_
                                             _%y199169%_
                                             _%x199162%_)))
                                        (_%__match202533202534%_
                                         _%$%hd199071199180%_
                                         _%$%tl199072199182%_)))
                                  (_%__match202533202534%_
                                   _%$%hd199071199180%_
                                   _%$%tl199072199182%_))))
                        (let () (declare (not safe)) (_%$%E199055199079%_))))))
            (if (null? _%$%all-supers199050199075%_)
                (let () (declare (not safe)) (_%$%K199073199191%_))
                (let ()
                  (declare (not safe))
                  (_%$%try-match199052199187%_))))))))
  (define base-struct
    (lambda _%all-supers199047%_ (base-struct/list _%all-supers199047%_)))
  (define find-super-constructor
    (lambda (_%super198998%_)
      (let _%lp199000%_ ((_%rest199002%_ _%super198998%_)
                         (_%constructor199003%_ '#f))
        (let* ((_%$%rest199004199012%_ _%rest199002%_)
               (_%$%else199006199020%_ (lambda () _%constructor199003%_))
               (_%$%K199008199035%_
                (lambda (_%rest199023%_ _%hd199024%_)
                  (let ((_%$e199026%_
                         (##unchecked-structure-ref _%hd199024%_ '10 '#f '#f)))
                    (if _%$e199026%_
                        (let ((_%xconstructor199029%_ _%$e199026%_))
                          (if (or (not _%constructor199003%_)
                                  (eq? _%constructor199003%_
                                       _%xconstructor199029%_))
                              (let ()
                                (declare (not safe))
                                (_%lp199000%_
                                 _%rest199023%_
                                 _%xconstructor199029%_))
                              (error '"conflicting implicit constructors"
                                     _%constructor199003%_
                                     _%xconstructor199029%_)))
                        (let ()
                          (declare (not safe))
                          (_%lp199000%_
                           _%rest199023%_
                           _%constructor199003%_)))))))
          (if (pair? _%$%rest199004199012%_)
              (let ((_%$%hd199009199038%_ (##car _%$%rest199004199012%_))
                    (_%$%tl199010199040%_ (##cdr _%$%rest199004199012%_)))
                (let* ((_%hd199043%_ _%$%hd199009199038%_)
                       (_%rest199045%_ _%$%tl199010199040%_))
                  (declare (not safe))
                  (_%$%K199008199035%_ _%rest199045%_ _%hd199043%_)))
              (let () (declare (not safe)) (_%$%else199006199020%_)))))))
  (define compute-class-slots
    (lambda (_%class-precedence-list198990%_ _%direct-slots198991%_)
      (let ((__tmp202711
             (lambda (_%mixin198993%_)
               (let ((__tmp202712
                      (##unchecked-structure-ref _%mixin198993%_ '9 '#f '#f)))
                 (##fast-call agetq__case1 'direct-slots: __tmp202712 '()))))
            (__tmp202710
             (lambda (_%slot-list198995%_ _%slot-table198996%_)
               (values (list->vector _%slot-list198995%_)
                       _%slot-table198996%_))))
        (##fast-call
         c4-compute-class-slots
         _%class-precedence-list198990%_
         _%direct-slots198991%_
         __tmp202711
         __tmp202710))))
  (define @contract-make-class-type-constructor-1
    (lambda (_%id198960%_
             _%name198961%_
             _%direct-supers198962%_
             _%direct-slots198963%_
             _%properties198964%_
             _%constructor198965%_)
      (let* ((_%id198967%_ _%id198960%_)
             (_%name198971%_ _%name198961%_)
             (_%direct-supers198974%_ _%direct-supers198962%_)
             (_%direct-slots198977%_ _%direct-slots198963%_)
             (_%properties198980%_ _%properties198964%_)
             (_%$e198987%_ (not _%constructor198965%_)))
        (if _%$e198987%_ _%$e198987%_ (symbol? _%constructor198965%_)))))
  (define __make-class-type
    (lambda (_%id198727%_
             _%name198728%_
             _%direct-supers198729%_
             _%direct-slots198730%_
             _%properties198731%_
             _%constructor198732%_)
      (let* ((_%id198741%_ _%id198727%_)
             (_%name198746%_ _%name198728%_)
             (_%direct-supers198749%_ _%direct-supers198729%_)
             (_%direct-slots198752%_ _%direct-slots198730%_)
             (_%properties198755%_ _%properties198731%_)
             (_%constructor198758%_ _%constructor198732%_))
        (let ((_%$e198815%_
               (let* ((_%pred198806%_ (lambda (_%$obj198803%_) (not '#t)))
                      (_%lst198809%_ _%direct-supers198749%_))
                 (##fast-call __find _%pred198806%_ _%lst198809%_))))
          (if _%$e198815%_
              (error '"Illegal super class; not a class descriptor"
                     _%$e198815%_)
              (let ((_%$e198835%_
                     (let* ((_%pred198826%_ __class-type-final?)
                            (_%lst198829%_ _%direct-supers198749%_))
                       (##fast-call __find _%pred198826%_ _%lst198829%_))))
                (if _%$e198835%_
                    (error '"Cannot extend final class" _%$e198835%_)
                    '#!void))))
        (let ((_g202713_ (compute-precedence-list _%direct-supers198749%_)))
          (begin
            #!void
            (let ((_%precedence-list198842%_ (##values-ref _g202713_ 0))
                  (_%struct-super198843%_ (##values-ref _g202713_ 1)))
              (let ((_g202714_
                     (compute-class-slots
                      _%precedence-list198842%_
                      _%direct-slots198752%_)))
                (begin
                  (let ((_g202715_
                         (if (##values? _g202714_)
                             (##values-length _g202714_)
                             1)))
                    (if (not (##fx= _g202715_ 2))
                        (error "Context expects 2 values" _g202715_)))
                  (let ((_%slot-vector198845%_ (##values-ref _g202714_ 0))
                        (_%slot-table198846%_ (##values-ref _g202714_ 1)))
                    (let* ((_%properties198848%_
                            (cons (cons 'direct-slots: _%direct-slots198752%_)
                                  (cons (cons 'direct-supers:
                                              _%direct-supers198749%_)
                                        _%properties198755%_)))
                           (_%constructor*198853%_
                            (let ((_%$e198850%_ _%constructor198758%_))
                              (if _%$e198850%_
                                  _%$e198850%_
                                  (find-super-constructor
                                   _%direct-supers198749%_))))
                           (_%precedence-list198957%_
                            (if (or (let ()
                                      (##fast-call
                                       agetq__0
                                       'system:
                                       _%properties198848%_))
                                    (memq object::t _%precedence-list198842%_))
                                _%precedence-list198842%_
                                (let _%loop198858%_ ((_%tail198860%_
                                                      _%precedence-list198842%_)
                                                     (_%head198861%_ '()))
                                  (let* ((_%$%tail198862198870%_
                                          _%tail198860%_)
                                         (_%$%else198864198912%_
                                          (lambda ()
                                            (let* ((_%f198900%_ cons)
                                                   (_%iv198903%_
                                                    (cons object::t
                                                          (cons t::t '())))
                                                   (_%lst198906%_
                                                    _%head198861%_))
                                              (##fast-call
                                               __foldl__case0
                                               _%f198900%_
                                               _%iv198903%_
                                               _%lst198906%_))))
                                         (_%$%K198866198945%_
                                          (lambda (_%rest198915%_ _%hd198916%_)
                                            (if (eq? _%hd198916%_ t::t)
                                                (let* ((_%f198933%_ cons)
                                                       (_%iv198936%_
                                                        (cons object::t
                                                              _%tail198860%_))
                                                       (_%lst198939%_
                                                        _%head198861%_))
                                                  (##fast-call
                                                   __foldl__case0
                                                   _%f198933%_
                                                   _%iv198936%_
                                                   _%lst198939%_))
                                                (let ((__tmp202716
                                                       (cons _%hd198916%_
                                                             _%head198861%_)))
                                                  (declare (not safe))
                                                  (_%loop198858%_
                                                   _%rest198915%_
                                                   __tmp202716))))))
                                    (if (pair? _%$%tail198862198870%_)
                                        (let ((_%$%hd198867198948%_
                                               (##car _%$%tail198862198870%_))
                                              (_%$%tl198868198950%_
                                               (##cdr _%$%tail198862198870%_)))
                                          (let* ((_%hd198953%_
                                                  _%$%hd198867198948%_)
                                                 (_%rest198955%_
                                                  _%$%tl198868198950%_))
                                            (declare (not safe))
                                            (_%$%K198866198945%_
                                             _%rest198955%_
                                             _%hd198953%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else198864198912%_))))))))
                      (make-class-type-descriptor
                       _%id198741%_
                       _%name198746%_
                       _%struct-super198843%_
                       _%precedence-list198957%_
                       _%slot-vector198845%_
                       _%properties198848%_
                       _%constructor*198853%_
                       _%slot-table198846%_
                       '#f)))))))))))
  (define make-class-type
    (lambda (_%id198626%_
             _%name198627%_
             _%direct-supers198628%_
             _%direct-slots198629%_
             _%properties198630%_
             _%constructor198631%_)
      (let* ((_%id198643%_
              (let ((_%val198640%_ _%id198626%_))
                (if (symbol? _%val198640%_)
                    _%val198640%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@593.24-593.26"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val198640%_))
                      '#!void))))
             (_%name198651%_
              (let ((_%val198648%_ _%name198627%_))
                (if (symbol? _%val198648%_)
                    _%val198648%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@594.24-594.28"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val198648%_))
                      '#!void))))
             (_%direct-supers198659%_
              (let ((_%val198654%_ _%direct-supers198628%_))
                (if (let ()
                      (##fast-call list-of?__1 class-type? _%val198654%_))
                    _%val198654%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@595.24-595.37"
                         'contract:
                         '((lambda (val)
                             (and (true val) (list-of? class-type? val)))
                           val)
                         'value:
                         _%val198654%_))
                      '#!void))))
             (_%direct-slots198667%_
              (let ((_%val198662%_ _%direct-slots198629%_))
                (if (let () (##fast-call list-of?__1 symbol? _%val198662%_))
                    _%val198662%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@596.24-596.36"
                         'contract:
                         '((lambda (val)
                             (and (true val) (list-of? symbol? val)))
                           val)
                         'value:
                         _%val198662%_))
                      '#!void))))
             (_%properties198677%_
              (let ((_%val198670%_ _%properties198630%_))
                (if (let ((__tmp202717
                           (lambda (_%val198675%_)
                             (and (pair? _%val198675%_) '#t))))
                      (##fast-call list-of?__1 __tmp202717 _%val198670%_))
                    _%val198670%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@597.24-597.34"
                         'contract:
                         '((lambda (val)
                             (and (true val)
                                  (list-of?
                                   (lambda (val)
                                     (and (pair? val)
                                          (pair-fields? true true val)))
                                   val)))
                           val)
                         'value:
                         _%val198670%_))
                      '#!void)))))
        (if (or (not _%constructor198631%_) (symbol? _%constructor198631%_))
            (let ((_%constructor198687%_ _%constructor198631%_))
              (__make-class-type
               _%id198643%_
               _%name198651%_
               _%direct-supers198659%_
               _%direct-slots198667%_
               _%properties198677%_
               _%constructor198687%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 '"\"gerbil/runtime/mop.ss\"@598.24-598.35"
                 'contract:
                 '(? (or not symbol?))
                 'value:
                 _%constructor198631%_))
              '#!void)))))
  (define __class-precedence-list
    (lambda (_%klass198605%_)
      (let ((_%klass198614%_ _%klass198605%_))
        (cons _%klass198614%_
              (##unchecked-structure-ref _%klass198614%_ '6 '#f '#f)))))
  (define class-precedence-list
    (lambda (_%klass198581%_)
      (let ((_%klass198593%_
             (let ((_%val198590%_ _%klass198581%_))
               (if (##structure-instance-of? _%val198590%_ 'class)
                   _%val198590%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@631.30-631.35"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val198590%_))
                     '#!void)))))
        (__class-precedence-list _%klass198593%_))))
  (define compute-precedence-list
    (lambda (_%direct-supers198579%_)
      (let ()
        (##fast-call
         c4-linearize__%
         '#f
         class-precedence-list
         class-type-struct?
         eq?
         ##type-name
         '()
         _%direct-supers198579%_))))
  (define __make-class-predicate
    (lambda (_%klass198494%_)
      (let* ((_%klass198503%_ _%klass198494%_)
             (_%tid198515%_ (##type-id _%klass198503%_)))
        (if (let* ((_%type198517%_ _%klass198503%_)
                   (_%type198524%_
                    (let ((_%val198521%_ _%type198517%_)) _%val198521%_)))
              (__class-type-final? _%type198524%_))
            (lambda (_%$%g198532198534%_)
              (##structure-direct-instance-of?
               _%$%g198532198534%_
               _%tid198515%_))
            (if (let* ((_%klass198537%_ _%klass198503%_)
                       (_%klass198544%_
                        (let ((_%val198541%_ _%klass198537%_)) _%val198541%_)))
                  (__class-type-struct? _%klass198544%_))
                (lambda (_%$%g198550198552%_)
                  (##structure-instance-of? _%$%g198550198552%_ _%tid198515%_))
                (lambda (_%$%g198555198557%_)
                  (let* ((_%klass198560%_ _%klass198503%_)
                         (_%obj198563%_ _%$%g198555198557%_)
                         (_%klass198570%_
                          (let ((_%val198567%_ _%klass198560%_))
                            _%val198567%_)))
                    (__class-instance? _%klass198570%_ _%obj198563%_))))))))
  (define make-class-predicate
    (lambda (_%klass198470%_)
      (let ((_%klass198482%_
             (let ((_%val198479%_ _%klass198470%_))
               (if (##structure-instance-of? _%val198479%_ 'class)
                   _%val198479%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@644.29-644.34"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val198479%_))
                     '#!void)))))
        (__make-class-predicate _%klass198482%_))))
  (define __make-class-slot-accessor
    (lambda (_%klass198406%_ _%slot198407%_)
      (let* ((_%klass198416%_ _%klass198406%_)
             (_%slot198421%_ _%slot198407%_)
             (_%field198431%_
              (let ((__tmp202718
                     (##unchecked-structure-ref _%klass198416%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp202718
                 _%slot198421%_
                 '#f))))
        (if _%field198431%_
            (if (let* ((_%type198435%_ _%klass198416%_)
                       (_%type198442%_
                        (let ((_%val198439%_ _%type198435%_)) _%val198439%_)))
                  (__class-type-final? _%type198442%_))
                (make-final-slot-accessor
                 _%klass198416%_
                 _%slot198421%_
                 _%field198431%_)
                (if (let* ((_%klass198451%_ _%klass198416%_)
                           (_%klass198458%_
                            (let ((_%val198455%_ _%klass198451%_))
                              _%val198455%_)))
                      (__class-type-struct? _%klass198458%_))
                    (make-struct-slot-accessor
                     _%klass198416%_
                     _%slot198421%_
                     _%field198431%_)
                    (if (let ((_%strukt198465%_
                               (base-struct/1 _%klass198416%_)))
                          (and (##structure-instance-of?
                                _%strukt198465%_
                                'class)
                               (##fx< _%field198431%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt198465%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-subclass-slot-accessor
                         _%klass198416%_
                         _%slot198421%_
                         _%field198431%_)
                        (make-class-cached-slot-accessor
                         _%klass198416%_
                         _%slot198421%_
                         _%field198431%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass198416%_
                     'slot:
                     _%slot198421%_)
              '#!void)))))
  (define make-class-slot-accessor
    (lambda (_%klass198375%_ _%slot198376%_)
      (let* ((_%klass198388%_
              (let ((_%val198385%_ _%klass198375%_))
                (if (##structure-instance-of? _%val198385%_ 'class)
                    _%val198385%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@675.33-675.38"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val198385%_))
                      '#!void))))
             (_%slot198396%_
              (let ((_%val198393%_ _%slot198376%_))
                (if (symbol? _%val198393%_)
                    _%val198393%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@675.50-675.54"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val198393%_))
                      '#!void)))))
        (__make-class-slot-accessor _%klass198388%_ _%slot198396%_))))
  (define __make-class-slot-mutator
    (lambda (_%klass198311%_ _%slot198312%_)
      (let* ((_%klass198321%_ _%klass198311%_)
             (_%slot198326%_ _%slot198312%_)
             (_%field198336%_
              (let ((__tmp202719
                     (##unchecked-structure-ref _%klass198321%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp202719
                 _%slot198326%_
                 '#f))))
        (if _%field198336%_
            (if (let* ((_%type198340%_ _%klass198321%_)
                       (_%type198347%_
                        (let ((_%val198344%_ _%type198340%_)) _%val198344%_)))
                  (__class-type-final? _%type198347%_))
                (make-final-slot-mutator
                 _%klass198321%_
                 _%slot198326%_
                 _%field198336%_)
                (if (let* ((_%klass198356%_ _%klass198321%_)
                           (_%klass198363%_
                            (let ((_%val198360%_ _%klass198356%_))
                              _%val198360%_)))
                      (__class-type-struct? _%klass198363%_))
                    (make-struct-slot-mutator
                     _%klass198321%_
                     _%slot198326%_
                     _%field198336%_)
                    (if (let ((_%strukt198370%_
                               (base-struct/1 _%klass198321%_)))
                          (and (##structure-instance-of?
                                _%strukt198370%_
                                'class)
                               (##fx< _%field198336%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt198370%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-subclass-slot-mutator
                         _%klass198321%_
                         _%slot198326%_
                         _%field198336%_)
                        (make-class-cached-slot-mutator
                         _%klass198321%_
                         _%slot198326%_
                         _%field198336%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass198321%_
                     'slot:
                     _%slot198326%_)
              '#!void)))))
  (define make-class-slot-mutator
    (lambda (_%klass198280%_ _%slot198281%_)
      (let* ((_%klass198293%_
              (let ((_%val198290%_ _%klass198280%_))
                (if (##structure-instance-of? _%val198290%_ 'class)
                    _%val198290%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@683.32-683.37"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val198290%_))
                      '#!void))))
             (_%slot198301%_
              (let ((_%val198298%_ _%slot198281%_))
                (if (symbol? _%val198298%_)
                    _%val198298%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@683.49-683.53"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val198298%_))
                      '#!void)))))
        (__make-class-slot-mutator _%klass198293%_ _%slot198301%_))))
  (define __make-class-slot-unchecked-accessor
    (lambda (_%klass198216%_ _%slot198217%_)
      (let* ((_%klass198226%_ _%klass198216%_)
             (_%slot198231%_ _%slot198217%_)
             (_%field198241%_
              (let ((__tmp202720
                     (##unchecked-structure-ref _%klass198226%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp202720
                 _%slot198231%_
                 '#f))))
        (if _%field198241%_
            (if (let* ((_%type198245%_ _%klass198226%_)
                       (_%type198252%_
                        (let ((_%val198249%_ _%type198245%_)) _%val198249%_)))
                  (__class-type-final? _%type198252%_))
                (make-struct-slot-unchecked-accessor
                 _%klass198226%_
                 _%slot198231%_
                 _%field198241%_)
                (if (let* ((_%klass198261%_ _%klass198226%_)
                           (_%klass198268%_
                            (let ((_%val198265%_ _%klass198261%_))
                              _%val198265%_)))
                      (__class-type-struct? _%klass198268%_))
                    (make-struct-slot-unchecked-accessor
                     _%klass198226%_
                     _%slot198231%_
                     _%field198241%_)
                    (if (let ((_%strukt198275%_
                               (base-struct/1 _%klass198226%_)))
                          (and (##structure-instance-of?
                                _%strukt198275%_
                                'class)
                               (##fx< _%field198241%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt198275%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-slot-unchecked-accessor
                         _%klass198226%_
                         _%slot198231%_
                         _%field198241%_)
                        (make-class-cached-slot-unchecked-accessor
                         _%klass198226%_
                         _%slot198231%_
                         _%field198241%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass198226%_
                     'slot:
                     _%slot198231%_)
              '#!void)))))
  (define make-class-slot-unchecked-accessor
    (lambda (_%klass198185%_ _%slot198186%_)
      (let* ((_%klass198198%_
              (let ((_%val198195%_ _%klass198185%_))
                (if (##structure-instance-of? _%val198195%_ 'class)
                    _%val198195%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@691.43-691.48"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val198195%_))
                      '#!void))))
             (_%slot198206%_
              (let ((_%val198203%_ _%slot198186%_))
                (if (symbol? _%val198203%_)
                    _%val198203%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@691.60-691.64"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val198203%_))
                      '#!void)))))
        (__make-class-slot-unchecked-accessor
         _%klass198198%_
         _%slot198206%_))))
  (define __make-class-slot-unchecked-mutator
    (lambda (_%klass198121%_ _%slot198122%_)
      (let* ((_%klass198131%_ _%klass198121%_)
             (_%slot198136%_ _%slot198122%_)
             (_%field198146%_
              (let ((__tmp202721
                     (##unchecked-structure-ref _%klass198131%_ '8 '#f '#f)))
                (##fast-call
                 symbolic-table-ref
                 __tmp202721
                 _%slot198136%_
                 '#f))))
        (if _%field198146%_
            (if (let* ((_%type198150%_ _%klass198131%_)
                       (_%type198157%_
                        (let ((_%val198154%_ _%type198150%_)) _%val198154%_)))
                  (__class-type-final? _%type198157%_))
                (make-struct-slot-unchecked-mutator
                 _%klass198131%_
                 _%slot198136%_
                 _%field198146%_)
                (if (let* ((_%klass198166%_ _%klass198131%_)
                           (_%klass198173%_
                            (let ((_%val198170%_ _%klass198166%_))
                              _%val198170%_)))
                      (__class-type-struct? _%klass198173%_))
                    (make-struct-slot-unchecked-mutator
                     _%klass198131%_
                     _%slot198136%_
                     _%field198146%_)
                    (if (let ((_%strukt198180%_
                               (base-struct/1 _%klass198131%_)))
                          (and (##structure-instance-of?
                                _%strukt198180%_
                                'class)
                               (##fx< _%field198146%_
                                      (##vector-length
                                       (##unchecked-structure-ref
                                        _%strukt198180%_
                                        '7
                                        '#f
                                        '#f)))))
                        (make-struct-slot-unchecked-mutator
                         _%klass198131%_
                         _%slot198136%_
                         _%field198146%_)
                        (make-class-cached-slot-unchecked-mutator
                         _%klass198131%_
                         _%slot198136%_
                         _%field198146%_))))
            (let ()
              (error '"unknown slot"
                     'class:
                     _%klass198131%_
                     'slot:
                     _%slot198136%_)
              '#!void)))))
  (define make-class-slot-unchecked-mutator
    (lambda (_%klass198090%_ _%slot198091%_)
      (let* ((_%klass198103%_
              (let ((_%val198100%_ _%klass198090%_))
                (if (##structure-instance-of? _%val198100%_ 'class)
                    _%val198100%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@699.42-699.47"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val198100%_))
                      '#!void))))
             (_%slot198111%_
              (let ((_%val198108%_ _%slot198091%_))
                (if (symbol? _%val198108%_)
                    _%val198108%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@699.59-699.63"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val198108%_))
                      '#!void)))))
        (__make-class-slot-unchecked-mutator _%klass198103%_ _%slot198111%_))))
  (define not-an-instance__%
    (lambda (_%object198074%_ _%class198075%_ _%slot198076%_)
      (apply error
             '"not an instance"
             'object:
             _%object198074%_
             'class:
             _%class198075%_
             (if _%slot198076%_ (cons 'slot: (cons _%slot198076%_ '())) '()))))
  (define not-an-instance__0
    (lambda (_%object198081%_ _%class198082%_)
      (let ((_%slot198084%_ '#f))
        (not-an-instance__% _%object198081%_ _%class198082%_ _%slot198084%_))))
  (define not-an-instance
    (lambda (_g202722_ _g202723_ #!optional (_g202724_ '#!missing-argument))
      (cond ((##eq? _g202724_ '#!missing-argument)
             (not-an-instance__0 _g202722_ _g202723_))
            (else (not-an-instance__% _g202722_ _g202723_ _g202724_)))))
  (define make-final-slot-accessor
    (lambda (_%klass198067%_ _%slot198068%_ _%field198069%_)
      (lambda (_%obj198071%_)
        (##direct-structure-ref
         _%obj198071%_
         _%field198069%_
         _%klass198067%_
         _%slot198068%_))))
  (define make-final-slot-mutator
    (lambda (_%klass198060%_ _%slot198061%_ _%field198062%_)
      (lambda (_%obj198064%_ _%val198065%_)
        (##direct-structure-set!
         _%obj198064%_
         _%val198065%_
         _%field198062%_
         _%klass198060%_
         _%slot198061%_))))
  (define make-struct-slot-accessor
    (lambda (_%klass198054%_ _%slot198055%_ _%field198056%_)
      (lambda (_%obj198058%_)
        (##structure-ref
         _%obj198058%_
         _%field198056%_
         _%klass198054%_
         _%slot198055%_))))
  (define make-struct-slot-mutator
    (lambda (_%klass198047%_ _%slot198048%_ _%field198049%_)
      (lambda (_%obj198051%_ _%val198052%_)
        (##structure-set!
         _%obj198051%_
         _%val198052%_
         _%field198049%_
         _%klass198047%_
         _%slot198048%_))))
  (define make-struct-slot-unchecked-accessor
    (lambda (_%klass198041%_ _%slot198042%_ _%field198043%_)
      (lambda (_%obj198045%_)
        (##unchecked-structure-ref
         _%obj198045%_
         _%field198043%_
         _%klass198041%_
         _%slot198042%_))))
  (define make-struct-slot-unchecked-mutator
    (lambda (_%klass198034%_ _%slot198035%_ _%field198036%_)
      (lambda (_%obj198038%_ _%val198039%_)
        (##unchecked-structure-set!
         _%obj198038%_
         _%val198039%_
         _%field198036%_
         _%klass198034%_
         _%slot198035%_))))
  (define make-struct-subclass-slot-accessor
    (lambda (_%klass198009%_ _%slot198010%_ _%field198011%_)
      (lambda (_%obj198013%_)
        (if (let* ((_%klass198015%_ _%klass198009%_)
                   (_%obj198018%_ _%obj198013%_)
                   (_%klass198025%_
                    (let ((_%val198022%_ _%klass198015%_))
                      (if (##structure-instance-of? _%val198022%_ 'class)
                          _%val198022%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/mop
                               'contract:
                               '(class-type? val)
                               'value:
                               _%val198022%_))
                            '#!void)))))
              (__class-instance? _%klass198025%_ _%obj198018%_))
            (unchecked-field-ref _%obj198013%_ _%field198011%_)
            (not-an-instance__%
             _%obj198013%_
             _%klass198009%_
             _%slot198010%_)))))
  (define make-struct-subclass-slot-mutator
    (lambda (_%klass197983%_ _%slot197984%_ _%field197985%_)
      (lambda (_%obj197987%_ _%val197988%_)
        (if (let* ((_%klass197990%_ _%klass197983%_)
                   (_%obj197993%_ _%obj197987%_)
                   (_%klass198000%_
                    (let ((_%val197997%_ _%klass197990%_))
                      (if (##structure-instance-of? _%val197997%_ 'class)
                          _%val197997%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/mop
                               'contract:
                               '(class-type? val)
                               'value:
                               _%val197997%_))
                            '#!void)))))
              (__class-instance? _%klass198000%_ _%obj197993%_))
            (unchecked-field-set! _%obj197987%_ _%field197985%_ _%val197988%_)
            (not-an-instance__%
             _%obj197987%_
             _%klass197983%_
             _%slot197984%_)))))
  (define make-class-cached-slot-accessor
    (lambda (_%klass197938%_ _%slot197939%_ _%field197940%_)
      (lambda (_%obj197942%_)
        (if (let* ((_%klass197944%_ _%klass197938%_)
                   (_%obj197947%_ _%obj197942%_)
                   (_%klass197954%_
                    (let ((_%val197951%_ _%klass197944%_))
                      (if (##structure-instance-of? _%val197951%_ 'class)
                          _%val197951%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/mop
                               'contract:
                               '(class-type? val)
                               'value:
                               _%val197951%_))
                            '#!void)))))
              (__direct-instance? _%klass197954%_ _%obj197947%_))
            (unchecked-field-ref _%obj197942%_ _%field197940%_)
            (if (let* ((_%klass197964%_ _%klass197938%_)
                       (_%obj197967%_ _%obj197942%_)
                       (_%klass197974%_
                        (let ((_%val197971%_ _%klass197964%_))
                          (if (##structure-instance-of? _%val197971%_ 'class)
                              _%val197971%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/mop
                                   'contract:
                                   '(class-type? val)
                                   'value:
                                   _%val197971%_))
                                '#!void)))))
                  (__class-instance? _%klass197974%_ _%obj197967%_))
                (unchecked-slot-ref _%obj197942%_ _%slot197939%_)
                (not-an-instance__%
                 _%obj197942%_
                 _%klass197938%_
                 _%slot197939%_))))))
  (define make-class-cached-slot-mutator
    (lambda (_%klass197892%_ _%slot197893%_ _%field197894%_)
      (lambda (_%obj197896%_ _%val197897%_)
        (if (let* ((_%klass197899%_ _%klass197892%_)
                   (_%obj197902%_ _%obj197896%_)
                   (_%klass197909%_
                    (let ((_%val197906%_ _%klass197899%_))
                      (if (##structure-instance-of? _%val197906%_ 'class)
                          _%val197906%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/mop
                               'contract:
                               '(class-type? val)
                               'value:
                               _%val197906%_))
                            '#!void)))))
              (__direct-instance? _%klass197909%_ _%obj197902%_))
            (unchecked-field-set! _%obj197896%_ _%field197894%_ _%val197897%_)
            (if (let* ((_%klass197919%_ _%klass197892%_)
                       (_%obj197922%_ _%obj197896%_)
                       (_%klass197929%_
                        (let ((_%val197926%_ _%klass197919%_))
                          (if (##structure-instance-of? _%val197926%_ 'class)
                              _%val197926%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/mop
                                   'contract:
                                   '(class-type? val)
                                   'value:
                                   _%val197926%_))
                                '#!void)))))
                  (__class-instance? _%klass197929%_ _%obj197922%_))
                (unchecked-slot-set!
                 _%obj197896%_
                 _%slot197893%_
                 _%val197897%_)
                (not-an-instance__%
                 _%obj197896%_
                 _%klass197892%_
                 _%slot197893%_))))))
  (define make-class-cached-slot-unchecked-accessor
    (lambda (_%klass197867%_ _%slot197868%_ _%field197869%_)
      (lambda (_%obj197871%_)
        (if (let* ((_%klass197873%_ _%klass197867%_)
                   (_%obj197876%_ _%obj197871%_)
                   (_%klass197883%_
                    (let ((_%val197880%_ _%klass197873%_))
                      (if (##structure-instance-of? _%val197880%_ 'class)
                          _%val197880%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/mop
                               'contract:
                               '(class-type? val)
                               'value:
                               _%val197880%_))
                            '#!void)))))
              (__direct-instance? _%klass197883%_ _%obj197876%_))
            (unchecked-field-ref _%obj197871%_ _%field197869%_)
            (unchecked-slot-ref _%obj197871%_ _%slot197868%_)))))
  (define make-class-cached-slot-unchecked-mutator
    (lambda (_%klass197841%_ _%slot197842%_ _%field197843%_)
      (lambda (_%obj197845%_ _%val197846%_)
        (if (let* ((_%klass197848%_ _%klass197841%_)
                   (_%obj197851%_ _%obj197845%_)
                   (_%klass197858%_
                    (let ((_%val197855%_ _%klass197848%_))
                      (if (##structure-instance-of? _%val197855%_ 'class)
                          _%val197855%_
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/runtime/mop
                               'contract:
                               '(class-type? val)
                               'value:
                               _%val197855%_))
                            '#!void)))))
              (__direct-instance? _%klass197858%_ _%obj197851%_))
            (unchecked-field-set! _%obj197845%_ _%field197843%_ _%val197846%_)
            (unchecked-slot-set!
             _%obj197845%_
             _%slot197842%_
             _%val197846%_)))))
  (define __class-slot-offset
    (lambda (_%klass197816%_ _%slot197817%_)
      (let* ((_%klass197826%_ _%klass197816%_)
             (_%slot197831%_ _%slot197817%_)
             (__tmp202725
              (##unchecked-structure-ref _%klass197826%_ '8 '#f '#f)))
        (##fast-call symbolic-table-ref __tmp202725 _%slot197831%_ '#f))))
  (define class-slot-offset
    (lambda (_%klass197785%_ _%slot197786%_)
      (let* ((_%klass197798%_
              (let ((_%val197795%_ _%klass197785%_))
                (if (##structure-instance-of? _%val197795%_ 'class)
                    _%val197795%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@761.26-761.31"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val197795%_))
                      '#!void))))
             (_%slot197806%_
              (let ((_%val197803%_ _%slot197786%_))
                (if (let () (##fast-call symbolic? _%val197803%_))
                    _%val197803%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@761.43-761.47"
                         'contract:
                         '(symbolic? val)
                         'value:
                         _%val197803%_))
                      '#!void)))))
        (__class-slot-offset _%klass197798%_ _%slot197806%_))))
  (define __class-slot-ref
    (lambda (_%klass197703%_ _%obj197704%_ _%slot197705%_)
      (let* ((_%klass197714%_ _%klass197703%_)
             (_%slot197719%_ _%slot197705%_)
             (_%off197783%_
              (let ((_%actual197729%_
                     (if (##structure? _%obj197704%_)
                         (##structure-type _%obj197704%_)
                         '#f)))
                (if (and (##structure-instance-of? _%actual197729%_ 'class)
                         (let* ((_%maybe-sub-class197732%_ _%actual197729%_)
                                (_%maybe-super-class197735%_ _%klass197714%_)
                                (_%maybe-sub-class197742%_
                                 (let ((_%val197739%_
                                        _%maybe-sub-class197732%_))
                                   _%val197739%_))
                                (_%maybe-super-class197753%_
                                 (let ((_%val197750%_
                                        _%maybe-super-class197735%_))
                                   _%val197750%_)))
                           (__subclass?
                            _%maybe-sub-class197742%_
                            _%maybe-super-class197753%_)))
                    (let ((_%$e197780%_
                           (let* ((_%klass197757%_ _%actual197729%_)
                                  (_%slot197760%_ _%slot197719%_)
                                  (_%klass197767%_
                                   (let ((_%val197764%_ _%klass197757%_))
                                     _%val197764%_))
                                  (_%slot197776%_
                                   (let ((_%val197773%_ _%slot197760%_))
                                     (if (let ()
                                           (##fast-call
                                            symbolic?
                                            _%val197773%_))
                                         _%val197773%_
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (raise-contract-violation-error
                                              '"contract violation"
                                              'context:
                                              'gerbil/runtime/mop
                                              'contract:
                                              '(symbolic? val)
                                              'value:
                                              _%val197773%_))
                                           '#!void)))))
                             (__class-slot-offset
                              _%klass197767%_
                              _%slot197776%_))))
                      (if _%$e197780%_
                          _%$e197780%_
                          (__slot-error _%obj197704%_ _%slot197719%_)))
                    (not-an-instance__0 _%obj197704%_ _%klass197714%_)))))
        (##unchecked-structure-ref
         _%obj197704%_
         _%off197783%_
         _%klass197714%_
         _%slot197719%_))))
  (define class-slot-ref
    (lambda (_%klass197671%_ _%obj197672%_ _%slot197673%_)
      (let* ((_%klass197685%_
              (let ((_%val197682%_ _%klass197671%_))
                (if (##structure-instance-of? _%val197682%_ 'class)
                    _%val197682%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@770.23-770.28"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val197682%_))
                      '#!void))))
             (_%slot197693%_
              (let ((_%val197690%_ _%slot197673%_))
                (if (let () (##fast-call symbolic? _%val197690%_))
                    _%val197690%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@770.44-770.48"
                         'contract:
                         '(symbolic? val)
                         'value:
                         _%val197690%_))
                      '#!void)))))
        (__class-slot-ref _%klass197685%_ _%obj197672%_ _%slot197693%_))))
  (define __class-slot-set!
    (lambda (_%klass197588%_ _%obj197589%_ _%slot197590%_ _%val197591%_)
      (let* ((_%klass197600%_ _%klass197588%_)
             (_%slot197605%_ _%slot197590%_)
             (_%off197669%_
              (let ((_%actual197615%_
                     (if (##structure? _%obj197589%_)
                         (##structure-type _%obj197589%_)
                         '#f)))
                (if (and (##structure-instance-of? _%actual197615%_ 'class)
                         (let* ((_%maybe-sub-class197618%_ _%actual197615%_)
                                (_%maybe-super-class197621%_ _%klass197600%_)
                                (_%maybe-sub-class197628%_
                                 (let ((_%val197625%_
                                        _%maybe-sub-class197618%_))
                                   _%val197625%_))
                                (_%maybe-super-class197639%_
                                 (let ((_%val197636%_
                                        _%maybe-super-class197621%_))
                                   _%val197636%_)))
                           (__subclass?
                            _%maybe-sub-class197628%_
                            _%maybe-super-class197639%_)))
                    (let ((_%$e197666%_
                           (let* ((_%klass197643%_ _%actual197615%_)
                                  (_%slot197646%_ _%slot197605%_)
                                  (_%klass197653%_
                                   (let ((_%val197650%_ _%klass197643%_))
                                     _%val197650%_))
                                  (_%slot197662%_
                                   (let ((_%val197659%_ _%slot197646%_))
                                     (if (let ()
                                           (##fast-call
                                            symbolic?
                                            _%val197659%_))
                                         _%val197659%_
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (raise-contract-violation-error
                                              '"contract violation"
                                              'context:
                                              'gerbil/runtime/mop
                                              'contract:
                                              '(symbolic? val)
                                              'value:
                                              _%val197659%_))
                                           '#!void)))))
                             (__class-slot-offset
                              _%klass197653%_
                              _%slot197662%_))))
                      (if _%$e197666%_
                          _%$e197666%_
                          (__slot-error _%obj197589%_ _%slot197605%_)))
                    (not-an-instance__0 _%obj197589%_ _%klass197600%_)))))
        (##unchecked-structure-set!
         _%obj197589%_
         _%val197591%_
         _%off197669%_
         _%klass197600%_
         _%slot197605%_))))
  (define class-slot-set!
    (lambda (_%klass197555%_ _%obj197556%_ _%slot197557%_ _%val197558%_)
      (let* ((_%klass197570%_
              (let ((_%val197567%_ _%klass197555%_))
                (if (##structure-instance-of? _%val197567%_ 'class)
                    _%val197567%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@774.24-774.29"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val197567%_))
                      '#!void))))
             (_%slot197578%_
              (let ((_%val197575%_ _%slot197557%_))
                (if (let () (##fast-call symbolic? _%val197575%_))
                    _%val197575%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@774.45-774.49"
                         'contract:
                         '(symbolic? val)
                         'value:
                         _%val197575%_))
                      '#!void)))))
        (__class-slot-set!
         _%klass197570%_
         _%obj197556%_
         _%slot197578%_
         _%val197558%_))))
  (define unchecked-field-ref
    (lambda (_%obj197552%_ _%off197553%_)
      (##unchecked-structure-ref _%obj197552%_ _%off197553%_ '#f '#f)))
  (define unchecked-field-set!
    (lambda (_%obj197548%_ _%off197549%_ _%val197550%_)
      (##unchecked-structure-set!
       _%obj197548%_
       _%val197550%_
       _%off197549%_
       '#f
       '#f)))
  (define unchecked-slot-ref
    (lambda (_%obj197545%_ _%slot197546%_)
      (unchecked-field-ref
       _%obj197545%_
       (__class-slot-offset (##structure-type _%obj197545%_) _%slot197546%_))))
  (define unchecked-slot-set!
    (lambda (_%obj197541%_ _%slot197542%_ _%val197543%_)
      (unchecked-field-set!
       _%obj197541%_
       (__class-slot-offset (##structure-type _%obj197541%_) _%slot197542%_)
       _%val197543%_)))
  (define __slot-error
    (lambda (_%obj197538%_ _%slot197539%_)
      (error '"Cannot find slot"
             'object:
             _%obj197538%_
             'slot:
             _%slot197539%_)))
  (define __slot-ref__%
    (lambda (_%obj197466%_ _%slot197467%_ _%E197468%_)
      (let* ((_%slot197477%_ _%slot197467%_)
             (_%E197482%_ _%E197468%_)
             (_%klass197492%_ (class-of _%obj197466%_))
             (_%$e197520%_
              (let* ((_%klass197497%_ _%klass197492%_)
                     (_%slot197500%_ _%slot197477%_)
                     (_%klass197507%_
                      (let ((_%val197504%_ _%klass197497%_)) _%val197504%_))
                     (_%slot197516%_
                      (let ((_%val197513%_ _%slot197500%_))
                        (if (let () (##fast-call symbolic? _%val197513%_))
                            _%val197513%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 'gerbil/runtime/mop
                                 'contract:
                                 '(symbolic? val)
                                 'value:
                                 _%val197513%_))
                              '#!void)))))
                (__class-slot-offset _%klass197507%_ _%slot197516%_))))
        (if _%$e197520%_
            (let ((_%off197523%_ _%$e197520%_))
              (unchecked-field-ref _%obj197466%_ _%off197523%_))
            (let ()
              (declare (not safe))
              (_%E197482%_ _%obj197466%_ _%slot197477%_))))))
  (define __slot-ref__0
    (lambda (_%obj197529%_ _%slot197530%_)
      (let ((_%E197532%_ __slot-error))
        (__slot-ref__% _%obj197529%_ _%slot197530%_ _%E197532%_))))
  (define __slot-ref
    (lambda (_g202726_ _g202727_ #!optional (_g202728_ '#!missing-argument))
      (cond ((##eq? _g202728_ '#!missing-argument)
             (__slot-ref__0 _g202726_ _g202727_))
            (else (__slot-ref__% _g202726_ _g202727_ _g202728_)))))
  (define slot-ref__%
    (lambda (_%obj197421%_ _%slot197422%_ _%E197423%_)
      (let* ((_%slot197435%_
              (let ((_%val197432%_ _%slot197422%_))
                (if (symbol? _%val197432%_)
                    _%val197432%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@798.21-798.25"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val197432%_))
                      '#!void))))
             (_%E197443%_
              (let ((_%val197440%_ _%E197423%_))
                (if (procedure? _%val197440%_)
                    _%val197440%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@798.38-798.39"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val197440%_))
                      '#!void)))))
        (__slot-ref__% _%obj197421%_ _%slot197435%_ _%E197443%_))))
  (define slot-ref__0
    (lambda (_%obj197456%_ _%slot197457%_)
      (let ((_%E197459%_ __slot-error))
        (slot-ref__% _%obj197456%_ _%slot197457%_ _%E197459%_))))
  (define slot-ref
    (lambda (_g202729_ _g202730_ #!optional (_g202731_ '#!missing-argument))
      (cond ((##eq? _g202731_ '#!missing-argument)
             (slot-ref__0 _g202729_ _g202730_))
            (else (slot-ref__% _g202729_ _g202730_ _g202731_)))))
  (define __slot-set!__%
    (lambda (_%obj197345%_ _%slot197346%_ _%val197347%_ _%E197348%_)
      (let* ((_%slot197357%_ _%slot197346%_)
             (_%E197362%_ _%E197348%_)
             (_%klass197372%_ (class-of _%obj197345%_))
             (_%$e197400%_
              (let* ((_%klass197377%_ _%klass197372%_)
                     (_%slot197380%_ _%slot197357%_)
                     (_%klass197387%_
                      (let ((_%val197384%_ _%klass197377%_)) _%val197384%_))
                     (_%slot197396%_
                      (let ((_%val197393%_ _%slot197380%_))
                        (if (let () (##fast-call symbolic? _%val197393%_))
                            _%val197393%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 'gerbil/runtime/mop
                                 'contract:
                                 '(symbolic? val)
                                 'value:
                                 _%val197393%_))
                              '#!void)))))
                (__class-slot-offset _%klass197387%_ _%slot197396%_))))
        (if _%$e197400%_
            (let ((_%off197403%_ _%$e197400%_))
              (unchecked-field-set! _%obj197345%_ _%off197403%_ _%val197347%_))
            (let ()
              (declare (not safe))
              (_%E197362%_ _%obj197345%_ _%slot197357%_))))))
  (define __slot-set!__0
    (lambda (_%obj197409%_ _%slot197410%_ _%val197411%_)
      (let ((_%E197413%_ __slot-error))
        (__slot-set!__%
         _%obj197409%_
         _%slot197410%_
         _%val197411%_
         _%E197413%_))))
  (define __slot-set!
    (lambda (_g202732_
             _g202733_
             _g202734_
             #!optional
             (_g202735_ '#!missing-argument))
      (cond ((##eq? _g202735_ '#!missing-argument)
             (__slot-set!__0 _g202732_ _g202733_ _g202734_))
            (else (__slot-set!__% _g202732_ _g202733_ _g202734_ _g202735_)))))
  (define slot-set!__%
    (lambda (_%obj197297%_ _%slot197298%_ _%val197299%_ _%E197300%_)
      (let* ((_%slot197312%_
              (let ((_%val197309%_ _%slot197298%_))
                (if (symbol? _%val197309%_)
                    _%val197309%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@800.22-800.26"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val197309%_))
                      '#!void))))
             (_%E197320%_
              (let ((_%val197317%_ _%E197300%_))
                (if (procedure? _%val197317%_)
                    _%val197317%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@800.43-800.44"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val197317%_))
                      '#!void)))))
        (__slot-set!__%
         _%obj197297%_
         _%slot197312%_
         _%val197299%_
         _%E197320%_))))
  (define slot-set!__0
    (lambda (_%obj197333%_ _%slot197334%_ _%val197335%_)
      (let ((_%E197337%_ __slot-error))
        (slot-set!__%
         _%obj197333%_
         _%slot197334%_
         _%val197335%_
         _%E197337%_))))
  (define slot-set!
    (lambda (_g202736_
             _g202737_
             _g202738_
             #!optional
             (_g202739_ '#!missing-argument))
      (cond ((##eq? _g202739_ '#!missing-argument)
             (slot-set!__0 _g202736_ _g202737_ _g202738_))
            (else (slot-set!__% _g202736_ _g202737_ _g202738_ _g202739_)))))
  (define __subclass?
    (lambda (_%maybe-sub-class197241%_ _%maybe-super-class197242%_)
      (let* ((_%maybe-sub-class197251%_ _%maybe-sub-class197241%_)
             (_%maybe-super-class197256%_ _%maybe-super-class197242%_)
             (_%maybe-super-class-id197266%_
              (##type-id _%maybe-super-class197256%_))
             (_%$e197268%_
              (eq? _%maybe-super-class-id197266%_
                   (##type-id _%maybe-sub-class197251%_))))
        (if _%$e197268%_
            _%$e197268%_
            (let* ((_%f197287%_
                    (lambda (_%super-class197285%_)
                      (eq? (##type-id _%super-class197285%_)
                           _%maybe-super-class-id197266%_)))
                   (_%lst197290%_
                    (##unchecked-structure-ref
                     _%maybe-sub-class197251%_
                     '6
                     '#f
                     '#f)))
              (##fast-call __ormap__case0 _%f197287%_ _%lst197290%_))))))
  (define subclass?
    (lambda (_%maybe-sub-class197210%_ _%maybe-super-class197211%_)
      (let* ((_%maybe-sub-class197223%_
              (let ((_%val197220%_ _%maybe-sub-class197210%_))
                (if (##structure-instance-of? _%val197220%_ 'class)
                    _%val197220%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@806.18-806.33"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val197220%_))
                      '#!void))))
             (_%maybe-super-class197231%_
              (let ((_%val197228%_ _%maybe-super-class197211%_))
                (if (##structure-instance-of? _%val197228%_ 'class)
                    _%val197228%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@806.45-806.62"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val197228%_))
                      '#!void)))))
        (__subclass? _%maybe-sub-class197223%_ _%maybe-super-class197231%_))))
  (define object?
    (lambda (_%o197207%_)
      (if (##structure? _%o197207%_)
          (##structure-instance-of? (##structure-type _%o197207%_) 'class)
          '#f)))
  (define __direct-instance?
    (lambda (_%klass197185%_ _%obj197186%_)
      (let ((_%klass197195%_ _%klass197185%_))
        (##structure-direct-instance-of?
         _%obj197186%_
         (##type-id _%klass197195%_)))))
  (define direct-instance?
    (lambda (_%klass197160%_ _%obj197161%_)
      (let ((_%klass197173%_
             (let ((_%val197170%_ _%klass197160%_))
               (if (##structure-instance-of? _%val197170%_ 'class)
                   _%val197170%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@818.25-818.30"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val197170%_))
                     '#!void)))))
        (__direct-instance? _%klass197173%_ _%obj197161%_))))
  (define __struct-instance?
    (lambda (_%klass197138%_ _%obj197139%_)
      (let ((_%klass197148%_ _%klass197138%_))
        (##structure-instance-of? _%obj197139%_ (##type-id _%klass197148%_)))))
  (define struct-instance?
    (lambda (_%klass197113%_ _%obj197114%_)
      (let ((_%klass197126%_
             (let ((_%val197123%_ _%klass197113%_))
               (if (##structure-instance-of? _%val197123%_ 'class)
                   _%val197123%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@829.25-829.30"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val197123%_))
                     '#!void)))))
        (__struct-instance? _%klass197126%_ _%obj197114%_))))
  (define __class-instance?
    (lambda (_%klass197064%_ _%obj197065%_)
      (let* ((_%klass197074%_ _%klass197064%_)
             (_%type197086%_ (class-of _%obj197065%_))
             (_%maybe-sub-class197090%_ _%type197086%_)
             (_%maybe-super-class197093%_ _%klass197074%_)
             (_%maybe-sub-class197100%_
              (let ((_%val197097%_ _%maybe-sub-class197090%_)) _%val197097%_))
             (_%maybe-super-class197109%_
              (let ((_%val197106%_ _%maybe-super-class197093%_))
                _%val197106%_)))
        (__subclass? _%maybe-sub-class197100%_ _%maybe-super-class197109%_))))
  (define class-instance?
    (lambda (_%klass197039%_ _%obj197040%_)
      (let ((_%klass197052%_
             (let ((_%val197049%_ _%klass197039%_))
               (if (##structure-instance-of? _%val197049%_ 'class)
                   _%val197049%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@840.24-840.29"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val197049%_))
                     '#!void)))))
        (__class-instance? _%klass197052%_ _%obj197040%_))))
  (define __make-object
    (lambda (_%klass197035%_ _%k197036%_)
      (__object-fill! (##make-structure _%klass197035%_ _%k197036%_) '#f)))
  (define __object-class
    (lambda (_%obj197014%_)
      (let ((_%obj197023%_ _%obj197014%_)) (##structure-type _%obj197023%_))))
  (define object-class
    (lambda (_%obj196990%_)
      (let ((_%obj197002%_
             (let ((_%val196999%_ _%obj196990%_))
               (if (object? _%val196999%_)
                   _%val196999%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@863.21-863.24"
                        'contract:
                        '(object? val)
                        'value:
                        _%val196999%_))
                     '#!void)))))
        (__object-class _%obj197002%_))))
  (define __object-fill!
    (lambda (_%obj196943%_ _%fill196944%_)
      (let ((_%obj196953%_ _%obj196943%_))
        (let _%loop196965%_ ((_%i196967%_
                              (##fx- (##structure-length _%obj196953%_) '1)))
          (let ((_%i196978%_ _%i196967%_))
            (if (##fx> _%i196978%_ '0)
                (begin
                  (##unchecked-structure-set!
                   _%obj196953%_
                   _%fill196944%_
                   _%i196978%_
                   '#f
                   '#f)
                  (let ((__tmp202740 (##fx- _%i196978%_ '1)))
                    (declare (not safe))
                    (_%loop196965%_ __tmp202740)))
                _%obj196953%_))))))
  (define object-fill!
    (lambda (_%obj196918%_ _%fill196919%_)
      (let ((_%obj196931%_
             (let ((_%val196928%_ _%obj196918%_))
               (if (object? _%val196928%_)
                   _%val196928%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@867.21-867.24"
                        'contract:
                        '(object? val)
                        'value:
                        _%val196928%_))
                     '#!void)))))
        (__object-fill! _%obj196931%_ _%fill196919%_))))
  (define __new-instance
    (lambda (_%klass196876%_)
      (let ((_%klass196885%_ _%klass196876%_))
        (let ((_%type196897%_ _%klass196885%_))
          (if (let* ((_%klass196902%_ _%type196897%_)
                     (_%val196915%_
                      (let ((_%klass196909%_
                             (let ((_%val196906%_ _%klass196902%_))
                               _%val196906%_)))
                        (##fx= (##fxand (##type-flags _%klass196909%_)
                                        type-flag-concrete)
                               '0))))
                _%val196915%_)
              (error '"cannot instantiate abstract class"
                     'class:
                     _%type196897%_)
              '#!void))
        (let ((__obj202681
               (##make-structure
                _%klass196885%_
                (##vector-length
                 (##unchecked-structure-ref _%klass196885%_ '7 '#f '#f)))))
          (__object-fill! __obj202681 '#f)
          __obj202681))))
  (define new-instance
    (lambda (_%klass196852%_)
      (let ((_%klass196864%_
             (let ((_%val196861%_ _%klass196852%_))
               (if (##structure-instance-of? _%val196861%_ 'class)
                   _%val196861%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@885.21-885.26"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val196861%_))
                     '#!void)))))
        (__new-instance _%klass196864%_))))
  (define __make-instance
    (lambda (_%klass196733%_ . _%args196734%_)
      (let* ((_%klass196743%_ _%klass196733%_)
             (_%$e196755%_
              (##unchecked-structure-ref _%klass196743%_ '10 '#f '#f)))
        (if _%$e196755%_
            (let* ((_%kons-id196758%_ _%$e196755%_)
                   (_%obj196760%_ (__new-instance _%klass196743%_)))
              (___constructor-init!
               _%klass196743%_
               _%kons-id196758%_
               _%obj196760%_
               _%args196734%_)
              _%obj196760%_)
            (if (let* ((_%klass196766%_ _%klass196743%_)
                       (_%klass196773%_
                        (let ((_%val196770%_ _%klass196766%_)) _%val196770%_)))
                  (__class-type-metaclass? _%klass196773%_))
                (let ((_%obj196780%_ (__new-instance _%klass196743%_)))
                  (__metaclass-instance-init!
                   _%klass196743%_
                   _%obj196780%_
                   _%args196734%_)
                  _%obj196780%_)
                (if (let* ((_%klass196784%_ _%klass196743%_)
                           (_%klass196791%_
                            (let ((_%val196788%_ _%klass196784%_))
                              _%val196788%_)))
                      (__class-type-struct? _%klass196791%_))
                    (if (##fx= (let* ((_%klass196802%_ _%klass196743%_)
                                      (_%klass196809%_
                                       (let ((_%val196806%_ _%klass196802%_))
                                         _%val196806%_)))
                                 (__class-type-field-count _%klass196809%_))
                               (length _%args196734%_))
                        (let ()
                          (let ((_%type196816%_ _%klass196743%_))
                            (if (let* ((_%klass196821%_ _%type196816%_)
                                       (_%val196834%_
                                        (let ((_%klass196828%_
                                               (let ((_%val196825%_
                                                      _%klass196821%_))
                                                 _%val196825%_)))
                                          (##fx= (##fxand (##type-flags
                                                           _%klass196828%_)
                                                          type-flag-concrete)
                                                 '0))))
                                  _%val196834%_)
                                (error '"cannot instantiate abstract class"
                                       'class:
                                       _%type196816%_)
                                '#!void))
                          (apply ##structure _%klass196743%_ _%args196734%_))
                        (let ()
                          (error '"arguments don't match object size"
                                 'class:
                                 _%klass196743%_
                                 'slots:
                                 (let* ((_%klass196838%_ _%klass196743%_)
                                        (_%klass196845%_
                                         (let ((_%val196842%_ _%klass196838%_))
                                           _%val196842%_)))
                                   (__class-type-slot-list _%klass196845%_))
                                 'args:
                                 _%args196734%_)
                          '#!void))
                    (let ((_%obj196798%_ (__new-instance _%klass196743%_)))
                      (___class-instance-init!
                       _%klass196743%_
                       _%obj196798%_
                       _%args196734%_)
                      _%obj196798%_)))))))
  (define make-instance
    (lambda (_%klass196708%_ . _%args196709%_)
      (let ((_%klass196721%_
             (let ((_%val196718%_ _%klass196708%_))
               (if (##structure-instance-of? _%val196718%_ 'class)
                   _%val196718%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@890.22-890.27"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val196718%_))
                     '#!void)))))
        (##apply __make-instance _%klass196721%_ _%args196709%_))))
  (define make-class-instance make-instance)
  (define __struct-instance-init!
    (lambda (_%obj196686%_ . _%args196687%_)
      (let ((_%obj196696%_ _%obj196686%_))
        (if (##fx< (length _%args196687%_) (##structure-length _%obj196696%_))
            (___struct-instance-init! _%obj196696%_ _%args196687%_)
            (error '"too many arguments for struct"
                   'object:
                   _%obj196696%_
                   'args:
                   _%args196687%_))
        '#!void)))
  (define struct-instance-init!
    (lambda (_%obj196661%_ . _%args196662%_)
      (let ((_%obj196674%_
             (let ((_%val196671%_ _%obj196661%_))
               (if (object? _%val196671%_)
                   _%val196671%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@917.30-917.33"
                        'contract:
                        '(object? val)
                        'value:
                        _%val196671%_))
                     '#!void)))))
        (##apply __struct-instance-init! _%obj196674%_ _%args196662%_))))
  (define ___struct-instance-init!
    (lambda (_%obj196599%_ _%args196600%_)
      (let _%lp196602%_ ((_%k196604%_ '1) (_%rest196605%_ _%args196600%_))
        (let* ((_%k196616%_ _%k196604%_)
               (_%$%rest196627196635%_ _%rest196605%_)
               (_%$%else196629196643%_ (lambda () _%obj196599%_))
               (_%$%K196631196649%_
                (lambda (_%rest196646%_ _%hd196647%_)
                  (unchecked-field-set! _%obj196599%_ _%k196616%_ _%hd196647%_)
                  (let ((__tmp202741 (##fx+ _%k196616%_ '1)))
                    (declare (not safe))
                    (_%lp196602%_ __tmp202741 _%rest196646%_)))))
          (if (pair? _%$%rest196627196635%_)
              (let ((_%$%hd196632196652%_ (##car _%$%rest196627196635%_))
                    (_%$%tl196633196654%_ (##cdr _%$%rest196627196635%_)))
                (let* ((_%hd196657%_ _%$%hd196632196652%_)
                       (_%rest196659%_ _%$%tl196633196654%_))
                  (declare (not safe))
                  (_%$%K196631196649%_ _%rest196659%_ _%hd196657%_)))
              (let () (declare (not safe)) (_%$%else196629196643%_)))))))
  (define __class-instance-init!
    (lambda (_%obj196577%_ . _%args196578%_)
      (let ((_%obj196587%_ _%obj196577%_))
        (___class-instance-init!
         (##structure-type _%obj196587%_)
         _%obj196587%_
         _%args196578%_)
        '#!void)))
  (define class-instance-init!
    (lambda (_%obj196552%_ . _%args196553%_)
      (let ((_%obj196565%_
             (let ((_%val196562%_ _%obj196552%_))
               (if (object? _%val196562%_)
                   _%val196562%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@957.29-957.32"
                        'contract:
                        '(object? val)
                        'value:
                        _%val196562%_))
                     '#!void)))))
        (##apply __class-instance-init! _%obj196565%_ _%args196553%_))))
  (define ___class-instance-init!
    (lambda (_%klass196494%_ _%obj196495%_ _%args196496%_)
      (let _%lp196498%_ ((_%rest196500%_ _%args196496%_))
        (let* ((_%$%rest196501196511%_ _%rest196500%_)
               (_%$%else196503196519%_
                (lambda ()
                  (if (null? _%rest196500%_)
                      _%obj196495%_
                      (error '"unexpected class initializer arguments"
                             'class:
                             _%klass196494%_
                             'rest:
                             _%rest196500%_))))
               (_%$%K196505196533%_
                (lambda (_%rest196522%_ _%val196523%_ _%key196524%_)
                  (if (keyword? _%key196524%_)
                      (let ((_%$e196527%_
                             (__class-slot-offset
                              _%klass196494%_
                              _%key196524%_)))
                        (if _%$e196527%_
                            (let ((_%off196530%_ _%$e196527%_))
                              (unchecked-field-set!
                               _%obj196495%_
                               _%off196530%_
                               _%val196523%_)
                              (let ()
                                (declare (not safe))
                                (_%lp196498%_ _%rest196522%_)))
                            (error '"unknown slot"
                                   'class:
                                   _%klass196494%_
                                   'slot:
                                   _%key196524%_)))
                      (error '"non keyword slot initializer"
                             'slot:
                             _%key196524%_)))))
          (if (pair? _%$%rest196501196511%_)
              (let ((_%$%hd196506196536%_ (##car _%$%rest196501196511%_))
                    (_%$%tl196507196538%_ (##cdr _%$%rest196501196511%_)))
                (let ((_%key196541%_ _%$%hd196506196536%_))
                  (if (pair? _%$%tl196507196538%_)
                      (let ((_%$%hd196508196543%_ (##car _%$%tl196507196538%_))
                            (_%$%tl196509196545%_
                             (##cdr _%$%tl196507196538%_)))
                        (let* ((_%val196548%_ _%$%hd196508196543%_)
                               (_%rest196550%_ _%$%tl196509196545%_))
                          (declare (not safe))
                          (_%$%K196505196533%_
                           _%rest196550%_
                           _%val196548%_
                           _%key196541%_)))
                      (let () (declare (not safe)) (_%$%else196503196519%_)))))
              (let () (declare (not safe)) (_%$%else196503196519%_)))))))
  (define __metaclass-instance-init!
    (lambda (_%klass196490%_ _%obj196491%_ _%args196492%_)
      (let ((_g202682_ call-method)
            (_g202683_ _%klass196490%_)
            (_g202684_ 'instance-init!)
            (_g202685_ _%obj196491%_)
            (_g202686_ _%args196492%_))
        (if (list? _g202686_)
            (##apply _g202682_ _g202683_ _g202684_ _g202685_ _g202686_)
            (apply _g202682_ _g202683_ _g202684_ _g202685_ _g202686_)))))
  (define __constructor-init!
    (lambda (_%klass196460%_ _%kons-id196461%_ _%obj196462%_ . _%args196463%_)
      (let* ((_%klass196472%_ _%klass196460%_)
             (_%kons-id196477%_ _%kons-id196461%_)
             (_%obj196480%_ _%obj196462%_))
        (___constructor-init!
         _%klass196472%_
         _%kons-id196477%_
         _%obj196480%_
         _%args196463%_)
        '#!void)))
  (define constructor-init!
    (lambda (_%klass196421%_ _%kons-id196422%_ _%obj196423%_ . _%args196424%_)
      (let* ((_%klass196436%_
              (let ((_%val196433%_ _%klass196421%_))
                (if (##structure-instance-of? _%val196433%_ 'class)
                    _%val196433%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@981.26-981.31"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val196433%_))
                      '#!void))))
             (_%kons-id196444%_
              (let ((_%val196441%_ _%kons-id196422%_))
                (if (symbol? _%val196441%_)
                    _%val196441%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@981.43-981.50"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val196441%_))
                      '#!void))))
             (_%obj196450%_
              (let ((_%val196447%_ _%obj196423%_))
                (if (object? _%val196447%_)
                    _%val196447%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@981.63-981.66"
                         'contract:
                         '(object? val)
                         'value:
                         _%val196447%_))
                      '#!void)))))
        (##apply __constructor-init!
                 _%klass196436%_
                 _%kons-id196444%_
                 _%obj196450%_
                 _%args196424%_))))
  (define ___constructor-init!
    (lambda (_%klass196410%_ _%kons-id196411%_ _%obj196412%_ _%args196413%_)
      (let ((_%$e196415%_
             (if (eq? _%kons-id196411%_
                      (##unchecked-structure-ref _%klass196410%_ '10 '#f '#f))
                 (__class-initializer _%klass196410%_ _%obj196412%_)
                 (__find-method
                  _%klass196410%_
                  _%obj196412%_
                  _%kons-id196411%_))))
        (if _%$e196415%_
            (let ((_%kons196418%_ _%$e196415%_))
              (let ((_g202687_ _%kons196418%_)
                    (_g202688_ _%obj196412%_)
                    (_g202689_ _%args196413%_))
                (if (list? _g202689_)
                    (##apply _g202687_ _g202688_ _g202689_)
                    (apply _g202687_ _g202688_ _g202689_)))
              _%obj196412%_)
            (error '"missing constructor"
                   'class:
                   _%klass196410%_
                   'method:
                   _%kons-id196411%_)))))
  (define __struct-copy
    (lambda (_%struct196389%_)
      (let ((_%struct196398%_ _%struct196389%_))
        (##structure-copy _%struct196398%_))))
  (define struct-copy
    (lambda (_%struct196365%_)
      (let ((_%struct196377%_
             (let ((_%val196374%_ _%struct196365%_))
               (if (object? _%val196374%_)
                   _%val196374%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@997.20-997.26"
                        'contract:
                        '(object? val)
                        'value:
                        _%val196374%_))
                     '#!void)))))
        (__struct-copy _%struct196377%_))))
  (define __struct->list
    (lambda (_%obj196336%_)
      (let* ((_%obj196345%_ _%obj196336%_)
             (_%len196357%_ (##structure-length _%obj196345%_)))
        (let _%recur196361%_ ((_%i196363%_ '0))
          (if (##fx< _%i196363%_ _%len196357%_)
              (cons (##unchecked-structure-ref
                     _%obj196345%_
                     _%i196363%_
                     '#f
                     '#f)
                    (let ((__tmp202742 (##fx+ _%i196363%_ '1)))
                      (declare (not safe))
                      (_%recur196361%_ __tmp202742)))
              '())))))
  (define struct->list
    (lambda (_%obj196312%_)
      (let ((_%obj196324%_
             (let ((_%val196321%_ _%obj196312%_))
               (if (object? _%val196321%_)
                   _%val196321%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1001.21-1001.24"
                        'contract:
                        '(object? val)
                        'value:
                        _%val196321%_))
                     '#!void)))))
        (__struct->list _%obj196324%_))))
  (define __class->list
    (lambda (_%obj196242%_)
      (let* ((_%obj196251%_ _%obj196242%_)
             (_%klass196263%_ (##structure-type _%obj196251%_))
             (_%slot-vector196265%_
              (##unchecked-structure-ref _%klass196263%_ '7 '#f '#f)))
        (let _%loop196267%_ ((_%index196269%_
                              (##fx- (##vector-length _%slot-vector196265%_)
                                     '1))
                             (_%plist196270%_ '()))
          (let ((_%index196283%_ _%index196269%_))
            (if (##fx< _%index196283%_ '1)
                (cons _%klass196263%_ _%plist196270%_)
                (let ((_%slot196295%_
                       (##vector-ref _%slot-vector196265%_ _%index196283%_)))
                  (let ((__tmp202744 (##fx- _%index196283%_ '1))
                        (__tmp202743
                         (cons (let* ((_%sym196297%_ _%slot196295%_)
                                      (_%sym196304%_
                                       (let ((_%val196301%_ _%sym196297%_))
                                         (if (symbol? _%val196301%_)
                                             _%val196301%_
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (raise-contract-violation-error
                                                  '"contract violation"
                                                  'context:
                                                  'gerbil/runtime/mop
                                                  'contract:
                                                  '(symbol? val)
                                                  'value:
                                                  _%val196301%_))
                                               '#!void)))))
                                 (##fast-call __symbol->keyword _%sym196304%_))
                               (cons (unchecked-field-ref
                                      _%obj196251%_
                                      _%index196283%_)
                                     _%plist196270%_))))
                    (declare (not safe))
                    (_%loop196267%_ __tmp202744 __tmp202743)))))))))
  (define class->list
    (lambda (_%obj196218%_)
      (let ((_%obj196230%_
             (let ((_%val196227%_ _%obj196218%_))
               (if (object? _%val196227%_)
                   _%val196227%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1010.20-1010.23"
                        'contract:
                        '(object? val)
                        'value:
                        _%val196227%_))
                     '#!void)))))
        (__class->list _%obj196230%_))))
  (define __call-method
    (lambda (_%obj196171%_ _%id196172%_ . _%args196173%_)
      (let* ((_%id196182%_ _%id196172%_)
             (_%$e196212%_
              (let* ((_%obj196194%_ _%obj196171%_)
                     (_%id196197%_ _%id196182%_)
                     (_%id196204%_
                      (let ((_%val196201%_ _%id196197%_)) _%val196201%_)))
                (__method-ref _%obj196194%_ _%id196204%_))))
        (if _%$e196212%_
            (let ((_%method196215%_ _%$e196212%_))
              (##apply _%method196215%_ _%obj196171%_ _%args196173%_))
            (error '"cannot find method"
                   'object:
                   _%obj196171%_
                   'method:
                   _%id196182%_)))))
  (define call-method
    (lambda (_%obj196145%_ _%id196146%_ . _%args196147%_)
      (let ((_%id196159%_
             (let ((_%val196156%_ _%id196146%_))
               (if (symbol? _%val196156%_)
                   _%val196156%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1025.24-1025.26"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val196156%_))
                     '#!void)))))
        (##apply __call-method _%obj196145%_ _%id196159%_ _%args196147%_))))
  (define __method-ref
    (lambda (_%obj196095%_ _%id196096%_)
      (let* ((_%id196105%_ _%id196096%_)
             (_%klass196117%_ (class-of _%obj196095%_))
             (_%obj196120%_ _%obj196095%_)
             (_%id196123%_ _%id196105%_)
             (_%klass196130%_
              (let ((_%val196127%_ _%klass196117%_)) _%val196127%_))
             (_%id196141%_ (let ((_%val196138%_ _%id196123%_)) _%val196138%_)))
        (__find-method _%klass196130%_ _%obj196120%_ _%id196141%_))))
  (define method-ref
    (lambda (_%obj196070%_ _%id196071%_)
      (let ((_%id196083%_
             (let ((_%val196080%_ _%id196071%_))
               (if (symbol? _%val196080%_)
                   _%val196080%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1051.23-1051.25"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val196080%_))
                     '#!void)))))
        (__method-ref _%obj196070%_ _%id196083%_))))
  (define checked-method-ref
    (lambda (_%obj196046%_ _%id196047%_)
      (let ((_%$e196067%_
             (let* ((_%obj196049%_ _%obj196046%_)
                    (_%id196052%_ _%id196047%_)
                    (_%id196059%_
                     (let ((_%val196056%_ _%id196052%_))
                       (if (symbol? _%val196056%_)
                           _%val196056%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/runtime/mop
                                'contract:
                                '(symbol? val)
                                'value:
                                _%val196056%_))
                             '#!void)))))
               (__method-ref _%obj196049%_ _%id196059%_))))
        (if _%$e196067%_
            _%$e196067%_
            (begin
              (error '"missing method"
                     'object:
                     _%obj196046%_
                     'method:
                     _%id196047%_)
              '#!void)))))
  (define __bound-method-ref
    (lambda (_%obj195998%_ _%id195999%_)
      (let* ((_%id196008%_ _%id195999%_)
             (_%$e196038%_
              (let* ((_%obj196020%_ _%obj195998%_)
                     (_%id196023%_ _%id196008%_)
                     (_%id196030%_
                      (let ((_%val196027%_ _%id196023%_)) _%val196027%_)))
                (__method-ref _%obj196020%_ _%id196030%_))))
        (if _%$e196038%_
            (let ((_%method196041%_ _%$e196038%_))
              (lambda _%args196043%_
                (##apply _%method196041%_ _%obj195998%_ _%args196043%_)))
            '#f))))
  (define bound-method-ref
    (lambda (_%obj195973%_ _%id195974%_)
      (let ((_%id195986%_
             (let ((_%val195983%_ _%id195974%_))
               (if (symbol? _%val195983%_)
                   _%val195983%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1058.29-1058.31"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val195983%_))
                     '#!void)))))
        (__bound-method-ref _%obj195973%_ _%id195986%_))))
  (define __checked-bound-method-ref
    (lambda (_%obj195947%_ _%id195948%_)
      (let* ((_%id195957%_ _%id195948%_)
             (_%method195969%_
              (checked-method-ref _%obj195947%_ _%id195957%_)))
        (lambda _%args195971%_
          (##apply _%method195969%_ _%obj195947%_ _%args195971%_)))))
  (define checked-bound-method-ref
    (lambda (_%obj195922%_ _%id195923%_)
      (let ((_%id195935%_
             (let ((_%val195932%_ _%id195923%_))
               (if (symbol? _%val195932%_)
                   _%val195932%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1066.37-1066.39"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val195932%_))
                     '#!void)))))
        (__checked-bound-method-ref _%obj195922%_ _%id195935%_))))
  (define __find-method
    (lambda (_%klass195805%_ _%obj195806%_ _%id195807%_)
      (let* ((_%klass195816%_ _%klass195805%_) (_%id195821%_ _%id195807%_))
        (if (let* ((_%klass195831%_ _%klass195816%_)
                   (_%klass195838%_
                    (let ((_%val195835%_ _%klass195831%_)) _%val195835%_)))
              (__class-type-sealed? _%klass195838%_))
            (let ((_%tab195860%_
                   (let* ((_%klass195846%_ _%klass195816%_)
                          (_%klass195853%_
                           (let ((_%val195850%_ _%klass195846%_))
                             _%val195850%_)))
                     (__specialize-class _%klass195853%_))))
              (##fast-call symbolic-table-ref _%tab195860%_ _%id195821%_ '#f))
            (let ((_%$e195889%_
                   (let* ((_%klass195862%_ _%klass195816%_)
                          (_%obj195865%_ _%obj195806%_)
                          (_%id195868%_ _%id195821%_)
                          (_%klass195875%_
                           (let ((_%val195872%_ _%klass195862%_))
                             _%val195872%_))
                          (_%id195885%_
                           (let ((_%val195882%_ _%id195868%_)) _%val195882%_)))
                     (__direct-method-ref
                      _%klass195875%_
                      _%obj195865%_
                      _%id195885%_))))
              (if _%$e195889%_
                  _%$e195889%_
                  (let* ((_%klass195893%_ _%klass195816%_)
                         (_%obj195896%_ _%obj195806%_)
                         (_%id195899%_ _%id195821%_)
                         (_%klass195906%_
                          (let ((_%val195903%_ _%klass195893%_))
                            _%val195903%_))
                         (_%id195918%_
                          (let ((_%val195915%_ _%id195899%_)) _%val195915%_)))
                    (__mixin-method-ref
                     _%klass195906%_
                     _%obj195896%_
                     _%id195918%_))))))))
  (define find-method
    (lambda (_%klass195773%_ _%obj195774%_ _%id195775%_)
      (let* ((_%klass195787%_
              (let ((_%val195784%_ _%klass195773%_))
                (if (##structure-instance-of? _%val195784%_ 'class)
                    _%val195784%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1071.20-1071.25"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val195784%_))
                      '#!void))))
             (_%id195795%_
              (let ((_%val195792%_ _%id195775%_))
                (if (symbol? _%val195792%_)
                    _%val195792%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1073.20-1073.22"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val195792%_))
                      '#!void)))))
        (__find-method _%klass195787%_ _%obj195774%_ _%id195795%_))))
  (define __class-initializer
    (lambda (_%klass195766%_ _%obj195767%_)
      (let ((_%$e195770%_
             (##unchecked-structure-ref _%klass195766%_ '14 '#f '#f)))
        (if _%$e195770%_
            _%$e195770%_
            (__resolve-class-initializer _%klass195766%_ _%obj195767%_)))))
  (define __resolve-class-initializer
    (lambda (_%klass195609%_ _%obj195610%_)
      (let ((_%id195612%_
             (##unchecked-structure-ref _%klass195609%_ '10 '#f '#f)))
        (if (or (let* ((_%klass195614%_ _%klass195609%_)
                       (_%klass195621%_
                        (let ((_%val195618%_ _%klass195614%_))
                          (if (##structure-instance-of? _%val195618%_ 'class)
                              _%val195618%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/mop
                                   'contract:
                                   '(class-type? val)
                                   'value:
                                   _%val195618%_))
                                '#!void)))))
                  (__class-type-sealed? _%klass195621%_))
                (let* ((_%klass195632%_ _%klass195609%_)
                       (_%klass195639%_
                        (let ((_%val195636%_ _%klass195632%_))
                          (if (##structure-instance-of? _%val195636%_ 'class)
                              _%val195636%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/mop
                                   'contract:
                                   '(class-type? val)
                                   'value:
                                   _%val195636%_))
                                '#!void)))))
                  (__class-type-metaclass? _%klass195639%_))
                (let* ((_%f195661%_ class-type-metaclass?)
                       (_%lst195664%_
                        (##unchecked-structure-ref
                         _%klass195609%_
                         '6
                         '#f
                         '#f)))
                  (##fast-call __ormap__case0 _%f195661%_ _%lst195664%_)))
            (__find-method _%klass195609%_ _%obj195610%_ _%id195612%_)
            (begin
              (let ()
                (declare (not interrupts-enabled))
                (let _%again195672%_ ((_%spin195675%_ '0))
                  (if (##fx= (##vector-cas!
                              __class-type-properties-lock
                              '0
                              '1
                              '0)
                             '0)
                      (##vector-set!
                       __class-type-properties-lock
                       '1
                       (current-thread))
                      (if (##fx< _%spin195675%_ '10)
                          (let ()
                            (##thread-yield!)
                            (let ((__tmp202745 (##fx+ _%spin195675%_ '1)))
                              (declare (not safe))
                              (_%again195672%_ __tmp202745)))
                          (let ((_%owner195681%_
                                 (##vector-ref
                                  __class-type-properties-lock
                                  '1)))
                            (if (eq? _%owner195681%_ (macro-current-thread))
                                (##thread-deadlock-action!)
                                (if (macro-thread-end-condvar _%owner195681%_)
                                    (let ()
                                      (##thread-yield!)
                                      (let ()
                                        (declare (not safe))
                                        (_%again195672%_ '0)))
                                    (##thread-deadlock-action!))))))))
              (let ((_%$r195761%_
                     (let ((_%method195745%_
                            (let ((_%$e195714%_
                                   (let* ((_%klass195687%_ _%klass195609%_)
                                          (_%obj195690%_ _%obj195610%_)
                                          (_%id195693%_ _%id195612%_)
                                          (_%klass195700%_
                                           (let ((_%val195697%_
                                                  _%klass195687%_))
                                             (if (##structure-instance-of?
                                                  _%val195697%_
                                                  'class)
                                                 _%val195697%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      'gerbil/runtime/mop
                                                      'contract:
                                                      '(class-type? val)
                                                      'value:
                                                      _%val195697%_))
                                                   '#!void))))
                                          (_%id195710%_
                                           (let ((_%val195707%_ _%id195693%_))
                                             (if (symbol? _%val195707%_)
                                                 _%val195707%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      'gerbil/runtime/mop
                                                      'contract:
                                                      '(symbol? val)
                                                      'value:
                                                      _%val195707%_))
                                                   '#!void)))))
                                     (__direct-method-ref
                                      _%klass195700%_
                                      _%obj195690%_
                                      _%id195710%_))))
                              (if _%$e195714%_
                                  _%$e195714%_
                                  (let* ((_%klass195717%_ _%klass195609%_)
                                         (_%obj195720%_ _%obj195610%_)
                                         (_%id195723%_ _%id195612%_)
                                         (_%klass195730%_
                                          (let ((_%val195727%_
                                                 _%klass195717%_))
                                            (if (##structure-instance-of?
                                                 _%val195727%_
                                                 'class)
                                                _%val195727%_
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (raise-contract-violation-error
                                                     '"contract violation"
                                                     'context:
                                                     'gerbil/runtime/mop
                                                     'contract:
                                                     '(class-type? val)
                                                     'value:
                                                     _%val195727%_))
                                                  '#!void))))
                                         (_%id195741%_
                                          (let ((_%val195738%_ _%id195723%_))
                                            (if (symbol? _%val195738%_)
                                                _%val195738%_
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (raise-contract-violation-error
                                                     '"contract violation"
                                                     'context:
                                                     'gerbil/runtime/mop
                                                     'contract:
                                                     '(symbol? val)
                                                     'value:
                                                     _%val195738%_))
                                                  '#!void)))))
                                    (__mixin-method-ref
                                     _%klass195730%_
                                     _%obj195720%_
                                     _%id195741%_))))))
                       (if (let* ((_%klass195747%_ _%klass195609%_)
                                  (_%klass195754%_
                                   (let ((_%val195751%_ _%klass195747%_))
                                     (if (##structure-instance-of?
                                          _%val195751%_
                                          'class)
                                         _%val195751%_
                                         (begin
                                           (let ()
                                             (declare (not safe))
                                             (raise-contract-violation-error
                                              '"contract violation"
                                              'context:
                                              'gerbil/runtime/mop
                                              'contract:
                                              '(class-type? val)
                                              'value:
                                              _%val195751%_))
                                           '#!void)))))
                             (__class-type-sealed? _%klass195754%_))
                           '#!void
                           (##unchecked-structure-set!
                            _%klass195609%_
                            _%method195745%_
                            '14
                            '#f
                            '#f))
                       _%method195745%_)))
                (let ()
                  (declare (not interrupts-enabled))
                  (begin
                    (##vector-set! __class-type-properties-lock '1 '#f)
                    (##vector-cas! __class-type-properties-lock '0 '0 '1)))
                _%$r195761%_))))))
  (define __mixin-find-method
    (lambda (_%mixins195532%_ _%obj195533%_ _%id195534%_)
      (let* ((_%id195543%_ _%id195534%_)
             (_%f195600%_
              (lambda (_%$%g195566195568%_)
                (let* ((_%klass195571%_ _%$%g195566195568%_)
                       (_%obj195574%_ _%obj195533%_)
                       (_%id195577%_ _%id195543%_)
                       (_%klass195584%_
                        (let ((_%val195581%_ _%klass195571%_))
                          (if (##structure-instance-of? _%val195581%_ 'class)
                              _%val195581%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/mop
                                   'contract:
                                   '(class-type? val)
                                   'value:
                                   _%val195581%_))
                                '#!void))))
                       (_%id195596%_
                        (let ((_%val195593%_ _%id195577%_)) _%val195593%_)))
                  (__direct-method-ref
                   _%klass195584%_
                   _%obj195574%_
                   _%id195596%_))))
             (_%lst195603%_ _%mixins195532%_))
        (##fast-call __ormap__case0 _%f195600%_ _%lst195603%_))))
  (define mixin-find-method
    (lambda (_%mixins195506%_ _%obj195507%_ _%id195508%_)
      (let ((_%id195520%_
             (let ((_%val195517%_ _%id195508%_))
               (if (symbol? _%val195517%_)
                   _%val195517%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1100.37-1100.39"
                        'contract:
                        '(symbol? val)
                        'value:
                        _%val195517%_))
                     '#!void)))))
        (__mixin-find-method _%mixins195506%_ _%obj195507%_ _%id195520%_))))
  (define __direct-method-ref
    (lambda (_%klass195403%_ _%obj195404%_ _%id195405%_)
      (let* ((_%klass195414%_ _%klass195403%_) (_%id195419%_ _%id195405%_))
        (letrec ((_%metaclass-resolve-method195429%_
                  (lambda ()
                    (let* ((_%obj195484%_ _%klass195414%_)
                           (_%id195487%_ 'direct-method-ref)
                           (_%args195490%_ (list _%obj195404%_ _%id195419%_))
                           (_%id195497%_
                            (let ((_%val195494%_ _%id195487%_))
                              _%val195494%_)))
                      (##apply __call-method
                               _%obj195484%_
                               _%id195497%_
                               _%args195490%_))))
                 (_%metaclass-resolve-method!195430%_
                  (lambda ()
                    (let ((_%method195481%_
                           (let ()
                             (declare (not safe))
                             (_%metaclass-resolve-method195429%_))))
                      (let ((__tmp202747
                             (##unchecked-structure-ref
                              _%klass195414%_
                              '11
                              '#f
                              '#f))
                            (__tmp202746
                             (if _%method195481%_ 'resolved 'unknown)))
                        (##fast-call
                         symbolic-table-set!
                         __tmp202747
                         _%id195419%_
                         __tmp202746))
                      _%method195481%_))))
          (let ((_%$e195432%_
                 (##unchecked-structure-ref _%klass195414%_ '11 '#f '#f)))
            (if _%$e195432%_
                (let* ((_%ht195435%_ _%$e195432%_)
                       (_%method195437%_
                        (let ()
                          (##fast-call
                           symbolic-table-ref
                           _%ht195435%_
                           _%id195419%_
                           '#f))))
                  (if (procedure? _%method195437%_)
                      _%method195437%_
                      (if (let* ((_%klass195440%_ _%klass195414%_)
                                 (_%klass195447%_
                                  (let ((_%val195444%_ _%klass195440%_))
                                    _%val195444%_)))
                            (__class-type-metaclass? _%klass195447%_))
                          (let ((_%$e195459%_ _%method195437%_))
                            (if (eq? 'resolved _%$e195459%_)
                                (let ()
                                  (declare (not safe))
                                  (_%metaclass-resolve-method195429%_))
                                (if (eq? 'unknown _%$e195459%_)
                                    '#f
                                    (let ()
                                      (declare (not safe))
                                      (_%metaclass-resolve-method!195430%_)))))
                          '#f)))
                (if (let* ((_%klass195463%_ _%klass195414%_)
                           (_%klass195470%_
                            (let ((_%val195467%_ _%klass195463%_))
                              _%val195467%_)))
                      (__class-type-metaclass? _%klass195470%_))
                    (let ((_%tab195477%_
                           (let ()
                             (##fast-call make-symbolic-table__% '#f '0))))
                      (##unchecked-structure-set!
                       _%klass195414%_
                       _%tab195477%_
                       '11
                       '#f
                       '#f)
                      (let ()
                        (declare (not safe))
                        (_%metaclass-resolve-method!195430%_)))
                    '#f)))))))
  (define direct-method-ref
    (lambda (_%klass195371%_ _%obj195372%_ _%id195373%_)
      (let* ((_%klass195385%_
              (let ((_%val195382%_ _%klass195371%_))
                (if (##structure-instance-of? _%val195382%_ 'class)
                    _%val195382%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1103.26-1103.31"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val195382%_))
                      '#!void))))
             (_%id195393%_
              (let ((_%val195390%_ _%id195373%_))
                (if (symbol? _%val195390%_)
                    _%val195390%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1103.47-1103.49"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val195390%_))
                      '#!void)))))
        (__direct-method-ref _%klass195385%_ _%obj195372%_ _%id195393%_))))
  (define __mixin-method-ref
    (lambda (_%klass195323%_ _%obj195324%_ _%id195325%_)
      (let* ((_%klass195334%_ _%klass195323%_)
             (_%id195339%_ _%id195325%_)
             (_%mixins195349%_
              (##unchecked-structure-ref _%klass195334%_ '6 '#f '#f))
             (_%obj195352%_ _%obj195324%_)
             (_%id195355%_ _%id195339%_)
             (_%id195362%_ (let ((_%val195359%_ _%id195355%_)) _%val195359%_)))
        (__mixin-find-method _%mixins195349%_ _%obj195352%_ _%id195362%_))))
  (define mixin-method-ref
    (lambda (_%klass195291%_ _%obj195292%_ _%id195293%_)
      (let* ((_%klass195305%_
              (let ((_%val195302%_ _%klass195291%_))
                (if (##structure-instance-of? _%val195302%_ 'class)
                    _%val195302%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1134.25-1134.30"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val195302%_))
                      '#!void))))
             (_%id195313%_
              (let ((_%val195310%_ _%id195293%_))
                (if (symbol? _%val195310%_)
                    _%val195310%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1134.46-1134.48"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val195310%_))
                      '#!void)))))
        (__mixin-method-ref _%klass195305%_ _%obj195292%_ _%id195313%_))))
  (define __bind-method!__%
    (lambda (_%klass195161%_ _%id195162%_ _%proc195163%_ _%rebind?195164%_)
      (let* ((_%id195173%_ _%id195162%_) (_%proc195178%_ _%proc195163%_))
        (letrec ((_%flush-caches!195188%_
                  (lambda (_%type195234%_)
                    (if (##unchecked-structure-ref _%type195234%_ '12 '#f '#f)
                        (begin
                          (##unchecked-structure-set!
                           _%type195234%_
                           '#f
                           '12
                           '#f
                           '#f)
                          (if (let* ((_%klass195236%_ _%type195234%_)
                                     (_%klass195243%_
                                      (let ((_%val195240%_ _%klass195236%_))
                                        (if (##structure-instance-of?
                                             _%val195240%_
                                             'class)
                                            _%val195240%_
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (raise-contract-violation-error
                                                 '"contract violation"
                                                 'context:
                                                 'gerbil/runtime/mop
                                                 'contract:
                                                 '(class-type? val)
                                                 'value:
                                                 _%val195240%_))
                                              '#!void)))))
                                (__class-type-sealed? _%klass195243%_))
                              (##unchecked-structure-set!
                               _%type195234%_
                               (##fxand (##fxnot class-type-flag-sealed)
                                        (##type-flags _%type195234%_))
                               '3
                               class::t
                               bind-method!)
                              '#!void))
                        '#!void)
                    (if (eq? _%id195173%_
                             (##unchecked-structure-ref
                              _%type195234%_
                              '10
                              '#f
                              '#f))
                        (begin
                          (let ()
                            (declare (not interrupts-enabled))
                            (let _%again195252%_ ((_%spin195255%_ '0))
                              (if (##fx= (##vector-cas!
                                          __class-type-properties-lock
                                          '0
                                          '1
                                          '0)
                                         '0)
                                  (##vector-set!
                                   __class-type-properties-lock
                                   '1
                                   (current-thread))
                                  (if (##fx< _%spin195255%_ '10)
                                      (let ()
                                        (##thread-yield!)
                                        (let ((__tmp202748
                                               (##fx+ _%spin195255%_ '1)))
                                          (declare (not safe))
                                          (_%again195252%_ __tmp202748)))
                                      (let ((_%owner195261%_
                                             (##vector-ref
                                              __class-type-properties-lock
                                              '1)))
                                        (if (eq? _%owner195261%_
                                                 (macro-current-thread))
                                            (##thread-deadlock-action!)
                                            (if (macro-thread-end-condvar
                                                 _%owner195261%_)
                                                (let ()
                                                  (##thread-yield!)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%again195252%_ '0)))
                                                (##thread-deadlock-action!))))))))
                          (let ((_%$r195267%_
                                 (##unchecked-structure-set!
                                  _%type195234%_
                                  (if (eq? _%type195234%_ _%klass195161%_)
                                      _%proc195178%_
                                      '#f)
                                  '14
                                  '#f
                                  '#f)))
                            (let ()
                              (declare (not interrupts-enabled))
                              (begin
                                (##vector-set!
                                 __class-type-properties-lock
                                 '1
                                 '#f)
                                (##vector-cas!
                                 __class-type-properties-lock
                                 '0
                                 '0
                                 '1)))
                            _%$r195267%_))
                        '#!void)
                    (if (and _%rebind?195164%_
                             (##unchecked-structure-ref
                              _%type195234%_
                              '13
                              '#f
                              '#f))
                        (##unchecked-structure-set!
                         _%type195234%_
                         '#f
                         '13
                         '#f
                         '#f)
                        '#!void)
                    (let ((_%$%props195271195273%_
                           (##unchecked-structure-ref
                            _%type195234%_
                            '9
                            '#f
                            '#f)))
                      (if _%$%props195271195273%_
                          (let ((_%props195275%_ _%$%props195271195273%_))
                            (for-each
                             _%flush-caches!195188%_
                             (let ()
                               (##fast-call
                                agetq__case1
                                'subclasses:
                                _%props195275%_
                                '()))))
                          '#f))))
                 (_%bind!195189%_
                  (lambda (_%ht195232%_)
                    (if (if _%rebind?195164%_
                            '#f
                            (let ()
                              (##fast-call
                               symbolic-table-ref
                               _%ht195232%_
                               _%id195173%_
                               '#f)))
                        (error '"method already bound"
                               'class:
                               _%klass195161%_
                               'method:
                               _%id195173%_)
                        (begin
                          (let ()
                            (##fast-call
                             symbolic-table-set!
                             _%ht195232%_
                             _%id195173%_
                             _%proc195178%_))
                          (let ()
                            (declare (not safe))
                            (_%flush-caches!195188%_ _%klass195161%_))
                          '#!void)))))
          (if (##structure-instance-of? _%klass195161%_ 'class)
              (let ((_%ht195192%_
                     (##unchecked-structure-ref _%klass195161%_ '11 '#f '#f)))
                (if _%ht195192%_
                    (let ()
                      (declare (not safe))
                      (_%bind!195189%_ _%ht195192%_))
                    (let ((_%ht195194%_
                           (let ()
                             (##fast-call make-symbolic-table__% '#f '0))))
                      (##unchecked-structure-set!
                       _%klass195161%_
                       _%ht195194%_
                       '11
                       '#f
                       '#f)
                      (let ()
                        (declare (not safe))
                        (_%bind!195189%_ _%ht195194%_)))))
              (if (##type? _%klass195161%_)
                  (let* ((_%klass195197%_ (__shadow-class__0 _%klass195161%_))
                         (_%id195200%_ _%id195173%_)
                         (_%proc195203%_ _%proc195178%_)
                         (_%rebind?195206%_ _%rebind?195164%_)
                         (_%id195213%_
                          (let ((_%val195210%_ _%id195200%_)) _%val195210%_))
                         (_%proc195227%_
                          (let ((_%val195224%_ _%proc195203%_))
                            _%val195224%_)))
                    (__bind-method!__%
                     _%klass195197%_
                     _%id195213%_
                     _%proc195227%_
                     _%rebind?195206%_))
                  (error '"bad class; expected class or builtin type"
                         _%klass195161%_)))))))
  (define __bind-method!__0
    (lambda (_%klass195280%_ _%id195281%_ _%proc195282%_)
      (let ((_%rebind?195284%_ '#f))
        (__bind-method!__%
         _%klass195280%_
         _%id195281%_
         _%proc195282%_
         _%rebind?195284%_))))
  (define __bind-method!
    (lambda (_g202749_
             _g202750_
             _g202751_
             #!optional
             (_g202752_ '#!missing-argument))
      (cond ((##eq? _g202752_ '#!missing-argument)
             (__bind-method!__0 _g202749_ _g202750_ _g202751_))
            (else
             (__bind-method!__% _g202749_ _g202750_ _g202751_ _g202752_)))))
  (define bind-method!__%
    (lambda (_%klass195113%_ _%id195114%_ _%proc195115%_ _%rebind?195116%_)
      (let* ((_%id195128%_
              (let ((_%val195125%_ _%id195114%_))
                (if (symbol? _%val195125%_)
                    _%val195125%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1137.27-1137.29"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val195125%_))
                      '#!void))))
             (_%proc195136%_
              (let ((_%val195133%_ _%proc195115%_))
                (if (procedure? _%val195133%_)
                    _%val195133%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1137.42-1137.46"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val195133%_))
                      '#!void)))))
        (__bind-method!__%
         _%klass195113%_
         _%id195128%_
         _%proc195136%_
         _%rebind?195116%_))))
  (define bind-method!__0
    (lambda (_%klass195149%_ _%id195150%_ _%proc195151%_)
      (let ((_%rebind?195153%_ '#f))
        (bind-method!__%
         _%klass195149%_
         _%id195150%_
         _%proc195151%_
         _%rebind?195153%_))))
  (define bind-method!
    (lambda (_g202753_
             _g202754_
             _g202755_
             #!optional
             (_g202756_ '#!missing-argument))
      (cond ((##eq? _g202756_ '#!missing-argument)
             (bind-method!__0 _g202753_ _g202754_ _g202755_))
            (else (bind-method!__% _g202753_ _g202754_ _g202755_ _g202756_)))))
  (define make-method-specializer-table__%
    (lambda (_%size-hint195094%_ _%seed195095%_)
      (let ()
        (##fast-call
         make-raw-table__1
         _%size-hint195094%_
         procedure-hash
         eq?
         _%seed195095%_))))
  (define make-method-specializer-table__0
    (lambda ()
      (let* ((_%size-hint195101%_ '#f) (_%seed195103%_ '0))
        (make-method-specializer-table__%
         _%size-hint195101%_
         _%seed195103%_))))
  (define make-method-specializer-table__1
    (lambda (_%size-hint195105%_)
      (let ((_%seed195107%_ '0))
        (make-method-specializer-table__%
         _%size-hint195105%_
         _%seed195107%_))))
  (define make-method-specializer-table
    (lambda (#!optional
             (_g202757_ '#!missing-argument)
             (_g202758_ '#!missing-argument))
      (cond ((##eq? _g202757_ '#!missing-argument)
             (make-method-specializer-table__0))
            ((##eq? _g202758_ '#!missing-argument)
             (make-method-specializer-table__1 _g202757_))
            (else (make-method-specializer-table__% _g202757_ _g202758_)))))
  (define make-method-specializer-table/lock__%
    (lambda (_%size-hint195074%_ _%seed195076%_)
      (let ()
        (##fast-call
         make-raw-table/lock__%
         _%size-hint195074%_
         procedure-hash
         eq?
         _%seed195076%_))))
  (define make-method-specializer-table/lock__0
    (lambda ()
      (let* ((_%size-hint195082%_ '#f) (_%seed195084%_ '0))
        (make-method-specializer-table/lock__%
         _%size-hint195082%_
         _%seed195084%_))))
  (define make-method-specializer-table/lock__1
    (lambda (_%size-hint195086%_)
      (let ((_%seed195088%_ '0))
        (make-method-specializer-table/lock__%
         _%size-hint195086%_
         _%seed195088%_))))
  (define make-method-specializer-table/lock
    (lambda (#!optional
             (_g202759_ '#!missing-argument)
             (_g202760_ '#!missing-argument))
      (cond ((##eq? _g202759_ '#!missing-argument)
             (make-method-specializer-table/lock__0))
            ((##eq? _g202760_ '#!missing-argument)
             (make-method-specializer-table/lock__1 _g202759_))
            (else
             (make-method-specializer-table/lock__% _g202759_ _g202760_)))))
  (define method-specializer-table-ref
    (lambda (_%tab195027%_ _%key195028%_ _%default195029%_)
      (let ((_%table195031%_
             (let () (##fast-call &raw-table-table _%tab195027%_)))
            (_%seed195032%_
             (let () (##fast-call &raw-table-seed _%tab195027%_))))
        (let* ((_%h195034%_
                (fxxor (let () (##fast-call procedure-hash _%key195028%_))
                       _%seed195032%_))
               (_%size195037%_ (vector-length _%table195031%_))
               (_%entries195040%_ (##fxquotient _%size195037%_ '2))
               (_%start195043%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h195034%_ _%entries195040%_)
                 '1)))
          (let _%loop195047%_ ((_%probe195050%_ _%start195043%_)
                               (_%i195052%_ '1)
                               (_%deleted195054%_ '#f))
            (let ((_%k195057%_ (vector-ref _%table195031%_ _%probe195050%_)))
              (if (eq? _%k195057%_ (macro-unused-obj))
                  _%default195029%_
                  (if (eq? _%k195057%_ (macro-deleted-obj))
                      (let ((__tmp202763
                             (let ((_%next-probe195062%_
                                    (fx+ _%start195043%_
                                         _%i195052%_
                                         (let ((_g201129_ _%i195052%_)
                                               (_g201130_ _%i195052%_))
                                           (let ((_g201131_
                                                  (##fx*? _g201129_
                                                          _g201130_)))
                                             (if _g201131_
                                                 _g201131_
                                                 (fx* _g201129_
                                                      _g201130_)))))))
                               (fxmodulo _%next-probe195062%_ _%size195037%_)))
                            (__tmp202762
                             (let ((_g201132_ _%i195052%_) (_g201133_ '1))
                               (let ((_g201134_ (##fx+? _g201132_ _g201133_)))
                                 (if _g201134_
                                     _g201134_
                                     (fx+ _g201132_ _g201133_)))))
                            (__tmp202761
                             (let ((_%$e195065%_ _%deleted195054%_))
                               (if _%$e195065%_
                                   _%$e195065%_
                                   _%probe195050%_))))
                        (declare (not safe))
                        (_%loop195047%_ __tmp202763 __tmp202762 __tmp202761))
                      (if (eq? _%key195028%_ _%k195057%_)
                          (vector-ref
                           _%table195031%_
                           (let ((_g201135_ _%probe195050%_) (_g201136_ '1))
                             (let ((_g201137_ (##fx+? _g201135_ _g201136_)))
                               (if _g201137_
                                   _g201137_
                                   (fx+ _g201135_ _g201136_)))))
                          (let ((__tmp202765
                                 (let ((_%next-probe195070%_
                                        (fx+ _%start195043%_
                                             _%i195052%_
                                             (let ((_g201138_ _%i195052%_)
                                                   (_g201139_ _%i195052%_))
                                               (let ((_g201140_
                                                      (##fx*? _g201138_
                                                              _g201139_)))
                                                 (if _g201140_
                                                     _g201140_
                                                     (fx* _g201138_
                                                          _g201139_)))))))
                                   (fxmodulo
                                    _%next-probe195070%_
                                    _%size195037%_)))
                                (__tmp202764
                                 (let ((_g201141_ _%i195052%_) (_g201142_ '1))
                                   (let ((_g201143_
                                          (##fx+? _g201141_ _g201142_)))
                                     (if _g201143_
                                         _g201143_
                                         (fx+ _g201141_ _g201142_))))))
                            (declare (not safe))
                            (_%loop195047%_
                             __tmp202765
                             __tmp202764
                             _%deleted195054%_)))))))))))
  (define method-specializer-table-ref/lock
    (lambda (_%tab194998%_ _%key194999%_ _%default195000%_)
      (let ((_%lock195002%_
             (let () (##fast-call &raw-table-lock _%tab194998%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again195007%_ ((_%spin195010%_ '0))
            (if (##fx= (##vector-cas! _%lock195002%_ '0 '1 '0) '0)
                (##vector-set! _%lock195002%_ '1 (current-thread))
                (if (##fx< _%spin195010%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp202766 (##fx+ _%spin195010%_ '1)))
                        (declare (not safe))
                        (_%again195007%_ __tmp202766)))
                    (let ((_%owner195016%_ (##vector-ref _%lock195002%_ '1)))
                      (if (eq? _%owner195016%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner195016%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again195007%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r195022%_
               (method-specializer-table-ref
                _%tab194998%_
                _%key194999%_
                _%default195000%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock195002%_ '1 '#f)
              (##vector-cas! _%lock195002%_ '0 '0 '1)))
          _%$r195022%_))))
  (define __method-specializer-table-set!
    (lambda (_%tab194950%_ _%key194951%_ _%value194952%_)
      (let ((_%table194954%_
             (let () (##fast-call &raw-table-table _%tab194950%_)))
            (_%seed194955%_
             (let () (##fast-call &raw-table-seed _%tab194950%_))))
        (let* ((_%h194957%_
                (fxxor (let () (##fast-call procedure-hash _%key194951%_))
                       _%seed194955%_))
               (_%size194960%_ (vector-length _%table194954%_))
               (_%entries194963%_ (##fxquotient _%size194960%_ '2))
               (_%start194966%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h194957%_ _%entries194963%_)
                 '1)))
          (let _%loop194970%_ ((_%probe194973%_ _%start194966%_)
                               (_%i194975%_ '1)
                               (_%deleted194977%_ '#f))
            (let ((_%k194980%_ (vector-ref _%table194954%_ _%probe194973%_)))
              (if (eq? _%k194980%_ (macro-unused-obj))
                  (if _%deleted194977%_
                      (begin
                        (vector-set!
                         _%table194954%_
                         _%deleted194977%_
                         _%key194951%_)
                        (vector-set!
                         _%table194954%_
                         (fx+ _%deleted194977%_ '1)
                         _%value194952%_)
                        (let ((__tmp202767
                               (let ((_g201146_
                                      (let ()
                                        (##fast-call
                                         &raw-table-count
                                         _%tab194950%_)))
                                     (_g201147_ '1))
                                 (let ((_g201148_
                                        (##fx+? _g201146_ _g201147_)))
                                   (if _g201148_
                                       _g201148_
                                       (fx+ _g201146_ _g201147_))))))
                          (##fast-call
                           &raw-table-count-set!
                           _%tab194950%_
                           __tmp202767)))
                      (begin
                        (vector-set!
                         _%table194954%_
                         _%probe194973%_
                         _%key194951%_)
                        (vector-set!
                         _%table194954%_
                         (let ((_g201149_ _%probe194973%_) (_g201150_ '1))
                           (let ((_g201151_ (##fx+? _g201149_ _g201150_)))
                             (if _g201151_
                                 _g201151_
                                 (fx+ _g201149_ _g201150_))))
                         _%value194952%_)
                        (let ()
                          (let ((__tmp202768
                                 (let ((_g201153_
                                        (let ()
                                          (##fast-call
                                           &raw-table-free
                                           _%tab194950%_)))
                                       (_g201154_ '1))
                                   (let ((_g201155_
                                          (##fx-? _g201153_ _g201154_)))
                                     (if _g201155_
                                         _g201155_
                                         (fx- _g201153_ _g201154_))))))
                            (##fast-call
                             &raw-table-free-set!
                             _%tab194950%_
                             __tmp202768))
                          (let ((__tmp202769
                                 (let ((_g201157_
                                        (let ()
                                          (##fast-call
                                           &raw-table-count
                                           _%tab194950%_)))
                                       (_g201158_ '1))
                                   (let ((_g201159_
                                          (##fx+? _g201157_ _g201158_)))
                                     (if _g201159_
                                         _g201159_
                                         (fx+ _g201157_ _g201158_))))))
                            (##fast-call
                             &raw-table-count-set!
                             _%tab194950%_
                             __tmp202769)))))
                  (if (eq? _%k194980%_ (macro-deleted-obj))
                      (let ((__tmp202772
                             (let ((_%next-probe194987%_
                                    (fx+ _%start194966%_
                                         _%i194975%_
                                         (let ((_g201160_ _%i194975%_)
                                               (_g201161_ _%i194975%_))
                                           (let ((_g201162_
                                                  (##fx*? _g201160_
                                                          _g201161_)))
                                             (if _g201162_
                                                 _g201162_
                                                 (fx* _g201160_
                                                      _g201161_)))))))
                               (fxmodulo _%next-probe194987%_ _%size194960%_)))
                            (__tmp202771
                             (let ((_g201163_ _%i194975%_) (_g201164_ '1))
                               (let ((_g201165_ (##fx+? _g201163_ _g201164_)))
                                 (if _g201165_
                                     _g201165_
                                     (fx+ _g201163_ _g201164_)))))
                            (__tmp202770
                             (let ((_%$e194990%_ _%deleted194977%_))
                               (if _%$e194990%_
                                   _%$e194990%_
                                   _%probe194973%_))))
                        (declare (not safe))
                        (_%loop194970%_ __tmp202772 __tmp202771 __tmp202770))
                      (if (eq? _%key194951%_ _%k194980%_)
                          (let ()
                            (vector-set!
                             _%table194954%_
                             _%probe194973%_
                             _%key194951%_)
                            (vector-set!
                             _%table194954%_
                             (let ((_g201166_ _%probe194973%_) (_g201167_ '1))
                               (let ((_g201168_ (##fx+? _g201166_ _g201167_)))
                                 (if _g201168_
                                     _g201168_
                                     (fx+ _g201166_ _g201167_))))
                             _%value194952%_))
                          (let ((__tmp202774
                                 (let ((_%next-probe194995%_
                                        (fx+ _%start194966%_
                                             _%i194975%_
                                             (let ((_g201169_ _%i194975%_)
                                                   (_g201170_ _%i194975%_))
                                               (let ((_g201171_
                                                      (##fx*? _g201169_
                                                              _g201170_)))
                                                 (if _g201171_
                                                     _g201171_
                                                     (fx* _g201169_
                                                          _g201170_)))))))
                                   (fxmodulo
                                    _%next-probe194995%_
                                    _%size194960%_)))
                                (__tmp202773
                                 (let ((_g201172_ _%i194975%_) (_g201173_ '1))
                                   (let ((_g201174_
                                          (##fx+? _g201172_ _g201173_)))
                                     (if _g201174_
                                         _g201174_
                                         (fx+ _g201172_ _g201173_))))))
                            (declare (not safe))
                            (_%loop194970%_
                             __tmp202774
                             __tmp202773
                             _%deleted194977%_)))))))))))
  (define method-specializer-table-set!
    (lambda (_%tab194946%_ _%key194947%_ _%value194948%_)
      (if (##fx< (let () (##fast-call &raw-table-free _%tab194946%_))
                 (##fxquotient
                  (vector-length
                   (let () (##fast-call &raw-table-table _%tab194946%_)))
                  '4))
          (let () (##fast-call __raw-table-rehash! _%tab194946%_))
          '#!void)
      (__method-specializer-table-set!
       _%tab194946%_
       _%key194947%_
       _%value194948%_)))
  (define method-specializer-table-set!/lock
    (lambda (_%tab194916%_ _%key194917%_ _%value194918%_)
      (let ((_%lock194921%_
             (let () (##fast-call &raw-table-lock _%tab194916%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again194926%_ ((_%spin194929%_ '0))
            (if (##fx= (##vector-cas! _%lock194921%_ '0 '1 '0) '0)
                (##vector-set! _%lock194921%_ '1 (current-thread))
                (if (##fx< _%spin194929%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp202775 (##fx+ _%spin194929%_ '1)))
                        (declare (not safe))
                        (_%again194926%_ __tmp202775)))
                    (let ((_%owner194935%_ (##vector-ref _%lock194921%_ '1)))
                      (if (eq? _%owner194935%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner194935%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again194926%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r194941%_
               (method-specializer-table-set!
                _%tab194916%_
                _%key194917%_
                _%value194918%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock194921%_ '1 '#f)
              (##vector-cas! _%lock194921%_ '0 '0 '1)))
          _%$r194941%_))))
  (define __method-specializer-table-update!
    (lambda (_%tab194857%_
             _%key194858%_
             _%method-specializer-table-update!194859%_
             _%default194860%_)
      (let ((_%table194862%_
             (let () (##fast-call &raw-table-table _%tab194857%_)))
            (_%seed194863%_
             (let () (##fast-call &raw-table-seed _%tab194857%_))))
        (let* ((_%h194865%_
                (fxxor (let () (##fast-call procedure-hash _%key194858%_))
                       _%seed194863%_))
               (_%size194868%_ (vector-length _%table194862%_))
               (_%entries194871%_ (##fxquotient _%size194868%_ '2))
               (_%start194874%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h194865%_ _%entries194871%_)
                 '1)))
          (let _%loop194878%_ ((_%probe194881%_ _%start194874%_)
                               (_%i194883%_ '1)
                               (_%deleted194885%_ '#f))
            (let ((_%k194888%_ (vector-ref _%table194862%_ _%probe194881%_)))
              (if (eq? _%k194888%_ (macro-unused-obj))
                  (let ((_%value194895%_
                         (_%method-specializer-table-update!194859%_
                          _%default194860%_))
                        (_%slot194897%_
                         (let ((_%$e194892%_ _%deleted194885%_))
                           (if _%$e194892%_ _%$e194892%_ _%probe194881%_))))
                    (vector-set! _%table194862%_ _%slot194897%_ _%key194858%_)
                    (vector-set!
                     _%table194862%_
                     (fx+ _%slot194897%_ '1)
                     _%value194895%_)
                    (if _%deleted194885%_
                        (let ((__tmp202776
                               (let ((_g201178_
                                      (let ()
                                        (##fast-call
                                         &raw-table-count
                                         _%tab194857%_)))
                                     (_g201179_ '1))
                                 (let ((_g201180_
                                        (##fx+? _g201178_ _g201179_)))
                                   (if _g201180_
                                       _g201180_
                                       (fx+ _g201178_ _g201179_))))))
                          (##fast-call
                           &raw-table-count-set!
                           _%tab194857%_
                           __tmp202776))
                        (let ()
                          (let ((__tmp202777
                                 (let ((_g201182_
                                        (let ()
                                          (##fast-call
                                           &raw-table-free
                                           _%tab194857%_)))
                                       (_g201183_ '1))
                                   (let ((_g201184_
                                          (##fx-? _g201182_ _g201183_)))
                                     (if _g201184_
                                         _g201184_
                                         (fx- _g201182_ _g201183_))))))
                            (##fast-call
                             &raw-table-free-set!
                             _%tab194857%_
                             __tmp202777))
                          (let ((__tmp202778
                                 (let ((_g201186_
                                        (let ()
                                          (##fast-call
                                           &raw-table-count
                                           _%tab194857%_)))
                                       (_g201187_ '1))
                                   (let ((_g201188_
                                          (##fx+? _g201186_ _g201187_)))
                                     (if _g201188_
                                         _g201188_
                                         (fx+ _g201186_ _g201187_))))))
                            (##fast-call
                             &raw-table-count-set!
                             _%tab194857%_
                             __tmp202778)))))
                  (if (eq? _%k194888%_ (macro-deleted-obj))
                      (let ((__tmp202781
                             (let ((_%next-probe194903%_
                                    (fx+ _%start194874%_
                                         _%i194883%_
                                         (let ((_g201189_ _%i194883%_)
                                               (_g201190_ _%i194883%_))
                                           (let ((_g201191_
                                                  (##fx*? _g201189_
                                                          _g201190_)))
                                             (if _g201191_
                                                 _g201191_
                                                 (fx* _g201189_
                                                      _g201190_)))))))
                               (fxmodulo _%next-probe194903%_ _%size194868%_)))
                            (__tmp202780
                             (let ((_g201192_ _%i194883%_) (_g201193_ '1))
                               (let ((_g201194_ (##fx+? _g201192_ _g201193_)))
                                 (if _g201194_
                                     _g201194_
                                     (fx+ _g201192_ _g201193_)))))
                            (__tmp202779
                             (let ((_%$e194906%_ _%deleted194885%_))
                               (if _%$e194906%_
                                   _%$e194906%_
                                   _%probe194881%_))))
                        (declare (not safe))
                        (_%loop194878%_ __tmp202781 __tmp202780 __tmp202779))
                      (if (eq? _%key194858%_ _%k194888%_)
                          (let ((_%value194910%_
                                 (_%method-specializer-table-update!194859%_
                                  (vector-ref
                                   _%table194862%_
                                   (let ((_g201195_ _%probe194881%_)
                                         (_g201196_ '1))
                                     (let ((_g201197_
                                            (##fx+? _g201195_ _g201196_)))
                                       (if _g201197_
                                           _g201197_
                                           (fx+ _g201195_ _g201196_))))))))
                            (vector-set!
                             _%table194862%_
                             _%probe194881%_
                             _%key194858%_)
                            (vector-set!
                             _%table194862%_
                             (let ((_g201198_ _%probe194881%_) (_g201199_ '1))
                               (let ((_g201200_ (##fx+? _g201198_ _g201199_)))
                                 (if _g201200_
                                     _g201200_
                                     (fx+ _g201198_ _g201199_))))
                             _%value194910%_))
                          (let ((__tmp202783
                                 (let ((_%next-probe194913%_
                                        (fx+ _%start194874%_
                                             _%i194883%_
                                             (let ((_g201201_ _%i194883%_)
                                                   (_g201202_ _%i194883%_))
                                               (let ((_g201203_
                                                      (##fx*? _g201201_
                                                              _g201202_)))
                                                 (if _g201203_
                                                     _g201203_
                                                     (fx* _g201201_
                                                          _g201202_)))))))
                                   (fxmodulo
                                    _%next-probe194913%_
                                    _%size194868%_)))
                                (__tmp202782
                                 (let ((_g201204_ _%i194883%_) (_g201205_ '1))
                                   (let ((_g201206_
                                          (##fx+? _g201204_ _g201205_)))
                                     (if _g201206_
                                         _g201206_
                                         (fx+ _g201204_ _g201205_))))))
                            (declare (not safe))
                            (_%loop194878%_
                             __tmp202783
                             __tmp202782
                             _%deleted194885%_)))))))))))
  (define method-specializer-table-update!
    (lambda (_%tab194852%_
             _%key194853%_
             _%method-specializer-table-update!194854%_
             _%default194855%_)
      (if (##fx< (let () (##fast-call &raw-table-free _%tab194852%_))
                 (##fxquotient
                  (vector-length
                   (let () (##fast-call &raw-table-table _%tab194852%_)))
                  '4))
          (let () (##fast-call __raw-table-rehash! _%tab194852%_))
          '#!void)
      (__method-specializer-table-update!
       _%tab194852%_
       _%key194853%_
       _%method-specializer-table-update!194854%_
       _%default194855%_)))
  (define method-specializer-table-update!/lock
    (lambda (_%tab194821%_
             _%key194822%_
             _%method-specializer-table-update!194823%_
             _%default194824%_)
      (let ((_%lock194827%_
             (let () (##fast-call &raw-table-lock _%tab194821%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again194832%_ ((_%spin194835%_ '0))
            (if (##fx= (##vector-cas! _%lock194827%_ '0 '1 '0) '0)
                (##vector-set! _%lock194827%_ '1 (current-thread))
                (if (##fx< _%spin194835%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp202784 (##fx+ _%spin194835%_ '1)))
                        (declare (not safe))
                        (_%again194832%_ __tmp202784)))
                    (let ((_%owner194841%_ (##vector-ref _%lock194827%_ '1)))
                      (if (eq? _%owner194841%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner194841%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again194832%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r194847%_
               (_%method-specializer-table-update!194823%_
                _%tab194821%_
                _%key194822%_
                _%method-specializer-table-update!194823%_
                _%default194824%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock194827%_ '1 '#f)
              (##vector-cas! _%lock194827%_ '0 '0 '1)))
          _%$r194847%_))))
  (define method-specializer-table-delete!
    (lambda (_%tab194778%_ _%key194779%_)
      (let ((_%table194781%_
             (let () (##fast-call &raw-table-table _%tab194778%_)))
            (_%seed194783%_
             (let () (##fast-call &raw-table-seed _%tab194778%_))))
        (let* ((_%h194786%_
                (fxxor (let () (##fast-call procedure-hash _%key194779%_))
                       _%seed194783%_))
               (_%size194789%_ (vector-length _%table194781%_))
               (_%entries194792%_ (##fxquotient _%size194789%_ '2))
               (_%start194795%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h194786%_ _%entries194792%_)
                 '1)))
          (let _%loop194799%_ ((_%probe194802%_ _%start194795%_)
                               (_%i194804%_ '1))
            (let ((_%k194807%_ (vector-ref _%table194781%_ _%probe194802%_)))
              (if (eq? _%k194807%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k194807%_ (macro-deleted-obj))
                      (let ((__tmp202786
                             (let ((_%next-probe194812%_
                                    (fx+ _%start194795%_
                                         _%i194804%_
                                         (let ((_g201209_ _%i194804%_)
                                               (_g201210_ _%i194804%_))
                                           (let ((_g201211_
                                                  (##fx*? _g201209_
                                                          _g201210_)))
                                             (if _g201211_
                                                 _g201211_
                                                 (fx* _g201209_
                                                      _g201210_)))))))
                               (fxmodulo _%next-probe194812%_ _%size194789%_)))
                            (__tmp202785
                             (let ((_g201212_ _%i194804%_) (_g201213_ '1))
                               (let ((_g201214_ (##fx+? _g201212_ _g201213_)))
                                 (if _g201214_
                                     _g201214_
                                     (fx+ _g201212_ _g201213_))))))
                        (declare (not safe))
                        (_%loop194799%_ __tmp202786 __tmp202785))
                      (if (eq? _%key194779%_ _%k194807%_)
                          (let ()
                            (vector-set!
                             _%table194781%_
                             _%probe194802%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table194781%_
                             (let ((_g201215_ _%probe194802%_) (_g201216_ '1))
                               (let ((_g201217_ (##fx+? _g201215_ _g201216_)))
                                 (if _g201217_
                                     _g201217_
                                     (fx+ _g201215_ _g201216_))))
                             (macro-absent-obj))
                            (let ((__tmp202787
                                   (let ((_g201219_
                                          (let ()
                                            (##fast-call
                                             &raw-table-count
                                             _%tab194778%_)))
                                         (_g201220_ '1))
                                     (let ((_g201221_
                                            (##fx-? _g201219_ _g201220_)))
                                       (if _g201221_
                                           _g201221_
                                           (fx- _g201219_ _g201220_))))))
                              (##fast-call
                               &raw-table-count-set!
                               _%tab194778%_
                               __tmp202787)))
                          (let ((__tmp202789
                                 (let ((_%next-probe194818%_
                                        (fx+ _%start194795%_
                                             _%i194804%_
                                             (let ((_g201222_ _%i194804%_)
                                                   (_g201223_ _%i194804%_))
                                               (let ((_g201224_
                                                      (##fx*? _g201222_
                                                              _g201223_)))
                                                 (if _g201224_
                                                     _g201224_
                                                     (fx* _g201222_
                                                          _g201223_)))))))
                                   (fxmodulo
                                    _%next-probe194818%_
                                    _%size194789%_)))
                                (__tmp202788
                                 (let ((_g201225_ _%i194804%_) (_g201226_ '1))
                                   (let ((_g201227_
                                          (##fx+? _g201225_ _g201226_)))
                                     (if _g201227_
                                         _g201227_
                                         (fx+ _g201225_ _g201226_))))))
                            (declare (not safe))
                            (_%loop194799%_ __tmp202789 __tmp202788)))))))))))
  (define method-specializer-table-delete!/lock
    (lambda (_%tab194748%_ _%key194750%_)
      (let ((_%lock194753%_
             (let () (##fast-call &raw-table-lock _%tab194748%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again194758%_ ((_%spin194761%_ '0))
            (if (##fx= (##vector-cas! _%lock194753%_ '0 '1 '0) '0)
                (##vector-set! _%lock194753%_ '1 (current-thread))
                (if (##fx< _%spin194761%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp202790 (##fx+ _%spin194761%_ '1)))
                        (declare (not safe))
                        (_%again194758%_ __tmp202790)))
                    (let ((_%owner194767%_ (##vector-ref _%lock194753%_ '1)))
                      (if (eq? _%owner194767%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner194767%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again194758%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r194773%_
               (method-specializer-table-delete! _%tab194748%_ _%key194750%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock194753%_ '1 '#f)
              (##vector-cas! _%lock194753%_ '0 '0 '1)))
          _%$r194773%_))))
  (define __method-specializers (make-method-specializer-table/lock__% '#f '0))
  (define bind-specializer!
    (lambda (_%method-proc194745%_ _%specializer194746%_)
      (method-specializer-table-set!/lock
       __method-specializers
       _%method-proc194745%_
       _%specializer194746%_)))
  (define __lookup-method-specializer
    (lambda (_%proc194743%_)
      (method-specializer-table-ref/lock
       __method-specializers
       _%proc194743%_
       '#f)))
  (define __specialize-class
    (lambda (_%klass194716%_)
      (let* ((_%klass194725%_ _%klass194716%_)
             (_%$e194737%_
              (##unchecked-structure-ref _%klass194725%_ '12 '#f '#f)))
        (if _%$e194737%_
            _%$e194737%_
            (let ((_%method-table194741%_
                   (___specialize-class _%klass194725%_)))
              (##unchecked-structure-set!
               _%klass194725%_
               _%method-table194741%_
               '12
               '#f
               '#f)
              _%method-table194741%_)))))
  (define specialize-class
    (lambda (_%klass194692%_)
      (let ((_%klass194704%_
             (let ((_%val194701%_ _%klass194692%_))
               (if (##structure-instance-of? _%val194701%_ 'class)
                   _%val194701%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1206.25-1206.30"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val194701%_))
                     '#!void)))))
        (__specialize-class _%klass194704%_))))
  (define __specialize-method
    (lambda (_%klass194676%_
             _%method-table194677%_
             _%method194678%_
             _%proc194679%_)
      (let ((_%$e194681%_
             (let ()
               (##fast-call
                symbolic-table-ref
                _%method-table194677%_
                _%method194678%_
                '#f))))
        (if _%$e194681%_
            _%$e194681%_
            (let ((_%$e194684%_ (__lookup-method-specializer _%proc194679%_)))
              (if _%$e194684%_
                  (let* ((_%specialize194687%_ _%$e194684%_)
                         (_%specialized-proc194689%_
                          (_%specialize194687%_
                           _%klass194676%_
                           _%method-table194677%_)))
                    (##fast-call
                     symbolic-table-set!
                     _%method-table194677%_
                     _%method194678%_
                     _%specialized-proc194689%_))
                  (let ()
                    (##fast-call
                     symbolic-table-set!
                     _%method-table194677%_
                     _%method194678%_
                     _%proc194679%_))))))))
  (define ___specialize-class
    (lambda (_%klass194556%_)
      (if (##structure-instance-of? _%klass194556%_ 'class)
          (if (let* ((_%klass194559%_ _%klass194556%_)
                     (_%klass194566%_
                      (let ((_%val194563%_ _%klass194559%_)) _%val194563%_)))
                (__class-type-metaclass? _%klass194566%_))
              (let* ((_%obj194574%_ _%klass194556%_)
                     (_%id194577%_ 'specialize-class)
                     (_%args194580%_ '())
                     (_%id194587%_
                      (let ((_%val194584%_ _%id194577%_)) _%val194584%_)))
                (##apply __call-method
                         _%obj194574%_
                         _%id194587%_
                         _%args194580%_))
              (if (let* ((_%pred194599%_ class-type-metaclass?)
                         (_%lst194602%_
                          (##unchecked-structure-ref
                           _%klass194556%_
                           '6
                           '#f
                           '#f)))
                    (##fast-call __find _%pred194599%_ _%lst194602%_))
                  (error '"cannot specialize class that extends metaclass without a metaclass"
                         _%klass194556%_)
                  (let ((_%method-table194610%_
                         (let () (##fast-call make-symbolic-table__% '#f '0))))
                    (let _%loop194612%_ ((_%rest194614%_
                                          (let* ((_%klass194661%_
                                                  _%klass194556%_)
                                                 (_%klass194668%_
                                                  (let ((_%val194665%_
                                                         _%klass194661%_))
                                                    _%val194665%_)))
                                            (__class-precedence-list
                                             _%klass194668%_))))
                      (let* ((_%$%rest194615194623%_ _%rest194614%_)
                             (_%$%else194617194631%_
                              (lambda () _%method-table194610%_))
                             (_%$%K194619194649%_
                              (lambda (_%rest194634%_ _%xklass194635%_)
                                (let ((_%$%xmethod-table194636194638%_
                                       (##unchecked-structure-ref
                                        _%xklass194635%_
                                        '11
                                        '#f
                                        '#f)))
                                  (if _%$%xmethod-table194636194638%_
                                      (let* ((_%xmethod-table194640%_
                                              _%$%xmethod-table194636194638%_)
                                             (__tmp202791
                                              (lambda (_%$%g194641194644%_
                                                       _%$%g194642194646%_)
                                                (__specialize-method
                                                 _%klass194556%_
                                                 _%method-table194610%_
                                                 _%$%g194641194644%_
                                                 _%$%g194642194646%_))))
                                        (##fast-call
                                         raw-table-for-each
                                         _%xmethod-table194640%_
                                         __tmp202791))
                                      '#f))
                                (let ()
                                  (declare (not safe))
                                  (_%loop194612%_ _%rest194634%_)))))
                        (if (pair? _%$%rest194615194623%_)
                            (let ((_%$%hd194620194652%_
                                   (##car _%$%rest194615194623%_))
                                  (_%$%tl194621194654%_
                                   (##cdr _%$%rest194615194623%_)))
                              (let* ((_%xklass194657%_ _%$%hd194620194652%_)
                                     (_%rest194659%_ _%$%tl194621194654%_))
                                (declare (not safe))
                                (_%$%K194619194649%_
                                 _%rest194659%_
                                 _%xklass194657%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else194617194631%_))))))))
          (if (##type? _%klass194556%_)
              (__specialize-class (__shadow-class__0 _%klass194556%_))
              (error '"bad class; cannot specialize" _%klass194556%_)))))
  (define __seal-class!
    (lambda (_%klass194431%_)
      (let ((_%klass194440%_ _%klass194431%_))
        (if (let* ((_%klass194452%_ _%klass194440%_)
                   (_%klass194459%_
                    (let ((_%val194456%_ _%klass194452%_)) _%val194456%_)))
              (__class-type-sealed? _%klass194459%_))
            '#!void
            (begin
              (if (let* ((_%klass194466%_ _%klass194440%_)
                         (_%klass194473%_
                          (let ((_%val194470%_ _%klass194466%_))
                            _%val194470%_)))
                    (__class-type-metaclass? _%klass194473%_))
                  (let ()
                    (let* ((_%obj194480%_ _%klass194440%_)
                           (_%id194483%_ 'seal-class!)
                           (_%args194486%_ '())
                           (_%id194493%_
                            (let ((_%val194490%_ _%id194483%_))
                              _%val194490%_)))
                      (##apply __call-method
                               _%obj194480%_
                               _%id194493%_
                               _%args194486%_))
                    (let* ((_%klass194502%_ _%klass194440%_)
                           (_%klass194509%_
                            (let ((_%val194506%_ _%klass194502%_))
                              _%val194506%_)))
                      (__specialize-class _%klass194509%_)))
                  (if (let* ((_%pred194518%_ class-type-metaclass?)
                             (_%lst194521%_
                              (##unchecked-structure-ref
                               _%klass194440%_
                               '6
                               '#f
                               '#f)))
                        (##fast-call __find _%pred194518%_ _%lst194521%_))
                      (error '"cannot seal class that extends metaclass without a metaclass"
                             _%klass194440%_)
                      (let* ((_%klass194529%_ _%klass194440%_)
                             (_%klass194536%_
                              (let ((_%val194533%_ _%klass194529%_))
                                _%val194533%_)))
                        (__specialize-class _%klass194536%_))))
              (let* ((_%klass194543%_ _%klass194440%_)
                     (_%klass194550%_
                      (let ((_%val194547%_ _%klass194543%_)) _%val194547%_)))
                (__class-type-seal! _%klass194550%_)))))))
  (define seal-class!
    (lambda (_%klass194407%_)
      (let ((_%klass194419%_
             (let ((_%val194416%_ _%klass194407%_))
               (if (##structure-instance-of? _%val194416%_ 'class)
                   _%val194416%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/mop.ss\"@1252.20-1252.25"
                        'contract:
                        '(class-type? val)
                        'value:
                        _%val194416%_))
                     '#!void)))))
        (__seal-class! _%klass194419%_))))
  (define __next-method
    (lambda (_%subklass194265%_ _%obj194266%_ _%id194267%_)
      (let* ((_%subklass194276%_ _%subklass194265%_)
             (_%id194281%_ _%id194267%_))
        (letrec ((_%find-next-method194291%_
                  (lambda (_%klass194293%_)
                    (let _%lp194295%_ ((_%rest194297%_
                                        (let* ((_%klass194394%_
                                                _%klass194293%_)
                                               (_%klass194401%_
                                                (let ((_%val194398%_
                                                       _%klass194394%_))
                                                  (if (##structure-instance-of?
                                                       _%val194398%_
                                                       'class)
                                                      _%val194398%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (raise-contract-violation-error
                                                           '"contract violation"
                                                           'context:
                                                           'gerbil/runtime/mop
                                                           'contract:
                                                           '(class-type? val)
                                                           'value:
                                                           _%val194398%_))
                                                        '#!void)))))
                                          (__class-precedence-list
                                           _%klass194401%_))))
                      (let* ((_%$%rest194298194306%_ _%rest194297%_)
                             (_%$%else194300194314%_ (lambda () '#f))
                             (_%$%K194302194382%_
                              (lambda (_%rest194317%_ _%klass194318%_)
                                (if (eq? (##type-id _%subklass194276%_)
                                         (##type-id _%klass194318%_))
                                    (let* ((_%f194373%_
                                            (lambda (_%$%g194339194341%_)
                                              (let* ((_%klass194344%_
                                                      _%$%g194339194341%_)
                                                     (_%obj194347%_
                                                      _%obj194266%_)
                                                     (_%id194350%_
                                                      _%id194281%_)
                                                     (_%klass194357%_
                                                      (let ((_%val194354%_
                                                             _%klass194344%_))
                                                        (if (##structure-instance-of?
                                                             _%val194354%_
                                                             'class)
                                                            _%val194354%_
                                                            (begin
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/mop
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val194354%_))
                      '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%id194369%_
                                                      (let ((_%val194366%_
                                                             _%id194350%_))
                                                        _%val194366%_)))
                                                (__direct-method-ref
                                                 _%klass194357%_
                                                 _%obj194347%_
                                                 _%id194369%_))))
                                           (_%lst194376%_ _%rest194317%_))
                                      (##fast-call
                                       __ormap__case0
                                       _%f194373%_
                                       _%lst194376%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%lp194295%_ _%rest194317%_))))))
                        (if (pair? _%$%rest194298194306%_)
                            (let ((_%$%hd194303194385%_
                                   (##car _%$%rest194298194306%_))
                                  (_%$%tl194304194387%_
                                   (##cdr _%$%rest194298194306%_)))
                              (let* ((_%klass194390%_ _%$%hd194303194385%_)
                                     (_%rest194392%_ _%$%tl194304194387%_))
                                (declare (not safe))
                                (_%$%K194302194382%_
                                 _%rest194392%_
                                 _%klass194390%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else194300194314%_))))))))
          (let ((__tmp202792 (class-of _%obj194266%_)))
            (declare (not safe))
            (_%find-next-method194291%_ __tmp202792))))))
  (define next-method
    (lambda (_%subklass194233%_ _%obj194234%_ _%id194235%_)
      (let* ((_%subklass194247%_
              (let ((_%val194244%_ _%subklass194233%_))
                (if (##structure-instance-of? _%val194244%_ 'class)
                    _%val194244%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1275.20-1275.28"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val194244%_))
                      '#!void))))
             (_%id194255%_
              (let ((_%val194252%_ _%id194235%_))
                (if (symbol? _%val194252%_)
                    _%val194252%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1275.44-1275.46"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val194252%_))
                      '#!void)))))
        (__next-method _%subklass194247%_ _%obj194234%_ _%id194255%_))))
  (define __call-next-method
    (lambda (_%subklass194172%_ _%obj194173%_ _%id194174%_ . _%args194175%_)
      (let* ((_%subklass194184%_ _%subklass194172%_)
             (_%id194189%_ _%id194174%_)
             (_%$e194227%_
              (let* ((_%subklass194199%_ _%subklass194184%_)
                     (_%obj194202%_ _%obj194173%_)
                     (_%id194205%_ _%id194189%_)
                     (_%subklass194212%_
                      (let ((_%val194209%_ _%subklass194199%_)) _%val194209%_))
                     (_%id194223%_
                      (let ((_%val194220%_ _%id194205%_)) _%val194220%_)))
                (__next-method
                 _%subklass194212%_
                 _%obj194202%_
                 _%id194223%_))))
        (if _%$e194227%_
            (let ((_%methodf194230%_ _%$e194227%_))
              (##apply _%methodf194230%_ _%obj194173%_ _%args194175%_))
            (error '"cannot find next method"
                   'object:
                   _%obj194173%_
                   'method:
                   _%id194189%_)))))
  (define call-next-method
    (lambda (_%subklass194139%_ _%obj194140%_ _%id194141%_ . _%args194142%_)
      (let* ((_%subklass194154%_
              (let ((_%val194151%_ _%subklass194139%_))
                (if (##structure-instance-of? _%val194151%_ 'class)
                    _%val194151%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1286.25-1286.33"
                         'contract:
                         '(class-type? val)
                         'value:
                         _%val194151%_))
                      '#!void))))
             (_%id194162%_
              (let ((_%val194159%_ _%id194141%_))
                (if (symbol? _%val194159%_)
                    _%val194159%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/mop.ss\"@1286.49-1286.51"
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val194159%_))
                      '#!void)))))
        (##apply __call-next-method
                 _%subklass194154%_
                 _%obj194140%_
                 _%id194162%_
                 _%args194142%_))))
  (define __shadow-classes
    (let () (##fast-call make-symbolic-table__% '#f '0)))
  (define __shadow-classes-lock (vector '0 '#f))
  (define __shadow-class__%
    (lambda (_%type193935%_ _%properties193936%_)
      (letrec ((_%shadow-type-id193938%_
                (lambda (_%type194127%_)
                  (let ((__tmp202793 (##type-name _%type194127%_)))
                    (declare (not safe))
                    (make-symbol__1 __tmp202793 '"::t"))))
               (_%shadow-type-name193939%_
                (lambda (_%type194125%_) (##type-name _%type194125%_)))
               (_%make-shadow-class193940%_
                (lambda (_%type194024%_ _%precedence-list194025%_)
                  (let* ((_%super194027%_
                          (if (pair? _%precedence-list194025%_)
                              (cons (##car _%precedence-list194025%_) '())
                              '()))
                         (_%klass194121%_
                          (let* ((_%id194029%_
                                  (let ()
                                    (declare (not safe))
                                    (_%shadow-type-id193938%_ _%type194024%_)))
                                 (_%name194032%_
                                  (let ()
                                    (declare (not safe))
                                    (##type-name _%type194024%_)))
                                 (_%direct-supers194035%_ _%super194027%_)
                                 (_%direct-slots194038%_ '())
                                 (_%properties194061%_
                                  (cons (cons 'struct: '#t)
                                        (cons (cons 'system: '#t)
                                              (cons (cons 'system-type:
                                                          _%type194024%_)
                                                    (append (if (let ((_%type194041%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%type194024%_))
                          (if (##type? _%type194041%_)
                              (let ((_%type194046%_ _%type194041%_))
                                (__type-extensible? _%type194046%_))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/mop
                                   'contract:
                                   '##type?
                                   'value:
                                   _%type194041%_))
                                '#!void)))
                        '()
                        (cons (cons 'final: '#t) '()))
                    _%properties193936%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (_%constructor194064%_ '#f)
                                 (_%id194071%_
                                  (let ((_%val194068%_ _%id194029%_))
                                    _%val194068%_))
                                 (_%name194080%_
                                  (let ((_%val194077%_ _%name194032%_))
                                    (if (symbol? _%val194077%_)
                                        _%val194077%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (raise-contract-violation-error
                                             '"contract violation"
                                             'context:
                                             'gerbil/runtime/mop
                                             'contract:
                                             '(symbol? val)
                                             'value:
                                             _%val194077%_))
                                          '#!void))))
                                 (_%direct-supers194088%_
                                  (let ((_%val194083%_
                                         _%direct-supers194035%_))
                                    (if (let ()
                                          (##fast-call
                                           list-of?__1
                                           class-type?
                                           _%val194083%_))
                                        _%val194083%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (raise-contract-violation-error
                                             '"contract violation"
                                             'context:
                                             'gerbil/runtime/mop
                                             'contract:
                                             '((lambda (val)
                                                 (and (true val)
                                                      (list-of?
                                                       class-type?
                                                       val)))
                                               val)
                                             'value:
                                             _%val194083%_))
                                          '#!void))))
                                 (_%direct-slots194096%_
                                  _%direct-slots194038%_)
                                 (_%properties194106%_
                                  (let ((_%val194099%_ _%properties194061%_))
                                    (if (let ((__tmp202794
                                               (lambda (_%val194104%_)
                                                 (and (pair? _%val194104%_)
                                                      '#t))))
                                          (##fast-call
                                           list-of?__1
                                           __tmp202794
                                           _%val194099%_))
                                        _%val194099%_
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (raise-contract-violation-error
                                             '"contract violation"
                                             'context:
                                             'gerbil/runtime/mop
                                             'contract:
                                             '((lambda (val)
                                                 (and (true val)
                                                      (list-of?
                                                       (lambda (val)
                                                         (and (pair? val)
                                                              (pair-fields?
                                                               true
                                                               true
                                                               val)))
                                                       val)))
                                               val)
                                             'value:
                                             _%val194099%_))
                                          '#!void)))))
                            (if (let ((_%$e194112%_ '#t))
                                  (and _%$e194112%_ _%$e194112%_))
                                (let ((_%constructor194116%_
                                       _%constructor194064%_))
                                  (__make-class-type
                                   _%id194071%_
                                   _%name194080%_
                                   _%direct-supers194088%_
                                   _%direct-slots194096%_
                                   _%properties194106%_
                                   _%constructor194116%_))
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (raise-contract-violation-error
                                     '"contract violation"
                                     'context:
                                     'gerbil/runtime/mop
                                     'contract:
                                     '(? (or not symbol?))
                                     'value:
                                     _%constructor194064%_))
                                  '#!void)))))
                    (let ((__tmp202795 (##type-id _%type194024%_)))
                      (##fast-call
                       symbolic-table-set!
                       __shadow-classes
                       __tmp202795
                       _%klass194121%_))
                    _%klass194121%_))))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again193944%_ ((_%spin193947%_ '0))
            (if (##fx= (##vector-cas! __shadow-classes-lock '0 '1 '0) '0)
                (##vector-set! __shadow-classes-lock '1 (current-thread))
                (if (##fx< _%spin193947%_ '10)
                    (let ()
                      (##thread-yield!)
                      (let ((__tmp202796 (##fx+ _%spin193947%_ '1)))
                        (declare (not safe))
                        (_%again193944%_ __tmp202796)))
                    (let ((_%owner193953%_
                           (##vector-ref __shadow-classes-lock '1)))
                      (if (eq? _%owner193953%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner193953%_)
                              (let ()
                                (##thread-yield!)
                                (let ()
                                  (declare (not safe))
                                  (_%again193944%_ '0)))
                              (##thread-deadlock-action!))))))))
        (let ((_%$e193959%_
               (let ((__tmp202797 (##type-id _%type193935%_)))
                 (##fast-call
                  symbolic-table-ref
                  __shadow-classes
                  __tmp202797
                  '#f))))
          (if _%$e193959%_
              (let ((_%klass193962%_ _%$e193959%_))
                (let ()
                  (declare (not interrupts-enabled))
                  (begin
                    (##vector-set! __shadow-classes-lock '1 '#f)
                    (##vector-cas! __shadow-classes-lock '0 '0 '1)))
                _%klass193962%_)
              (let _%loop193967%_ ((_%super193969%_
                                    (##type-super _%type193935%_))
                                   (_%hierarchy193970%_ '()))
                (if _%super193969%_
                    (let ((__tmp202799 (##type-super _%super193969%_))
                          (__tmp202798
                           (cons _%super193969%_ _%hierarchy193970%_)))
                      (declare (not safe))
                      (_%loop193967%_ __tmp202799 __tmp202798))
                    (let _%loop193973%_ ((_%rest193975%_ _%hierarchy193970%_)
                                         (_%precedence-list193976%_ '()))
                      (let* ((_%$%rest193977193985%_ _%rest193975%_)
                             (_%$%else193979193997%_
                              (lambda ()
                                (let ((_%klass193993%_
                                       (let ()
                                         (declare (not safe))
                                         (_%make-shadow-class193940%_
                                          _%type193935%_
                                          _%precedence-list193976%_))))
                                  (let ()
                                    (declare (not interrupts-enabled))
                                    (begin
                                      (##vector-set!
                                       __shadow-classes-lock
                                       '1
                                       '#f)
                                      (##vector-cas!
                                       __shadow-classes-lock
                                       '0
                                       '0
                                       '1)))
                                  _%klass193993%_)))
                             (_%$%K193981194011%_
                              (lambda (_%rest194000%_ _%type194001%_)
                                (let ((_%$e194003%_
                                       (let ((__tmp202800
                                              (##type-id _%type194001%_)))
                                         (##fast-call
                                          symbolic-table-ref
                                          __shadow-classes
                                          __tmp202800
                                          '#f))))
                                  (if _%$e194003%_
                                      (let* ((_%klass194006%_ _%$e194003%_)
                                             (__tmp202801
                                              (cons _%klass194006%_
                                                    _%precedence-list193976%_)))
                                        (declare (not safe))
                                        (_%loop193973%_
                                         _%rest194000%_
                                         __tmp202801))
                                      (let* ((_%klass194009%_
                                              (let ()
                                                (declare (not safe))
                                                (_%make-shadow-class193940%_
                                                 _%type194001%_
                                                 _%precedence-list193976%_)))
                                             (__tmp202802
                                              (cons _%klass194009%_
                                                    _%precedence-list193976%_)))
                                        (declare (not safe))
                                        (_%loop193973%_
                                         _%rest194000%_
                                         __tmp202802)))))))
                        (if (pair? _%$%rest193977193985%_)
                            (let ((_%$%hd193982194014%_
                                   (##car _%$%rest193977193985%_))
                                  (_%$%tl193983194016%_
                                   (##cdr _%$%rest193977193985%_)))
                              (let* ((_%type194019%_ _%$%hd193982194014%_)
                                     (_%rest194021%_ _%$%tl193983194016%_))
                                (declare (not safe))
                                (_%$%K193981194011%_
                                 _%rest194021%_
                                 _%type194019%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else193979193997%_))))))))))))
  (define __shadow-class__0
    (lambda (_%type194132%_)
      (let ((_%properties194134%_ '()))
        (__shadow-class__% _%type194132%_ _%properties194134%_))))
  (define __shadow-class
    (lambda (_g202803_ #!optional (_g202804_ '#!missing-argument))
      (cond ((##eq? _g202804_ '#!missing-argument)
             (__shadow-class__0 _g202803_))
            (else (__shadow-class__% _g202803_ _g202804_)))))
  (define __type
    (let* ((_%tb193917%_ (##c-code '"___RESULT = ___FIX(___TB);"))
           (_%$e193919%_ _%tb193917%_))
      (if (eq? '2 _%$e193919%_)
          '#(fixnum subtyped special pair)
          (if (eq? '3 _%$e193919%_)
              (let ((_%flonum-self-tagging-tags193922%_
                     (##c-code
                      '"___RESULT = ___FIX(___FLONUM_SELF_TAGGING_TAGS);"))
                    (_%fixnum-tag-bits193923%_
                     (##c-code
                      '"#ifdef ___USE_2_TAG_BITS_FOR_FIXNUMS\n___RESULT = ___FIX(2) ;\n#else\n___RESULT = ___FIX(3) ;\n#endif")))
                (let ((_%$e193925%_ _%flonum-self-tagging-tags193922%_))
                  (if (or (eq? '0 _%$e193925%_) (eq? '1 _%$e193925%_))
                      (let ((_%aggregate193931%_
                             (if (##c-code
                                  '"___RESULT = ___BOOLEAN(___tSTRUCTURE != ___tSUBTYPED);")
                                 'structure
                                 'vector))
                            (_%immediate193932%_
                             (if (##fx= _%flonum-self-tagging-tags193922%_ '1)
                                 'stflonum
                                 'undefined)))
                        (if (##fx= _%fixnum-tag-bits193923%_ '2)
                            (vector 'fixnum
                                    'subtyped
                                    'special
                                    _%aggregate193931%_
                                    'fixnum
                                    'pair
                                    _%immediate193932%_
                                    'haflonum)
                            (vector 'fixnum
                                    'subtyped
                                    'undefined
                                    _%aggregate193931%_
                                    'special
                                    'pair
                                    _%immediate193932%_
                                    'haflonum)))
                      (if (eq? '2 _%$e193925%_)
                          '#(fixnum
                             subtyped
                             stflonum
                             haflonum
                             special
                             pair
                             stflonum
                             undefined)
                          (if (eq? '3 _%$e193925%_)
                              '#(fixnum
                                 subtyped
                                 haflonum
                                 immedate-flonum
                                 special
                                 pair
                                 stflonum
                                 stflonum)
                              (if (eq? '4 _%$e193925%_)
                                  '#(fixnum
                                     subtyped
                                     stflonum
                                     stflonum
                                     special
                                     pair
                                     stflonum
                                     stflonum)
                                  (error '"unexpected flonum self tagging tags"
                                         _%flonum-self-tagging-tags193922%_)))))))
              (error '"unexpected tag width" _%tb193917%_)))))
  (define __primitive-class (##make-vector (vector-length __type) '#f))
  (define __boxvalues-class (##make-vector '2 '#f))
  (define __subtype-class (##make-vector '32 '#f))
  (define __char-class '#f)
  (define __special-class (##make-vector '16 '#f))
  (define __class-of
    (let* ((_%len193801%_ (vector-length __type))
           (_%cv193803%_ (##make-vector _%len193801%_ '#f)))
      (letrec ((_%structure-class193806%_
                (lambda (_%obj193912%_)
                  (declare (not interrupts-enabled) (not safe))
                  (let ((_%klass193915%_ (##structure-type _%obj193912%_)))
                    (if (##structure-instance-of? _%klass193915%_ 'class)
                        _%klass193915%_
                        (__shadow-class__0 _%klass193915%_))))))
        (let _%loop193808%_ ((_%i193810%_ '0))
          (if (##fx< _%i193810%_ _%len193801%_)
              (let* ((_%t193812%_ (##vector-ref __type _%i193810%_))
                     (_%f193909%_
                      (if (eq? _%t193812%_ 'undefined)
                          (lambda (_%obj193815%_)
                            (error '"object type is undefined" _%obj193815%_))
                          (if (memq _%t193812%_
                                    '(fixnum flonum
                                             stflonum
                                             haflonum
                                             pair
                                             vector))
                              (lambda (_%obj193818%_)
                                (declare (not interrupts-enabled) (not safe))
                                (let ((_%$e193821%_
                                       (##vector-ref
                                        __primitive-class
                                        _%i193810%_)))
                                  (if _%$e193821%_
                                      _%$e193821%_
                                      (let ((_%klass193825%_
                                             (__system-class _%t193812%_)))
                                        (##vector-set!
                                         __primitive-class
                                         _%i193810%_
                                         _%klass193825%_)
                                        _%klass193825%_))))
                              (if (eq? _%t193812%_ 'structure)
                                  _%structure-class193806%_
                                  (if (eq? _%t193812%_ 'subtyped)
                                      (lambda (_%obj193830%_)
                                        (declare
                                          (not interrupts-enabled)
                                          (not safe))
                                        (let ((_%st193833%_
                                               (##subtype _%obj193830%_)))
                                          (if (##fx= _%st193833%_
                                                     (macro-subtype-structure))
                                              (_%structure-class193806%_
                                               _%obj193830%_)
                                              (if (##fx= _%st193833%_
                                                         (macro-subtype-boxvalues))
                                                  (if (fx= (##values-length
                                                            _%obj193830%_)
                                                           '1)
                                                      (let ((_%$e193837%_
                                                             (##vector-ref
                                                              __boxvalues-class
                                                              '0)))
                                                        (if _%$e193837%_
                                                            _%$e193837%_
                                                            (let ((_%klass193841%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (__system-class 'box)))
                      (##vector-set! __boxvalues-class '0 _%klass193841%_)
                      _%klass193841%_)))
              (let ((_%$e193844%_ (##vector-ref __boxvalues-class '1)))
                (if _%$e193844%_
                    _%$e193844%_
                    (let ((_%klass193848%_ (__system-class 'values)))
                      (##vector-set! __boxvalues-class '1 _%klass193848%_)
                      _%klass193848%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$e193851%_
                                                         (##vector-ref
                                                          __subtype-class
                                                          _%st193833%_)))
                                                    (if _%$e193851%_
                                                        _%$e193851%_
                                                        (let ((_%klass193868%_
                                                               (let ((_%$e193855%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##vector-ref __subtype-id _%st193833%_)))
                         (if _%$e193855%_
                             (let* ((_%subtype-t193858%_ _%$e193855%_)
                                    (_%$e193860%_
                                     (##vector-ref
                                      __subtype-class
                                      _%st193833%_)))
                               (if _%$e193860%_
                                   _%$e193860%_
                                   (let ((_%klass193864%_
                                          (__system-class
                                           _%subtype-t193858%_)))
                                     (##vector-set!
                                      __subtype-class
                                      _%st193833%_
                                      _%klass193864%_)
                                     _%klass193864%_)))
                             (error '"unknown class"
                                    'object:
                                    _%obj193830%_
                                    'subtype:
                                    _%st193833%_)))))
                  (##vector-set! __subtype-class _%st193833%_ _%klass193868%_)
                  _%klass193868%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (if (eq? _%t193812%_ 'special)
                                          (lambda (_%obj193872%_)
                                            (declare
                                              (not interrupts-enabled)
                                              (not safe))
                                            (let ((_%x193875%_
                                                   (##type-cast
                                                    _%obj193872%_
                                                    '0)))
                                              (if (fx> _%x193875%_ '0)
                                                  (let ((_%$e193878%_
                                                         __char-class))
                                                    (if _%$e193878%_
                                                        _%$e193878%_
                                                        (let ((_%klass193882%_
                                                               (__system-class
                                                                'char)))
                                                          (set! __char-class
                                                                _%klass193882%_)
                                                          _%klass193882%_)))
                                                  (let* ((_%t193885%_
                                                          (fx- _%x193875%_))
                                                         (_%$e193888%_
                                                          (##vector-ref
                                                           __special-class
                                                           _%t193885%_)))
                                                    (if _%$e193888%_
                                                        _%$e193888%_
                                                        (let ((_%klass193906%_
                                                               (if (eq? _%obj193872%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                           (__system-class 'null)
                           (if (eq? _%obj193872%_ '#f)
                               (__system-class 'false)
                               (if (eq? _%obj193872%_ '#t)
                                   (__system-class 'true)
                                   (if (eq? _%obj193872%_ '#!void)
                                       (__system-class 'void)
                                       (if (eq? _%obj193872%_ '#!eof)
                                           (__system-class 'eof)
                                           (if (eq? _%obj193872%_ '#!unbound)
                                               (__system-class 'unbound)
                                               (if (eq? _%obj193872%_
                                                        '#!unbound2)
                                                   (__system-class 'unbound2)
                                                   (if (eq? _%obj193872%_
                                                            '#!optional)
                                                       (__system-class
                                                        'optional)
                                                       (if (eq? _%obj193872%_
                                                                '#!rest)
                                                           (__system-class
                                                            'rest)
                                                           (if (eq? _%obj193872%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#!key)
                       (__system-class 'key)
                       (if (eq? _%obj193872%_ (macro-unused-obj))
                           (__system-class 'unused)
                           (if (eq? _%obj193872%_ (macro-deleted-obj))
                               (__system-class 'deleted)
                               (if (eq? _%obj193872%_ (macro-absent-obj))
                                   (__system-class 'absent)
                                   (__system-class 'unknown))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                  (##vector-set! __special-class _%t193885%_ _%klass193906%_)
                  _%klass193906%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (error '"unexpected object type"
                                                 _%t193812%_))))))))
                (##vector-set! _%cv193803%_ _%i193810%_ _%f193909%_)
                (let ((__tmp202805 (##fx+ _%i193810%_ '1)))
                  (declare (not safe))
                  (_%loop193808%_ __tmp202805)))
              _%cv193803%_)))))
  (define type-of
    (lambda (_%obj193797%_)
      (let ()
        (declare (not safe) (not interrupts-enabled))
        (##vector-ref __type (##type _%obj193797%_)))))
  (define class-of
    (lambda (_%obj193788%_)
      (let ()
        (declare (not safe) (not interrupts-enabled))
        (let* ((_%t193792%_ (##type _%obj193788%_))
               (_%f193794%_ (##vector-ref __class-of _%t193792%_)))
          (_%f193794%_ _%obj193788%_)))))
  (define __subtype-id (##make-vector '32 '#f))
  (vector-set! __subtype-id (macro-subtype-vector) 'vector)
  (vector-set! __subtype-id (macro-subtype-pair) 'pair)
  (vector-set! __subtype-id (macro-subtype-ratnum) 'ratnum)
  (vector-set! __subtype-id (macro-subtype-cpxnum) 'cpxnum)
  (vector-set! __subtype-id (macro-subtype-symbol) 'symbol)
  (vector-set! __subtype-id (macro-subtype-keyword) 'keyword)
  (vector-set! __subtype-id (macro-subtype-frame) 'frame)
  (vector-set! __subtype-id (macro-subtype-continuation) 'continuation)
  (vector-set! __subtype-id (macro-subtype-promise) 'promise)
  (vector-set! __subtype-id (macro-subtype-weak) 'weak)
  (vector-set! __subtype-id (macro-subtype-procedure) 'procedure)
  (vector-set! __subtype-id (macro-subtype-return) 'return)
  (vector-set! __subtype-id (macro-subtype-foreign) 'foreign)
  (vector-set! __subtype-id (macro-subtype-string) 'string)
  (vector-set! __subtype-id (macro-subtype-s8vector) 's8vector)
  (vector-set! __subtype-id (macro-subtype-u8vector) 'u8vector)
  (vector-set! __subtype-id (macro-subtype-s16vector) 's16vector)
  (vector-set! __subtype-id (macro-subtype-u16vector) 'u16vector)
  (vector-set! __subtype-id (macro-subtype-s32vector) 's32vector)
  (vector-set! __subtype-id (macro-subtype-u32vector) 'u32vector)
  (vector-set! __subtype-id (macro-subtype-f32vector) 'f32vector)
  (vector-set! __subtype-id (macro-subtype-s64vector) 's64vector)
  (vector-set! __subtype-id (macro-subtype-u64vector) 'u64vector)
  (vector-set! __subtype-id (macro-subtype-f64vector) 'f64vector)
  (vector-set! __subtype-id (macro-subtype-flonum) 'haflonum)
  (vector-set! __subtype-id (macro-subtype-bignum) 'bignum)
  (define __system-classes
    (let () (##fast-call make-symbolic-table__% '#f '0)))
  (define __system-class
    (lambda (_%id193782%_)
      (let ((_%$e193784%_
             (let ()
               (##fast-call
                symbolic-table-ref
                __system-classes
                _%id193782%_
                '#f))))
        (if _%$e193784%_
            _%$e193784%_
            (error '"unknown system class" _%id193782%_)))))
  (define __make-system-class
    (lambda (_%id193698%_ _%super193699%_ _%properties193700%_)
      (let ((_%klass193779%_
             (let* ((_%id193702%_ _%id193698%_)
                    (_%name193705%_ _%id193698%_)
                    (_%direct-supers193708%_ _%super193699%_)
                    (_%direct-slots193711%_ '())
                    (_%properties193714%_
                     (cons '(system: . #t) _%properties193700%_))
                    (_%constructor193717%_ '#f)
                    (_%id193724%_
                     (let ((_%val193721%_ _%id193702%_))
                       (if (symbol? _%val193721%_)
                           _%val193721%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/runtime/mop
                                'contract:
                                '(symbol? val)
                                'value:
                                _%val193721%_))
                             '#!void))))
                    (_%name193738%_
                     (let ((_%val193735%_ _%name193705%_))
                       (if (symbol? _%val193735%_)
                           _%val193735%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/runtime/mop
                                'contract:
                                '(symbol? val)
                                'value:
                                _%val193735%_))
                             '#!void))))
                    (_%direct-supers193746%_
                     (let ((_%val193741%_ _%direct-supers193708%_))
                       (if (let ()
                             (##fast-call
                              list-of?__1
                              class-type?
                              _%val193741%_))
                           _%val193741%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/runtime/mop
                                'contract:
                                '((lambda (val)
                                    (and (true val)
                                         (list-of? class-type? val)))
                                  val)
                                'value:
                                _%val193741%_))
                             '#!void))))
                    (_%direct-slots193754%_ _%direct-slots193711%_)
                    (_%properties193764%_
                     (let ((_%val193757%_ _%properties193714%_))
                       (if (let ((__tmp202806
                                  (lambda (_%val193762%_)
                                    (and (pair? _%val193762%_) '#t))))
                             (##fast-call
                              list-of?__1
                              __tmp202806
                              _%val193757%_))
                           _%val193757%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/runtime/mop
                                'contract:
                                '((lambda (val)
                                    (and (true val)
                                         (list-of?
                                          (lambda (val)
                                            (and (pair? val)
                                                 (pair-fields? true true val)))
                                          val)))
                                  val)
                                'value:
                                _%val193757%_))
                             '#!void)))))
               (if (let ((_%$e193770%_ '#t)) (and _%$e193770%_ _%$e193770%_))
                   (let ((_%constructor193774%_ _%constructor193717%_))
                     (__make-class-type
                      _%id193724%_
                      _%name193738%_
                      _%direct-supers193746%_
                      _%direct-slots193754%_
                      _%properties193764%_
                      _%constructor193774%_))
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/runtime/mop
                        'contract:
                        '(? (or not symbol?))
                        'value:
                        _%constructor193717%_))
                     '#!void)))))
        (let ()
          (##fast-call
           symbolic-table-set!
           __system-classes
           _%id193698%_
           _%klass193779%_))
        _%klass193779%_))))
