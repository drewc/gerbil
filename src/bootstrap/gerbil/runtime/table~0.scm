(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define __table::t.id 'gerbil#__table::t)
  (define __table::t
    (##structure
     ##type-type
     __table::t.id
     'raw-table
     '26
     '#f
     '#(table
        1
        #f
        count
        0
        #f
        free
        0
        #f
        hash
        0
        #f
        test
        0
        #f
        seed
        0
        #f
        lock
        0
        #f)))
  (define raw-table?
    (lambda (_%obj188232%_)
      (if (##structure? _%obj188232%_)
          (##structure-instance-of? _%obj188232%_ __table::t.id)
          '#f)))
  (define &raw-table-table
    (lambda (_%tab188230%_)
      (##unchecked-structure-ref
       _%tab188230%_
       '1
       __table::t
       'raw-table-table)))
  (define &raw-table-count
    (lambda (_%tab188227%_)
      (##unchecked-structure-ref
       _%tab188227%_
       '2
       __table::t
       'raw-table-count)))
  (define &raw-table-free
    (lambda (_%tab188224%_)
      (##unchecked-structure-ref _%tab188224%_ '3 __table::t 'raw-table-free)))
  (define &raw-table-hash
    (lambda (_%tab188222%_)
      (##unchecked-structure-ref _%tab188222%_ '4 __table::t 'raw-table-hash)))
  (define &raw-table-test
    (lambda (_%tab188220%_)
      (##unchecked-structure-ref _%tab188220%_ '5 __table::t 'raw-table-test)))
  (define &raw-table-seed
    (lambda (_%tab188218%_)
      (##unchecked-structure-ref _%tab188218%_ '6 __table::t 'raw-table-seed)))
  (define &raw-table-lock
    (lambda (_%tab188216%_)
      (##unchecked-structure-ref _%tab188216%_ '7 __table::t 'raw-table-lock)))
  (define &raw-table-table-set!
    (lambda (_%tab188213%_ _%val188214%_)
      (##unchecked-structure-set!
       _%tab188213%_
       _%val188214%_
       '1
       __table::t
       'raw-table-table-set!)))
  (define &raw-table-count-set!
    (lambda (_%tab188210%_ _%val188211%_)
      (##unchecked-structure-set!
       _%tab188210%_
       _%val188211%_
       '2
       __table::t
       'raw-table-count-set!)))
  (define &raw-table-free-set!
    (lambda (_%tab188207%_ _%val188208%_)
      (##unchecked-structure-set!
       _%tab188207%_
       _%val188208%_
       '3
       __table::t
       'raw-table-free-set!)))
  (define &raw-table-hash-set!
    (lambda (_%tab188204%_ _%val188205%_)
      (##unchecked-structure-set!
       _%tab188204%_
       _%val188205%_
       '4
       __table::t
       'raw-table-hash-set!)))
  (define &raw-table-test-set!
    (lambda (_%tab188201%_ _%val188202%_)
      (##unchecked-structure-set!
       _%tab188201%_
       _%val188202%_
       '5
       __table::t
       'raw-table-test-set!)))
  (define &raw-table-seed-set!
    (lambda (_%tab188198%_ _%val188199%_)
      (##unchecked-structure-set!
       _%tab188198%_
       _%val188199%_
       '6
       __table::t
       'raw-table-seed-set!)))
  (define &raw-table-lock-set!
    (lambda (_%tab188195%_ _%val188196%_)
      (##unchecked-structure-set!
       _%tab188195%_
       _%val188196%_
       '7
       __table::t
       'raw-table-lock-set!)))
  (define raw-table-size-hint->size
    (lambda (_%size-hint188193%_)
      (if (and (fixnum? _%size-hint188193%_) (##fx> _%size-hint188193%_ '0))
          (let ((_g188234_
                 (fxmax '2 (expt '2 (integer-length _%size-hint188193%_))))
                (_g188235_ '4))
            (let ((_g188236_ (##fx*? _g188234_ _g188235_)))
              (if _g188236_ _g188236_ (fx* _g188234_ _g188235_))))
          '16)))
  (define ensure-lock
    (lambda (_%lock188189%_)
      (if (eq? _%lock188189%_ '#t) (vector '0 '#f) _%lock188189%_)))
  (define make-raw-table__%
    (lambda (_%size-hint188154%_
             _%hash188155%_
             _%test188156%_
             _%seed188157%_
             _%lock188158%_)
      (let* ((_%size188160%_ (raw-table-size-hint->size _%size-hint188154%_))
             (_%table188162%_
              (##make-vector _%size188160%_ (macro-unused-obj))))
        (##structure
         __table::t
         _%table188162%_
         '0
         (##fxquotient _%size188160%_ '2)
         _%hash188155%_
         _%test188156%_
         _%seed188157%_
         (ensure-lock _%lock188158%_)))))
  (define make-raw-table__0
    (lambda (_%size-hint188168%_ _%hash188169%_ _%test188170%_)
      (let* ((_%seed188172%_ '0) (_%lock188174%_ '#f))
        (make-raw-table__%
         _%size-hint188168%_
         _%hash188169%_
         _%test188170%_
         _%seed188172%_
         _%lock188174%_))))
  (define make-raw-table__1
    (lambda (_%size-hint188176%_ _%hash188177%_ _%test188178%_ _%seed188179%_)
      (let ((_%lock188181%_ '#f))
        (make-raw-table__%
         _%size-hint188176%_
         _%hash188177%_
         _%test188178%_
         _%seed188179%_
         _%lock188181%_))))
  (define make-raw-table
    (lambda (_g188846_
             _g188847_
             _g188848_
             #!optional
             (_g188849_ '#!missing-argument)
             (_g188850_ '#!missing-argument))
      (cond ((##eq? _g188849_ '#!missing-argument)
             (make-raw-table__0 _g188846_ _g188847_ _g188848_))
            ((##eq? _g188850_ '#!missing-argument)
             (make-raw-table__1 _g188846_ _g188847_ _g188848_ _g188849_))
            (else
             (make-raw-table__%
              _g188846_
              _g188847_
              _g188848_
              _g188849_
              _g188850_)))))
  (define make-raw-table/lock__%
    (lambda (_%size-hint188134%_ _%hash188135%_ _%test188136%_ _%seed188137%_)
      (make-raw-table__%
       _%size-hint188134%_
       _%hash188135%_
       _%test188136%_
       _%seed188137%_
       '#t)))
  (define make-raw-table/lock__0
    (lambda (_%size-hint188142%_ _%hash188143%_ _%test188144%_)
      (let ((_%seed188146%_ '0))
        (make-raw-table/lock__%
         _%size-hint188142%_
         _%hash188143%_
         _%test188144%_
         _%seed188146%_))))
  (define make-raw-table/lock
    (lambda (_g188851_
             _g188852_
             _g188853_
             #!optional
             (_g188854_ '#!missing-argument))
      (cond ((##eq? _g188854_ '#!missing-argument)
             (make-raw-table/lock__0 _g188851_ _g188852_ _g188853_))
            (else
             (make-raw-table/lock__%
              _g188851_
              _g188852_
              _g188853_
              _g188854_)))))
  (define raw-table-length
    (lambda (_%tab188131%_) (&raw-table-count _%tab188131%_)))
  (define raw-table-length/lock
    (lambda (_%tab188104%_)
      (let ((_%lock188106%_ (&raw-table-lock _%tab188104%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again188111%_ ((_%spin188114%_ '0))
            (if (##fx= (##vector-cas! _%lock188106%_ '0 '1 '0) '0)
                (##vector-set! _%lock188106%_ '1 (current-thread))
                (if (##fx< _%spin188114%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again188111%_ (##fx+ _%spin188114%_ '1)))
                    (let ((_%owner188120%_ (##vector-ref _%lock188106%_ '1)))
                      (if (eq? _%owner188120%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner188120%_)
                              (let () (##thread-yield!) (_%again188111%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r188126%_ (&raw-table-count _%tab188104%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock188106%_ '1 '#f)
              (##vector-cas! _%lock188106%_ '0 '0 '1)))
          _%$r188126%_))))
  (define raw-table-ref
    (lambda (_%tab188056%_ _%key188057%_ _%default188058%_)
      (let ((_%table188060%_ (&raw-table-table _%tab188056%_))
            (_%seed188061%_ (&raw-table-seed _%tab188056%_))
            (_%hash188062%_ (&raw-table-hash _%tab188056%_))
            (_%test188063%_ (&raw-table-test _%tab188056%_)))
        (let* ((_%h188065%_
                (fxxor (_%hash188062%_ _%key188057%_) _%seed188061%_))
               (_%size188068%_ (vector-length _%table188060%_))
               (_%entries188071%_ (##fxquotient _%size188068%_ '2))
               (_%start188074%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h188065%_ _%entries188071%_)
                 '1)))
          (let _%loop188078%_ ((_%probe188081%_ _%start188074%_)
                               (_%i188083%_ '1)
                               (_%deleted188085%_ '#f))
            (let ((_%k188088%_ (vector-ref _%table188060%_ _%probe188081%_)))
              (if (eq? _%k188088%_ (macro-unused-obj))
                  _%default188058%_
                  (if (eq? _%k188088%_ (macro-deleted-obj))
                      (_%loop188078%_
                       (let ((_%next-probe188093%_
                              (fx+ _%start188074%_
                                   _%i188083%_
                                   (let ((_g188238_ _%i188083%_)
                                         (_g188239_ _%i188083%_))
                                     (let ((_g188240_
                                            (##fx*? _g188238_ _g188239_)))
                                       (if _g188240_
                                           _g188240_
                                           (fx* _g188238_ _g188239_)))))))
                         (fxmodulo _%next-probe188093%_ _%size188068%_))
                       (let ((_g188241_ _%i188083%_) (_g188242_ '1))
                         (let ((_g188243_ (##fx+? _g188241_ _g188242_)))
                           (if _g188243_ _g188243_ (fx+ _g188241_ _g188242_))))
                       (let ((_%$e188096%_ _%deleted188085%_))
                         (if _%$e188096%_ _%$e188096%_ _%probe188081%_)))
                      (if (_%test188063%_ _%key188057%_ _%k188088%_)
                          (vector-ref
                           _%table188060%_
                           (let ((_g188244_ _%probe188081%_) (_g188245_ '1))
                             (let ((_g188246_ (##fx+? _g188244_ _g188245_)))
                               (if _g188246_
                                   _g188246_
                                   (fx+ _g188244_ _g188245_)))))
                          (_%loop188078%_
                           (let ((_%next-probe188101%_
                                  (fx+ _%start188074%_
                                       _%i188083%_
                                       (let ((_g188247_ _%i188083%_)
                                             (_g188248_ _%i188083%_))
                                         (let ((_g188249_
                                                (##fx*? _g188247_ _g188248_)))
                                           (if _g188249_
                                               _g188249_
                                               (fx* _g188247_ _g188248_)))))))
                             (fxmodulo _%next-probe188101%_ _%size188068%_))
                           (let ((_g188250_ _%i188083%_) (_g188251_ '1))
                             (let ((_g188252_ (##fx+? _g188250_ _g188251_)))
                               (if _g188252_
                                   _g188252_
                                   (fx+ _g188250_ _g188251_))))
                           _%deleted188085%_))))))))))
  (define raw-table-ref/lock
    (lambda (_%tab188027%_ _%key188028%_ _%default188029%_)
      (let ((_%lock188031%_ (&raw-table-lock _%tab188027%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again188036%_ ((_%spin188039%_ '0))
            (if (##fx= (##vector-cas! _%lock188031%_ '0 '1 '0) '0)
                (##vector-set! _%lock188031%_ '1 (current-thread))
                (if (##fx< _%spin188039%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again188036%_ (##fx+ _%spin188039%_ '1)))
                    (let ((_%owner188045%_ (##vector-ref _%lock188031%_ '1)))
                      (if (eq? _%owner188045%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner188045%_)
                              (let () (##thread-yield!) (_%again188036%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r188051%_
               (raw-table-ref _%tab188027%_ _%key188028%_ _%default188029%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock188031%_ '1 '#f)
              (##vector-cas! _%lock188031%_ '0 '0 '1)))
          _%$r188051%_))))
  (define raw-table-set!
    (lambda (_%tab188023%_ _%key188024%_ _%value188025%_)
      (if (##fx< (&raw-table-free _%tab188023%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab188023%_))
                  '4))
          (__raw-table-rehash! _%tab188023%_)
          '#!void)
      (__raw-table-set! _%tab188023%_ _%key188024%_ _%value188025%_)))
  (define raw-table-set!/lock
    (lambda (_%tab187994%_ _%key187995%_ _%value187996%_)
      (let ((_%lock187998%_ (&raw-table-lock _%tab187994%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again188003%_ ((_%spin188006%_ '0))
            (if (##fx= (##vector-cas! _%lock187998%_ '0 '1 '0) '0)
                (##vector-set! _%lock187998%_ '1 (current-thread))
                (if (##fx< _%spin188006%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again188003%_ (##fx+ _%spin188006%_ '1)))
                    (let ((_%owner188012%_ (##vector-ref _%lock187998%_ '1)))
                      (if (eq? _%owner188012%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner188012%_)
                              (let () (##thread-yield!) (_%again188003%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r188018%_
               (raw-table-set! _%tab187994%_ _%key187995%_ _%value187996%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187998%_ '1 '#f)
              (##vector-cas! _%lock187998%_ '0 '0 '1)))
          _%$r188018%_))))
  (define raw-table-update!
    (lambda (_%tab187989%_ _%key187990%_ _%update187991%_ _%default187992%_)
      (if (##fx< (&raw-table-free _%tab187989%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab187989%_))
                  '4))
          (__raw-table-rehash! _%tab187989%_)
          '#!void)
      (__raw-table-update!
       _%tab187989%_
       _%key187990%_
       _%update187991%_
       _%default187992%_)))
  (define raw-table-update!/lock
    (lambda (_%tab187959%_ _%key187960%_ _%update187961%_ _%default187962%_)
      (let ((_%lock187964%_ (&raw-table-lock _%tab187959%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187969%_ ((_%spin187972%_ '0))
            (if (##fx= (##vector-cas! _%lock187964%_ '0 '1 '0) '0)
                (##vector-set! _%lock187964%_ '1 (current-thread))
                (if (##fx< _%spin187972%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187969%_ (##fx+ _%spin187972%_ '1)))
                    (let ((_%owner187978%_ (##vector-ref _%lock187964%_ '1)))
                      (if (eq? _%owner187978%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187978%_)
                              (let () (##thread-yield!) (_%again187969%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187984%_
               (raw-table-update!
                _%tab187959%_
                _%key187960%_
                _%update187961%_
                _%default187962%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187964%_ '1 '#f)
              (##vector-cas! _%lock187964%_ '0 '0 '1)))
          _%$r187984%_))))
  (define raw-table-delete!
    (lambda (_%tab187916%_ _%key187917%_)
      (let ((_%table187919%_ (&raw-table-table _%tab187916%_))
            (_%seed187920%_ (&raw-table-seed _%tab187916%_))
            (_%hash187921%_ (&raw-table-hash _%tab187916%_))
            (_%test187922%_ (&raw-table-test _%tab187916%_)))
        (let* ((_%h187924%_
                (fxxor (_%hash187921%_ _%key187917%_) _%seed187920%_))
               (_%size187927%_ (vector-length _%table187919%_))
               (_%entries187930%_ (##fxquotient _%size187927%_ '2))
               (_%start187933%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187924%_ _%entries187930%_)
                 '1)))
          (let _%loop187937%_ ((_%probe187940%_ _%start187933%_)
                               (_%i187942%_ '1))
            (let ((_%k187945%_ (vector-ref _%table187919%_ _%probe187940%_)))
              (if (eq? _%k187945%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k187945%_ (macro-deleted-obj))
                      (_%loop187937%_
                       (let ((_%next-probe187950%_
                              (fx+ _%start187933%_
                                   _%i187942%_
                                   (let ((_g188256_ _%i187942%_)
                                         (_g188257_ _%i187942%_))
                                     (let ((_g188258_
                                            (##fx*? _g188256_ _g188257_)))
                                       (if _g188258_
                                           _g188258_
                                           (fx* _g188256_ _g188257_)))))))
                         (fxmodulo _%next-probe187950%_ _%size187927%_))
                       (let ((_g188259_ _%i187942%_) (_g188260_ '1))
                         (let ((_g188261_ (##fx+? _g188259_ _g188260_)))
                           (if _g188261_
                               _g188261_
                               (fx+ _g188259_ _g188260_)))))
                      (if (_%test187922%_ _%key187917%_ _%k187945%_)
                          (let ()
                            (vector-set!
                             _%table187919%_
                             _%probe187940%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table187919%_
                             (let ((_g188262_ _%probe187940%_) (_g188263_ '1))
                               (let ((_g188264_ (##fx+? _g188262_ _g188263_)))
                                 (if _g188264_
                                     _g188264_
                                     (fx+ _g188262_ _g188263_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab187916%_
                             (let ((_g188266_ (&raw-table-count _%tab187916%_))
                                   (_g188267_ '1))
                               (let ((_g188268_ (##fx-? _g188266_ _g188267_)))
                                 (if _g188268_
                                     _g188268_
                                     (fx- _g188266_ _g188267_))))))
                          (_%loop187937%_
                           (let ((_%next-probe187956%_
                                  (fx+ _%start187933%_
                                       _%i187942%_
                                       (let ((_g188269_ _%i187942%_)
                                             (_g188270_ _%i187942%_))
                                         (let ((_g188271_
                                                (##fx*? _g188269_ _g188270_)))
                                           (if _g188271_
                                               _g188271_
                                               (fx* _g188269_ _g188270_)))))))
                             (fxmodulo _%next-probe187956%_ _%size187927%_))
                           (let ((_g188272_ _%i187942%_) (_g188273_ '1))
                             (let ((_g188274_ (##fx+? _g188272_ _g188273_)))
                               (if _g188274_
                                   _g188274_
                                   (fx+ _g188272_ _g188273_))))))))))))))
  (define raw-table-delete!/lock
    (lambda (_%tab187888%_ _%key187889%_)
      (let ((_%lock187891%_ (&raw-table-lock _%tab187888%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187896%_ ((_%spin187899%_ '0))
            (if (##fx= (##vector-cas! _%lock187891%_ '0 '1 '0) '0)
                (##vector-set! _%lock187891%_ '1 (current-thread))
                (if (##fx< _%spin187899%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187896%_ (##fx+ _%spin187899%_ '1)))
                    (let ((_%owner187905%_ (##vector-ref _%lock187891%_ '1)))
                      (if (eq? _%owner187905%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187905%_)
                              (let () (##thread-yield!) (_%again187896%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187911%_ (raw-table-delete! _%tab187888%_ _%key187889%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187891%_ '1 '#f)
              (##vector-cas! _%lock187891%_ '0 '0 '1)))
          _%$r187911%_))))
  (define raw-table-for-each
    (lambda (_%tab187848%_ _%proc187849%_)
      (let* ((_%table187851%_ (&raw-table-table _%tab187848%_))
             (_%size187853%_ (vector-length _%table187851%_)))
        (let _%loop187856%_ ((_%i187858%_ '0))
          (let ((_%i187872%_ _%i187858%_))
            (if (##fx< _%i187872%_ _%size187853%_)
                (begin
                  (let ((_%key187884%_
                         (vector-ref _%table187851%_ _%i187872%_)))
                    (if (if (eq? _%key187884%_ (macro-unused-obj))
                            '#f
                            (not (eq? _%key187884%_ (macro-deleted-obj))))
                        (let ((_%value187886%_
                               (vector-ref
                                _%table187851%_
                                (##fx+ _%i187872%_ '1))))
                          (_%proc187849%_ _%key187884%_ _%value187886%_))
                        '#!void))
                  (_%loop187856%_ (##fx+ _%i187872%_ '2)))
                '#!void))))))
  (define raw-table-for-each/lock
    (lambda (_%tab187820%_ _%proc187821%_)
      (let ((_%lock187823%_ (&raw-table-lock _%tab187820%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187828%_ ((_%spin187831%_ '0))
            (if (##fx= (##vector-cas! _%lock187823%_ '0 '1 '0) '0)
                (##vector-set! _%lock187823%_ '1 (current-thread))
                (if (##fx< _%spin187831%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187828%_ (##fx+ _%spin187831%_ '1)))
                    (let ((_%owner187837%_ (##vector-ref _%lock187823%_ '1)))
                      (if (eq? _%owner187837%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187837%_)
                              (let () (##thread-yield!) (_%again187828%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187843%_ (raw-table-for-each _%tab187820%_ _%proc187821%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187823%_ '1 '#f)
              (##vector-cas! _%lock187823%_ '0 '0 '1)))
          _%$r187843%_))))
  (define raw-table-copy
    (lambda (_%tab187816%_)
      (let ((_%new-tab187818%_ (##structure-copy _%tab187816%_)))
        (&raw-table-table-set!
         _%new-tab187818%_
         (vector-copy (&raw-table-table _%tab187816%_)))
        (&raw-table-lock-set!
         _%new-tab187818%_
         (ensure-lock (if (&raw-table-lock _%tab187816%_) '#t '#f)))
        _%new-tab187818%_)))
  (define raw-table-copy/lock
    (lambda (_%tab187789%_)
      (let ((_%lock187791%_ (&raw-table-lock _%tab187789%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187796%_ ((_%spin187799%_ '0))
            (if (##fx= (##vector-cas! _%lock187791%_ '0 '1 '0) '0)
                (##vector-set! _%lock187791%_ '1 (current-thread))
                (if (##fx< _%spin187799%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187796%_ (##fx+ _%spin187799%_ '1)))
                    (let ((_%owner187805%_ (##vector-ref _%lock187791%_ '1)))
                      (if (eq? _%owner187805%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187805%_)
                              (let () (##thread-yield!) (_%again187796%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187811%_ (raw-table-copy _%tab187789%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187791%_ '1 '#f)
              (##vector-cas! _%lock187791%_ '0 '0 '1)))
          _%$r187811%_))))
  (define raw-table-new__%
    (lambda (_%tab187776%_ _%size-hint187777%_)
      (make-raw-table__%
       (if (eq? _%size-hint187777%_ '#t)
           (vector-length (&raw-table-table _%tab187776%_))
           _%size-hint187777%_)
       (&raw-table-hash _%tab187776%_)
       (&raw-table-test _%tab187776%_)
       (&raw-table-seed _%tab187776%_)
       (if (&raw-table-lock _%tab187776%_) '#t '#f))))
  (define raw-table-new__0
    (lambda (_%tab187782%_)
      (let ((_%size-hint187784%_ '#f))
        (raw-table-new__% _%tab187782%_ _%size-hint187784%_))))
  (define raw-table-new
    (lambda (_g188855_ #!optional (_g188856_ '#!missing-argument))
      (cond ((##eq? _g188856_ '#!missing-argument)
             (raw-table-new__0 _g188855_))
            (else (raw-table-new__% _g188855_ _g188856_)))))
  (define raw-table-clear!
    (lambda (_%tab187773%_)
      (vector-fill! (&raw-table-table _%tab187773%_) (macro-unused-obj))
      (&raw-table-count-set! _%tab187773%_ '0)
      (&raw-table-free-set!
       _%tab187773%_
       (##fxquotient (vector-length (&raw-table-table _%tab187773%_)) '2))))
  (define raw-table-clear!/lock
    (lambda (_%tab187746%_)
      (let ((_%lock187748%_ (&raw-table-lock _%tab187746%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187753%_ ((_%spin187756%_ '0))
            (if (##fx= (##vector-cas! _%lock187748%_ '0 '1 '0) '0)
                (##vector-set! _%lock187748%_ '1 (current-thread))
                (if (##fx< _%spin187756%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187753%_ (##fx+ _%spin187756%_ '1)))
                    (let ((_%owner187762%_ (##vector-ref _%lock187748%_ '1)))
                      (if (eq? _%owner187762%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187762%_)
                              (let () (##thread-yield!) (_%again187753%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187768%_ (raw-table-clear! _%tab187746%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187748%_ '1 '#f)
              (##vector-cas! _%lock187748%_ '0 '0 '1)))
          _%$r187768%_))))
  (define __raw-table-set!
    (lambda (_%tab187696%_ _%key187697%_ _%value187698%_)
      (let ((_%table187700%_ (&raw-table-table _%tab187696%_))
            (_%seed187701%_ (&raw-table-seed _%tab187696%_))
            (_%hash187702%_ (&raw-table-hash _%tab187696%_))
            (_%test187703%_ (&raw-table-test _%tab187696%_)))
        (let* ((_%h187705%_
                (fxxor (_%hash187702%_ _%key187697%_) _%seed187701%_))
               (_%size187708%_ (vector-length _%table187700%_))
               (_%entries187711%_ (##fxquotient _%size187708%_ '2))
               (_%start187714%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187705%_ _%entries187711%_)
                 '1)))
          (let _%loop187718%_ ((_%probe187721%_ _%start187714%_)
                               (_%i187723%_ '1)
                               (_%deleted187725%_ '#f))
            (let ((_%k187728%_ (vector-ref _%table187700%_ _%probe187721%_)))
              (if (eq? _%k187728%_ (macro-unused-obj))
                  (if _%deleted187725%_
                      (begin
                        (vector-set!
                         _%table187700%_
                         _%deleted187725%_
                         _%key187697%_)
                        (vector-set!
                         _%table187700%_
                         (fx+ _%deleted187725%_ '1)
                         _%value187698%_)
                        (&raw-table-count-set!
                         _%tab187696%_
                         (let ((_g188278_ (&raw-table-count _%tab187696%_))
                               (_g188279_ '1))
                           (let ((_g188280_ (##fx+? _g188278_ _g188279_)))
                             (if _g188280_
                                 _g188280_
                                 (fx+ _g188278_ _g188279_))))))
                      (begin
                        (vector-set!
                         _%table187700%_
                         _%probe187721%_
                         _%key187697%_)
                        (vector-set!
                         _%table187700%_
                         (let ((_g188281_ _%probe187721%_) (_g188282_ '1))
                           (let ((_g188283_ (##fx+? _g188281_ _g188282_)))
                             (if _g188283_
                                 _g188283_
                                 (fx+ _g188281_ _g188282_))))
                         _%value187698%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab187696%_
                           (let ((_g188285_ (&raw-table-free _%tab187696%_))
                                 (_g188286_ '1))
                             (let ((_g188287_ (##fx-? _g188285_ _g188286_)))
                               (if _g188287_
                                   _g188287_
                                   (fx- _g188285_ _g188286_)))))
                          (&raw-table-count-set!
                           _%tab187696%_
                           (let ((_g188289_ (&raw-table-count _%tab187696%_))
                                 (_g188290_ '1))
                             (let ((_g188291_ (##fx+? _g188289_ _g188290_)))
                               (if _g188291_
                                   _g188291_
                                   (fx+ _g188289_ _g188290_))))))))
                  (if (eq? _%k187728%_ (macro-deleted-obj))
                      (_%loop187718%_
                       (let ((_%next-probe187735%_
                              (fx+ _%start187714%_
                                   _%i187723%_
                                   (let ((_g188292_ _%i187723%_)
                                         (_g188293_ _%i187723%_))
                                     (let ((_g188294_
                                            (##fx*? _g188292_ _g188293_)))
                                       (if _g188294_
                                           _g188294_
                                           (fx* _g188292_ _g188293_)))))))
                         (fxmodulo _%next-probe187735%_ _%size187708%_))
                       (let ((_g188295_ _%i187723%_) (_g188296_ '1))
                         (let ((_g188297_ (##fx+? _g188295_ _g188296_)))
                           (if _g188297_ _g188297_ (fx+ _g188295_ _g188296_))))
                       (let ((_%$e187738%_ _%deleted187725%_))
                         (if _%$e187738%_ _%$e187738%_ _%probe187721%_)))
                      (if (_%test187703%_ _%key187697%_ _%k187728%_)
                          (let ()
                            (vector-set!
                             _%table187700%_
                             _%probe187721%_
                             _%key187697%_)
                            (vector-set!
                             _%table187700%_
                             (let ((_g188298_ _%probe187721%_) (_g188299_ '1))
                               (let ((_g188300_ (##fx+? _g188298_ _g188299_)))
                                 (if _g188300_
                                     _g188300_
                                     (fx+ _g188298_ _g188299_))))
                             _%value187698%_))
                          (_%loop187718%_
                           (let ((_%next-probe187743%_
                                  (fx+ _%start187714%_
                                       _%i187723%_
                                       (let ((_g188301_ _%i187723%_)
                                             (_g188302_ _%i187723%_))
                                         (let ((_g188303_
                                                (##fx*? _g188301_ _g188302_)))
                                           (if _g188303_
                                               _g188303_
                                               (fx* _g188301_ _g188302_)))))))
                             (fxmodulo _%next-probe187743%_ _%size187708%_))
                           (let ((_g188304_ _%i187723%_) (_g188305_ '1))
                             (let ((_g188306_ (##fx+? _g188304_ _g188305_)))
                               (if _g188306_
                                   _g188306_
                                   (fx+ _g188304_ _g188305_))))
                           _%deleted187725%_))))))))))
  (define __raw-table-update!
    (lambda (_%tab187635%_ _%key187636%_ _%update187637%_ _%default187638%_)
      (let ((_%table187640%_ (&raw-table-table _%tab187635%_))
            (_%seed187641%_ (&raw-table-seed _%tab187635%_))
            (_%hash187642%_ (&raw-table-hash _%tab187635%_))
            (_%test187643%_ (&raw-table-test _%tab187635%_)))
        (let* ((_%h187645%_
                (fxxor (_%hash187642%_ _%key187636%_) _%seed187641%_))
               (_%size187648%_ (vector-length _%table187640%_))
               (_%entries187651%_ (##fxquotient _%size187648%_ '2))
               (_%start187654%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187645%_ _%entries187651%_)
                 '1)))
          (let _%loop187658%_ ((_%probe187661%_ _%start187654%_)
                               (_%i187663%_ '1)
                               (_%deleted187665%_ '#f))
            (let ((_%k187668%_ (vector-ref _%table187640%_ _%probe187661%_)))
              (if (eq? _%k187668%_ (macro-unused-obj))
                  (let ((_%value187675%_ (_%update187637%_ _%default187638%_))
                        (_%slot187677%_
                         (let ((_%$e187672%_ _%deleted187665%_))
                           (if _%$e187672%_ _%$e187672%_ _%probe187661%_))))
                    (vector-set! _%table187640%_ _%slot187677%_ _%key187636%_)
                    (vector-set!
                     _%table187640%_
                     (fx+ _%slot187677%_ '1)
                     _%value187675%_)
                    (if _%deleted187665%_
                        (&raw-table-count-set!
                         _%tab187635%_
                         (let ((_g188309_ (&raw-table-count _%tab187635%_))
                               (_g188310_ '1))
                           (let ((_g188311_ (##fx+? _g188309_ _g188310_)))
                             (if _g188311_
                                 _g188311_
                                 (fx+ _g188309_ _g188310_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab187635%_
                           (let ((_g188313_ (&raw-table-free _%tab187635%_))
                                 (_g188314_ '1))
                             (let ((_g188315_ (##fx-? _g188313_ _g188314_)))
                               (if _g188315_
                                   _g188315_
                                   (fx- _g188313_ _g188314_)))))
                          (&raw-table-count-set!
                           _%tab187635%_
                           (let ((_g188317_ (&raw-table-count _%tab187635%_))
                                 (_g188318_ '1))
                             (let ((_g188319_ (##fx+? _g188317_ _g188318_)))
                               (if _g188319_
                                   _g188319_
                                   (fx+ _g188317_ _g188318_))))))))
                  (if (eq? _%k187668%_ (macro-deleted-obj))
                      (_%loop187658%_
                       (let ((_%next-probe187683%_
                              (fx+ _%start187654%_
                                   _%i187663%_
                                   (let ((_g188320_ _%i187663%_)
                                         (_g188321_ _%i187663%_))
                                     (let ((_g188322_
                                            (##fx*? _g188320_ _g188321_)))
                                       (if _g188322_
                                           _g188322_
                                           (fx* _g188320_ _g188321_)))))))
                         (fxmodulo _%next-probe187683%_ _%size187648%_))
                       (let ((_g188323_ _%i187663%_) (_g188324_ '1))
                         (let ((_g188325_ (##fx+? _g188323_ _g188324_)))
                           (if _g188325_ _g188325_ (fx+ _g188323_ _g188324_))))
                       (let ((_%$e187686%_ _%deleted187665%_))
                         (if _%$e187686%_ _%$e187686%_ _%probe187661%_)))
                      (if (_%test187643%_ _%key187636%_ _%k187668%_)
                          (let ((_%value187690%_
                                 (_%update187637%_
                                  (vector-ref
                                   _%table187640%_
                                   (let ((_g188326_ _%probe187661%_)
                                         (_g188327_ '1))
                                     (let ((_g188328_
                                            (##fx+? _g188326_ _g188327_)))
                                       (if _g188328_
                                           _g188328_
                                           (fx+ _g188326_ _g188327_))))))))
                            (vector-set!
                             _%table187640%_
                             _%probe187661%_
                             _%key187636%_)
                            (vector-set!
                             _%table187640%_
                             (let ((_g188329_ _%probe187661%_) (_g188330_ '1))
                               (let ((_g188331_ (##fx+? _g188329_ _g188330_)))
                                 (if _g188331_
                                     _g188331_
                                     (fx+ _g188329_ _g188330_))))
                             _%value187690%_))
                          (_%loop187658%_
                           (let ((_%next-probe187693%_
                                  (fx+ _%start187654%_
                                       _%i187663%_
                                       (let ((_g188332_ _%i187663%_)
                                             (_g188333_ _%i187663%_))
                                         (let ((_g188334_
                                                (##fx*? _g188332_ _g188333_)))
                                           (if _g188334_
                                               _g188334_
                                               (fx* _g188332_ _g188333_)))))))
                             (fxmodulo _%next-probe187693%_ _%size187648%_))
                           (let ((_g188335_ _%i187663%_) (_g188336_ '1))
                             (let ((_g188337_ (##fx+? _g188335_ _g188336_)))
                               (if _g188337_
                                   _g188337_
                                   (fx+ _g188335_ _g188336_))))
                           _%deleted187665%_))))))))))
  (define __raw-table-rehash!
    (lambda (_%tab187590%_)
      (let* ((_%old-table187592%_ (&raw-table-table _%tab187590%_))
             (_%old-size187594%_ (vector-length _%old-table187592%_))
             (_%new-size187596%_
              (if (##fx< (&raw-table-count _%tab187590%_)
                         (##fxquotient _%old-size187594%_ '4))
                  (vector-length _%old-table187592%_)
                  (let ((_g188339_ '2)
                        (_g188340_ (vector-length _%old-table187592%_)))
                    (let ((_g188341_ (##fx*? _g188339_ _g188340_)))
                      (if _g188341_ _g188341_ (fx* _g188339_ _g188340_))))))
             (_%new-table187598%_
              (##make-vector _%new-size187596%_ (macro-unused-obj))))
        (&raw-table-table-set! _%tab187590%_ _%new-table187598%_)
        (&raw-table-count-set! _%tab187590%_ '0)
        (&raw-table-free-set!
         _%tab187590%_
         (##fxquotient _%new-size187596%_ '2))
        (let _%lp187601%_ ((_%i187603%_ '0))
          (let ((_%i187619%_ _%i187603%_))
            (if (##fx< _%i187619%_ _%old-size187594%_)
                (begin
                  (let ((_%key187631%_
                         (vector-ref _%old-table187592%_ _%i187619%_)))
                    (if (if (eq? _%key187631%_ (macro-unused-obj))
                            '#f
                            (not (eq? _%key187631%_ (macro-deleted-obj))))
                        (let ((_%value187633%_
                               (vector-ref
                                _%old-table187592%_
                                (##fx+ _%i187619%_ '1))))
                          (__raw-table-set!
                           _%tab187590%_
                           _%key187631%_
                           _%value187633%_))
                        '#!void))
                  (_%lp187601%_ (##fx+ _%i187619%_ '2)))
                '#!void))))))
  (define eq-hash
    (lambda (_%obj187582%_)
      (let ((_%t187584%_ (##type _%obj187582%_)))
        (if (##fx= (fxand _%t187584%_ '1) '0)
            (fxand (##type-cast _%obj187582%_ (macro-type-fixnum))
                   (macro-max-fixnum32))
            (if (symbolic? _%obj187582%_)
                (##symbol-hash _%obj187582%_)
                (if (procedure? _%obj187582%_)
                    (procedure-hash _%obj187582%_)
                    (fxand (__object->eq-hash _%obj187582%_)
                           (macro-max-fixnum32))))))))
  (define procedure-hash
    (lambda (_%obj187578%_)
      (let ((_%h187580%_
             (if (##closure? _%obj187578%_)
                 (__object->eq-hash _%obj187578%_)
                 (##type-cast _%obj187578%_ '0))))
        (fxand _%h187580%_ (macro-max-fixnum32)))))
  (define __eq-hash (lambda (_%obj187576%_) (__object->eq-hash _%obj187576%_)))
  (define eqv-hash
    (lambda (_%obj187563%_)
      (letrec ((_%combine187565%_
                (lambda (_%a187573%_ _%b187574%_)
                  (fxand (let ((_g188343_
                                (fx+ _%a187573%_
                                     (fxarithmetic-shift-left _%b187574%_ '1)))
                               (_g188344_ '331804471))
                           (let ((_g188345_ (##fx*? _g188343_ _g188344_)))
                             (if _g188345_
                                 _g188345_
                                 (fx* _g188343_ _g188344_))))
                         (macro-max-fixnum32))))
               (_%hash187566%_
                (lambda (_%obj187568%_)
                  (macro-number-dispatch
                   _%obj187568%_
                   (eq-hash _%obj187568%_)
                   (fxand _%obj187568%_ (macro-max-fixnum32))
                   (modulo _%obj187568%_ '331804481)
                   (_%combine187565%_
                    (_%hash187566%_ (macro-ratnum-numerator _%obj187568%_))
                    (_%hash187566%_ (macro-ratnum-denominator _%obj187568%_)))
                   (##fleqv?-hash _%obj187568%_)
                   (_%combine187565%_
                    (_%hash187566%_ (macro-cpxnum-real _%obj187568%_))
                    (_%hash187566%_ (macro-cpxnum-imag _%obj187568%_)))))))
        (_%hash187566%_ _%obj187563%_))))
  (define symbolic?
    (lambda (_%obj187558%_)
      (let ((_%$e187560%_ (symbol? _%obj187558%_)))
        (if _%$e187560%_ _%$e187560%_ (keyword? _%obj187558%_)))))
  (define symbolic-hash (lambda (_%obj187556%_) (##symbol-hash _%obj187556%_)))
  (define string-hash (lambda (_%obj187554%_) (##string=?-hash _%obj187554%_)))
  (define immediate-hash
    (lambda (_%obj187551%_) (##type-cast _%obj187551%_ (macro-type-fixnum))))
  (define make-eq-table__%
    (lambda (_%size-hint187533%_ _%seed187534%_)
      (make-raw-table__1 _%size-hint187533%_ eq-hash eq? _%seed187534%_)))
  (define make-eq-table__0
    (lambda ()
      (let* ((_%size-hint187540%_ '#f) (_%seed187542%_ '0))
        (make-eq-table__% _%size-hint187540%_ _%seed187542%_))))
  (define make-eq-table__1
    (lambda (_%size-hint187544%_)
      (let ((_%seed187546%_ '0))
        (make-eq-table__% _%size-hint187544%_ _%seed187546%_))))
  (define make-eq-table
    (lambda (#!optional
             (_g188857_ '#!missing-argument)
             (_g188858_ '#!missing-argument))
      (cond ((##eq? _g188857_ '#!missing-argument) (make-eq-table__0))
            ((##eq? _g188858_ '#!missing-argument)
             (make-eq-table__1 _g188857_))
            (else (make-eq-table__% _g188857_ _g188858_)))))
  (define make-eq-table/lock__%
    (lambda (_%size-hint187513%_ _%seed187515%_)
      (make-raw-table/lock__% _%size-hint187513%_ eq-hash eq? _%seed187515%_)))
  (define make-eq-table/lock__0
    (lambda ()
      (let* ((_%size-hint187521%_ '#f) (_%seed187523%_ '0))
        (make-eq-table/lock__% _%size-hint187521%_ _%seed187523%_))))
  (define make-eq-table/lock__1
    (lambda (_%size-hint187525%_)
      (let ((_%seed187527%_ '0))
        (make-eq-table/lock__% _%size-hint187525%_ _%seed187527%_))))
  (define make-eq-table/lock
    (lambda (#!optional
             (_g188859_ '#!missing-argument)
             (_g188860_ '#!missing-argument))
      (cond ((##eq? _g188859_ '#!missing-argument) (make-eq-table/lock__0))
            ((##eq? _g188860_ '#!missing-argument)
             (make-eq-table/lock__1 _g188859_))
            (else (make-eq-table/lock__% _g188859_ _g188860_)))))
  (define eq-table-ref
    (lambda (_%tab187466%_ _%key187467%_ _%default187468%_)
      (let ((_%table187470%_ (&raw-table-table _%tab187466%_))
            (_%seed187471%_ (&raw-table-seed _%tab187466%_)))
        (let* ((_%h187473%_ (fxxor (eq-hash _%key187467%_) _%seed187471%_))
               (_%size187476%_ (vector-length _%table187470%_))
               (_%entries187479%_ (##fxquotient _%size187476%_ '2))
               (_%start187482%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187473%_ _%entries187479%_)
                 '1)))
          (let _%loop187486%_ ((_%probe187489%_ _%start187482%_)
                               (_%i187491%_ '1)
                               (_%deleted187493%_ '#f))
            (let ((_%k187496%_ (vector-ref _%table187470%_ _%probe187489%_)))
              (if (eq? _%k187496%_ (macro-unused-obj))
                  _%default187468%_
                  (if (eq? _%k187496%_ (macro-deleted-obj))
                      (_%loop187486%_
                       (let ((_%next-probe187501%_
                              (fx+ _%start187482%_
                                   _%i187491%_
                                   (let ((_g188347_ _%i187491%_)
                                         (_g188348_ _%i187491%_))
                                     (let ((_g188349_
                                            (##fx*? _g188347_ _g188348_)))
                                       (if _g188349_
                                           _g188349_
                                           (fx* _g188347_ _g188348_)))))))
                         (fxmodulo _%next-probe187501%_ _%size187476%_))
                       (let ((_g188350_ _%i187491%_) (_g188351_ '1))
                         (let ((_g188352_ (##fx+? _g188350_ _g188351_)))
                           (if _g188352_ _g188352_ (fx+ _g188350_ _g188351_))))
                       (let ((_%$e187504%_ _%deleted187493%_))
                         (if _%$e187504%_ _%$e187504%_ _%probe187489%_)))
                      (if (eq? _%key187467%_ _%k187496%_)
                          (vector-ref
                           _%table187470%_
                           (let ((_g188353_ _%probe187489%_) (_g188354_ '1))
                             (let ((_g188355_ (##fx+? _g188353_ _g188354_)))
                               (if _g188355_
                                   _g188355_
                                   (fx+ _g188353_ _g188354_)))))
                          (_%loop187486%_
                           (let ((_%next-probe187509%_
                                  (fx+ _%start187482%_
                                       _%i187491%_
                                       (let ((_g188356_ _%i187491%_)
                                             (_g188357_ _%i187491%_))
                                         (let ((_g188358_
                                                (##fx*? _g188356_ _g188357_)))
                                           (if _g188358_
                                               _g188358_
                                               (fx* _g188356_ _g188357_)))))))
                             (fxmodulo _%next-probe187509%_ _%size187476%_))
                           (let ((_g188359_ _%i187491%_) (_g188360_ '1))
                             (let ((_g188361_ (##fx+? _g188359_ _g188360_)))
                               (if _g188361_
                                   _g188361_
                                   (fx+ _g188359_ _g188360_))))
                           _%deleted187493%_))))))))))
  (define eq-table-ref/lock
    (lambda (_%tab187437%_ _%key187438%_ _%default187439%_)
      (let ((_%lock187441%_ (&raw-table-lock _%tab187437%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187446%_ ((_%spin187449%_ '0))
            (if (##fx= (##vector-cas! _%lock187441%_ '0 '1 '0) '0)
                (##vector-set! _%lock187441%_ '1 (current-thread))
                (if (##fx< _%spin187449%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187446%_ (##fx+ _%spin187449%_ '1)))
                    (let ((_%owner187455%_ (##vector-ref _%lock187441%_ '1)))
                      (if (eq? _%owner187455%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187455%_)
                              (let () (##thread-yield!) (_%again187446%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187461%_
               (eq-table-ref _%tab187437%_ _%key187438%_ _%default187439%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187441%_ '1 '#f)
              (##vector-cas! _%lock187441%_ '0 '0 '1)))
          _%$r187461%_))))
  (define __eq-table-set!
    (lambda (_%tab187389%_ _%key187390%_ _%value187391%_)
      (let ((_%table187393%_ (&raw-table-table _%tab187389%_))
            (_%seed187394%_ (&raw-table-seed _%tab187389%_)))
        (let* ((_%h187396%_ (fxxor (eq-hash _%key187390%_) _%seed187394%_))
               (_%size187399%_ (vector-length _%table187393%_))
               (_%entries187402%_ (##fxquotient _%size187399%_ '2))
               (_%start187405%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187396%_ _%entries187402%_)
                 '1)))
          (let _%loop187409%_ ((_%probe187412%_ _%start187405%_)
                               (_%i187414%_ '1)
                               (_%deleted187416%_ '#f))
            (let ((_%k187419%_ (vector-ref _%table187393%_ _%probe187412%_)))
              (if (eq? _%k187419%_ (macro-unused-obj))
                  (if _%deleted187416%_
                      (begin
                        (vector-set!
                         _%table187393%_
                         _%deleted187416%_
                         _%key187390%_)
                        (vector-set!
                         _%table187393%_
                         (fx+ _%deleted187416%_ '1)
                         _%value187391%_)
                        (&raw-table-count-set!
                         _%tab187389%_
                         (let ((_g188364_ (&raw-table-count _%tab187389%_))
                               (_g188365_ '1))
                           (let ((_g188366_ (##fx+? _g188364_ _g188365_)))
                             (if _g188366_
                                 _g188366_
                                 (fx+ _g188364_ _g188365_))))))
                      (begin
                        (vector-set!
                         _%table187393%_
                         _%probe187412%_
                         _%key187390%_)
                        (vector-set!
                         _%table187393%_
                         (let ((_g188367_ _%probe187412%_) (_g188368_ '1))
                           (let ((_g188369_ (##fx+? _g188367_ _g188368_)))
                             (if _g188369_
                                 _g188369_
                                 (fx+ _g188367_ _g188368_))))
                         _%value187391%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab187389%_
                           (let ((_g188371_ (&raw-table-free _%tab187389%_))
                                 (_g188372_ '1))
                             (let ((_g188373_ (##fx-? _g188371_ _g188372_)))
                               (if _g188373_
                                   _g188373_
                                   (fx- _g188371_ _g188372_)))))
                          (&raw-table-count-set!
                           _%tab187389%_
                           (let ((_g188375_ (&raw-table-count _%tab187389%_))
                                 (_g188376_ '1))
                             (let ((_g188377_ (##fx+? _g188375_ _g188376_)))
                               (if _g188377_
                                   _g188377_
                                   (fx+ _g188375_ _g188376_))))))))
                  (if (eq? _%k187419%_ (macro-deleted-obj))
                      (_%loop187409%_
                       (let ((_%next-probe187426%_
                              (fx+ _%start187405%_
                                   _%i187414%_
                                   (let ((_g188378_ _%i187414%_)
                                         (_g188379_ _%i187414%_))
                                     (let ((_g188380_
                                            (##fx*? _g188378_ _g188379_)))
                                       (if _g188380_
                                           _g188380_
                                           (fx* _g188378_ _g188379_)))))))
                         (fxmodulo _%next-probe187426%_ _%size187399%_))
                       (let ((_g188381_ _%i187414%_) (_g188382_ '1))
                         (let ((_g188383_ (##fx+? _g188381_ _g188382_)))
                           (if _g188383_ _g188383_ (fx+ _g188381_ _g188382_))))
                       (let ((_%$e187429%_ _%deleted187416%_))
                         (if _%$e187429%_ _%$e187429%_ _%probe187412%_)))
                      (if (eq? _%key187390%_ _%k187419%_)
                          (let ()
                            (vector-set!
                             _%table187393%_
                             _%probe187412%_
                             _%key187390%_)
                            (vector-set!
                             _%table187393%_
                             (let ((_g188384_ _%probe187412%_) (_g188385_ '1))
                               (let ((_g188386_ (##fx+? _g188384_ _g188385_)))
                                 (if _g188386_
                                     _g188386_
                                     (fx+ _g188384_ _g188385_))))
                             _%value187391%_))
                          (_%loop187409%_
                           (let ((_%next-probe187434%_
                                  (fx+ _%start187405%_
                                       _%i187414%_
                                       (let ((_g188387_ _%i187414%_)
                                             (_g188388_ _%i187414%_))
                                         (let ((_g188389_
                                                (##fx*? _g188387_ _g188388_)))
                                           (if _g188389_
                                               _g188389_
                                               (fx* _g188387_ _g188388_)))))))
                             (fxmodulo _%next-probe187434%_ _%size187399%_))
                           (let ((_g188390_ _%i187414%_) (_g188391_ '1))
                             (let ((_g188392_ (##fx+? _g188390_ _g188391_)))
                               (if _g188392_
                                   _g188392_
                                   (fx+ _g188390_ _g188391_))))
                           _%deleted187416%_))))))))))
  (define eq-table-set!
    (lambda (_%tab187385%_ _%key187386%_ _%value187387%_)
      (if (##fx< (&raw-table-free _%tab187385%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab187385%_))
                  '4))
          (__raw-table-rehash! _%tab187385%_)
          '#!void)
      (__eq-table-set! _%tab187385%_ _%key187386%_ _%value187387%_)))
  (define eq-table-set!/lock
    (lambda (_%tab187355%_ _%key187356%_ _%value187357%_)
      (let ((_%lock187360%_ (&raw-table-lock _%tab187355%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187365%_ ((_%spin187368%_ '0))
            (if (##fx= (##vector-cas! _%lock187360%_ '0 '1 '0) '0)
                (##vector-set! _%lock187360%_ '1 (current-thread))
                (if (##fx< _%spin187368%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187365%_ (##fx+ _%spin187368%_ '1)))
                    (let ((_%owner187374%_ (##vector-ref _%lock187360%_ '1)))
                      (if (eq? _%owner187374%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187374%_)
                              (let () (##thread-yield!) (_%again187365%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187380%_
               (eq-table-set! _%tab187355%_ _%key187356%_ _%value187357%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187360%_ '1 '#f)
              (##vector-cas! _%lock187360%_ '0 '0 '1)))
          _%$r187380%_))))
  (define __eq-table-update!
    (lambda (_%tab187296%_
             _%key187297%_
             _%eq-table-update!187298%_
             _%default187299%_)
      (let ((_%table187301%_ (&raw-table-table _%tab187296%_))
            (_%seed187302%_ (&raw-table-seed _%tab187296%_)))
        (let* ((_%h187304%_ (fxxor (eq-hash _%key187297%_) _%seed187302%_))
               (_%size187307%_ (vector-length _%table187301%_))
               (_%entries187310%_ (##fxquotient _%size187307%_ '2))
               (_%start187313%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187304%_ _%entries187310%_)
                 '1)))
          (let _%loop187317%_ ((_%probe187320%_ _%start187313%_)
                               (_%i187322%_ '1)
                               (_%deleted187324%_ '#f))
            (let ((_%k187327%_ (vector-ref _%table187301%_ _%probe187320%_)))
              (if (eq? _%k187327%_ (macro-unused-obj))
                  (let ((_%value187334%_
                         (_%eq-table-update!187298%_ _%default187299%_))
                        (_%slot187336%_
                         (let ((_%$e187331%_ _%deleted187324%_))
                           (if _%$e187331%_ _%$e187331%_ _%probe187320%_))))
                    (vector-set! _%table187301%_ _%slot187336%_ _%key187297%_)
                    (vector-set!
                     _%table187301%_
                     (fx+ _%slot187336%_ '1)
                     _%value187334%_)
                    (if _%deleted187324%_
                        (&raw-table-count-set!
                         _%tab187296%_
                         (let ((_g188396_ (&raw-table-count _%tab187296%_))
                               (_g188397_ '1))
                           (let ((_g188398_ (##fx+? _g188396_ _g188397_)))
                             (if _g188398_
                                 _g188398_
                                 (fx+ _g188396_ _g188397_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab187296%_
                           (let ((_g188400_ (&raw-table-free _%tab187296%_))
                                 (_g188401_ '1))
                             (let ((_g188402_ (##fx-? _g188400_ _g188401_)))
                               (if _g188402_
                                   _g188402_
                                   (fx- _g188400_ _g188401_)))))
                          (&raw-table-count-set!
                           _%tab187296%_
                           (let ((_g188404_ (&raw-table-count _%tab187296%_))
                                 (_g188405_ '1))
                             (let ((_g188406_ (##fx+? _g188404_ _g188405_)))
                               (if _g188406_
                                   _g188406_
                                   (fx+ _g188404_ _g188405_))))))))
                  (if (eq? _%k187327%_ (macro-deleted-obj))
                      (_%loop187317%_
                       (let ((_%next-probe187342%_
                              (fx+ _%start187313%_
                                   _%i187322%_
                                   (let ((_g188407_ _%i187322%_)
                                         (_g188408_ _%i187322%_))
                                     (let ((_g188409_
                                            (##fx*? _g188407_ _g188408_)))
                                       (if _g188409_
                                           _g188409_
                                           (fx* _g188407_ _g188408_)))))))
                         (fxmodulo _%next-probe187342%_ _%size187307%_))
                       (let ((_g188410_ _%i187322%_) (_g188411_ '1))
                         (let ((_g188412_ (##fx+? _g188410_ _g188411_)))
                           (if _g188412_ _g188412_ (fx+ _g188410_ _g188411_))))
                       (let ((_%$e187345%_ _%deleted187324%_))
                         (if _%$e187345%_ _%$e187345%_ _%probe187320%_)))
                      (if (eq? _%key187297%_ _%k187327%_)
                          (let ((_%value187349%_
                                 (_%eq-table-update!187298%_
                                  (vector-ref
                                   _%table187301%_
                                   (let ((_g188413_ _%probe187320%_)
                                         (_g188414_ '1))
                                     (let ((_g188415_
                                            (##fx+? _g188413_ _g188414_)))
                                       (if _g188415_
                                           _g188415_
                                           (fx+ _g188413_ _g188414_))))))))
                            (vector-set!
                             _%table187301%_
                             _%probe187320%_
                             _%key187297%_)
                            (vector-set!
                             _%table187301%_
                             (let ((_g188416_ _%probe187320%_) (_g188417_ '1))
                               (let ((_g188418_ (##fx+? _g188416_ _g188417_)))
                                 (if _g188418_
                                     _g188418_
                                     (fx+ _g188416_ _g188417_))))
                             _%value187349%_))
                          (_%loop187317%_
                           (let ((_%next-probe187352%_
                                  (fx+ _%start187313%_
                                       _%i187322%_
                                       (let ((_g188419_ _%i187322%_)
                                             (_g188420_ _%i187322%_))
                                         (let ((_g188421_
                                                (##fx*? _g188419_ _g188420_)))
                                           (if _g188421_
                                               _g188421_
                                               (fx* _g188419_ _g188420_)))))))
                             (fxmodulo _%next-probe187352%_ _%size187307%_))
                           (let ((_g188422_ _%i187322%_) (_g188423_ '1))
                             (let ((_g188424_ (##fx+? _g188422_ _g188423_)))
                               (if _g188424_
                                   _g188424_
                                   (fx+ _g188422_ _g188423_))))
                           _%deleted187324%_))))))))))
  (define eq-table-update!
    (lambda (_%tab187291%_
             _%key187292%_
             _%eq-table-update!187293%_
             _%default187294%_)
      (if (##fx< (&raw-table-free _%tab187291%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab187291%_))
                  '4))
          (__raw-table-rehash! _%tab187291%_)
          '#!void)
      (__eq-table-update!
       _%tab187291%_
       _%key187292%_
       _%eq-table-update!187293%_
       _%default187294%_)))
  (define eq-table-update!/lock
    (lambda (_%tab187260%_
             _%key187261%_
             _%eq-table-update!187262%_
             _%default187263%_)
      (let ((_%lock187266%_ (&raw-table-lock _%tab187260%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187271%_ ((_%spin187274%_ '0))
            (if (##fx= (##vector-cas! _%lock187266%_ '0 '1 '0) '0)
                (##vector-set! _%lock187266%_ '1 (current-thread))
                (if (##fx< _%spin187274%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187271%_ (##fx+ _%spin187274%_ '1)))
                    (let ((_%owner187280%_ (##vector-ref _%lock187266%_ '1)))
                      (if (eq? _%owner187280%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187280%_)
                              (let () (##thread-yield!) (_%again187271%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187286%_
               (_%eq-table-update!187262%_
                _%tab187260%_
                _%key187261%_
                _%eq-table-update!187262%_
                _%default187263%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187266%_ '1 '#f)
              (##vector-cas! _%lock187266%_ '0 '0 '1)))
          _%$r187286%_))))
  (define eq-table-delete!
    (lambda (_%tab187217%_ _%key187218%_)
      (let ((_%table187220%_ (&raw-table-table _%tab187217%_))
            (_%seed187222%_ (&raw-table-seed _%tab187217%_)))
        (let* ((_%h187225%_ (fxxor (eq-hash _%key187218%_) _%seed187222%_))
               (_%size187228%_ (vector-length _%table187220%_))
               (_%entries187231%_ (##fxquotient _%size187228%_ '2))
               (_%start187234%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187225%_ _%entries187231%_)
                 '1)))
          (let _%loop187238%_ ((_%probe187241%_ _%start187234%_)
                               (_%i187243%_ '1))
            (let ((_%k187246%_ (vector-ref _%table187220%_ _%probe187241%_)))
              (if (eq? _%k187246%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k187246%_ (macro-deleted-obj))
                      (_%loop187238%_
                       (let ((_%next-probe187251%_
                              (fx+ _%start187234%_
                                   _%i187243%_
                                   (let ((_g188427_ _%i187243%_)
                                         (_g188428_ _%i187243%_))
                                     (let ((_g188429_
                                            (##fx*? _g188427_ _g188428_)))
                                       (if _g188429_
                                           _g188429_
                                           (fx* _g188427_ _g188428_)))))))
                         (fxmodulo _%next-probe187251%_ _%size187228%_))
                       (let ((_g188430_ _%i187243%_) (_g188431_ '1))
                         (let ((_g188432_ (##fx+? _g188430_ _g188431_)))
                           (if _g188432_
                               _g188432_
                               (fx+ _g188430_ _g188431_)))))
                      (if (eq? _%key187218%_ _%k187246%_)
                          (let ()
                            (vector-set!
                             _%table187220%_
                             _%probe187241%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table187220%_
                             (let ((_g188433_ _%probe187241%_) (_g188434_ '1))
                               (let ((_g188435_ (##fx+? _g188433_ _g188434_)))
                                 (if _g188435_
                                     _g188435_
                                     (fx+ _g188433_ _g188434_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab187217%_
                             (let ((_g188437_ (&raw-table-count _%tab187217%_))
                                   (_g188438_ '1))
                               (let ((_g188439_ (##fx-? _g188437_ _g188438_)))
                                 (if _g188439_
                                     _g188439_
                                     (fx- _g188437_ _g188438_))))))
                          (_%loop187238%_
                           (let ((_%next-probe187257%_
                                  (fx+ _%start187234%_
                                       _%i187243%_
                                       (let ((_g188440_ _%i187243%_)
                                             (_g188441_ _%i187243%_))
                                         (let ((_g188442_
                                                (##fx*? _g188440_ _g188441_)))
                                           (if _g188442_
                                               _g188442_
                                               (fx* _g188440_ _g188441_)))))))
                             (fxmodulo _%next-probe187257%_ _%size187228%_))
                           (let ((_g188443_ _%i187243%_) (_g188444_ '1))
                             (let ((_g188445_ (##fx+? _g188443_ _g188444_)))
                               (if _g188445_
                                   _g188445_
                                   (fx+ _g188443_ _g188444_))))))))))))))
  (define eq-table-delete!/lock
    (lambda (_%tab187187%_ _%key187189%_)
      (let ((_%lock187192%_ (&raw-table-lock _%tab187187%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187197%_ ((_%spin187200%_ '0))
            (if (##fx= (##vector-cas! _%lock187192%_ '0 '1 '0) '0)
                (##vector-set! _%lock187192%_ '1 (current-thread))
                (if (##fx< _%spin187200%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187197%_ (##fx+ _%spin187200%_ '1)))
                    (let ((_%owner187206%_ (##vector-ref _%lock187192%_ '1)))
                      (if (eq? _%owner187206%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187206%_)
                              (let () (##thread-yield!) (_%again187197%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187212%_ (eq-table-delete! _%tab187187%_ _%key187189%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187192%_ '1 '#f)
              (##vector-cas! _%lock187192%_ '0 '0 '1)))
          _%$r187212%_))))
  (define make-eqv-table__%
    (lambda (_%size-hint187169%_ _%seed187170%_)
      (make-raw-table__1 _%size-hint187169%_ eqv-hash eqv? _%seed187170%_)))
  (define make-eqv-table__0
    (lambda ()
      (let* ((_%size-hint187176%_ '#f) (_%seed187178%_ '0))
        (make-eqv-table__% _%size-hint187176%_ _%seed187178%_))))
  (define make-eqv-table__1
    (lambda (_%size-hint187180%_)
      (let ((_%seed187182%_ '0))
        (make-eqv-table__% _%size-hint187180%_ _%seed187182%_))))
  (define make-eqv-table
    (lambda (#!optional
             (_g188861_ '#!missing-argument)
             (_g188862_ '#!missing-argument))
      (cond ((##eq? _g188861_ '#!missing-argument) (make-eqv-table__0))
            ((##eq? _g188862_ '#!missing-argument)
             (make-eqv-table__1 _g188861_))
            (else (make-eqv-table__% _g188861_ _g188862_)))))
  (define make-eqv-table/lock__%
    (lambda (_%size-hint187149%_ _%seed187151%_)
      (make-raw-table/lock__%
       _%size-hint187149%_
       eqv-hash
       eqv?
       _%seed187151%_)))
  (define make-eqv-table/lock__0
    (lambda ()
      (let* ((_%size-hint187157%_ '#f) (_%seed187159%_ '0))
        (make-eqv-table/lock__% _%size-hint187157%_ _%seed187159%_))))
  (define make-eqv-table/lock__1
    (lambda (_%size-hint187161%_)
      (let ((_%seed187163%_ '0))
        (make-eqv-table/lock__% _%size-hint187161%_ _%seed187163%_))))
  (define make-eqv-table/lock
    (lambda (#!optional
             (_g188863_ '#!missing-argument)
             (_g188864_ '#!missing-argument))
      (cond ((##eq? _g188863_ '#!missing-argument) (make-eqv-table/lock__0))
            ((##eq? _g188864_ '#!missing-argument)
             (make-eqv-table/lock__1 _g188863_))
            (else (make-eqv-table/lock__% _g188863_ _g188864_)))))
  (define eqv-table-ref
    (lambda (_%tab187102%_ _%key187103%_ _%default187104%_)
      (let ((_%table187106%_ (&raw-table-table _%tab187102%_))
            (_%seed187107%_ (&raw-table-seed _%tab187102%_)))
        (let* ((_%h187109%_ (fxxor (eqv-hash _%key187103%_) _%seed187107%_))
               (_%size187112%_ (vector-length _%table187106%_))
               (_%entries187115%_ (##fxquotient _%size187112%_ '2))
               (_%start187118%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187109%_ _%entries187115%_)
                 '1)))
          (let _%loop187122%_ ((_%probe187125%_ _%start187118%_)
                               (_%i187127%_ '1)
                               (_%deleted187129%_ '#f))
            (let ((_%k187132%_ (vector-ref _%table187106%_ _%probe187125%_)))
              (if (eq? _%k187132%_ (macro-unused-obj))
                  _%default187104%_
                  (if (eq? _%k187132%_ (macro-deleted-obj))
                      (_%loop187122%_
                       (let ((_%next-probe187137%_
                              (fx+ _%start187118%_
                                   _%i187127%_
                                   (let ((_g188447_ _%i187127%_)
                                         (_g188448_ _%i187127%_))
                                     (let ((_g188449_
                                            (##fx*? _g188447_ _g188448_)))
                                       (if _g188449_
                                           _g188449_
                                           (fx* _g188447_ _g188448_)))))))
                         (fxmodulo _%next-probe187137%_ _%size187112%_))
                       (let ((_g188450_ _%i187127%_) (_g188451_ '1))
                         (let ((_g188452_ (##fx+? _g188450_ _g188451_)))
                           (if _g188452_ _g188452_ (fx+ _g188450_ _g188451_))))
                       (let ((_%$e187140%_ _%deleted187129%_))
                         (if _%$e187140%_ _%$e187140%_ _%probe187125%_)))
                      (if (eqv? _%key187103%_ _%k187132%_)
                          (vector-ref
                           _%table187106%_
                           (let ((_g188453_ _%probe187125%_) (_g188454_ '1))
                             (let ((_g188455_ (##fx+? _g188453_ _g188454_)))
                               (if _g188455_
                                   _g188455_
                                   (fx+ _g188453_ _g188454_)))))
                          (_%loop187122%_
                           (let ((_%next-probe187145%_
                                  (fx+ _%start187118%_
                                       _%i187127%_
                                       (let ((_g188456_ _%i187127%_)
                                             (_g188457_ _%i187127%_))
                                         (let ((_g188458_
                                                (##fx*? _g188456_ _g188457_)))
                                           (if _g188458_
                                               _g188458_
                                               (fx* _g188456_ _g188457_)))))))
                             (fxmodulo _%next-probe187145%_ _%size187112%_))
                           (let ((_g188459_ _%i187127%_) (_g188460_ '1))
                             (let ((_g188461_ (##fx+? _g188459_ _g188460_)))
                               (if _g188461_
                                   _g188461_
                                   (fx+ _g188459_ _g188460_))))
                           _%deleted187129%_))))))))))
  (define eqv-table-ref/lock
    (lambda (_%tab187073%_ _%key187074%_ _%default187075%_)
      (let ((_%lock187077%_ (&raw-table-lock _%tab187073%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187082%_ ((_%spin187085%_ '0))
            (if (##fx= (##vector-cas! _%lock187077%_ '0 '1 '0) '0)
                (##vector-set! _%lock187077%_ '1 (current-thread))
                (if (##fx< _%spin187085%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187082%_ (##fx+ _%spin187085%_ '1)))
                    (let ((_%owner187091%_ (##vector-ref _%lock187077%_ '1)))
                      (if (eq? _%owner187091%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187091%_)
                              (let () (##thread-yield!) (_%again187082%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187097%_
               (eqv-table-ref _%tab187073%_ _%key187074%_ _%default187075%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock187077%_ '1 '#f)
              (##vector-cas! _%lock187077%_ '0 '0 '1)))
          _%$r187097%_))))
  (define __eqv-table-set!
    (lambda (_%tab187025%_ _%key187026%_ _%value187027%_)
      (let ((_%table187029%_ (&raw-table-table _%tab187025%_))
            (_%seed187030%_ (&raw-table-seed _%tab187025%_)))
        (let* ((_%h187032%_ (fxxor (eqv-hash _%key187026%_) _%seed187030%_))
               (_%size187035%_ (vector-length _%table187029%_))
               (_%entries187038%_ (##fxquotient _%size187035%_ '2))
               (_%start187041%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h187032%_ _%entries187038%_)
                 '1)))
          (let _%loop187045%_ ((_%probe187048%_ _%start187041%_)
                               (_%i187050%_ '1)
                               (_%deleted187052%_ '#f))
            (let ((_%k187055%_ (vector-ref _%table187029%_ _%probe187048%_)))
              (if (eq? _%k187055%_ (macro-unused-obj))
                  (if _%deleted187052%_
                      (begin
                        (vector-set!
                         _%table187029%_
                         _%deleted187052%_
                         _%key187026%_)
                        (vector-set!
                         _%table187029%_
                         (fx+ _%deleted187052%_ '1)
                         _%value187027%_)
                        (&raw-table-count-set!
                         _%tab187025%_
                         (let ((_g188464_ (&raw-table-count _%tab187025%_))
                               (_g188465_ '1))
                           (let ((_g188466_ (##fx+? _g188464_ _g188465_)))
                             (if _g188466_
                                 _g188466_
                                 (fx+ _g188464_ _g188465_))))))
                      (begin
                        (vector-set!
                         _%table187029%_
                         _%probe187048%_
                         _%key187026%_)
                        (vector-set!
                         _%table187029%_
                         (let ((_g188467_ _%probe187048%_) (_g188468_ '1))
                           (let ((_g188469_ (##fx+? _g188467_ _g188468_)))
                             (if _g188469_
                                 _g188469_
                                 (fx+ _g188467_ _g188468_))))
                         _%value187027%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab187025%_
                           (let ((_g188471_ (&raw-table-free _%tab187025%_))
                                 (_g188472_ '1))
                             (let ((_g188473_ (##fx-? _g188471_ _g188472_)))
                               (if _g188473_
                                   _g188473_
                                   (fx- _g188471_ _g188472_)))))
                          (&raw-table-count-set!
                           _%tab187025%_
                           (let ((_g188475_ (&raw-table-count _%tab187025%_))
                                 (_g188476_ '1))
                             (let ((_g188477_ (##fx+? _g188475_ _g188476_)))
                               (if _g188477_
                                   _g188477_
                                   (fx+ _g188475_ _g188476_))))))))
                  (if (eq? _%k187055%_ (macro-deleted-obj))
                      (_%loop187045%_
                       (let ((_%next-probe187062%_
                              (fx+ _%start187041%_
                                   _%i187050%_
                                   (let ((_g188478_ _%i187050%_)
                                         (_g188479_ _%i187050%_))
                                     (let ((_g188480_
                                            (##fx*? _g188478_ _g188479_)))
                                       (if _g188480_
                                           _g188480_
                                           (fx* _g188478_ _g188479_)))))))
                         (fxmodulo _%next-probe187062%_ _%size187035%_))
                       (let ((_g188481_ _%i187050%_) (_g188482_ '1))
                         (let ((_g188483_ (##fx+? _g188481_ _g188482_)))
                           (if _g188483_ _g188483_ (fx+ _g188481_ _g188482_))))
                       (let ((_%$e187065%_ _%deleted187052%_))
                         (if _%$e187065%_ _%$e187065%_ _%probe187048%_)))
                      (if (eqv? _%key187026%_ _%k187055%_)
                          (let ()
                            (vector-set!
                             _%table187029%_
                             _%probe187048%_
                             _%key187026%_)
                            (vector-set!
                             _%table187029%_
                             (let ((_g188484_ _%probe187048%_) (_g188485_ '1))
                               (let ((_g188486_ (##fx+? _g188484_ _g188485_)))
                                 (if _g188486_
                                     _g188486_
                                     (fx+ _g188484_ _g188485_))))
                             _%value187027%_))
                          (_%loop187045%_
                           (let ((_%next-probe187070%_
                                  (fx+ _%start187041%_
                                       _%i187050%_
                                       (let ((_g188487_ _%i187050%_)
                                             (_g188488_ _%i187050%_))
                                         (let ((_g188489_
                                                (##fx*? _g188487_ _g188488_)))
                                           (if _g188489_
                                               _g188489_
                                               (fx* _g188487_ _g188488_)))))))
                             (fxmodulo _%next-probe187070%_ _%size187035%_))
                           (let ((_g188490_ _%i187050%_) (_g188491_ '1))
                             (let ((_g188492_ (##fx+? _g188490_ _g188491_)))
                               (if _g188492_
                                   _g188492_
                                   (fx+ _g188490_ _g188491_))))
                           _%deleted187052%_))))))))))
  (define eqv-table-set!
    (lambda (_%tab187021%_ _%key187022%_ _%value187023%_)
      (if (##fx< (&raw-table-free _%tab187021%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab187021%_))
                  '4))
          (__raw-table-rehash! _%tab187021%_)
          '#!void)
      (__eqv-table-set! _%tab187021%_ _%key187022%_ _%value187023%_)))
  (define eqv-table-set!/lock
    (lambda (_%tab186991%_ _%key186992%_ _%value186993%_)
      (let ((_%lock186996%_ (&raw-table-lock _%tab186991%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again187001%_ ((_%spin187004%_ '0))
            (if (##fx= (##vector-cas! _%lock186996%_ '0 '1 '0) '0)
                (##vector-set! _%lock186996%_ '1 (current-thread))
                (if (##fx< _%spin187004%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again187001%_ (##fx+ _%spin187004%_ '1)))
                    (let ((_%owner187010%_ (##vector-ref _%lock186996%_ '1)))
                      (if (eq? _%owner187010%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner187010%_)
                              (let () (##thread-yield!) (_%again187001%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r187016%_
               (eqv-table-set! _%tab186991%_ _%key186992%_ _%value186993%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186996%_ '1 '#f)
              (##vector-cas! _%lock186996%_ '0 '0 '1)))
          _%$r187016%_))))
  (define __eqv-table-update!
    (lambda (_%tab186932%_
             _%key186933%_
             _%eqv-table-update!186934%_
             _%default186935%_)
      (let ((_%table186937%_ (&raw-table-table _%tab186932%_))
            (_%seed186938%_ (&raw-table-seed _%tab186932%_)))
        (let* ((_%h186940%_ (fxxor (eqv-hash _%key186933%_) _%seed186938%_))
               (_%size186943%_ (vector-length _%table186937%_))
               (_%entries186946%_ (##fxquotient _%size186943%_ '2))
               (_%start186949%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186940%_ _%entries186946%_)
                 '1)))
          (let _%loop186953%_ ((_%probe186956%_ _%start186949%_)
                               (_%i186958%_ '1)
                               (_%deleted186960%_ '#f))
            (let ((_%k186963%_ (vector-ref _%table186937%_ _%probe186956%_)))
              (if (eq? _%k186963%_ (macro-unused-obj))
                  (let ((_%value186970%_
                         (_%eqv-table-update!186934%_ _%default186935%_))
                        (_%slot186972%_
                         (let ((_%$e186967%_ _%deleted186960%_))
                           (if _%$e186967%_ _%$e186967%_ _%probe186956%_))))
                    (vector-set! _%table186937%_ _%slot186972%_ _%key186933%_)
                    (vector-set!
                     _%table186937%_
                     (fx+ _%slot186972%_ '1)
                     _%value186970%_)
                    (if _%deleted186960%_
                        (&raw-table-count-set!
                         _%tab186932%_
                         (let ((_g188496_ (&raw-table-count _%tab186932%_))
                               (_g188497_ '1))
                           (let ((_g188498_ (##fx+? _g188496_ _g188497_)))
                             (if _g188498_
                                 _g188498_
                                 (fx+ _g188496_ _g188497_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab186932%_
                           (let ((_g188500_ (&raw-table-free _%tab186932%_))
                                 (_g188501_ '1))
                             (let ((_g188502_ (##fx-? _g188500_ _g188501_)))
                               (if _g188502_
                                   _g188502_
                                   (fx- _g188500_ _g188501_)))))
                          (&raw-table-count-set!
                           _%tab186932%_
                           (let ((_g188504_ (&raw-table-count _%tab186932%_))
                                 (_g188505_ '1))
                             (let ((_g188506_ (##fx+? _g188504_ _g188505_)))
                               (if _g188506_
                                   _g188506_
                                   (fx+ _g188504_ _g188505_))))))))
                  (if (eq? _%k186963%_ (macro-deleted-obj))
                      (_%loop186953%_
                       (let ((_%next-probe186978%_
                              (fx+ _%start186949%_
                                   _%i186958%_
                                   (let ((_g188507_ _%i186958%_)
                                         (_g188508_ _%i186958%_))
                                     (let ((_g188509_
                                            (##fx*? _g188507_ _g188508_)))
                                       (if _g188509_
                                           _g188509_
                                           (fx* _g188507_ _g188508_)))))))
                         (fxmodulo _%next-probe186978%_ _%size186943%_))
                       (let ((_g188510_ _%i186958%_) (_g188511_ '1))
                         (let ((_g188512_ (##fx+? _g188510_ _g188511_)))
                           (if _g188512_ _g188512_ (fx+ _g188510_ _g188511_))))
                       (let ((_%$e186981%_ _%deleted186960%_))
                         (if _%$e186981%_ _%$e186981%_ _%probe186956%_)))
                      (if (eqv? _%key186933%_ _%k186963%_)
                          (let ((_%value186985%_
                                 (_%eqv-table-update!186934%_
                                  (vector-ref
                                   _%table186937%_
                                   (let ((_g188513_ _%probe186956%_)
                                         (_g188514_ '1))
                                     (let ((_g188515_
                                            (##fx+? _g188513_ _g188514_)))
                                       (if _g188515_
                                           _g188515_
                                           (fx+ _g188513_ _g188514_))))))))
                            (vector-set!
                             _%table186937%_
                             _%probe186956%_
                             _%key186933%_)
                            (vector-set!
                             _%table186937%_
                             (let ((_g188516_ _%probe186956%_) (_g188517_ '1))
                               (let ((_g188518_ (##fx+? _g188516_ _g188517_)))
                                 (if _g188518_
                                     _g188518_
                                     (fx+ _g188516_ _g188517_))))
                             _%value186985%_))
                          (_%loop186953%_
                           (let ((_%next-probe186988%_
                                  (fx+ _%start186949%_
                                       _%i186958%_
                                       (let ((_g188519_ _%i186958%_)
                                             (_g188520_ _%i186958%_))
                                         (let ((_g188521_
                                                (##fx*? _g188519_ _g188520_)))
                                           (if _g188521_
                                               _g188521_
                                               (fx* _g188519_ _g188520_)))))))
                             (fxmodulo _%next-probe186988%_ _%size186943%_))
                           (let ((_g188522_ _%i186958%_) (_g188523_ '1))
                             (let ((_g188524_ (##fx+? _g188522_ _g188523_)))
                               (if _g188524_
                                   _g188524_
                                   (fx+ _g188522_ _g188523_))))
                           _%deleted186960%_))))))))))
  (define eqv-table-update!
    (lambda (_%tab186927%_
             _%key186928%_
             _%eqv-table-update!186929%_
             _%default186930%_)
      (if (##fx< (&raw-table-free _%tab186927%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab186927%_))
                  '4))
          (__raw-table-rehash! _%tab186927%_)
          '#!void)
      (__eqv-table-update!
       _%tab186927%_
       _%key186928%_
       _%eqv-table-update!186929%_
       _%default186930%_)))
  (define eqv-table-update!/lock
    (lambda (_%tab186896%_
             _%key186897%_
             _%eqv-table-update!186898%_
             _%default186899%_)
      (let ((_%lock186902%_ (&raw-table-lock _%tab186896%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186907%_ ((_%spin186910%_ '0))
            (if (##fx= (##vector-cas! _%lock186902%_ '0 '1 '0) '0)
                (##vector-set! _%lock186902%_ '1 (current-thread))
                (if (##fx< _%spin186910%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186907%_ (##fx+ _%spin186910%_ '1)))
                    (let ((_%owner186916%_ (##vector-ref _%lock186902%_ '1)))
                      (if (eq? _%owner186916%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186916%_)
                              (let () (##thread-yield!) (_%again186907%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186922%_
               (_%eqv-table-update!186898%_
                _%tab186896%_
                _%key186897%_
                _%eqv-table-update!186898%_
                _%default186899%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186902%_ '1 '#f)
              (##vector-cas! _%lock186902%_ '0 '0 '1)))
          _%$r186922%_))))
  (define eqv-table-delete!
    (lambda (_%tab186853%_ _%key186854%_)
      (let ((_%table186856%_ (&raw-table-table _%tab186853%_))
            (_%seed186858%_ (&raw-table-seed _%tab186853%_)))
        (let* ((_%h186861%_ (fxxor (eqv-hash _%key186854%_) _%seed186858%_))
               (_%size186864%_ (vector-length _%table186856%_))
               (_%entries186867%_ (##fxquotient _%size186864%_ '2))
               (_%start186870%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186861%_ _%entries186867%_)
                 '1)))
          (let _%loop186874%_ ((_%probe186877%_ _%start186870%_)
                               (_%i186879%_ '1))
            (let ((_%k186882%_ (vector-ref _%table186856%_ _%probe186877%_)))
              (if (eq? _%k186882%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k186882%_ (macro-deleted-obj))
                      (_%loop186874%_
                       (let ((_%next-probe186887%_
                              (fx+ _%start186870%_
                                   _%i186879%_
                                   (let ((_g188527_ _%i186879%_)
                                         (_g188528_ _%i186879%_))
                                     (let ((_g188529_
                                            (##fx*? _g188527_ _g188528_)))
                                       (if _g188529_
                                           _g188529_
                                           (fx* _g188527_ _g188528_)))))))
                         (fxmodulo _%next-probe186887%_ _%size186864%_))
                       (let ((_g188530_ _%i186879%_) (_g188531_ '1))
                         (let ((_g188532_ (##fx+? _g188530_ _g188531_)))
                           (if _g188532_
                               _g188532_
                               (fx+ _g188530_ _g188531_)))))
                      (if (eqv? _%key186854%_ _%k186882%_)
                          (let ()
                            (vector-set!
                             _%table186856%_
                             _%probe186877%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table186856%_
                             (let ((_g188533_ _%probe186877%_) (_g188534_ '1))
                               (let ((_g188535_ (##fx+? _g188533_ _g188534_)))
                                 (if _g188535_
                                     _g188535_
                                     (fx+ _g188533_ _g188534_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab186853%_
                             (let ((_g188537_ (&raw-table-count _%tab186853%_))
                                   (_g188538_ '1))
                               (let ((_g188539_ (##fx-? _g188537_ _g188538_)))
                                 (if _g188539_
                                     _g188539_
                                     (fx- _g188537_ _g188538_))))))
                          (_%loop186874%_
                           (let ((_%next-probe186893%_
                                  (fx+ _%start186870%_
                                       _%i186879%_
                                       (let ((_g188540_ _%i186879%_)
                                             (_g188541_ _%i186879%_))
                                         (let ((_g188542_
                                                (##fx*? _g188540_ _g188541_)))
                                           (if _g188542_
                                               _g188542_
                                               (fx* _g188540_ _g188541_)))))))
                             (fxmodulo _%next-probe186893%_ _%size186864%_))
                           (let ((_g188543_ _%i186879%_) (_g188544_ '1))
                             (let ((_g188545_ (##fx+? _g188543_ _g188544_)))
                               (if _g188545_
                                   _g188545_
                                   (fx+ _g188543_ _g188544_))))))))))))))
  (define eqv-table-delete!/lock
    (lambda (_%tab186823%_ _%key186825%_)
      (let ((_%lock186828%_ (&raw-table-lock _%tab186823%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186833%_ ((_%spin186836%_ '0))
            (if (##fx= (##vector-cas! _%lock186828%_ '0 '1 '0) '0)
                (##vector-set! _%lock186828%_ '1 (current-thread))
                (if (##fx< _%spin186836%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186833%_ (##fx+ _%spin186836%_ '1)))
                    (let ((_%owner186842%_ (##vector-ref _%lock186828%_ '1)))
                      (if (eq? _%owner186842%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186842%_)
                              (let () (##thread-yield!) (_%again186833%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186848%_ (eqv-table-delete! _%tab186823%_ _%key186825%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186828%_ '1 '#f)
              (##vector-cas! _%lock186828%_ '0 '0 '1)))
          _%$r186848%_))))
  (define make-symbolic-table__%
    (lambda (_%size-hint186805%_ _%seed186806%_)
      (make-raw-table__1
       _%size-hint186805%_
       symbolic-hash
       eq?
       _%seed186806%_)))
  (define make-symbolic-table__0
    (lambda ()
      (let* ((_%size-hint186812%_ '#f) (_%seed186814%_ '0))
        (make-symbolic-table__% _%size-hint186812%_ _%seed186814%_))))
  (define make-symbolic-table__1
    (lambda (_%size-hint186816%_)
      (let ((_%seed186818%_ '0))
        (make-symbolic-table__% _%size-hint186816%_ _%seed186818%_))))
  (define make-symbolic-table
    (lambda (#!optional
             (_g188865_ '#!missing-argument)
             (_g188866_ '#!missing-argument))
      (cond ((##eq? _g188865_ '#!missing-argument) (make-symbolic-table__0))
            ((##eq? _g188866_ '#!missing-argument)
             (make-symbolic-table__1 _g188865_))
            (else (make-symbolic-table__% _g188865_ _g188866_)))))
  (define make-symbolic-table/lock__%
    (lambda (_%size-hint186785%_ _%seed186787%_)
      (make-raw-table/lock__%
       _%size-hint186785%_
       symbolic-hash
       eq?
       _%seed186787%_)))
  (define make-symbolic-table/lock__0
    (lambda ()
      (let* ((_%size-hint186793%_ '#f) (_%seed186795%_ '0))
        (make-symbolic-table/lock__% _%size-hint186793%_ _%seed186795%_))))
  (define make-symbolic-table/lock__1
    (lambda (_%size-hint186797%_)
      (let ((_%seed186799%_ '0))
        (make-symbolic-table/lock__% _%size-hint186797%_ _%seed186799%_))))
  (define make-symbolic-table/lock
    (lambda (#!optional
             (_g188867_ '#!missing-argument)
             (_g188868_ '#!missing-argument))
      (cond ((##eq? _g188867_ '#!missing-argument)
             (make-symbolic-table/lock__0))
            ((##eq? _g188868_ '#!missing-argument)
             (make-symbolic-table/lock__1 _g188867_))
            (else (make-symbolic-table/lock__% _g188867_ _g188868_)))))
  (define symbolic-table-ref
    (lambda (_%tab186738%_ _%key186739%_ _%default186740%_)
      (let ((_%table186742%_ (&raw-table-table _%tab186738%_))
            (_%seed186743%_ (&raw-table-seed _%tab186738%_)))
        (let* ((_%h186745%_
                (fxxor (##symbol-hash _%key186739%_) _%seed186743%_))
               (_%size186748%_ (vector-length _%table186742%_))
               (_%entries186751%_ (##fxquotient _%size186748%_ '2))
               (_%start186754%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186745%_ _%entries186751%_)
                 '1)))
          (let _%loop186758%_ ((_%probe186761%_ _%start186754%_)
                               (_%i186763%_ '1)
                               (_%deleted186765%_ '#f))
            (let ((_%k186768%_ (vector-ref _%table186742%_ _%probe186761%_)))
              (if (eq? _%k186768%_ (macro-unused-obj))
                  _%default186740%_
                  (if (eq? _%k186768%_ (macro-deleted-obj))
                      (_%loop186758%_
                       (let ((_%next-probe186773%_
                              (fx+ _%start186754%_
                                   _%i186763%_
                                   (let ((_g188547_ _%i186763%_)
                                         (_g188548_ _%i186763%_))
                                     (let ((_g188549_
                                            (##fx*? _g188547_ _g188548_)))
                                       (if _g188549_
                                           _g188549_
                                           (fx* _g188547_ _g188548_)))))))
                         (fxmodulo _%next-probe186773%_ _%size186748%_))
                       (let ((_g188550_ _%i186763%_) (_g188551_ '1))
                         (let ((_g188552_ (##fx+? _g188550_ _g188551_)))
                           (if _g188552_ _g188552_ (fx+ _g188550_ _g188551_))))
                       (let ((_%$e186776%_ _%deleted186765%_))
                         (if _%$e186776%_ _%$e186776%_ _%probe186761%_)))
                      (if (eq? _%key186739%_ _%k186768%_)
                          (vector-ref
                           _%table186742%_
                           (let ((_g188553_ _%probe186761%_) (_g188554_ '1))
                             (let ((_g188555_ (##fx+? _g188553_ _g188554_)))
                               (if _g188555_
                                   _g188555_
                                   (fx+ _g188553_ _g188554_)))))
                          (_%loop186758%_
                           (let ((_%next-probe186781%_
                                  (fx+ _%start186754%_
                                       _%i186763%_
                                       (let ((_g188556_ _%i186763%_)
                                             (_g188557_ _%i186763%_))
                                         (let ((_g188558_
                                                (##fx*? _g188556_ _g188557_)))
                                           (if _g188558_
                                               _g188558_
                                               (fx* _g188556_ _g188557_)))))))
                             (fxmodulo _%next-probe186781%_ _%size186748%_))
                           (let ((_g188559_ _%i186763%_) (_g188560_ '1))
                             (let ((_g188561_ (##fx+? _g188559_ _g188560_)))
                               (if _g188561_
                                   _g188561_
                                   (fx+ _g188559_ _g188560_))))
                           _%deleted186765%_))))))))))
  (define symbolic-table-ref/lock
    (lambda (_%tab186709%_ _%key186710%_ _%default186711%_)
      (let ((_%lock186713%_ (&raw-table-lock _%tab186709%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186718%_ ((_%spin186721%_ '0))
            (if (##fx= (##vector-cas! _%lock186713%_ '0 '1 '0) '0)
                (##vector-set! _%lock186713%_ '1 (current-thread))
                (if (##fx< _%spin186721%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186718%_ (##fx+ _%spin186721%_ '1)))
                    (let ((_%owner186727%_ (##vector-ref _%lock186713%_ '1)))
                      (if (eq? _%owner186727%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186727%_)
                              (let () (##thread-yield!) (_%again186718%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186733%_
               (symbolic-table-ref
                _%tab186709%_
                _%key186710%_
                _%default186711%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186713%_ '1 '#f)
              (##vector-cas! _%lock186713%_ '0 '0 '1)))
          _%$r186733%_))))
  (define __symbolic-table-set!
    (lambda (_%tab186661%_ _%key186662%_ _%value186663%_)
      (let ((_%table186665%_ (&raw-table-table _%tab186661%_))
            (_%seed186666%_ (&raw-table-seed _%tab186661%_)))
        (let* ((_%h186668%_
                (fxxor (##symbol-hash _%key186662%_) _%seed186666%_))
               (_%size186671%_ (vector-length _%table186665%_))
               (_%entries186674%_ (##fxquotient _%size186671%_ '2))
               (_%start186677%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186668%_ _%entries186674%_)
                 '1)))
          (let _%loop186681%_ ((_%probe186684%_ _%start186677%_)
                               (_%i186686%_ '1)
                               (_%deleted186688%_ '#f))
            (let ((_%k186691%_ (vector-ref _%table186665%_ _%probe186684%_)))
              (if (eq? _%k186691%_ (macro-unused-obj))
                  (if _%deleted186688%_
                      (begin
                        (vector-set!
                         _%table186665%_
                         _%deleted186688%_
                         _%key186662%_)
                        (vector-set!
                         _%table186665%_
                         (fx+ _%deleted186688%_ '1)
                         _%value186663%_)
                        (&raw-table-count-set!
                         _%tab186661%_
                         (let ((_g188564_ (&raw-table-count _%tab186661%_))
                               (_g188565_ '1))
                           (let ((_g188566_ (##fx+? _g188564_ _g188565_)))
                             (if _g188566_
                                 _g188566_
                                 (fx+ _g188564_ _g188565_))))))
                      (begin
                        (vector-set!
                         _%table186665%_
                         _%probe186684%_
                         _%key186662%_)
                        (vector-set!
                         _%table186665%_
                         (let ((_g188567_ _%probe186684%_) (_g188568_ '1))
                           (let ((_g188569_ (##fx+? _g188567_ _g188568_)))
                             (if _g188569_
                                 _g188569_
                                 (fx+ _g188567_ _g188568_))))
                         _%value186663%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab186661%_
                           (let ((_g188571_ (&raw-table-free _%tab186661%_))
                                 (_g188572_ '1))
                             (let ((_g188573_ (##fx-? _g188571_ _g188572_)))
                               (if _g188573_
                                   _g188573_
                                   (fx- _g188571_ _g188572_)))))
                          (&raw-table-count-set!
                           _%tab186661%_
                           (let ((_g188575_ (&raw-table-count _%tab186661%_))
                                 (_g188576_ '1))
                             (let ((_g188577_ (##fx+? _g188575_ _g188576_)))
                               (if _g188577_
                                   _g188577_
                                   (fx+ _g188575_ _g188576_))))))))
                  (if (eq? _%k186691%_ (macro-deleted-obj))
                      (_%loop186681%_
                       (let ((_%next-probe186698%_
                              (fx+ _%start186677%_
                                   _%i186686%_
                                   (let ((_g188578_ _%i186686%_)
                                         (_g188579_ _%i186686%_))
                                     (let ((_g188580_
                                            (##fx*? _g188578_ _g188579_)))
                                       (if _g188580_
                                           _g188580_
                                           (fx* _g188578_ _g188579_)))))))
                         (fxmodulo _%next-probe186698%_ _%size186671%_))
                       (let ((_g188581_ _%i186686%_) (_g188582_ '1))
                         (let ((_g188583_ (##fx+? _g188581_ _g188582_)))
                           (if _g188583_ _g188583_ (fx+ _g188581_ _g188582_))))
                       (let ((_%$e186701%_ _%deleted186688%_))
                         (if _%$e186701%_ _%$e186701%_ _%probe186684%_)))
                      (if (eq? _%key186662%_ _%k186691%_)
                          (let ()
                            (vector-set!
                             _%table186665%_
                             _%probe186684%_
                             _%key186662%_)
                            (vector-set!
                             _%table186665%_
                             (let ((_g188584_ _%probe186684%_) (_g188585_ '1))
                               (let ((_g188586_ (##fx+? _g188584_ _g188585_)))
                                 (if _g188586_
                                     _g188586_
                                     (fx+ _g188584_ _g188585_))))
                             _%value186663%_))
                          (_%loop186681%_
                           (let ((_%next-probe186706%_
                                  (fx+ _%start186677%_
                                       _%i186686%_
                                       (let ((_g188587_ _%i186686%_)
                                             (_g188588_ _%i186686%_))
                                         (let ((_g188589_
                                                (##fx*? _g188587_ _g188588_)))
                                           (if _g188589_
                                               _g188589_
                                               (fx* _g188587_ _g188588_)))))))
                             (fxmodulo _%next-probe186706%_ _%size186671%_))
                           (let ((_g188590_ _%i186686%_) (_g188591_ '1))
                             (let ((_g188592_ (##fx+? _g188590_ _g188591_)))
                               (if _g188592_
                                   _g188592_
                                   (fx+ _g188590_ _g188591_))))
                           _%deleted186688%_))))))))))
  (define symbolic-table-set!
    (lambda (_%tab186657%_ _%key186658%_ _%value186659%_)
      (if (##fx< (&raw-table-free _%tab186657%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab186657%_))
                  '4))
          (__raw-table-rehash! _%tab186657%_)
          '#!void)
      (__symbolic-table-set! _%tab186657%_ _%key186658%_ _%value186659%_)))
  (define symbolic-table-set!/lock
    (lambda (_%tab186627%_ _%key186628%_ _%value186629%_)
      (let ((_%lock186632%_ (&raw-table-lock _%tab186627%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186637%_ ((_%spin186640%_ '0))
            (if (##fx= (##vector-cas! _%lock186632%_ '0 '1 '0) '0)
                (##vector-set! _%lock186632%_ '1 (current-thread))
                (if (##fx< _%spin186640%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186637%_ (##fx+ _%spin186640%_ '1)))
                    (let ((_%owner186646%_ (##vector-ref _%lock186632%_ '1)))
                      (if (eq? _%owner186646%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186646%_)
                              (let () (##thread-yield!) (_%again186637%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186652%_
               (symbolic-table-set!
                _%tab186627%_
                _%key186628%_
                _%value186629%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186632%_ '1 '#f)
              (##vector-cas! _%lock186632%_ '0 '0 '1)))
          _%$r186652%_))))
  (define __symbolic-table-update!
    (lambda (_%tab186568%_
             _%key186569%_
             _%symbolic-table-update!186570%_
             _%default186571%_)
      (let ((_%table186573%_ (&raw-table-table _%tab186568%_))
            (_%seed186574%_ (&raw-table-seed _%tab186568%_)))
        (let* ((_%h186576%_
                (fxxor (##symbol-hash _%key186569%_) _%seed186574%_))
               (_%size186579%_ (vector-length _%table186573%_))
               (_%entries186582%_ (##fxquotient _%size186579%_ '2))
               (_%start186585%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186576%_ _%entries186582%_)
                 '1)))
          (let _%loop186589%_ ((_%probe186592%_ _%start186585%_)
                               (_%i186594%_ '1)
                               (_%deleted186596%_ '#f))
            (let ((_%k186599%_ (vector-ref _%table186573%_ _%probe186592%_)))
              (if (eq? _%k186599%_ (macro-unused-obj))
                  (let ((_%value186606%_
                         (_%symbolic-table-update!186570%_ _%default186571%_))
                        (_%slot186608%_
                         (let ((_%$e186603%_ _%deleted186596%_))
                           (if _%$e186603%_ _%$e186603%_ _%probe186592%_))))
                    (vector-set! _%table186573%_ _%slot186608%_ _%key186569%_)
                    (vector-set!
                     _%table186573%_
                     (fx+ _%slot186608%_ '1)
                     _%value186606%_)
                    (if _%deleted186596%_
                        (&raw-table-count-set!
                         _%tab186568%_
                         (let ((_g188596_ (&raw-table-count _%tab186568%_))
                               (_g188597_ '1))
                           (let ((_g188598_ (##fx+? _g188596_ _g188597_)))
                             (if _g188598_
                                 _g188598_
                                 (fx+ _g188596_ _g188597_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab186568%_
                           (let ((_g188600_ (&raw-table-free _%tab186568%_))
                                 (_g188601_ '1))
                             (let ((_g188602_ (##fx-? _g188600_ _g188601_)))
                               (if _g188602_
                                   _g188602_
                                   (fx- _g188600_ _g188601_)))))
                          (&raw-table-count-set!
                           _%tab186568%_
                           (let ((_g188604_ (&raw-table-count _%tab186568%_))
                                 (_g188605_ '1))
                             (let ((_g188606_ (##fx+? _g188604_ _g188605_)))
                               (if _g188606_
                                   _g188606_
                                   (fx+ _g188604_ _g188605_))))))))
                  (if (eq? _%k186599%_ (macro-deleted-obj))
                      (_%loop186589%_
                       (let ((_%next-probe186614%_
                              (fx+ _%start186585%_
                                   _%i186594%_
                                   (let ((_g188607_ _%i186594%_)
                                         (_g188608_ _%i186594%_))
                                     (let ((_g188609_
                                            (##fx*? _g188607_ _g188608_)))
                                       (if _g188609_
                                           _g188609_
                                           (fx* _g188607_ _g188608_)))))))
                         (fxmodulo _%next-probe186614%_ _%size186579%_))
                       (let ((_g188610_ _%i186594%_) (_g188611_ '1))
                         (let ((_g188612_ (##fx+? _g188610_ _g188611_)))
                           (if _g188612_ _g188612_ (fx+ _g188610_ _g188611_))))
                       (let ((_%$e186617%_ _%deleted186596%_))
                         (if _%$e186617%_ _%$e186617%_ _%probe186592%_)))
                      (if (eq? _%key186569%_ _%k186599%_)
                          (let ((_%value186621%_
                                 (_%symbolic-table-update!186570%_
                                  (vector-ref
                                   _%table186573%_
                                   (let ((_g188613_ _%probe186592%_)
                                         (_g188614_ '1))
                                     (let ((_g188615_
                                            (##fx+? _g188613_ _g188614_)))
                                       (if _g188615_
                                           _g188615_
                                           (fx+ _g188613_ _g188614_))))))))
                            (vector-set!
                             _%table186573%_
                             _%probe186592%_
                             _%key186569%_)
                            (vector-set!
                             _%table186573%_
                             (let ((_g188616_ _%probe186592%_) (_g188617_ '1))
                               (let ((_g188618_ (##fx+? _g188616_ _g188617_)))
                                 (if _g188618_
                                     _g188618_
                                     (fx+ _g188616_ _g188617_))))
                             _%value186621%_))
                          (_%loop186589%_
                           (let ((_%next-probe186624%_
                                  (fx+ _%start186585%_
                                       _%i186594%_
                                       (let ((_g188619_ _%i186594%_)
                                             (_g188620_ _%i186594%_))
                                         (let ((_g188621_
                                                (##fx*? _g188619_ _g188620_)))
                                           (if _g188621_
                                               _g188621_
                                               (fx* _g188619_ _g188620_)))))))
                             (fxmodulo _%next-probe186624%_ _%size186579%_))
                           (let ((_g188622_ _%i186594%_) (_g188623_ '1))
                             (let ((_g188624_ (##fx+? _g188622_ _g188623_)))
                               (if _g188624_
                                   _g188624_
                                   (fx+ _g188622_ _g188623_))))
                           _%deleted186596%_))))))))))
  (define symbolic-table-update!
    (lambda (_%tab186563%_
             _%key186564%_
             _%symbolic-table-update!186565%_
             _%default186566%_)
      (if (##fx< (&raw-table-free _%tab186563%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab186563%_))
                  '4))
          (__raw-table-rehash! _%tab186563%_)
          '#!void)
      (__symbolic-table-update!
       _%tab186563%_
       _%key186564%_
       _%symbolic-table-update!186565%_
       _%default186566%_)))
  (define symbolic-table-update!/lock
    (lambda (_%tab186532%_
             _%key186533%_
             _%symbolic-table-update!186534%_
             _%default186535%_)
      (let ((_%lock186538%_ (&raw-table-lock _%tab186532%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186543%_ ((_%spin186546%_ '0))
            (if (##fx= (##vector-cas! _%lock186538%_ '0 '1 '0) '0)
                (##vector-set! _%lock186538%_ '1 (current-thread))
                (if (##fx< _%spin186546%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186543%_ (##fx+ _%spin186546%_ '1)))
                    (let ((_%owner186552%_ (##vector-ref _%lock186538%_ '1)))
                      (if (eq? _%owner186552%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186552%_)
                              (let () (##thread-yield!) (_%again186543%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186558%_
               (_%symbolic-table-update!186534%_
                _%tab186532%_
                _%key186533%_
                _%symbolic-table-update!186534%_
                _%default186535%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186538%_ '1 '#f)
              (##vector-cas! _%lock186538%_ '0 '0 '1)))
          _%$r186558%_))))
  (define symbolic-table-delete!
    (lambda (_%tab186489%_ _%key186490%_)
      (let ((_%table186492%_ (&raw-table-table _%tab186489%_))
            (_%seed186494%_ (&raw-table-seed _%tab186489%_)))
        (let* ((_%h186497%_
                (fxxor (##symbol-hash _%key186490%_) _%seed186494%_))
               (_%size186500%_ (vector-length _%table186492%_))
               (_%entries186503%_ (##fxquotient _%size186500%_ '2))
               (_%start186506%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186497%_ _%entries186503%_)
                 '1)))
          (let _%loop186510%_ ((_%probe186513%_ _%start186506%_)
                               (_%i186515%_ '1))
            (let ((_%k186518%_ (vector-ref _%table186492%_ _%probe186513%_)))
              (if (eq? _%k186518%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k186518%_ (macro-deleted-obj))
                      (_%loop186510%_
                       (let ((_%next-probe186523%_
                              (fx+ _%start186506%_
                                   _%i186515%_
                                   (let ((_g188627_ _%i186515%_)
                                         (_g188628_ _%i186515%_))
                                     (let ((_g188629_
                                            (##fx*? _g188627_ _g188628_)))
                                       (if _g188629_
                                           _g188629_
                                           (fx* _g188627_ _g188628_)))))))
                         (fxmodulo _%next-probe186523%_ _%size186500%_))
                       (let ((_g188630_ _%i186515%_) (_g188631_ '1))
                         (let ((_g188632_ (##fx+? _g188630_ _g188631_)))
                           (if _g188632_
                               _g188632_
                               (fx+ _g188630_ _g188631_)))))
                      (if (eq? _%key186490%_ _%k186518%_)
                          (let ()
                            (vector-set!
                             _%table186492%_
                             _%probe186513%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table186492%_
                             (let ((_g188633_ _%probe186513%_) (_g188634_ '1))
                               (let ((_g188635_ (##fx+? _g188633_ _g188634_)))
                                 (if _g188635_
                                     _g188635_
                                     (fx+ _g188633_ _g188634_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab186489%_
                             (let ((_g188637_ (&raw-table-count _%tab186489%_))
                                   (_g188638_ '1))
                               (let ((_g188639_ (##fx-? _g188637_ _g188638_)))
                                 (if _g188639_
                                     _g188639_
                                     (fx- _g188637_ _g188638_))))))
                          (_%loop186510%_
                           (let ((_%next-probe186529%_
                                  (fx+ _%start186506%_
                                       _%i186515%_
                                       (let ((_g188640_ _%i186515%_)
                                             (_g188641_ _%i186515%_))
                                         (let ((_g188642_
                                                (##fx*? _g188640_ _g188641_)))
                                           (if _g188642_
                                               _g188642_
                                               (fx* _g188640_ _g188641_)))))))
                             (fxmodulo _%next-probe186529%_ _%size186500%_))
                           (let ((_g188643_ _%i186515%_) (_g188644_ '1))
                             (let ((_g188645_ (##fx+? _g188643_ _g188644_)))
                               (if _g188645_
                                   _g188645_
                                   (fx+ _g188643_ _g188644_))))))))))))))
  (define symbolic-table-delete!/lock
    (lambda (_%tab186459%_ _%key186461%_)
      (let ((_%lock186464%_ (&raw-table-lock _%tab186459%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186469%_ ((_%spin186472%_ '0))
            (if (##fx= (##vector-cas! _%lock186464%_ '0 '1 '0) '0)
                (##vector-set! _%lock186464%_ '1 (current-thread))
                (if (##fx< _%spin186472%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186469%_ (##fx+ _%spin186472%_ '1)))
                    (let ((_%owner186478%_ (##vector-ref _%lock186464%_ '1)))
                      (if (eq? _%owner186478%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186478%_)
                              (let () (##thread-yield!) (_%again186469%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186484%_
               (symbolic-table-delete! _%tab186459%_ _%key186461%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186464%_ '1 '#f)
              (##vector-cas! _%lock186464%_ '0 '0 '1)))
          _%$r186484%_))))
  (define make-string-table__%
    (lambda (_%size-hint186441%_ _%seed186442%_)
      (make-raw-table__1
       _%size-hint186441%_
       string-hash
       ##string=?
       _%seed186442%_)))
  (define make-string-table__0
    (lambda ()
      (let* ((_%size-hint186448%_ '#f) (_%seed186450%_ '0))
        (make-string-table__% _%size-hint186448%_ _%seed186450%_))))
  (define make-string-table__1
    (lambda (_%size-hint186452%_)
      (let ((_%seed186454%_ '0))
        (make-string-table__% _%size-hint186452%_ _%seed186454%_))))
  (define make-string-table
    (lambda (#!optional
             (_g188869_ '#!missing-argument)
             (_g188870_ '#!missing-argument))
      (cond ((##eq? _g188869_ '#!missing-argument) (make-string-table__0))
            ((##eq? _g188870_ '#!missing-argument)
             (make-string-table__1 _g188869_))
            (else (make-string-table__% _g188869_ _g188870_)))))
  (define make-string-table/lock__%
    (lambda (_%size-hint186421%_ _%seed186423%_)
      (make-raw-table/lock__%
       _%size-hint186421%_
       string-hash
       ##string=?
       _%seed186423%_)))
  (define make-string-table/lock__0
    (lambda ()
      (let* ((_%size-hint186429%_ '#f) (_%seed186431%_ '0))
        (make-string-table/lock__% _%size-hint186429%_ _%seed186431%_))))
  (define make-string-table/lock__1
    (lambda (_%size-hint186433%_)
      (let ((_%seed186435%_ '0))
        (make-string-table/lock__% _%size-hint186433%_ _%seed186435%_))))
  (define make-string-table/lock
    (lambda (#!optional
             (_g188871_ '#!missing-argument)
             (_g188872_ '#!missing-argument))
      (cond ((##eq? _g188871_ '#!missing-argument) (make-string-table/lock__0))
            ((##eq? _g188872_ '#!missing-argument)
             (make-string-table/lock__1 _g188871_))
            (else (make-string-table/lock__% _g188871_ _g188872_)))))
  (define string-table-ref
    (lambda (_%tab186374%_ _%key186375%_ _%default186376%_)
      (let ((_%table186378%_ (&raw-table-table _%tab186374%_))
            (_%seed186379%_ (&raw-table-seed _%tab186374%_)))
        (let* ((_%h186381%_
                (fxxor (##string=?-hash _%key186375%_) _%seed186379%_))
               (_%size186384%_ (vector-length _%table186378%_))
               (_%entries186387%_ (##fxquotient _%size186384%_ '2))
               (_%start186390%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186381%_ _%entries186387%_)
                 '1)))
          (let _%loop186394%_ ((_%probe186397%_ _%start186390%_)
                               (_%i186399%_ '1)
                               (_%deleted186401%_ '#f))
            (let ((_%k186404%_ (vector-ref _%table186378%_ _%probe186397%_)))
              (if (eq? _%k186404%_ (macro-unused-obj))
                  _%default186376%_
                  (if (eq? _%k186404%_ (macro-deleted-obj))
                      (_%loop186394%_
                       (let ((_%next-probe186409%_
                              (fx+ _%start186390%_
                                   _%i186399%_
                                   (let ((_g188647_ _%i186399%_)
                                         (_g188648_ _%i186399%_))
                                     (let ((_g188649_
                                            (##fx*? _g188647_ _g188648_)))
                                       (if _g188649_
                                           _g188649_
                                           (fx* _g188647_ _g188648_)))))))
                         (fxmodulo _%next-probe186409%_ _%size186384%_))
                       (let ((_g188650_ _%i186399%_) (_g188651_ '1))
                         (let ((_g188652_ (##fx+? _g188650_ _g188651_)))
                           (if _g188652_ _g188652_ (fx+ _g188650_ _g188651_))))
                       (let ((_%$e186412%_ _%deleted186401%_))
                         (if _%$e186412%_ _%$e186412%_ _%probe186397%_)))
                      (if (##string=? _%key186375%_ _%k186404%_)
                          (vector-ref
                           _%table186378%_
                           (let ((_g188653_ _%probe186397%_) (_g188654_ '1))
                             (let ((_g188655_ (##fx+? _g188653_ _g188654_)))
                               (if _g188655_
                                   _g188655_
                                   (fx+ _g188653_ _g188654_)))))
                          (_%loop186394%_
                           (let ((_%next-probe186417%_
                                  (fx+ _%start186390%_
                                       _%i186399%_
                                       (let ((_g188656_ _%i186399%_)
                                             (_g188657_ _%i186399%_))
                                         (let ((_g188658_
                                                (##fx*? _g188656_ _g188657_)))
                                           (if _g188658_
                                               _g188658_
                                               (fx* _g188656_ _g188657_)))))))
                             (fxmodulo _%next-probe186417%_ _%size186384%_))
                           (let ((_g188659_ _%i186399%_) (_g188660_ '1))
                             (let ((_g188661_ (##fx+? _g188659_ _g188660_)))
                               (if _g188661_
                                   _g188661_
                                   (fx+ _g188659_ _g188660_))))
                           _%deleted186401%_))))))))))
  (define string-table-ref/lock
    (lambda (_%tab186345%_ _%key186346%_ _%default186347%_)
      (let ((_%lock186349%_ (&raw-table-lock _%tab186345%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186354%_ ((_%spin186357%_ '0))
            (if (##fx= (##vector-cas! _%lock186349%_ '0 '1 '0) '0)
                (##vector-set! _%lock186349%_ '1 (current-thread))
                (if (##fx< _%spin186357%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186354%_ (##fx+ _%spin186357%_ '1)))
                    (let ((_%owner186363%_ (##vector-ref _%lock186349%_ '1)))
                      (if (eq? _%owner186363%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186363%_)
                              (let () (##thread-yield!) (_%again186354%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186369%_
               (string-table-ref
                _%tab186345%_
                _%key186346%_
                _%default186347%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186349%_ '1 '#f)
              (##vector-cas! _%lock186349%_ '0 '0 '1)))
          _%$r186369%_))))
  (define __string-table-set!
    (lambda (_%tab186297%_ _%key186298%_ _%value186299%_)
      (let ((_%table186301%_ (&raw-table-table _%tab186297%_))
            (_%seed186302%_ (&raw-table-seed _%tab186297%_)))
        (let* ((_%h186304%_
                (fxxor (##string=?-hash _%key186298%_) _%seed186302%_))
               (_%size186307%_ (vector-length _%table186301%_))
               (_%entries186310%_ (##fxquotient _%size186307%_ '2))
               (_%start186313%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186304%_ _%entries186310%_)
                 '1)))
          (let _%loop186317%_ ((_%probe186320%_ _%start186313%_)
                               (_%i186322%_ '1)
                               (_%deleted186324%_ '#f))
            (let ((_%k186327%_ (vector-ref _%table186301%_ _%probe186320%_)))
              (if (eq? _%k186327%_ (macro-unused-obj))
                  (if _%deleted186324%_
                      (begin
                        (vector-set!
                         _%table186301%_
                         _%deleted186324%_
                         _%key186298%_)
                        (vector-set!
                         _%table186301%_
                         (fx+ _%deleted186324%_ '1)
                         _%value186299%_)
                        (&raw-table-count-set!
                         _%tab186297%_
                         (let ((_g188664_ (&raw-table-count _%tab186297%_))
                               (_g188665_ '1))
                           (let ((_g188666_ (##fx+? _g188664_ _g188665_)))
                             (if _g188666_
                                 _g188666_
                                 (fx+ _g188664_ _g188665_))))))
                      (begin
                        (vector-set!
                         _%table186301%_
                         _%probe186320%_
                         _%key186298%_)
                        (vector-set!
                         _%table186301%_
                         (let ((_g188667_ _%probe186320%_) (_g188668_ '1))
                           (let ((_g188669_ (##fx+? _g188667_ _g188668_)))
                             (if _g188669_
                                 _g188669_
                                 (fx+ _g188667_ _g188668_))))
                         _%value186299%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab186297%_
                           (let ((_g188671_ (&raw-table-free _%tab186297%_))
                                 (_g188672_ '1))
                             (let ((_g188673_ (##fx-? _g188671_ _g188672_)))
                               (if _g188673_
                                   _g188673_
                                   (fx- _g188671_ _g188672_)))))
                          (&raw-table-count-set!
                           _%tab186297%_
                           (let ((_g188675_ (&raw-table-count _%tab186297%_))
                                 (_g188676_ '1))
                             (let ((_g188677_ (##fx+? _g188675_ _g188676_)))
                               (if _g188677_
                                   _g188677_
                                   (fx+ _g188675_ _g188676_))))))))
                  (if (eq? _%k186327%_ (macro-deleted-obj))
                      (_%loop186317%_
                       (let ((_%next-probe186334%_
                              (fx+ _%start186313%_
                                   _%i186322%_
                                   (let ((_g188678_ _%i186322%_)
                                         (_g188679_ _%i186322%_))
                                     (let ((_g188680_
                                            (##fx*? _g188678_ _g188679_)))
                                       (if _g188680_
                                           _g188680_
                                           (fx* _g188678_ _g188679_)))))))
                         (fxmodulo _%next-probe186334%_ _%size186307%_))
                       (let ((_g188681_ _%i186322%_) (_g188682_ '1))
                         (let ((_g188683_ (##fx+? _g188681_ _g188682_)))
                           (if _g188683_ _g188683_ (fx+ _g188681_ _g188682_))))
                       (let ((_%$e186337%_ _%deleted186324%_))
                         (if _%$e186337%_ _%$e186337%_ _%probe186320%_)))
                      (if (##string=? _%key186298%_ _%k186327%_)
                          (let ()
                            (vector-set!
                             _%table186301%_
                             _%probe186320%_
                             _%key186298%_)
                            (vector-set!
                             _%table186301%_
                             (let ((_g188684_ _%probe186320%_) (_g188685_ '1))
                               (let ((_g188686_ (##fx+? _g188684_ _g188685_)))
                                 (if _g188686_
                                     _g188686_
                                     (fx+ _g188684_ _g188685_))))
                             _%value186299%_))
                          (_%loop186317%_
                           (let ((_%next-probe186342%_
                                  (fx+ _%start186313%_
                                       _%i186322%_
                                       (let ((_g188687_ _%i186322%_)
                                             (_g188688_ _%i186322%_))
                                         (let ((_g188689_
                                                (##fx*? _g188687_ _g188688_)))
                                           (if _g188689_
                                               _g188689_
                                               (fx* _g188687_ _g188688_)))))))
                             (fxmodulo _%next-probe186342%_ _%size186307%_))
                           (let ((_g188690_ _%i186322%_) (_g188691_ '1))
                             (let ((_g188692_ (##fx+? _g188690_ _g188691_)))
                               (if _g188692_
                                   _g188692_
                                   (fx+ _g188690_ _g188691_))))
                           _%deleted186324%_))))))))))
  (define string-table-set!
    (lambda (_%tab186293%_ _%key186294%_ _%value186295%_)
      (if (##fx< (&raw-table-free _%tab186293%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab186293%_))
                  '4))
          (__raw-table-rehash! _%tab186293%_)
          '#!void)
      (__string-table-set! _%tab186293%_ _%key186294%_ _%value186295%_)))
  (define string-table-set!/lock
    (lambda (_%tab186263%_ _%key186264%_ _%value186265%_)
      (let ((_%lock186268%_ (&raw-table-lock _%tab186263%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186273%_ ((_%spin186276%_ '0))
            (if (##fx= (##vector-cas! _%lock186268%_ '0 '1 '0) '0)
                (##vector-set! _%lock186268%_ '1 (current-thread))
                (if (##fx< _%spin186276%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186273%_ (##fx+ _%spin186276%_ '1)))
                    (let ((_%owner186282%_ (##vector-ref _%lock186268%_ '1)))
                      (if (eq? _%owner186282%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186282%_)
                              (let () (##thread-yield!) (_%again186273%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186288%_
               (string-table-set!
                _%tab186263%_
                _%key186264%_
                _%value186265%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186268%_ '1 '#f)
              (##vector-cas! _%lock186268%_ '0 '0 '1)))
          _%$r186288%_))))
  (define __string-table-update!
    (lambda (_%tab186204%_
             _%key186205%_
             _%string-table-update!186206%_
             _%default186207%_)
      (let ((_%table186209%_ (&raw-table-table _%tab186204%_))
            (_%seed186210%_ (&raw-table-seed _%tab186204%_)))
        (let* ((_%h186212%_
                (fxxor (##string=?-hash _%key186205%_) _%seed186210%_))
               (_%size186215%_ (vector-length _%table186209%_))
               (_%entries186218%_ (##fxquotient _%size186215%_ '2))
               (_%start186221%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186212%_ _%entries186218%_)
                 '1)))
          (let _%loop186225%_ ((_%probe186228%_ _%start186221%_)
                               (_%i186230%_ '1)
                               (_%deleted186232%_ '#f))
            (let ((_%k186235%_ (vector-ref _%table186209%_ _%probe186228%_)))
              (if (eq? _%k186235%_ (macro-unused-obj))
                  (let ((_%value186242%_
                         (_%string-table-update!186206%_ _%default186207%_))
                        (_%slot186244%_
                         (let ((_%$e186239%_ _%deleted186232%_))
                           (if _%$e186239%_ _%$e186239%_ _%probe186228%_))))
                    (vector-set! _%table186209%_ _%slot186244%_ _%key186205%_)
                    (vector-set!
                     _%table186209%_
                     (fx+ _%slot186244%_ '1)
                     _%value186242%_)
                    (if _%deleted186232%_
                        (&raw-table-count-set!
                         _%tab186204%_
                         (let ((_g188696_ (&raw-table-count _%tab186204%_))
                               (_g188697_ '1))
                           (let ((_g188698_ (##fx+? _g188696_ _g188697_)))
                             (if _g188698_
                                 _g188698_
                                 (fx+ _g188696_ _g188697_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab186204%_
                           (let ((_g188700_ (&raw-table-free _%tab186204%_))
                                 (_g188701_ '1))
                             (let ((_g188702_ (##fx-? _g188700_ _g188701_)))
                               (if _g188702_
                                   _g188702_
                                   (fx- _g188700_ _g188701_)))))
                          (&raw-table-count-set!
                           _%tab186204%_
                           (let ((_g188704_ (&raw-table-count _%tab186204%_))
                                 (_g188705_ '1))
                             (let ((_g188706_ (##fx+? _g188704_ _g188705_)))
                               (if _g188706_
                                   _g188706_
                                   (fx+ _g188704_ _g188705_))))))))
                  (if (eq? _%k186235%_ (macro-deleted-obj))
                      (_%loop186225%_
                       (let ((_%next-probe186250%_
                              (fx+ _%start186221%_
                                   _%i186230%_
                                   (let ((_g188707_ _%i186230%_)
                                         (_g188708_ _%i186230%_))
                                     (let ((_g188709_
                                            (##fx*? _g188707_ _g188708_)))
                                       (if _g188709_
                                           _g188709_
                                           (fx* _g188707_ _g188708_)))))))
                         (fxmodulo _%next-probe186250%_ _%size186215%_))
                       (let ((_g188710_ _%i186230%_) (_g188711_ '1))
                         (let ((_g188712_ (##fx+? _g188710_ _g188711_)))
                           (if _g188712_ _g188712_ (fx+ _g188710_ _g188711_))))
                       (let ((_%$e186253%_ _%deleted186232%_))
                         (if _%$e186253%_ _%$e186253%_ _%probe186228%_)))
                      (if (##string=? _%key186205%_ _%k186235%_)
                          (let ((_%value186257%_
                                 (_%string-table-update!186206%_
                                  (vector-ref
                                   _%table186209%_
                                   (let ((_g188713_ _%probe186228%_)
                                         (_g188714_ '1))
                                     (let ((_g188715_
                                            (##fx+? _g188713_ _g188714_)))
                                       (if _g188715_
                                           _g188715_
                                           (fx+ _g188713_ _g188714_))))))))
                            (vector-set!
                             _%table186209%_
                             _%probe186228%_
                             _%key186205%_)
                            (vector-set!
                             _%table186209%_
                             (let ((_g188716_ _%probe186228%_) (_g188717_ '1))
                               (let ((_g188718_ (##fx+? _g188716_ _g188717_)))
                                 (if _g188718_
                                     _g188718_
                                     (fx+ _g188716_ _g188717_))))
                             _%value186257%_))
                          (_%loop186225%_
                           (let ((_%next-probe186260%_
                                  (fx+ _%start186221%_
                                       _%i186230%_
                                       (let ((_g188719_ _%i186230%_)
                                             (_g188720_ _%i186230%_))
                                         (let ((_g188721_
                                                (##fx*? _g188719_ _g188720_)))
                                           (if _g188721_
                                               _g188721_
                                               (fx* _g188719_ _g188720_)))))))
                             (fxmodulo _%next-probe186260%_ _%size186215%_))
                           (let ((_g188722_ _%i186230%_) (_g188723_ '1))
                             (let ((_g188724_ (##fx+? _g188722_ _g188723_)))
                               (if _g188724_
                                   _g188724_
                                   (fx+ _g188722_ _g188723_))))
                           _%deleted186232%_))))))))))
  (define string-table-update!
    (lambda (_%tab186199%_
             _%key186200%_
             _%string-table-update!186201%_
             _%default186202%_)
      (if (##fx< (&raw-table-free _%tab186199%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab186199%_))
                  '4))
          (__raw-table-rehash! _%tab186199%_)
          '#!void)
      (__string-table-update!
       _%tab186199%_
       _%key186200%_
       _%string-table-update!186201%_
       _%default186202%_)))
  (define string-table-update!/lock
    (lambda (_%tab186168%_
             _%key186169%_
             _%string-table-update!186170%_
             _%default186171%_)
      (let ((_%lock186174%_ (&raw-table-lock _%tab186168%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186179%_ ((_%spin186182%_ '0))
            (if (##fx= (##vector-cas! _%lock186174%_ '0 '1 '0) '0)
                (##vector-set! _%lock186174%_ '1 (current-thread))
                (if (##fx< _%spin186182%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186179%_ (##fx+ _%spin186182%_ '1)))
                    (let ((_%owner186188%_ (##vector-ref _%lock186174%_ '1)))
                      (if (eq? _%owner186188%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186188%_)
                              (let () (##thread-yield!) (_%again186179%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186194%_
               (_%string-table-update!186170%_
                _%tab186168%_
                _%key186169%_
                _%string-table-update!186170%_
                _%default186171%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186174%_ '1 '#f)
              (##vector-cas! _%lock186174%_ '0 '0 '1)))
          _%$r186194%_))))
  (define string-table-delete!
    (lambda (_%tab186125%_ _%key186126%_)
      (let ((_%table186128%_ (&raw-table-table _%tab186125%_))
            (_%seed186130%_ (&raw-table-seed _%tab186125%_)))
        (let* ((_%h186133%_
                (fxxor (##string=?-hash _%key186126%_) _%seed186130%_))
               (_%size186136%_ (vector-length _%table186128%_))
               (_%entries186139%_ (##fxquotient _%size186136%_ '2))
               (_%start186142%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186133%_ _%entries186139%_)
                 '1)))
          (let _%loop186146%_ ((_%probe186149%_ _%start186142%_)
                               (_%i186151%_ '1))
            (let ((_%k186154%_ (vector-ref _%table186128%_ _%probe186149%_)))
              (if (eq? _%k186154%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k186154%_ (macro-deleted-obj))
                      (_%loop186146%_
                       (let ((_%next-probe186159%_
                              (fx+ _%start186142%_
                                   _%i186151%_
                                   (let ((_g188727_ _%i186151%_)
                                         (_g188728_ _%i186151%_))
                                     (let ((_g188729_
                                            (##fx*? _g188727_ _g188728_)))
                                       (if _g188729_
                                           _g188729_
                                           (fx* _g188727_ _g188728_)))))))
                         (fxmodulo _%next-probe186159%_ _%size186136%_))
                       (let ((_g188730_ _%i186151%_) (_g188731_ '1))
                         (let ((_g188732_ (##fx+? _g188730_ _g188731_)))
                           (if _g188732_
                               _g188732_
                               (fx+ _g188730_ _g188731_)))))
                      (if (##string=? _%key186126%_ _%k186154%_)
                          (let ()
                            (vector-set!
                             _%table186128%_
                             _%probe186149%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table186128%_
                             (let ((_g188733_ _%probe186149%_) (_g188734_ '1))
                               (let ((_g188735_ (##fx+? _g188733_ _g188734_)))
                                 (if _g188735_
                                     _g188735_
                                     (fx+ _g188733_ _g188734_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab186125%_
                             (let ((_g188737_ (&raw-table-count _%tab186125%_))
                                   (_g188738_ '1))
                               (let ((_g188739_ (##fx-? _g188737_ _g188738_)))
                                 (if _g188739_
                                     _g188739_
                                     (fx- _g188737_ _g188738_))))))
                          (_%loop186146%_
                           (let ((_%next-probe186165%_
                                  (fx+ _%start186142%_
                                       _%i186151%_
                                       (let ((_g188740_ _%i186151%_)
                                             (_g188741_ _%i186151%_))
                                         (let ((_g188742_
                                                (##fx*? _g188740_ _g188741_)))
                                           (if _g188742_
                                               _g188742_
                                               (fx* _g188740_ _g188741_)))))))
                             (fxmodulo _%next-probe186165%_ _%size186136%_))
                           (let ((_g188743_ _%i186151%_) (_g188744_ '1))
                             (let ((_g188745_ (##fx+? _g188743_ _g188744_)))
                               (if _g188745_
                                   _g188745_
                                   (fx+ _g188743_ _g188744_))))))))))))))
  (define string-table-delete!/lock
    (lambda (_%tab186095%_ _%key186097%_)
      (let ((_%lock186100%_ (&raw-table-lock _%tab186095%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again186105%_ ((_%spin186108%_ '0))
            (if (##fx= (##vector-cas! _%lock186100%_ '0 '1 '0) '0)
                (##vector-set! _%lock186100%_ '1 (current-thread))
                (if (##fx< _%spin186108%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again186105%_ (##fx+ _%spin186108%_ '1)))
                    (let ((_%owner186114%_ (##vector-ref _%lock186100%_ '1)))
                      (if (eq? _%owner186114%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner186114%_)
                              (let () (##thread-yield!) (_%again186105%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186120%_
               (string-table-delete! _%tab186095%_ _%key186097%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock186100%_ '1 '#f)
              (##vector-cas! _%lock186100%_ '0 '0 '1)))
          _%$r186120%_))))
  (define make-immediate-table__%
    (lambda (_%size-hint186077%_ _%seed186078%_)
      (make-raw-table__1
       _%size-hint186077%_
       immediate-hash
       eq?
       _%seed186078%_)))
  (define make-immediate-table__0
    (lambda ()
      (let* ((_%size-hint186084%_ '#f) (_%seed186086%_ '0))
        (make-immediate-table__% _%size-hint186084%_ _%seed186086%_))))
  (define make-immediate-table__1
    (lambda (_%size-hint186088%_)
      (let ((_%seed186090%_ '0))
        (make-immediate-table__% _%size-hint186088%_ _%seed186090%_))))
  (define make-immediate-table
    (lambda (#!optional
             (_g188873_ '#!missing-argument)
             (_g188874_ '#!missing-argument))
      (cond ((##eq? _g188873_ '#!missing-argument) (make-immediate-table__0))
            ((##eq? _g188874_ '#!missing-argument)
             (make-immediate-table__1 _g188873_))
            (else (make-immediate-table__% _g188873_ _g188874_)))))
  (define make-immediate-table/lock__%
    (lambda (_%size-hint186057%_ _%seed186059%_)
      (make-raw-table/lock__%
       _%size-hint186057%_
       immediate-hash
       eq?
       _%seed186059%_)))
  (define make-immediate-table/lock__0
    (lambda ()
      (let* ((_%size-hint186065%_ '#f) (_%seed186067%_ '0))
        (make-immediate-table/lock__% _%size-hint186065%_ _%seed186067%_))))
  (define make-immediate-table/lock__1
    (lambda (_%size-hint186069%_)
      (let ((_%seed186071%_ '0))
        (make-immediate-table/lock__% _%size-hint186069%_ _%seed186071%_))))
  (define make-immediate-table/lock
    (lambda (#!optional
             (_g188875_ '#!missing-argument)
             (_g188876_ '#!missing-argument))
      (cond ((##eq? _g188875_ '#!missing-argument)
             (make-immediate-table/lock__0))
            ((##eq? _g188876_ '#!missing-argument)
             (make-immediate-table/lock__1 _g188875_))
            (else (make-immediate-table/lock__% _g188875_ _g188876_)))))
  (define immediate-table-ref
    (lambda (_%tab186010%_ _%key186011%_ _%default186012%_)
      (let ((_%table186014%_ (&raw-table-table _%tab186010%_))
            (_%seed186015%_ (&raw-table-seed _%tab186010%_)))
        (let* ((_%h186017%_
                (fxxor (immediate-hash _%key186011%_) _%seed186015%_))
               (_%size186020%_ (vector-length _%table186014%_))
               (_%entries186023%_ (##fxquotient _%size186020%_ '2))
               (_%start186026%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h186017%_ _%entries186023%_)
                 '1)))
          (let _%loop186030%_ ((_%probe186033%_ _%start186026%_)
                               (_%i186035%_ '1)
                               (_%deleted186037%_ '#f))
            (let ((_%k186040%_ (vector-ref _%table186014%_ _%probe186033%_)))
              (if (eq? _%k186040%_ (macro-unused-obj))
                  _%default186012%_
                  (if (eq? _%k186040%_ (macro-deleted-obj))
                      (_%loop186030%_
                       (let ((_%next-probe186045%_
                              (fx+ _%start186026%_
                                   _%i186035%_
                                   (let ((_g188747_ _%i186035%_)
                                         (_g188748_ _%i186035%_))
                                     (let ((_g188749_
                                            (##fx*? _g188747_ _g188748_)))
                                       (if _g188749_
                                           _g188749_
                                           (fx* _g188747_ _g188748_)))))))
                         (fxmodulo _%next-probe186045%_ _%size186020%_))
                       (let ((_g188750_ _%i186035%_) (_g188751_ '1))
                         (let ((_g188752_ (##fx+? _g188750_ _g188751_)))
                           (if _g188752_ _g188752_ (fx+ _g188750_ _g188751_))))
                       (let ((_%$e186048%_ _%deleted186037%_))
                         (if _%$e186048%_ _%$e186048%_ _%probe186033%_)))
                      (if (eq? _%key186011%_ _%k186040%_)
                          (vector-ref
                           _%table186014%_
                           (let ((_g188753_ _%probe186033%_) (_g188754_ '1))
                             (let ((_g188755_ (##fx+? _g188753_ _g188754_)))
                               (if _g188755_
                                   _g188755_
                                   (fx+ _g188753_ _g188754_)))))
                          (_%loop186030%_
                           (let ((_%next-probe186053%_
                                  (fx+ _%start186026%_
                                       _%i186035%_
                                       (let ((_g188756_ _%i186035%_)
                                             (_g188757_ _%i186035%_))
                                         (let ((_g188758_
                                                (##fx*? _g188756_ _g188757_)))
                                           (if _g188758_
                                               _g188758_
                                               (fx* _g188756_ _g188757_)))))))
                             (fxmodulo _%next-probe186053%_ _%size186020%_))
                           (let ((_g188759_ _%i186035%_) (_g188760_ '1))
                             (let ((_g188761_ (##fx+? _g188759_ _g188760_)))
                               (if _g188761_
                                   _g188761_
                                   (fx+ _g188759_ _g188760_))))
                           _%deleted186037%_))))))))))
  (define immediate-table-ref/lock
    (lambda (_%tab185981%_ _%key185982%_ _%default185983%_)
      (let ((_%lock185985%_ (&raw-table-lock _%tab185981%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again185990%_ ((_%spin185993%_ '0))
            (if (##fx= (##vector-cas! _%lock185985%_ '0 '1 '0) '0)
                (##vector-set! _%lock185985%_ '1 (current-thread))
                (if (##fx< _%spin185993%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again185990%_ (##fx+ _%spin185993%_ '1)))
                    (let ((_%owner185999%_ (##vector-ref _%lock185985%_ '1)))
                      (if (eq? _%owner185999%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner185999%_)
                              (let () (##thread-yield!) (_%again185990%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r186005%_
               (immediate-table-ref
                _%tab185981%_
                _%key185982%_
                _%default185983%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock185985%_ '1 '#f)
              (##vector-cas! _%lock185985%_ '0 '0 '1)))
          _%$r186005%_))))
  (define __immediate-table-set!
    (lambda (_%tab185933%_ _%key185934%_ _%value185935%_)
      (let ((_%table185937%_ (&raw-table-table _%tab185933%_))
            (_%seed185938%_ (&raw-table-seed _%tab185933%_)))
        (let* ((_%h185940%_
                (fxxor (immediate-hash _%key185934%_) _%seed185938%_))
               (_%size185943%_ (vector-length _%table185937%_))
               (_%entries185946%_ (##fxquotient _%size185943%_ '2))
               (_%start185949%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h185940%_ _%entries185946%_)
                 '1)))
          (let _%loop185953%_ ((_%probe185956%_ _%start185949%_)
                               (_%i185958%_ '1)
                               (_%deleted185960%_ '#f))
            (let ((_%k185963%_ (vector-ref _%table185937%_ _%probe185956%_)))
              (if (eq? _%k185963%_ (macro-unused-obj))
                  (if _%deleted185960%_
                      (begin
                        (vector-set!
                         _%table185937%_
                         _%deleted185960%_
                         _%key185934%_)
                        (vector-set!
                         _%table185937%_
                         (fx+ _%deleted185960%_ '1)
                         _%value185935%_)
                        (&raw-table-count-set!
                         _%tab185933%_
                         (let ((_g188764_ (&raw-table-count _%tab185933%_))
                               (_g188765_ '1))
                           (let ((_g188766_ (##fx+? _g188764_ _g188765_)))
                             (if _g188766_
                                 _g188766_
                                 (fx+ _g188764_ _g188765_))))))
                      (begin
                        (vector-set!
                         _%table185937%_
                         _%probe185956%_
                         _%key185934%_)
                        (vector-set!
                         _%table185937%_
                         (let ((_g188767_ _%probe185956%_) (_g188768_ '1))
                           (let ((_g188769_ (##fx+? _g188767_ _g188768_)))
                             (if _g188769_
                                 _g188769_
                                 (fx+ _g188767_ _g188768_))))
                         _%value185935%_)
                        (let ()
                          (&raw-table-free-set!
                           _%tab185933%_
                           (let ((_g188771_ (&raw-table-free _%tab185933%_))
                                 (_g188772_ '1))
                             (let ((_g188773_ (##fx-? _g188771_ _g188772_)))
                               (if _g188773_
                                   _g188773_
                                   (fx- _g188771_ _g188772_)))))
                          (&raw-table-count-set!
                           _%tab185933%_
                           (let ((_g188775_ (&raw-table-count _%tab185933%_))
                                 (_g188776_ '1))
                             (let ((_g188777_ (##fx+? _g188775_ _g188776_)))
                               (if _g188777_
                                   _g188777_
                                   (fx+ _g188775_ _g188776_))))))))
                  (if (eq? _%k185963%_ (macro-deleted-obj))
                      (_%loop185953%_
                       (let ((_%next-probe185970%_
                              (fx+ _%start185949%_
                                   _%i185958%_
                                   (let ((_g188778_ _%i185958%_)
                                         (_g188779_ _%i185958%_))
                                     (let ((_g188780_
                                            (##fx*? _g188778_ _g188779_)))
                                       (if _g188780_
                                           _g188780_
                                           (fx* _g188778_ _g188779_)))))))
                         (fxmodulo _%next-probe185970%_ _%size185943%_))
                       (let ((_g188781_ _%i185958%_) (_g188782_ '1))
                         (let ((_g188783_ (##fx+? _g188781_ _g188782_)))
                           (if _g188783_ _g188783_ (fx+ _g188781_ _g188782_))))
                       (let ((_%$e185973%_ _%deleted185960%_))
                         (if _%$e185973%_ _%$e185973%_ _%probe185956%_)))
                      (if (eq? _%key185934%_ _%k185963%_)
                          (let ()
                            (vector-set!
                             _%table185937%_
                             _%probe185956%_
                             _%key185934%_)
                            (vector-set!
                             _%table185937%_
                             (let ((_g188784_ _%probe185956%_) (_g188785_ '1))
                               (let ((_g188786_ (##fx+? _g188784_ _g188785_)))
                                 (if _g188786_
                                     _g188786_
                                     (fx+ _g188784_ _g188785_))))
                             _%value185935%_))
                          (_%loop185953%_
                           (let ((_%next-probe185978%_
                                  (fx+ _%start185949%_
                                       _%i185958%_
                                       (let ((_g188787_ _%i185958%_)
                                             (_g188788_ _%i185958%_))
                                         (let ((_g188789_
                                                (##fx*? _g188787_ _g188788_)))
                                           (if _g188789_
                                               _g188789_
                                               (fx* _g188787_ _g188788_)))))))
                             (fxmodulo _%next-probe185978%_ _%size185943%_))
                           (let ((_g188790_ _%i185958%_) (_g188791_ '1))
                             (let ((_g188792_ (##fx+? _g188790_ _g188791_)))
                               (if _g188792_
                                   _g188792_
                                   (fx+ _g188790_ _g188791_))))
                           _%deleted185960%_))))))))))
  (define immediate-table-set!
    (lambda (_%tab185929%_ _%key185930%_ _%value185931%_)
      (if (##fx< (&raw-table-free _%tab185929%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab185929%_))
                  '4))
          (__raw-table-rehash! _%tab185929%_)
          '#!void)
      (__immediate-table-set! _%tab185929%_ _%key185930%_ _%value185931%_)))
  (define immediate-table-set!/lock
    (lambda (_%tab185899%_ _%key185900%_ _%value185901%_)
      (let ((_%lock185904%_ (&raw-table-lock _%tab185899%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again185909%_ ((_%spin185912%_ '0))
            (if (##fx= (##vector-cas! _%lock185904%_ '0 '1 '0) '0)
                (##vector-set! _%lock185904%_ '1 (current-thread))
                (if (##fx< _%spin185912%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again185909%_ (##fx+ _%spin185912%_ '1)))
                    (let ((_%owner185918%_ (##vector-ref _%lock185904%_ '1)))
                      (if (eq? _%owner185918%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner185918%_)
                              (let () (##thread-yield!) (_%again185909%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r185924%_
               (immediate-table-set!
                _%tab185899%_
                _%key185900%_
                _%value185901%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock185904%_ '1 '#f)
              (##vector-cas! _%lock185904%_ '0 '0 '1)))
          _%$r185924%_))))
  (define __immediate-table-update!
    (lambda (_%tab185840%_
             _%key185841%_
             _%immediate-table-update!185842%_
             _%default185843%_)
      (let ((_%table185845%_ (&raw-table-table _%tab185840%_))
            (_%seed185846%_ (&raw-table-seed _%tab185840%_)))
        (let* ((_%h185848%_
                (fxxor (immediate-hash _%key185841%_) _%seed185846%_))
               (_%size185851%_ (vector-length _%table185845%_))
               (_%entries185854%_ (##fxquotient _%size185851%_ '2))
               (_%start185857%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h185848%_ _%entries185854%_)
                 '1)))
          (let _%loop185861%_ ((_%probe185864%_ _%start185857%_)
                               (_%i185866%_ '1)
                               (_%deleted185868%_ '#f))
            (let ((_%k185871%_ (vector-ref _%table185845%_ _%probe185864%_)))
              (if (eq? _%k185871%_ (macro-unused-obj))
                  (let ((_%value185878%_
                         (_%immediate-table-update!185842%_ _%default185843%_))
                        (_%slot185880%_
                         (let ((_%$e185875%_ _%deleted185868%_))
                           (if _%$e185875%_ _%$e185875%_ _%probe185864%_))))
                    (vector-set! _%table185845%_ _%slot185880%_ _%key185841%_)
                    (vector-set!
                     _%table185845%_
                     (fx+ _%slot185880%_ '1)
                     _%value185878%_)
                    (if _%deleted185868%_
                        (&raw-table-count-set!
                         _%tab185840%_
                         (let ((_g188796_ (&raw-table-count _%tab185840%_))
                               (_g188797_ '1))
                           (let ((_g188798_ (##fx+? _g188796_ _g188797_)))
                             (if _g188798_
                                 _g188798_
                                 (fx+ _g188796_ _g188797_)))))
                        (let ()
                          (&raw-table-free-set!
                           _%tab185840%_
                           (let ((_g188800_ (&raw-table-free _%tab185840%_))
                                 (_g188801_ '1))
                             (let ((_g188802_ (##fx-? _g188800_ _g188801_)))
                               (if _g188802_
                                   _g188802_
                                   (fx- _g188800_ _g188801_)))))
                          (&raw-table-count-set!
                           _%tab185840%_
                           (let ((_g188804_ (&raw-table-count _%tab185840%_))
                                 (_g188805_ '1))
                             (let ((_g188806_ (##fx+? _g188804_ _g188805_)))
                               (if _g188806_
                                   _g188806_
                                   (fx+ _g188804_ _g188805_))))))))
                  (if (eq? _%k185871%_ (macro-deleted-obj))
                      (_%loop185861%_
                       (let ((_%next-probe185886%_
                              (fx+ _%start185857%_
                                   _%i185866%_
                                   (let ((_g188807_ _%i185866%_)
                                         (_g188808_ _%i185866%_))
                                     (let ((_g188809_
                                            (##fx*? _g188807_ _g188808_)))
                                       (if _g188809_
                                           _g188809_
                                           (fx* _g188807_ _g188808_)))))))
                         (fxmodulo _%next-probe185886%_ _%size185851%_))
                       (let ((_g188810_ _%i185866%_) (_g188811_ '1))
                         (let ((_g188812_ (##fx+? _g188810_ _g188811_)))
                           (if _g188812_ _g188812_ (fx+ _g188810_ _g188811_))))
                       (let ((_%$e185889%_ _%deleted185868%_))
                         (if _%$e185889%_ _%$e185889%_ _%probe185864%_)))
                      (if (eq? _%key185841%_ _%k185871%_)
                          (let ((_%value185893%_
                                 (_%immediate-table-update!185842%_
                                  (vector-ref
                                   _%table185845%_
                                   (let ((_g188813_ _%probe185864%_)
                                         (_g188814_ '1))
                                     (let ((_g188815_
                                            (##fx+? _g188813_ _g188814_)))
                                       (if _g188815_
                                           _g188815_
                                           (fx+ _g188813_ _g188814_))))))))
                            (vector-set!
                             _%table185845%_
                             _%probe185864%_
                             _%key185841%_)
                            (vector-set!
                             _%table185845%_
                             (let ((_g188816_ _%probe185864%_) (_g188817_ '1))
                               (let ((_g188818_ (##fx+? _g188816_ _g188817_)))
                                 (if _g188818_
                                     _g188818_
                                     (fx+ _g188816_ _g188817_))))
                             _%value185893%_))
                          (_%loop185861%_
                           (let ((_%next-probe185896%_
                                  (fx+ _%start185857%_
                                       _%i185866%_
                                       (let ((_g188819_ _%i185866%_)
                                             (_g188820_ _%i185866%_))
                                         (let ((_g188821_
                                                (##fx*? _g188819_ _g188820_)))
                                           (if _g188821_
                                               _g188821_
                                               (fx* _g188819_ _g188820_)))))))
                             (fxmodulo _%next-probe185896%_ _%size185851%_))
                           (let ((_g188822_ _%i185866%_) (_g188823_ '1))
                             (let ((_g188824_ (##fx+? _g188822_ _g188823_)))
                               (if _g188824_
                                   _g188824_
                                   (fx+ _g188822_ _g188823_))))
                           _%deleted185868%_))))))))))
  (define immediate-table-update!
    (lambda (_%tab185835%_
             _%key185836%_
             _%immediate-table-update!185837%_
             _%default185838%_)
      (if (##fx< (&raw-table-free _%tab185835%_)
                 (##fxquotient
                  (vector-length (&raw-table-table _%tab185835%_))
                  '4))
          (__raw-table-rehash! _%tab185835%_)
          '#!void)
      (__immediate-table-update!
       _%tab185835%_
       _%key185836%_
       _%immediate-table-update!185837%_
       _%default185838%_)))
  (define immediate-table-update!/lock
    (lambda (_%tab185804%_
             _%key185805%_
             _%immediate-table-update!185806%_
             _%default185807%_)
      (let ((_%lock185810%_ (&raw-table-lock _%tab185804%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again185815%_ ((_%spin185818%_ '0))
            (if (##fx= (##vector-cas! _%lock185810%_ '0 '1 '0) '0)
                (##vector-set! _%lock185810%_ '1 (current-thread))
                (if (##fx< _%spin185818%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again185815%_ (##fx+ _%spin185818%_ '1)))
                    (let ((_%owner185824%_ (##vector-ref _%lock185810%_ '1)))
                      (if (eq? _%owner185824%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner185824%_)
                              (let () (##thread-yield!) (_%again185815%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r185830%_
               (_%immediate-table-update!185806%_
                _%tab185804%_
                _%key185805%_
                _%immediate-table-update!185806%_
                _%default185807%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock185810%_ '1 '#f)
              (##vector-cas! _%lock185810%_ '0 '0 '1)))
          _%$r185830%_))))
  (define immediate-table-delete!
    (lambda (_%tab185761%_ _%key185762%_)
      (let ((_%table185764%_ (&raw-table-table _%tab185761%_))
            (_%seed185766%_ (&raw-table-seed _%tab185761%_)))
        (let* ((_%h185769%_
                (fxxor (immediate-hash _%key185762%_) _%seed185766%_))
               (_%size185772%_ (vector-length _%table185764%_))
               (_%entries185775%_ (##fxquotient _%size185772%_ '2))
               (_%start185778%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h185769%_ _%entries185775%_)
                 '1)))
          (let _%loop185782%_ ((_%probe185785%_ _%start185778%_)
                               (_%i185787%_ '1))
            (let ((_%k185790%_ (vector-ref _%table185764%_ _%probe185785%_)))
              (if (eq? _%k185790%_ (macro-unused-obj))
                  '#!void
                  (if (eq? _%k185790%_ (macro-deleted-obj))
                      (_%loop185782%_
                       (let ((_%next-probe185795%_
                              (fx+ _%start185778%_
                                   _%i185787%_
                                   (let ((_g188827_ _%i185787%_)
                                         (_g188828_ _%i185787%_))
                                     (let ((_g188829_
                                            (##fx*? _g188827_ _g188828_)))
                                       (if _g188829_
                                           _g188829_
                                           (fx* _g188827_ _g188828_)))))))
                         (fxmodulo _%next-probe185795%_ _%size185772%_))
                       (let ((_g188830_ _%i185787%_) (_g188831_ '1))
                         (let ((_g188832_ (##fx+? _g188830_ _g188831_)))
                           (if _g188832_
                               _g188832_
                               (fx+ _g188830_ _g188831_)))))
                      (if (eq? _%key185762%_ _%k185790%_)
                          (let ()
                            (vector-set!
                             _%table185764%_
                             _%probe185785%_
                             (macro-deleted-obj))
                            (vector-set!
                             _%table185764%_
                             (let ((_g188833_ _%probe185785%_) (_g188834_ '1))
                               (let ((_g188835_ (##fx+? _g188833_ _g188834_)))
                                 (if _g188835_
                                     _g188835_
                                     (fx+ _g188833_ _g188834_))))
                             (macro-absent-obj))
                            (&raw-table-count-set!
                             _%tab185761%_
                             (let ((_g188837_ (&raw-table-count _%tab185761%_))
                                   (_g188838_ '1))
                               (let ((_g188839_ (##fx-? _g188837_ _g188838_)))
                                 (if _g188839_
                                     _g188839_
                                     (fx- _g188837_ _g188838_))))))
                          (_%loop185782%_
                           (let ((_%next-probe185801%_
                                  (fx+ _%start185778%_
                                       _%i185787%_
                                       (let ((_g188840_ _%i185787%_)
                                             (_g188841_ _%i185787%_))
                                         (let ((_g188842_
                                                (##fx*? _g188840_ _g188841_)))
                                           (if _g188842_
                                               _g188842_
                                               (fx* _g188840_ _g188841_)))))))
                             (fxmodulo _%next-probe185801%_ _%size185772%_))
                           (let ((_g188843_ _%i185787%_) (_g188844_ '1))
                             (let ((_g188845_ (##fx+? _g188843_ _g188844_)))
                               (if _g188845_
                                   _g188845_
                                   (fx+ _g188843_ _g188844_))))))))))))))
  (define immediate-table-delete!/lock
    (lambda (_%tab185731%_ _%key185733%_)
      (let ((_%lock185736%_ (&raw-table-lock _%tab185731%_)))
        (let ()
          (declare (not interrupts-enabled))
          (let _%again185741%_ ((_%spin185744%_ '0))
            (if (##fx= (##vector-cas! _%lock185736%_ '0 '1 '0) '0)
                (##vector-set! _%lock185736%_ '1 (current-thread))
                (if (##fx< _%spin185744%_ '10)
                    (let ()
                      (##thread-yield!)
                      (_%again185741%_ (##fx+ _%spin185744%_ '1)))
                    (let ((_%owner185750%_ (##vector-ref _%lock185736%_ '1)))
                      (if (eq? _%owner185750%_ (macro-current-thread))
                          (##thread-deadlock-action!)
                          (if (macro-thread-end-condvar _%owner185750%_)
                              (let () (##thread-yield!) (_%again185741%_ '0))
                              (##thread-deadlock-action!))))))))
        (let ((_%$r185756%_
               (immediate-table-delete! _%tab185731%_ _%key185733%_)))
          (let ()
            (declare (not interrupts-enabled))
            (begin
              (##vector-set! _%lock185736%_ '1 '#f)
              (##vector-cas! _%lock185736%_ '0 '0 '1)))
          _%$r185756%_))))
  (define unused-obj (values (macro-unused-obj)))
  (define deleted-obj (values (macro-deleted-obj)))
  (define __gc-table::t.id 'gerbil#__gc-table::t)
  (define __gc-table::t
    (##structure
     ##type-type
     __gc-table::t.id
     'gc-table
     '26
     '#f
     '#(gcht 5 #f immediate 5 #f lock 5 #f)))
  (define __gc-table-loads '#f64(.45 .6363961030678927 .9))
  (define &gc-table-gcht
    (lambda (_%tab185729%_)
      (##unchecked-structure-ref
       _%tab185729%_
       '1
       __gc-table::t
       'gc-table-gcht)))
  (define &gc-table-immediate
    (lambda (_%tab185727%_)
      (##unchecked-structure-ref
       _%tab185727%_
       '2
       __gc-table::t
       'gc-table-immediate)))
  (define &gc-table-lock
    (lambda (_%tab185725%_)
      (##unchecked-structure-ref
       _%tab185725%_
       '3
       __gc-table::t
       'gc-table-lock)))
  (define &gc-table-gcht-set!
    (lambda (_%tab185722%_ _%val185723%_)
      (##unchecked-structure-set!
       _%tab185722%_
       _%val185723%_
       '1
       __gc-table::t
       'gc-table-gcht-set!)))
  (define &gc-table-immediate-set!
    (lambda (_%tab185719%_ _%val185720%_)
      (##unchecked-structure-set!
       _%tab185719%_
       _%val185720%_
       '2
       __gc-table::t
       'gc-table-immediate-set!)))
  (define &gc-table-lock-set!
    (lambda (_%tab185716%_ _%val185717%_)
      (##unchecked-structure-set!
       _%tab185716%_
       _%val185717%_
       '3
       __gc-table::t
       'gc-table-lock-set!)))
  (define make-gc-table__%
    (lambda (_%size-hint185680%_
             _%klass185681%_
             _%flags185682%_
             _%lock185683%_)
      (let ((_%gcht185685%_
             (__gc-table-new
              (if (fixnum? _%size-hint185680%_) _%size-hint185680%_ '16)
              _%flags185682%_)))
        (##structure _%klass185681%_ _%gcht185685%_ '#f _%lock185683%_))))
  (define make-gc-table__0
    (lambda (_%size-hint185690%_)
      (let* ((_%klass185692%_ __gc-table::t)
             (_%flags185694%_ '0)
             (_%lock185696%_ '#f))
        (make-gc-table__%
         _%size-hint185690%_
         _%klass185692%_
         _%flags185694%_
         _%lock185696%_))))
  (define make-gc-table__1
    (lambda (_%size-hint185698%_ _%klass185699%_)
      (let* ((_%flags185701%_ '0) (_%lock185703%_ '#f))
        (make-gc-table__%
         _%size-hint185698%_
         _%klass185699%_
         _%flags185701%_
         _%lock185703%_))))
  (define make-gc-table__2
    (lambda (_%size-hint185705%_ _%klass185706%_ _%flags185707%_)
      (let ((_%lock185709%_ '#f))
        (make-gc-table__%
         _%size-hint185705%_
         _%klass185706%_
         _%flags185707%_
         _%lock185709%_))))
  (define make-gc-table
    (lambda (_g188877_
             #!optional
             (_g188878_ '#!missing-argument)
             (_g188879_ '#!missing-argument)
             (_g188880_ '#!missing-argument))
      (cond ((##eq? _g188878_ '#!missing-argument)
             (make-gc-table__0 _g188877_))
            ((##eq? _g188879_ '#!missing-argument)
             (make-gc-table__1 _g188877_ _g188878_))
            ((##eq? _g188880_ '#!missing-argument)
             (make-gc-table__2 _g188877_ _g188878_ _g188879_))
            (else
             (make-gc-table__% _g188877_ _g188878_ _g188879_ _g188880_)))))
  (define make-gc-table/lock__%
    (lambda (_%size-hint185657%_ _%klass185658%_ _%flags185659%_)
      (make-gc-table__%
       _%size-hint185657%_
       _%klass185658%_
       _%flags185659%_
       (vector '0 '#f))))
  (define make-gc-table/lock__0
    (lambda (_%size-hint185664%_)
      (let* ((_%klass185666%_ __gc-table::t) (_%flags185668%_ '0))
        (make-gc-table/lock__%
         _%size-hint185664%_
         _%klass185666%_
         _%flags185668%_))))
  (define make-gc-table/lock__1
    (lambda (_%size-hint185670%_ _%klass185671%_)
      (let ((_%flags185673%_ '0))
        (make-gc-table/lock__%
         _%size-hint185670%_
         _%klass185671%_
         _%flags185673%_))))
  (define make-gc-table/lock
    (lambda (_g188881_
             #!optional
             (_g188882_ '#!missing-argument)
             (_g188883_ '#!missing-argument))
      (cond ((##eq? _g188882_ '#!missing-argument)
             (make-gc-table/lock__0 _g188881_))
            ((##eq? _g188883_ '#!missing-argument)
             (make-gc-table/lock__1 _g188881_ _g188882_))
            (else (make-gc-table/lock__% _g188881_ _g188882_ _g188883_)))))
  (define __gc-table-immediate
    (lambda (_%tab185648%_)
      (let ((_%$e185650%_ (&gc-table-immediate _%tab185648%_)))
        (if _%$e185650%_
            _%$e185650%_
            (let ((_%immediate185654%_ (make-immediate-table__% '#f '0)))
              (&gc-table-immediate-set! _%tab185648%_ _%immediate185654%_)
              _%immediate185654%_)))))
  (define __gc-table-new
    (lambda (_%size185638%_ _%flags185639%_)
      (let* ((_%flags185641%_
              (fxand _%flags185639%_
                     (fxnot (macro-gc-hash-table-flag-need-rehash))))
             (_%flags185643%_
              (fxior _%flags185641%_
                     (macro-gc-hash-table-flag-mem-alloc-keys)))
             (_%gcht185645%_
              (##gc-hash-table-allocate
               _%size185638%_
               _%flags185643%_
               __gc-table-loads)))
        _%gcht185645%_)))
  (define __gc-table-e
    (lambda (_%tab185633%_)
      (declare (not interrupts-enabled))
      (let ((_%gcht185636%_ (&gc-table-gcht _%tab185633%_)))
        (if (##fx= '0
                   (fxand (macro-gc-hash-table-flags _%gcht185636%_)
                          (macro-gc-hash-table-flag-need-rehash)))
            _%gcht185636%_
            (begin
              (__gc-table-rehash! _%tab185633%_)
              (&gc-table-gcht _%tab185633%_))))))
  (define __gc-table-rehash!
    (lambda (_%tab185624%_)
      (let* ((_%old-table185626%_ (&gc-table-gcht _%tab185624%_))
             (_%new-table185628%_
              (##gc-hash-table-resize! _%old-table185626%_ __gc-table-loads))
             (_%gcht185630%_
              (##gc-hash-table-rehash!
               _%old-table185626%_
               _%new-table185628%_)))
        (&gc-table-gcht-set! _%tab185624%_ _%gcht185630%_))))
  (define gc-table-ref
    (lambda (_%tab185608%_ _%key185609%_ _%default185610%_)
      (declare (not interrupts-enabled))
      (if (##mem-allocated? _%key185609%_)
          (let* ((_%gcht185614%_ (__gc-table-e _%tab185608%_))
                 (_%value185616%_
                  (##gc-hash-table-ref _%gcht185614%_ _%key185609%_)))
            (if (eq? _%value185616%_ (macro-unused-obj))
                _%default185610%_
                _%value185616%_))
          (let ((_%$e185618%_ (&gc-table-immediate _%tab185608%_)))
            (if _%$e185618%_
                (let ((_%immediate185621%_ _%$e185618%_))
                  (immediate-table-ref
                   _%immediate185621%_
                   _%key185609%_
                   _%default185610%_))
                _%default185610%_)))))
  (define gc-table-set!
    (lambda (_%tab185601%_ _%key185602%_ _%value185603%_)
      (declare (not interrupts-enabled))
      (if (##mem-allocated? _%key185602%_)
          (let ((_%gcht185606%_ (__gc-table-e _%tab185601%_)))
            (if (##gc-hash-table-set!
                 _%gcht185606%_
                 _%key185602%_
                 _%value185603%_)
                (begin
                  (__gc-table-rehash! _%tab185601%_)
                  (gc-table-set! _%tab185601%_ _%key185602%_ _%value185603%_))
                '#!void))
          (immediate-table-set!
           (__gc-table-immediate _%tab185601%_)
           _%key185602%_
           _%value185603%_))))
  (define gc-table-update!
    (lambda (_%tab185594%_ _%key185595%_ _%update185596%_ _%default185597%_)
      (if (##mem-allocated? _%key185595%_)
          (let ((_%value185599%_
                 (gc-table-ref _%tab185594%_ _%key185595%_ _%default185597%_)))
            (gc-table-set!
             _%tab185594%_
             _%key185595%_
             (_%update185596%_ _%value185599%_)))
          (immediate-table-update!
           (__gc-table-immediate _%tab185594%_)
           _%key185595%_
           _%update185596%_
           _%default185597%_))))
  (define gc-table-delete!
    (lambda (_%tab185582%_ _%key185583%_)
      (declare (not interrupts-enabled))
      (if (##mem-allocated? _%key185583%_)
          (let ((_%gcht185587%_ (__gc-table-e _%tab185582%_)))
            (if (##gc-hash-table-set!
                 _%gcht185587%_
                 _%key185583%_
                 (macro-absent-obj))
                (begin
                  (__gc-table-rehash! _%tab185582%_)
                  (gc-table-delete! _%tab185582%_ _%key185583%_))
                '#!void))
          (let ((_%$e185589%_ (&gc-table-immediate _%tab185582%_)))
            (if _%$e185589%_
                (let ((_%immediate185592%_ _%$e185589%_))
                  (immediate-table-delete! _%immediate185592%_ _%key185583%_))
                '#!void)))))
  (define gc-table-for-each
    (lambda (_%tab185571%_ _%proc185572%_)
      (declare (not interrupts-enabled))
      (begin
        (let ((_%gcht185575%_ (__gc-table-e _%tab185571%_)))
          (##gc-hash-table-for-each _%proc185572%_ _%gcht185575%_))
        (let ((_%$e185577%_ (&gc-table-immediate _%tab185571%_)))
          (if _%$e185577%_
              (let ((_%immediate185580%_ _%$e185577%_))
                (raw-table-for-each _%immediate185580%_ _%proc185572%_))
              '#!void)))))
  (define gc-table-new__%
    (lambda (_%tab185558%_ _%size-hint185559%_)
      (make-gc-table__%
       (if (eq? _%size-hint185559%_ '#t)
           (macro-gc-hash-table-count (__gc-table-e _%tab185558%_))
           _%size-hint185559%_)
       (##structure-type _%tab185558%_)
       (macro-gc-hash-table-flags (&gc-table-gcht _%tab185558%_))
       (if (&gc-table-lock _%tab185558%_) '#t '#f))))
  (define gc-table-new__0
    (lambda (_%tab185564%_)
      (let ((_%size-hint185566%_ '#f))
        (gc-table-new__% _%tab185564%_ _%size-hint185566%_))))
  (define gc-table-new
    (lambda (_g188884_ #!optional (_g188885_ '#!missing-argument))
      (cond ((##eq? _g188885_ '#!missing-argument) (gc-table-new__0 _g188884_))
            (else (gc-table-new__% _g188884_ _g188885_)))))
  (define gc-table-clear!
    (lambda (_%tab185550%_)
      (let* ((_%gcht185552%_ (__gc-table-e _%tab185550%_))
             (_%new-table185554%_
              (__gc-table-new '16 (macro-gc-hash-table-flags _%gcht185552%_))))
        (&gc-table-gcht-set! _%tab185550%_ _%new-table185554%_)
        (&gc-table-immediate-set! _%tab185550%_ '#f))))
  (define gc-table-length
    (lambda (_%tab185542%_)
      (let ((_%gcht185544%_ (__gc-table-e _%tab185542%_)))
        (fx+ (macro-gc-hash-table-count _%gcht185544%_)
             (let ((_%$e185546%_ (&gc-table-immediate _%tab185542%_)))
               (if _%$e185546%_ (&raw-table-count _%$e185546%_) '0))))))
  (define gc-table-ref/lock
    (lambda (_%tab185516%_ _%key185517%_ _%default185518%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185522%_ ((_%spin185525%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185516%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185516%_)
               '1
               (current-thread))
              (if (##fx< _%spin185525%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185522%_ (##fx+ _%spin185525%_ '1)))
                  (let ((_%owner185531%_
                         (##vector-ref (&gc-table-lock _%tab185516%_) '1)))
                    (if (eq? _%owner185531%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185531%_)
                            (let () (##thread-yield!) (_%again185522%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185537%_
             (gc-table-ref _%tab185516%_ _%key185517%_ _%default185518%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185516%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185516%_) '0 '0 '1)))
        _%$r185537%_)))
  (define gc-table-set/lock!
    (lambda (_%tab185490%_ _%key185491%_ _%value185492%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185496%_ ((_%spin185499%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185490%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185490%_)
               '1
               (current-thread))
              (if (##fx< _%spin185499%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185496%_ (##fx+ _%spin185499%_ '1)))
                  (let ((_%owner185505%_
                         (##vector-ref (&gc-table-lock _%tab185490%_) '1)))
                    (if (eq? _%owner185505%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185505%_)
                            (let () (##thread-yield!) (_%again185496%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185511%_
             (gc-table-set! _%tab185490%_ _%key185491%_ _%value185492%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185490%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185490%_) '0 '0 '1)))
        _%$r185511%_)))
  (define gc-table-update!/lock
    (lambda (_%tab185463%_ _%key185464%_ _%update185465%_ _%default185466%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185470%_ ((_%spin185473%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185463%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185463%_)
               '1
               (current-thread))
              (if (##fx< _%spin185473%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185470%_ (##fx+ _%spin185473%_ '1)))
                  (let ((_%owner185479%_
                         (##vector-ref (&gc-table-lock _%tab185463%_) '1)))
                    (if (eq? _%owner185479%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185479%_)
                            (let () (##thread-yield!) (_%again185470%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185485%_
             (gc-table-update!
              _%tab185463%_
              _%key185464%_
              _%update185465%_
              _%default185466%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185463%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185463%_) '0 '0 '1)))
        _%$r185485%_)))
  (define gc-table-delete!/lock
    (lambda (_%tab185438%_ _%key185439%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185443%_ ((_%spin185446%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185438%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185438%_)
               '1
               (current-thread))
              (if (##fx< _%spin185446%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185443%_ (##fx+ _%spin185446%_ '1)))
                  (let ((_%owner185452%_
                         (##vector-ref (&gc-table-lock _%tab185438%_) '1)))
                    (if (eq? _%owner185452%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185452%_)
                            (let () (##thread-yield!) (_%again185443%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185458%_ (gc-table-delete! _%tab185438%_ _%key185439%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185438%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185438%_) '0 '0 '1)))
        _%$r185458%_)))
  (define gc-table-for-each/lock
    (lambda (_%tab185413%_ _%proc185414%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185418%_ ((_%spin185421%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185413%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185413%_)
               '1
               (current-thread))
              (if (##fx< _%spin185421%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185418%_ (##fx+ _%spin185421%_ '1)))
                  (let ((_%owner185427%_
                         (##vector-ref (&gc-table-lock _%tab185413%_) '1)))
                    (if (eq? _%owner185427%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185427%_)
                            (let () (##thread-yield!) (_%again185418%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185433%_ (gc-table-for-each _%tab185413%_ _%proc185414%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185413%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185413%_) '0 '0 '1)))
        _%$r185433%_)))
  (define table-new__%
    (lambda (_%tab185387%_ _%size-hint185388%_)
      (if (table? _%tab185387%_)
          '#!void
          (error '"table-new: expected table" _%tab185387%_))
      (letrec* ((_%loads185390%_ (macro-table-loads _%tab185387%_)))
        (make-table
         'size:
         (let ((_%$e185394%_ _%size-hint185388%_))
           (if _%$e185394%_ _%$e185394%_ '16))
         'init:
         (macro-table-init _%tab185387%_)
         'weak-keys:
         (##fx< '0
                (fxand (macro-table-flags _%tab185387%_)
                       (macro-gc-hash-table-flag-weak-keys)))
         'weak-values:
         (##fx< '0
                (fxand (macro-table-flags _%tab185387%_)
                       (macro-gc-hash-table-flag-weak-vals)))
         'test:
         (let ((_%$e185397%_ (macro-table-test _%tab185387%_)))
           (if _%$e185397%_ _%$e185397%_ eq?))
         'hash:
         (let ((_%$e185400%_ (macro-table-hash _%tab185387%_)))
           (if _%$e185400%_ _%$e185400%_ eq?-hash))
         'min-load:
         (##f64vector-ref _%loads185390%_ '0)
         'max-load:
         (##f64vector-ref _%loads185390%_ '2)))))
  (define table-new__0
    (lambda (_%tab185406%_)
      (let ((_%size-hint185408%_ '#f))
        (table-new__% _%tab185406%_ _%size-hint185408%_))))
  (define table-new
    (lambda (_g188886_ #!optional (_g188887_ '#!missing-argument))
      (cond ((##eq? _g188887_ '#!missing-argument) (table-new__0 _g188886_))
            (else (table-new__% _g188886_ _g188887_)))))
  (define gc-table-copy
    (lambda (_%tab185379%_)
      (let ((_%result185381%_ (gc-table-new__% _%tab185379%_ '#t)))
        (gc-table-for-each
         _%tab185379%_
         (lambda (_%k185383%_ _%v185384%_)
           (gc-table-set! _%result185381%_ _%k185383%_ _%v185384%_)))
        _%result185381%_)))
  (define gc-table-copy/lock
    (lambda (_%tab185355%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185359%_ ((_%spin185362%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185355%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185355%_)
               '1
               (current-thread))
              (if (##fx< _%spin185362%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185359%_ (##fx+ _%spin185362%_ '1)))
                  (let ((_%owner185368%_
                         (##vector-ref (&gc-table-lock _%tab185355%_) '1)))
                    (if (eq? _%owner185368%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185368%_)
                            (let () (##thread-yield!) (_%again185359%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185374%_ (gc-table-copy _%tab185355%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185355%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185355%_) '0 '0 '1)))
        _%$r185374%_)))
  (define gc-table-clear!/lock
    (lambda (_%tab185331%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185335%_ ((_%spin185338%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185331%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185331%_)
               '1
               (current-thread))
              (if (##fx< _%spin185338%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185335%_ (##fx+ _%spin185338%_ '1)))
                  (let ((_%owner185344%_
                         (##vector-ref (&gc-table-lock _%tab185331%_) '1)))
                    (if (eq? _%owner185344%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185344%_)
                            (let () (##thread-yield!) (_%again185335%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185350%_ (gc-table-clear! _%tab185331%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185331%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185331%_) '0 '0 '1)))
        _%$r185350%_)))
  (define gc-table-length/lock
    (lambda (_%tab185307%_)
      (let ()
        (declare (not interrupts-enabled))
        (let _%again185311%_ ((_%spin185314%_ '0))
          (if (##fx= (##vector-cas! (&gc-table-lock _%tab185307%_) '0 '1 '0)
                     '0)
              (##vector-set!
               (&gc-table-lock _%tab185307%_)
               '1
               (current-thread))
              (if (##fx< _%spin185314%_ '10)
                  (let ()
                    (##thread-yield!)
                    (_%again185311%_ (##fx+ _%spin185314%_ '1)))
                  (let ((_%owner185320%_
                         (##vector-ref (&gc-table-lock _%tab185307%_) '1)))
                    (if (eq? _%owner185320%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner185320%_)
                            (let () (##thread-yield!) (_%again185311%_ '0))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r185326%_ (gc-table-length _%tab185307%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! (&gc-table-lock _%tab185307%_) '1 '#f)
            (##vector-cas! (&gc-table-lock _%tab185307%_) '0 '0 '1)))
        _%$r185326%_)))
  (define __object-eq-hash-lock (vector '0 '#f))
  (define __object-eq-hash-next '0)
  (define __object-eq-hash
    (make-gc-table__2
     '1024
     __gc-table::t
     (macro-gc-hash-table-flag-weak-keys)))
  (define __object->eq-hash
    (lambda (_%obj185273%_)
      (declare (not interrupts-enabled))
      (let ((_%val185276%_ (gc-table-ref __object-eq-hash _%obj185273%_ '#f)))
        (if _%val185276%_
            _%val185276%_
            (begin
              (let ()
                (declare (not interrupts-enabled))
                (let _%again185280%_ ((_%spin185283%_ '0))
                  (if (##fx= (##vector-cas! __object-eq-hash-lock '0 '1 '0) '0)
                      (##vector-set! __object-eq-hash-lock '1 (current-thread))
                      (if (##fx< _%spin185283%_ '10)
                          (let ()
                            (##thread-yield!)
                            (_%again185280%_ (##fx+ _%spin185283%_ '1)))
                          (let ((_%owner185289%_
                                 (##vector-ref __object-eq-hash-lock '1)))
                            (if (eq? _%owner185289%_ (macro-current-thread))
                                (##thread-deadlock-action!)
                                (if (macro-thread-end-condvar _%owner185289%_)
                                    (let ()
                                      (##thread-yield!)
                                      (_%again185280%_ '0))
                                    (##thread-deadlock-action!))))))))
              (let ((_%$r185302%_
                     (let ((_%val185295%_
                            (gc-table-ref __object-eq-hash _%obj185273%_ '#f)))
                       (if _%val185295%_
                           _%val185295%_
                           (let ((_%h185297%_
                                  (fxand __object-eq-hash-next
                                         (macro-max-fixnum32))))
                             (set! __object-eq-hash-next
                                   (let ((_%$e185299%_
                                          (##fx+? __object-eq-hash-next '1)))
                                     (if _%$e185299%_ _%$e185299%_ '0)))
                             (gc-table-set!
                              __object-eq-hash
                              _%obj185273%_
                              _%h185297%_)
                             _%h185297%_)))))
                (let ()
                  (declare (not interrupts-enabled))
                  (begin
                    (##vector-set! __object-eq-hash-lock '1 '#f)
                    (##vector-cas! __object-eq-hash-lock '0 '0 '1)))
                _%$r185302%_)))))))
