(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define UnboundKeyError::t
    (let ((__tmp226404 (list Error::t)))
      (##fast-call
       make-class-type
       'UnboundKeyError::t
       'UnboundKeyError
       __tmp226404
       '()
       '()
       ':init!)))
  (define UnboundKeyError?
    (let () (##fast-call __make-class-predicate UnboundKeyError::t)))
  (define make-UnboundKeyError
    (lambda _%$args225399%_
      (##apply make-instance UnboundKeyError::t _%$args225399%_)))
  (define UnboundKeyError-continuation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       UnboundKeyError::t
       'continuation)))
  (define UnboundKeyError-message
    (let ()
      (##fast-call __make-class-slot-accessor UnboundKeyError::t 'message)))
  (define UnboundKeyError-irritants
    (let ()
      (##fast-call __make-class-slot-accessor UnboundKeyError::t 'irritants)))
  (define UnboundKeyError-where
    (let ()
      (##fast-call __make-class-slot-accessor UnboundKeyError::t 'where)))
  (define UnboundKeyError-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       UnboundKeyError::t
       'continuation)))
  (define UnboundKeyError-message-set!
    (let ()
      (##fast-call __make-class-slot-mutator UnboundKeyError::t 'message)))
  (define UnboundKeyError-irritants-set!
    (let ()
      (##fast-call __make-class-slot-mutator UnboundKeyError::t 'irritants)))
  (define UnboundKeyError-where-set!
    (let () (##fast-call __make-class-slot-mutator UnboundKeyError::t 'where)))
  (define &UnboundKeyError-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       UnboundKeyError::t
       'continuation)))
  (define &UnboundKeyError-message
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       UnboundKeyError::t
       'message)))
  (define &UnboundKeyError-irritants
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       UnboundKeyError::t
       'irritants)))
  (define &UnboundKeyError-where
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       UnboundKeyError::t
       'where)))
  (define &UnboundKeyError-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       UnboundKeyError::t
       'continuation)))
  (define &UnboundKeyError-message-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       UnboundKeyError::t
       'message)))
  (define &UnboundKeyError-irritants-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       UnboundKeyError::t
       'irritants)))
  (define &UnboundKeyError-where-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       UnboundKeyError::t
       'where)))
  (define UnboundKeyError:::init! Error:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     UnboundKeyError::t
     ':init!
     UnboundKeyError:::init!
     '#f))
  (define raise-unbound-key-error
    (lambda (_%where225273%_ _%message225274%_ . _%irritants225275%_)
      (let ((__tmp226405
             (let ((__obj226244
                    (##structure UnboundKeyError::t '#f '#f '#f '#f)))
               (let ()
                 (declare (not safe))
                 (UnboundKeyError:::init!
                  __obj226244
                  _%message225274%_
                  'where:
                  _%where225273%_
                  'irritants:
                  _%irritants225275%_))
               __obj226244)))
        (##fast-call raise __tmp226405))))
  (define unbound-key-error? UnboundKeyError?)
  (define Table::template::t
    (let ((__tmp226406 (cons interface-instance::t '())))
      (##fast-call
       make-class-type
       'Table::template::t
       'Table::template
       __tmp226406
       '(clear! copy delete! for-each length new ref set! update!)
       '((abstract: . #t) (struct: . #t))
       '#f)))
  (define Table::template::interface
    (let ((__obj226262 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj226262
         Table::template::t
         '((Table::template::clear!)
           (Table::template::copy)
           (Table::template::delete!)
           (Table::template::for-each)
           (Table::template::length)
           (Table::template::new)
           (Table::template::ref)
           (Table::template::set!)
           (Table::template::update!))))
      __obj226262))
  (let ()
    (##fast-call
     class-type-properties-put!
     Table::template::t
     'interface-descriptor:
     Table::template::interface))
  (define make-Table::template
    (lambda (_%obj225265%_)
      (let ((_g226263_ _%obj225265%_))
        (if (##structure-direct-instance-of? _g226263_ 'Table::template::t)
            _g226263_
            (let ()
              (##fast-call
               cast-adapt
               Table::template::interface
               _g226263_))))))
  (define try-Table::template
    (lambda (_%obj225257%_)
      (let ()
        (##fast-call try-cast Table::template::interface _%obj225257%_))))
  (define Table::template?
    (lambda (_%obj225255%_)
      (let ((__tmp226407 (##type-id Table::template::t)))
        (declare (not safe))
        (##structure-instance-of? _%obj225255%_ __tmp226407))))
  (define is-Table::template?
    (lambda (_%obj225252%_)
      (if (let ()
            (##fast-call satisfies? Table::template::interface _%obj225252%_))
          '#t
          '#f)))
  (define __Table::template-clear!
    (lambda (_%self209306225226%_)
      (let ((_%self209306225234%_ _%self209306225226%_))
        (declare (not safe))
        (let ((_%object225244225249%_
               (##unchecked-structure-ref _%self209306225234%_ '1 '#f 'clear!))
              (_%method225245225250%_
               (##unchecked-structure-ref
                _%self209306225234%_
                '2
                '#f
                'clear!)))
          (_%method225245225250%_ _%object225244225249%_)))))
  (define ::Table::template-clear!
    (lambda (_%self209307225200%_)
      (let ((_%self209307225208%_
             (let ((_g226265_ _%self209307225200%_))
               (if (##structure-direct-instance-of?
                    _g226265_
                    'Table::template::t)
                   _g226265_
                   (let ()
                     (##fast-call
                      cast-adapt
                      Table::template::interface
                      _g226265_))))))
        (declare (not safe))
        (let ((_%object225218225223%_
               (##unchecked-structure-ref _%self209307225208%_ '1 '#f 'clear!))
              (_%method225219225224%_
               (##unchecked-structure-ref
                _%self209307225208%_
                '2
                '#f
                'clear!)))
          (_%method225219225224%_ _%object225218225223%_)))))
  (define __Table::template-copy
    (lambda (_%self209311225174%_)
      (let ((_%self209311225182%_ _%self209311225174%_))
        (declare (not safe))
        (let ((_%object225192225197%_
               (##unchecked-structure-ref _%self209311225182%_ '1 '#f 'copy))
              (_%method225193225198%_
               (##unchecked-structure-ref _%self209311225182%_ '3 '#f 'copy)))
          (_%method225193225198%_ _%object225192225197%_)))))
  (define ::Table::template-copy
    (lambda (_%self209312225148%_)
      (let ((_%self209312225156%_
             (let ((_g226266_ _%self209312225148%_))
               (if (##structure-direct-instance-of?
                    _g226266_
                    'Table::template::t)
                   _g226266_
                   (let ()
                     (##fast-call
                      cast-adapt
                      Table::template::interface
                      _g226266_))))))
        (declare (not safe))
        (let ((_%object225166225171%_
               (##unchecked-structure-ref _%self209312225156%_ '1 '#f 'copy))
              (_%method225167225172%_
               (##unchecked-structure-ref _%self209312225156%_ '3 '#f 'copy)))
          (_%method225167225172%_ _%object225166225171%_)))))
  (define __Table::template-delete!
    (lambda (_%self209316225118%_ _%key225119%_)
      (let* ((_%self209316225127%_ _%self209316225118%_)
             (_%key225131%_ _%key225119%_))
        (declare (not safe))
        (let ((_%object225140225145%_
               (##unchecked-structure-ref
                _%self209316225127%_
                '1
                '#f
                'delete!))
              (_%method225141225146%_
               (##unchecked-structure-ref
                _%self209316225127%_
                '4
                '#f
                'delete!)))
          (_%method225141225146%_ _%object225140225145%_ _%key225131%_)))))
  (define ::Table::template-delete!
    (lambda (_%self209317225088%_ _%key225089%_)
      (let* ((_%self209317225097%_
              (let ((_g226267_ _%self209317225088%_))
                (if (##structure-direct-instance-of?
                     _g226267_
                     'Table::template::t)
                    _g226267_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g226267_)))))
             (_%key225101%_ _%key225089%_))
        (declare (not safe))
        (let ((_%object225110225115%_
               (##unchecked-structure-ref
                _%self209317225097%_
                '1
                '#f
                'delete!))
              (_%method225111225116%_
               (##unchecked-structure-ref
                _%self209317225097%_
                '4
                '#f
                'delete!)))
          (_%method225111225116%_ _%object225110225115%_ _%key225101%_)))))
  (define __Table::template-for-each
    (lambda (_%self209321225058%_ _%proc225059%_)
      (let* ((_%self209321225067%_ _%self209321225058%_)
             (_%proc225071%_ _%proc225059%_))
        (declare (not safe))
        (let ((_%object225080225085%_
               (##unchecked-structure-ref
                _%self209321225067%_
                '1
                '#f
                'for-each))
              (_%method225081225086%_
               (##unchecked-structure-ref
                _%self209321225067%_
                '5
                '#f
                'for-each)))
          (_%method225081225086%_ _%object225080225085%_ _%proc225071%_)))))
  (define ::Table::template-for-each
    (lambda (_%self209322225025%_ _%proc225026%_)
      (let* ((_%self209322225034%_
              (let ((_g226268_ _%self209322225025%_))
                (if (##structure-direct-instance-of?
                     _g226268_
                     'Table::template::t)
                    _g226268_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g226268_)))))
             (_%proc225041%_
              (let ((_%val225038%_ _%proc225026%_))
                (if (procedure? _%val225038%_)
                    _%val225038%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val225038%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object225050225055%_
               (##unchecked-structure-ref
                _%self209322225034%_
                '1
                '#f
                'for-each))
              (_%method225051225056%_
               (##unchecked-structure-ref
                _%self209322225034%_
                '5
                '#f
                'for-each)))
          (_%method225051225056%_ _%object225050225055%_ _%proc225041%_)))))
  (define __Table::template-length
    (lambda (_%self209326224999%_)
      (let ((_%self209326225007%_ _%self209326224999%_))
        (declare (not safe))
        (let ((_%object225017225022%_
               (##unchecked-structure-ref _%self209326225007%_ '1 '#f 'length))
              (_%method225018225023%_
               (##unchecked-structure-ref
                _%self209326225007%_
                '6
                '#f
                'length)))
          (_%method225018225023%_ _%object225017225022%_)))))
  (define ::Table::template-length
    (lambda (_%self209327224973%_)
      (let ((_%self209327224981%_
             (let ((_g226269_ _%self209327224973%_))
               (if (##structure-direct-instance-of?
                    _g226269_
                    'Table::template::t)
                   _g226269_
                   (let ()
                     (##fast-call
                      cast-adapt
                      Table::template::interface
                      _g226269_))))))
        (declare (not safe))
        (let ((_%object224991224996%_
               (##unchecked-structure-ref _%self209327224981%_ '1 '#f 'length))
              (_%method224992224997%_
               (##unchecked-structure-ref
                _%self209327224981%_
                '6
                '#f
                'length)))
          (_%method224992224997%_ _%object224991224996%_)))))
  (define __Table::template-new__%
    (lambda (_%self209331224933%_ _%size-hint224934%_)
      (let* ((_%self209331224942%_ _%self209331224933%_)
             (_%size-hint224946%_ _%size-hint224934%_))
        (declare (not safe))
        (let ((_%object224955224960%_
               (##unchecked-structure-ref _%self209331224942%_ '1 '#f 'new))
              (_%method224956224961%_
               (##unchecked-structure-ref _%self209331224942%_ '7 '#f 'new)))
          (_%method224956224961%_
           _%object224955224960%_
           _%size-hint224946%_)))))
  (define __Table::template-new__0
    (lambda (_%self209331224966%_)
      (let ((_%size-hint224968%_ '#f))
        (__Table::template-new__% _%self209331224966%_ _%size-hint224968%_))))
  (define __Table::template-new
    (lambda (_g226408_ #!optional (_g226409_ '#!missing-argument))
      (cond ((##eq? _g226409_ '#!missing-argument)
             (__Table::template-new__0 _g226408_))
            (else (__Table::template-new__% _g226408_ _g226409_)))))
  (define ::Table::template-new__%
    (lambda (_%self209332224883%_ _%size-hint224884%_)
      (let* ((_%self209332224893%_
              (let ((_g226270_ _%self209332224883%_))
                (if (##structure-direct-instance-of?
                     _g226270_
                     'Table::template::t)
                    _g226270_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g226270_)))))
             (_%size-hint224905%_
              (let ((_%val224897%_ _%size-hint224884%_))
                (if (or (not _%val224897%_) (fixnum? _%val224897%_))
                    _%val224897%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val224897%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object224914224919%_
               (##unchecked-structure-ref _%self209332224893%_ '1 '#f 'new))
              (_%method224915224920%_
               (##unchecked-structure-ref _%self209332224893%_ '7 '#f 'new)))
          (_%method224915224920%_
           _%object224914224919%_
           _%size-hint224905%_)))))
  (define ::Table::template-new__0
    (lambda (_%self209332224925%_)
      (let ((_%size-hint224927%_ '#f))
        (::Table::template-new__% _%self209332224925%_ _%size-hint224927%_))))
  (define ::Table::template-new
    (lambda (_g226410_ #!optional (_g226411_ '#!missing-argument))
      (cond ((##eq? _g226411_ '#!missing-argument)
             (::Table::template-new__0 _g226410_))
            (else (::Table::template-new__% _g226410_ _g226411_)))))
  (define __Table::template-ref
    (lambda (_%self209336224848%_ _%key224849%_ _%default224850%_)
      (let* ((_%self209336224858%_ _%self209336224848%_)
             (_%key224862%_ _%key224849%_)
             (_%default224865%_ _%default224850%_))
        (declare (not safe))
        (let ((_%object224874224879%_
               (##unchecked-structure-ref _%self209336224858%_ '1 '#f 'ref))
              (_%method224875224880%_
               (##unchecked-structure-ref _%self209336224858%_ '8 '#f 'ref)))
          (_%method224875224880%_
           _%object224874224879%_
           _%key224862%_
           _%default224865%_)))))
  (define ::Table::template-ref
    (lambda (_%self209337224814%_ _%key224815%_ _%default224816%_)
      (let* ((_%self209337224824%_
              (let ((_g226271_ _%self209337224814%_))
                (if (##structure-direct-instance-of?
                     _g226271_
                     'Table::template::t)
                    _g226271_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g226271_)))))
             (_%key224828%_ _%key224815%_)
             (_%default224831%_ _%default224816%_))
        (declare (not safe))
        (let ((_%object224840224845%_
               (##unchecked-structure-ref _%self209337224824%_ '1 '#f 'ref))
              (_%method224841224846%_
               (##unchecked-structure-ref _%self209337224824%_ '8 '#f 'ref)))
          (_%method224841224846%_
           _%object224840224845%_
           _%key224828%_
           _%default224831%_)))))
  (define __Table::template-set!
    (lambda (_%self209341224780%_ _%key224781%_ _%value224782%_)
      (let* ((_%self209341224790%_ _%self209341224780%_)
             (_%key224794%_ _%key224781%_)
             (_%value224797%_ _%value224782%_))
        (declare (not safe))
        (let ((_%object224806224811%_
               (##unchecked-structure-ref _%self209341224790%_ '1 '#f 'set!))
              (_%method224807224812%_
               (##unchecked-structure-ref _%self209341224790%_ '9 '#f 'set!)))
          (_%method224807224812%_
           _%object224806224811%_
           _%key224794%_
           _%value224797%_)))))
  (define ::Table::template-set!
    (lambda (_%self209342224745%_ _%key224746%_ _%value224747%_)
      (let* ((_%self209342224756%_
              (let ((_g226272_ _%self209342224745%_))
                (if (##structure-direct-instance-of?
                     _g226272_
                     'Table::template::t)
                    _g226272_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g226272_)))))
             (_%key224760%_ _%key224746%_)
             (_%value224763%_ _%value224747%_))
        (declare (not safe))
        (let ((_%object224772224777%_
               (##unchecked-structure-ref _%self209342224756%_ '1 '#f 'set!))
              (_%method224773224778%_
               (##unchecked-structure-ref _%self209342224756%_ '9 '#f 'set!)))
          (_%method224773224778%_
           _%object224772224777%_
           _%key224760%_
           _%value224763%_)))))
  (define __Table::template-update!
    (lambda (_%self209346224707%_
             _%key224708%_
             _%proc224709%_
             _%default224710%_)
      (let* ((_%self209346224718%_ _%self209346224707%_)
             (_%key224722%_ _%key224708%_)
             (_%proc224725%_ _%proc224709%_)
             (_%default224728%_ _%default224710%_))
        (declare (not safe))
        (let ((_%object224737224742%_
               (##unchecked-structure-ref
                _%self209346224718%_
                '1
                '#f
                'update!))
              (_%method224738224743%_
               (##unchecked-structure-ref
                _%self209346224718%_
                '10
                '#f
                'update!)))
          (_%method224738224743%_
           _%object224737224742%_
           _%key224722%_
           _%proc224725%_
           _%default224728%_)))))
  (define ::Table::template-update!
    (lambda (_%self209347224663%_
             _%key224664%_
             _%proc224666%_
             _%default224668%_)
      (let* ((_%self209347224677%_
              (let ((_g226273_ _%self209347224663%_))
                (if (##structure-direct-instance-of?
                     _g226273_
                     'Table::template::t)
                    _g226273_
                    (let ()
                      (##fast-call
                       cast-adapt
                       Table::template::interface
                       _g226273_)))))
             (_%key224681%_ _%key224664%_)
             (_%proc224687%_
              (let ((_%val224684%_ _%proc224666%_))
                (if (procedure? _%val224684%_)
                    _%val224684%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val224684%_))
                      '#!void))))
             (_%default224690%_ _%default224668%_))
        (declare (not safe))
        (let ((_%object224699224704%_
               (##unchecked-structure-ref
                _%self209347224677%_
                '1
                '#f
                'update!))
              (_%method224700224705%_
               (##unchecked-structure-ref
                _%self209347224677%_
                '10
                '#f
                'update!)))
          (_%method224700224705%_
           _%object224699224704%_
           _%key224681%_
           _%proc224687%_
           _%default224690%_)))))
  (define Table::instance? Table::template?)
  (define HashTable::t
    (let ((__tmp226412 (cons Table::template::t '())))
      (##fast-call
       make-class-type
       'HashTable::t
       'HashTable
       __tmp226412
       '()
       '((final: . #t) (struct: . #t))
       '#f)))
  (define HashTable::interface
    (let ((__obj226280 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj226280
         HashTable::t
         '((HashTable::clear! Table::template::clear!)
           (HashTable::copy Table::template::copy)
           (HashTable::delete! Table::template::delete!)
           (HashTable::for-each Table::template::for-each)
           (HashTable::length Table::template::length)
           (HashTable::new Table::template::new)
           (HashTable::ref Table::template::ref)
           (HashTable::set! Table::template::set!)
           (HashTable::update! Table::template::update!))))
      __obj226280))
  (let ()
    (##fast-call
     class-type-properties-put!
     HashTable::t
     'interface-descriptor:
     HashTable::interface))
  (define make-HashTable
    (lambda (_%obj224655%_)
      (let ((_g226281_ _%obj224655%_))
        (if (##structure-direct-instance-of? _g226281_ 'HashTable::t)
            _g226281_
            (let ()
              (##fast-call cast-adapt HashTable::interface _g226281_))))))
  (define try-HashTable
    (lambda (_%obj224647%_)
      (let () (##fast-call try-cast HashTable::interface _%obj224647%_))))
  (define HashTable?
    (lambda (_%obj224645%_)
      (let ((__tmp226413 (##type-id HashTable::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj224645%_ __tmp226413))))
  (define is-HashTable?
    (lambda (_%obj224642%_)
      (if (let () (##fast-call satisfies? HashTable::interface _%obj224642%_))
          '#t
          '#f)))
  (define __HashTable-clear!
    (lambda (_%self209469224616%_)
      (let ((_%self209469224624%_ _%self209469224616%_))
        (declare (not safe))
        (let ((_%object224634224639%_
               (##unchecked-structure-ref _%self209469224624%_ '1 '#f 'clear!))
              (_%method224635224640%_
               (##unchecked-structure-ref
                _%self209469224624%_
                '2
                '#f
                'clear!)))
          (_%method224635224640%_ _%object224634224639%_)))))
  (define ::HashTable-clear!
    (lambda (_%self209470224590%_)
      (let ((_%self209470224598%_
             (let ((_g226283_ _%self209470224590%_))
               (if (##structure-direct-instance-of? _g226283_ 'HashTable::t)
                   _g226283_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226283_))))))
        (declare (not safe))
        (let ((_%object224608224613%_
               (##unchecked-structure-ref _%self209470224598%_ '1 '#f 'clear!))
              (_%method224609224614%_
               (##unchecked-structure-ref
                _%self209470224598%_
                '2
                '#f
                'clear!)))
          (_%method224609224614%_ _%object224608224613%_)))))
  (define __HashTable-copy
    (lambda (_%self209474224564%_)
      (let ((_%self209474224572%_ _%self209474224564%_))
        (declare (not safe))
        (let ((_%object224582224587%_
               (##unchecked-structure-ref _%self209474224572%_ '1 '#f 'copy))
              (_%method224583224588%_
               (##unchecked-structure-ref _%self209474224572%_ '3 '#f 'copy)))
          (_%method224583224588%_ _%object224582224587%_)))))
  (define ::HashTable-copy
    (lambda (_%self209475224538%_)
      (let ((_%self209475224546%_
             (let ((_g226284_ _%self209475224538%_))
               (if (##structure-direct-instance-of? _g226284_ 'HashTable::t)
                   _g226284_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226284_))))))
        (declare (not safe))
        (let ((_%object224556224561%_
               (##unchecked-structure-ref _%self209475224546%_ '1 '#f 'copy))
              (_%method224557224562%_
               (##unchecked-structure-ref _%self209475224546%_ '3 '#f 'copy)))
          (_%method224557224562%_ _%object224556224561%_)))))
  (define __HashTable-delete!
    (lambda (_%self209479224508%_ _%key224509%_)
      (let* ((_%self209479224517%_ _%self209479224508%_)
             (_%key224521%_ _%key224509%_))
        (declare (not safe))
        (let ((_%object224530224535%_
               (##unchecked-structure-ref
                _%self209479224517%_
                '1
                '#f
                'delete!))
              (_%method224531224536%_
               (##unchecked-structure-ref
                _%self209479224517%_
                '4
                '#f
                'delete!)))
          (_%method224531224536%_ _%object224530224535%_ _%key224521%_)))))
  (define ::HashTable-delete!
    (lambda (_%self209480224478%_ _%key224479%_)
      (let* ((_%self209480224487%_
              (let ((_g226285_ _%self209480224478%_))
                (if (##structure-direct-instance-of? _g226285_ 'HashTable::t)
                    _g226285_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g226285_)))))
             (_%key224491%_ _%key224479%_))
        (declare (not safe))
        (let ((_%object224500224505%_
               (##unchecked-structure-ref
                _%self209480224487%_
                '1
                '#f
                'delete!))
              (_%method224501224506%_
               (##unchecked-structure-ref
                _%self209480224487%_
                '4
                '#f
                'delete!)))
          (_%method224501224506%_ _%object224500224505%_ _%key224491%_)))))
  (define __HashTable-for-each
    (lambda (_%self209484224448%_ _%proc224449%_)
      (let* ((_%self209484224457%_ _%self209484224448%_)
             (_%proc224461%_ _%proc224449%_))
        (declare (not safe))
        (let ((_%object224470224475%_
               (##unchecked-structure-ref
                _%self209484224457%_
                '1
                '#f
                'for-each))
              (_%method224471224476%_
               (##unchecked-structure-ref
                _%self209484224457%_
                '5
                '#f
                'for-each)))
          (_%method224471224476%_ _%object224470224475%_ _%proc224461%_)))))
  (define ::HashTable-for-each
    (lambda (_%self209485224415%_ _%proc224416%_)
      (let* ((_%self209485224424%_
              (let ((_g226286_ _%self209485224415%_))
                (if (##structure-direct-instance-of? _g226286_ 'HashTable::t)
                    _g226286_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g226286_)))))
             (_%proc224431%_
              (let ((_%val224428%_ _%proc224416%_))
                (if (procedure? _%val224428%_)
                    _%val224428%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val224428%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object224440224445%_
               (##unchecked-structure-ref
                _%self209485224424%_
                '1
                '#f
                'for-each))
              (_%method224441224446%_
               (##unchecked-structure-ref
                _%self209485224424%_
                '5
                '#f
                'for-each)))
          (_%method224441224446%_ _%object224440224445%_ _%proc224431%_)))))
  (define __HashTable-length
    (lambda (_%self209489224389%_)
      (let ((_%self209489224397%_ _%self209489224389%_))
        (declare (not safe))
        (let ((_%object224407224412%_
               (##unchecked-structure-ref _%self209489224397%_ '1 '#f 'length))
              (_%method224408224413%_
               (##unchecked-structure-ref
                _%self209489224397%_
                '6
                '#f
                'length)))
          (_%method224408224413%_ _%object224407224412%_)))))
  (define ::HashTable-length
    (lambda (_%self209490224363%_)
      (let ((_%self209490224371%_
             (let ((_g226287_ _%self209490224363%_))
               (if (##structure-direct-instance-of? _g226287_ 'HashTable::t)
                   _g226287_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226287_))))))
        (declare (not safe))
        (let ((_%object224381224386%_
               (##unchecked-structure-ref _%self209490224371%_ '1 '#f 'length))
              (_%method224382224387%_
               (##unchecked-structure-ref
                _%self209490224371%_
                '6
                '#f
                'length)))
          (_%method224382224387%_ _%object224381224386%_)))))
  (define __HashTable-new__%
    (lambda (_%self209494224323%_ _%size-hint224324%_)
      (let* ((_%self209494224332%_ _%self209494224323%_)
             (_%size-hint224336%_ _%size-hint224324%_))
        (declare (not safe))
        (let ((_%object224345224350%_
               (##unchecked-structure-ref _%self209494224332%_ '1 '#f 'new))
              (_%method224346224351%_
               (##unchecked-structure-ref _%self209494224332%_ '7 '#f 'new)))
          (_%method224346224351%_
           _%object224345224350%_
           _%size-hint224336%_)))))
  (define __HashTable-new__0
    (lambda (_%self209494224356%_)
      (let ((_%size-hint224358%_ '#f))
        (__HashTable-new__% _%self209494224356%_ _%size-hint224358%_))))
  (define __HashTable-new
    (lambda (_g226414_ #!optional (_g226415_ '#!missing-argument))
      (cond ((##eq? _g226415_ '#!missing-argument)
             (__HashTable-new__0 _g226414_))
            (else (__HashTable-new__% _g226414_ _g226415_)))))
  (define ::HashTable-new__%
    (lambda (_%self209495224273%_ _%size-hint224274%_)
      (let* ((_%self209495224283%_
              (let ((_g226288_ _%self209495224273%_))
                (if (##structure-direct-instance-of? _g226288_ 'HashTable::t)
                    _g226288_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g226288_)))))
             (_%size-hint224295%_
              (let ((_%val224287%_ _%size-hint224274%_))
                (if (or (not _%val224287%_) (fixnum? _%val224287%_))
                    _%val224287%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val224287%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object224304224309%_
               (##unchecked-structure-ref _%self209495224283%_ '1 '#f 'new))
              (_%method224305224310%_
               (##unchecked-structure-ref _%self209495224283%_ '7 '#f 'new)))
          (_%method224305224310%_
           _%object224304224309%_
           _%size-hint224295%_)))))
  (define ::HashTable-new__0
    (lambda (_%self209495224315%_)
      (let ((_%size-hint224317%_ '#f))
        (::HashTable-new__% _%self209495224315%_ _%size-hint224317%_))))
  (define ::HashTable-new
    (lambda (_g226416_ #!optional (_g226417_ '#!missing-argument))
      (cond ((##eq? _g226417_ '#!missing-argument)
             (::HashTable-new__0 _g226416_))
            (else (::HashTable-new__% _g226416_ _g226417_)))))
  (define __HashTable-ref
    (lambda (_%self209499224238%_ _%key224239%_ _%default224240%_)
      (let* ((_%self209499224248%_ _%self209499224238%_)
             (_%key224252%_ _%key224239%_)
             (_%default224255%_ _%default224240%_))
        (declare (not safe))
        (let ((_%object224264224269%_
               (##unchecked-structure-ref _%self209499224248%_ '1 '#f 'ref))
              (_%method224265224270%_
               (##unchecked-structure-ref _%self209499224248%_ '8 '#f 'ref)))
          (_%method224265224270%_
           _%object224264224269%_
           _%key224252%_
           _%default224255%_)))))
  (define ::HashTable-ref
    (lambda (_%self209500224204%_ _%key224205%_ _%default224206%_)
      (let* ((_%self209500224214%_
              (let ((_g226289_ _%self209500224204%_))
                (if (##structure-direct-instance-of? _g226289_ 'HashTable::t)
                    _g226289_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g226289_)))))
             (_%key224218%_ _%key224205%_)
             (_%default224221%_ _%default224206%_))
        (declare (not safe))
        (let ((_%object224230224235%_
               (##unchecked-structure-ref _%self209500224214%_ '1 '#f 'ref))
              (_%method224231224236%_
               (##unchecked-structure-ref _%self209500224214%_ '8 '#f 'ref)))
          (_%method224231224236%_
           _%object224230224235%_
           _%key224218%_
           _%default224221%_)))))
  (define __HashTable-set!
    (lambda (_%self209504224170%_ _%key224171%_ _%value224172%_)
      (let* ((_%self209504224180%_ _%self209504224170%_)
             (_%key224184%_ _%key224171%_)
             (_%value224187%_ _%value224172%_))
        (declare (not safe))
        (let ((_%object224196224201%_
               (##unchecked-structure-ref _%self209504224180%_ '1 '#f 'set!))
              (_%method224197224202%_
               (##unchecked-structure-ref _%self209504224180%_ '9 '#f 'set!)))
          (_%method224197224202%_
           _%object224196224201%_
           _%key224184%_
           _%value224187%_)))))
  (define ::HashTable-set!
    (lambda (_%self209505224135%_ _%key224136%_ _%value224137%_)
      (let* ((_%self209505224146%_
              (let ((_g226290_ _%self209505224135%_))
                (if (##structure-direct-instance-of? _g226290_ 'HashTable::t)
                    _g226290_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g226290_)))))
             (_%key224150%_ _%key224136%_)
             (_%value224153%_ _%value224137%_))
        (declare (not safe))
        (let ((_%object224162224167%_
               (##unchecked-structure-ref _%self209505224146%_ '1 '#f 'set!))
              (_%method224163224168%_
               (##unchecked-structure-ref _%self209505224146%_ '9 '#f 'set!)))
          (_%method224163224168%_
           _%object224162224167%_
           _%key224150%_
           _%value224153%_)))))
  (define __HashTable-update!
    (lambda (_%self209509224097%_
             _%key224098%_
             _%proc224099%_
             _%default224100%_)
      (let* ((_%self209509224108%_ _%self209509224097%_)
             (_%key224112%_ _%key224098%_)
             (_%proc224115%_ _%proc224099%_)
             (_%default224118%_ _%default224100%_))
        (declare (not safe))
        (let ((_%object224127224132%_
               (##unchecked-structure-ref
                _%self209509224108%_
                '1
                '#f
                'update!))
              (_%method224128224133%_
               (##unchecked-structure-ref
                _%self209509224108%_
                '10
                '#f
                'update!)))
          (_%method224128224133%_
           _%object224127224132%_
           _%key224112%_
           _%proc224115%_
           _%default224118%_)))))
  (define ::HashTable-update!
    (lambda (_%self209510224053%_
             _%key224054%_
             _%proc224056%_
             _%default224058%_)
      (let* ((_%self209510224067%_
              (let ((_g226291_ _%self209510224053%_))
                (if (##structure-direct-instance-of? _g226291_ 'HashTable::t)
                    _g226291_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g226291_)))))
             (_%key224071%_ _%key224054%_)
             (_%proc224077%_
              (let ((_%val224074%_ _%proc224056%_))
                (if (procedure? _%val224074%_)
                    _%val224074%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val224074%_))
                      '#!void))))
             (_%default224080%_ _%default224058%_))
        (declare (not safe))
        (let ((_%object224089224094%_
               (##unchecked-structure-ref
                _%self209510224067%_
                '1
                '#f
                'update!))
              (_%method224090224095%_
               (##unchecked-structure-ref
                _%self209510224067%_
                '10
                '#f
                'update!)))
          (_%method224090224095%_
           _%object224089224094%_
           _%key224071%_
           _%proc224077%_
           _%default224080%_)))))
  (let* ((_%check224049%_ identity)
         (__tmp226418 (lambda (_%_224051%_) _%check224049%_)))
    (##fast-call
     bind-method!__0
     HashTable::t
     '|[:0:]#Table::check-argument-0|
     __tmp226418))
  (let* ((_%check224043%_ identity)
         (__tmp226419 (lambda (_%_224046%_) _%check224043%_)))
    (##fast-call
     bind-method!__0
     HashTable::t
     '|[:0:]#Table::check-argument-1|
     __tmp226419))
  (define StringTable::t
    (let ((__tmp226420 (cons Table::template::t '())))
      (##fast-call
       make-class-type
       'StringTable::t
       'StringTable
       __tmp226420
       '()
       '((final: . #t) (struct: . #t))
       '#f)))
  (define StringTable::interface
    (let ((__obj226298 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj226298
         StringTable::t
         '((StringTable::clear! Table::template::clear!)
           (StringTable::copy Table::template::copy)
           (StringTable::delete! Table::template::delete!)
           (StringTable::for-each Table::template::for-each)
           (StringTable::length Table::template::length)
           (StringTable::new Table::template::new)
           (StringTable::ref Table::template::ref)
           (StringTable::set! Table::template::set!)
           (StringTable::update! Table::template::update!))))
      __obj226298))
  (let ()
    (##fast-call
     class-type-properties-put!
     StringTable::t
     'interface-descriptor:
     StringTable::interface))
  (define make-StringTable
    (lambda (_%obj224035%_)
      (let ((_g226299_ _%obj224035%_))
        (if (##structure-direct-instance-of? _g226299_ 'StringTable::t)
            _g226299_
            (let ()
              (##fast-call cast-adapt StringTable::interface _g226299_))))))
  (define try-StringTable
    (lambda (_%obj224027%_)
      (let () (##fast-call try-cast StringTable::interface _%obj224027%_))))
  (define StringTable?
    (lambda (_%obj224025%_)
      (let ((__tmp226421 (##type-id StringTable::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj224025%_ __tmp226421))))
  (define is-StringTable?
    (lambda (_%obj224022%_)
      (if (let ()
            (##fast-call satisfies? StringTable::interface _%obj224022%_))
          '#t
          '#f)))
  (define __StringTable-clear!
    (lambda (_%self209632223996%_)
      (let ((_%self209632224004%_ _%self209632223996%_))
        (declare (not safe))
        (let ((_%object224014224019%_
               (##unchecked-structure-ref _%self209632224004%_ '1 '#f 'clear!))
              (_%method224015224020%_
               (##unchecked-structure-ref
                _%self209632224004%_
                '2
                '#f
                'clear!)))
          (_%method224015224020%_ _%object224014224019%_)))))
  (define ::StringTable-clear!
    (lambda (_%self209633223970%_)
      (let ((_%self209633223978%_
             (let ((_g226301_ _%self209633223970%_))
               (if (##structure-direct-instance-of? _g226301_ 'StringTable::t)
                   _g226301_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g226301_))))))
        (declare (not safe))
        (let ((_%object223988223993%_
               (##unchecked-structure-ref _%self209633223978%_ '1 '#f 'clear!))
              (_%method223989223994%_
               (##unchecked-structure-ref
                _%self209633223978%_
                '2
                '#f
                'clear!)))
          (_%method223989223994%_ _%object223988223993%_)))))
  (define __StringTable-copy
    (lambda (_%self209637223944%_)
      (let ((_%self209637223952%_ _%self209637223944%_))
        (declare (not safe))
        (let ((_%object223962223967%_
               (##unchecked-structure-ref _%self209637223952%_ '1 '#f 'copy))
              (_%method223963223968%_
               (##unchecked-structure-ref _%self209637223952%_ '3 '#f 'copy)))
          (_%method223963223968%_ _%object223962223967%_)))))
  (define ::StringTable-copy
    (lambda (_%self209638223918%_)
      (let ((_%self209638223926%_
             (let ((_g226302_ _%self209638223918%_))
               (if (##structure-direct-instance-of? _g226302_ 'StringTable::t)
                   _g226302_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g226302_))))))
        (declare (not safe))
        (let ((_%object223936223941%_
               (##unchecked-structure-ref _%self209638223926%_ '1 '#f 'copy))
              (_%method223937223942%_
               (##unchecked-structure-ref _%self209638223926%_ '3 '#f 'copy)))
          (_%method223937223942%_ _%object223936223941%_)))))
  (define __StringTable-delete!
    (lambda (_%self209642223888%_ _%key223889%_)
      (let* ((_%self209642223897%_ _%self209642223888%_)
             (_%key223901%_ _%key223889%_))
        (declare (not safe))
        (let ((_%object223910223915%_
               (##unchecked-structure-ref
                _%self209642223897%_
                '1
                '#f
                'delete!))
              (_%method223911223916%_
               (##unchecked-structure-ref
                _%self209642223897%_
                '4
                '#f
                'delete!)))
          (_%method223911223916%_ _%object223910223915%_ _%key223901%_)))))
  (define ::StringTable-delete!
    (lambda (_%self209643223855%_ _%key223856%_)
      (let* ((_%self209643223864%_
              (let ((_g226303_ _%self209643223855%_))
                (if (##structure-direct-instance-of? _g226303_ 'StringTable::t)
                    _g226303_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g226303_)))))
             (_%key223871%_
              (let ((_%val223868%_ _%key223856%_))
                (if (string? _%val223868%_)
                    _%val223868%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(string? val)
                         'value:
                         _%val223868%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object223880223885%_
               (##unchecked-structure-ref
                _%self209643223864%_
                '1
                '#f
                'delete!))
              (_%method223881223886%_
               (##unchecked-structure-ref
                _%self209643223864%_
                '4
                '#f
                'delete!)))
          (_%method223881223886%_ _%object223880223885%_ _%key223871%_)))))
  (define __StringTable-for-each
    (lambda (_%self209647223825%_ _%proc223826%_)
      (let* ((_%self209647223834%_ _%self209647223825%_)
             (_%proc223838%_ _%proc223826%_))
        (declare (not safe))
        (let ((_%object223847223852%_
               (##unchecked-structure-ref
                _%self209647223834%_
                '1
                '#f
                'for-each))
              (_%method223848223853%_
               (##unchecked-structure-ref
                _%self209647223834%_
                '5
                '#f
                'for-each)))
          (_%method223848223853%_ _%object223847223852%_ _%proc223838%_)))))
  (define ::StringTable-for-each
    (lambda (_%self209648223792%_ _%proc223793%_)
      (let* ((_%self209648223801%_
              (let ((_g226304_ _%self209648223792%_))
                (if (##structure-direct-instance-of? _g226304_ 'StringTable::t)
                    _g226304_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g226304_)))))
             (_%proc223808%_
              (let ((_%val223805%_ _%proc223793%_))
                (if (procedure? _%val223805%_)
                    _%val223805%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val223805%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object223817223822%_
               (##unchecked-structure-ref
                _%self209648223801%_
                '1
                '#f
                'for-each))
              (_%method223818223823%_
               (##unchecked-structure-ref
                _%self209648223801%_
                '5
                '#f
                'for-each)))
          (_%method223818223823%_ _%object223817223822%_ _%proc223808%_)))))
  (define __StringTable-length
    (lambda (_%self209652223766%_)
      (let ((_%self209652223774%_ _%self209652223766%_))
        (declare (not safe))
        (let ((_%object223784223789%_
               (##unchecked-structure-ref _%self209652223774%_ '1 '#f 'length))
              (_%method223785223790%_
               (##unchecked-structure-ref
                _%self209652223774%_
                '6
                '#f
                'length)))
          (_%method223785223790%_ _%object223784223789%_)))))
  (define ::StringTable-length
    (lambda (_%self209653223740%_)
      (let ((_%self209653223748%_
             (let ((_g226305_ _%self209653223740%_))
               (if (##structure-direct-instance-of? _g226305_ 'StringTable::t)
                   _g226305_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g226305_))))))
        (declare (not safe))
        (let ((_%object223758223763%_
               (##unchecked-structure-ref _%self209653223748%_ '1 '#f 'length))
              (_%method223759223764%_
               (##unchecked-structure-ref
                _%self209653223748%_
                '6
                '#f
                'length)))
          (_%method223759223764%_ _%object223758223763%_)))))
  (define __StringTable-new__%
    (lambda (_%self209657223700%_ _%size-hint223701%_)
      (let* ((_%self209657223709%_ _%self209657223700%_)
             (_%size-hint223713%_ _%size-hint223701%_))
        (declare (not safe))
        (let ((_%object223722223727%_
               (##unchecked-structure-ref _%self209657223709%_ '1 '#f 'new))
              (_%method223723223728%_
               (##unchecked-structure-ref _%self209657223709%_ '7 '#f 'new)))
          (_%method223723223728%_
           _%object223722223727%_
           _%size-hint223713%_)))))
  (define __StringTable-new__0
    (lambda (_%self209657223733%_)
      (let ((_%size-hint223735%_ '#f))
        (__StringTable-new__% _%self209657223733%_ _%size-hint223735%_))))
  (define __StringTable-new
    (lambda (_g226422_ #!optional (_g226423_ '#!missing-argument))
      (cond ((##eq? _g226423_ '#!missing-argument)
             (__StringTable-new__0 _g226422_))
            (else (__StringTable-new__% _g226422_ _g226423_)))))
  (define ::StringTable-new__%
    (lambda (_%self209658223650%_ _%size-hint223651%_)
      (let* ((_%self209658223660%_
              (let ((_g226306_ _%self209658223650%_))
                (if (##structure-direct-instance-of? _g226306_ 'StringTable::t)
                    _g226306_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g226306_)))))
             (_%size-hint223672%_
              (let ((_%val223664%_ _%size-hint223651%_))
                (if (or (not _%val223664%_) (fixnum? _%val223664%_))
                    _%val223664%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val223664%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object223681223686%_
               (##unchecked-structure-ref _%self209658223660%_ '1 '#f 'new))
              (_%method223682223687%_
               (##unchecked-structure-ref _%self209658223660%_ '7 '#f 'new)))
          (_%method223682223687%_
           _%object223681223686%_
           _%size-hint223672%_)))))
  (define ::StringTable-new__0
    (lambda (_%self209658223692%_)
      (let ((_%size-hint223694%_ '#f))
        (::StringTable-new__% _%self209658223692%_ _%size-hint223694%_))))
  (define ::StringTable-new
    (lambda (_g226424_ #!optional (_g226425_ '#!missing-argument))
      (cond ((##eq? _g226425_ '#!missing-argument)
             (::StringTable-new__0 _g226424_))
            (else (::StringTable-new__% _g226424_ _g226425_)))))
  (define __StringTable-ref
    (lambda (_%self209662223615%_ _%key223616%_ _%default223617%_)
      (let* ((_%self209662223625%_ _%self209662223615%_)
             (_%key223629%_ _%key223616%_)
             (_%default223632%_ _%default223617%_))
        (declare (not safe))
        (let ((_%object223641223646%_
               (##unchecked-structure-ref _%self209662223625%_ '1 '#f 'ref))
              (_%method223642223647%_
               (##unchecked-structure-ref _%self209662223625%_ '8 '#f 'ref)))
          (_%method223642223647%_
           _%object223641223646%_
           _%key223629%_
           _%default223632%_)))))
  (define ::StringTable-ref
    (lambda (_%self209663223578%_ _%key223579%_ _%default223580%_)
      (let* ((_%self209663223588%_
              (let ((_g226307_ _%self209663223578%_))
                (if (##structure-direct-instance-of? _g226307_ 'StringTable::t)
                    _g226307_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g226307_)))))
             (_%key223595%_
              (let ((_%val223592%_ _%key223579%_))
                (if (string? _%val223592%_)
                    _%val223592%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(string? val)
                         'value:
                         _%val223592%_))
                      '#!void))))
             (_%default223598%_ _%default223580%_))
        (declare (not safe))
        (let ((_%object223607223612%_
               (##unchecked-structure-ref _%self209663223588%_ '1 '#f 'ref))
              (_%method223608223613%_
               (##unchecked-structure-ref _%self209663223588%_ '8 '#f 'ref)))
          (_%method223608223613%_
           _%object223607223612%_
           _%key223595%_
           _%default223598%_)))))
  (define __StringTable-set!
    (lambda (_%self209667223544%_ _%key223545%_ _%value223546%_)
      (let* ((_%self209667223554%_ _%self209667223544%_)
             (_%key223558%_ _%key223545%_)
             (_%value223561%_ _%value223546%_))
        (declare (not safe))
        (let ((_%object223570223575%_
               (##unchecked-structure-ref _%self209667223554%_ '1 '#f 'set!))
              (_%method223571223576%_
               (##unchecked-structure-ref _%self209667223554%_ '9 '#f 'set!)))
          (_%method223571223576%_
           _%object223570223575%_
           _%key223558%_
           _%value223561%_)))))
  (define ::StringTable-set!
    (lambda (_%self209668223506%_ _%key223507%_ _%value223508%_)
      (let* ((_%self209668223517%_
              (let ((_g226308_ _%self209668223506%_))
                (if (##structure-direct-instance-of? _g226308_ 'StringTable::t)
                    _g226308_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g226308_)))))
             (_%key223524%_
              (let ((_%val223521%_ _%key223507%_))
                (if (string? _%val223521%_)
                    _%val223521%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(string? val)
                         'value:
                         _%val223521%_))
                      '#!void))))
             (_%value223527%_ _%value223508%_))
        (declare (not safe))
        (let ((_%object223536223541%_
               (##unchecked-structure-ref _%self209668223517%_ '1 '#f 'set!))
              (_%method223537223542%_
               (##unchecked-structure-ref _%self209668223517%_ '9 '#f 'set!)))
          (_%method223537223542%_
           _%object223536223541%_
           _%key223524%_
           _%value223527%_)))))
  (define __StringTable-update!
    (lambda (_%self209672223468%_
             _%key223469%_
             _%proc223470%_
             _%default223471%_)
      (let* ((_%self209672223479%_ _%self209672223468%_)
             (_%key223483%_ _%key223469%_)
             (_%proc223486%_ _%proc223470%_)
             (_%default223489%_ _%default223471%_))
        (declare (not safe))
        (let ((_%object223498223503%_
               (##unchecked-structure-ref
                _%self209672223479%_
                '1
                '#f
                'update!))
              (_%method223499223504%_
               (##unchecked-structure-ref
                _%self209672223479%_
                '10
                '#f
                'update!)))
          (_%method223499223504%_
           _%object223498223503%_
           _%key223483%_
           _%proc223486%_
           _%default223489%_)))))
  (define ::StringTable-update!
    (lambda (_%self209673223421%_
             _%key223422%_
             _%proc223424%_
             _%default223426%_)
      (let* ((_%self209673223435%_
              (let ((_g226309_ _%self209673223421%_))
                (if (##structure-direct-instance-of? _g226309_ 'StringTable::t)
                    _g226309_
                    (let ()
                      (##fast-call
                       cast-adapt
                       StringTable::interface
                       _g226309_)))))
             (_%key223442%_
              (let ((_%val223439%_ _%key223422%_))
                (if (string? _%val223439%_)
                    _%val223439%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(string? val)
                         'value:
                         _%val223439%_))
                      '#!void))))
             (_%proc223448%_
              (let ((_%val223445%_ _%proc223424%_))
                (if (procedure? _%val223445%_)
                    _%val223445%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val223445%_))
                      '#!void))))
             (_%default223451%_ _%default223426%_))
        (declare (not safe))
        (let ((_%object223460223465%_
               (##unchecked-structure-ref
                _%self209673223435%_
                '1
                '#f
                'update!))
              (_%method223461223466%_
               (##unchecked-structure-ref
                _%self209673223435%_
                '10
                '#f
                'update!)))
          (_%method223461223466%_
           _%object223460223465%_
           _%key223442%_
           _%proc223448%_
           _%default223451%_)))))
  (let* ((_%check223417%_
          (lambda (_%x223411%_)
            (let ((_%val223414%_ _%x223411%_))
              (if (string? _%val223414%_)
                  _%val223414%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       'gerbil/runtime/hash
                       'contract:
                       '(string? val)
                       'value:
                       _%val223414%_))
                    '#!void)))))
         (__tmp226426 (lambda (_%_223419%_) _%check223417%_)))
    (##fast-call
     bind-method!__0
     StringTable::t
     '|[:0:]#Table::check-argument-0|
     __tmp226426))
  (let* ((_%check223405%_ identity)
         (__tmp226427 (lambda (_%_223408%_) _%check223405%_)))
    (##fast-call
     bind-method!__0
     StringTable::t
     '|[:0:]#Table::check-argument-1|
     __tmp226427))
  (define SymbolicTable::t
    (let ((__tmp226428 (cons Table::template::t '())))
      (##fast-call
       make-class-type
       'SymbolicTable::t
       'SymbolicTable
       __tmp226428
       '()
       '((final: . #t) (struct: . #t))
       '#f)))
  (define SymbolicTable::interface
    (let ((__obj226316 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj226316
         SymbolicTable::t
         '((SymbolicTable::clear! Table::template::clear!)
           (SymbolicTable::copy Table::template::copy)
           (SymbolicTable::delete! Table::template::delete!)
           (SymbolicTable::for-each Table::template::for-each)
           (SymbolicTable::length Table::template::length)
           (SymbolicTable::new Table::template::new)
           (SymbolicTable::ref Table::template::ref)
           (SymbolicTable::set! Table::template::set!)
           (SymbolicTable::update! Table::template::update!))))
      __obj226316))
  (let ()
    (##fast-call
     class-type-properties-put!
     SymbolicTable::t
     'interface-descriptor:
     SymbolicTable::interface))
  (define make-SymbolicTable
    (lambda (_%obj223397%_)
      (let ((_g226317_ _%obj223397%_))
        (if (##structure-direct-instance-of? _g226317_ 'SymbolicTable::t)
            _g226317_
            (let ()
              (##fast-call cast-adapt SymbolicTable::interface _g226317_))))))
  (define try-SymbolicTable
    (lambda (_%obj223389%_)
      (let () (##fast-call try-cast SymbolicTable::interface _%obj223389%_))))
  (define SymbolicTable?
    (lambda (_%obj223387%_)
      (let ((__tmp226429 (##type-id SymbolicTable::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj223387%_ __tmp226429))))
  (define is-SymbolicTable?
    (lambda (_%obj223384%_)
      (if (let ()
            (##fast-call satisfies? SymbolicTable::interface _%obj223384%_))
          '#t
          '#f)))
  (define __SymbolicTable-clear!
    (lambda (_%self209795223358%_)
      (let ((_%self209795223366%_ _%self209795223358%_))
        (declare (not safe))
        (let ((_%object223376223381%_
               (##unchecked-structure-ref _%self209795223366%_ '1 '#f 'clear!))
              (_%method223377223382%_
               (##unchecked-structure-ref
                _%self209795223366%_
                '2
                '#f
                'clear!)))
          (_%method223377223382%_ _%object223376223381%_)))))
  (define ::SymbolicTable-clear!
    (lambda (_%self209796223332%_)
      (let ((_%self209796223340%_
             (let ((_g226319_ _%self209796223332%_))
               (if (##structure-direct-instance-of?
                    _g226319_
                    'SymbolicTable::t)
                   _g226319_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g226319_))))))
        (declare (not safe))
        (let ((_%object223350223355%_
               (##unchecked-structure-ref _%self209796223340%_ '1 '#f 'clear!))
              (_%method223351223356%_
               (##unchecked-structure-ref
                _%self209796223340%_
                '2
                '#f
                'clear!)))
          (_%method223351223356%_ _%object223350223355%_)))))
  (define __SymbolicTable-copy
    (lambda (_%self209800223306%_)
      (let ((_%self209800223314%_ _%self209800223306%_))
        (declare (not safe))
        (let ((_%object223324223329%_
               (##unchecked-structure-ref _%self209800223314%_ '1 '#f 'copy))
              (_%method223325223330%_
               (##unchecked-structure-ref _%self209800223314%_ '3 '#f 'copy)))
          (_%method223325223330%_ _%object223324223329%_)))))
  (define ::SymbolicTable-copy
    (lambda (_%self209801223280%_)
      (let ((_%self209801223288%_
             (let ((_g226320_ _%self209801223280%_))
               (if (##structure-direct-instance-of?
                    _g226320_
                    'SymbolicTable::t)
                   _g226320_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g226320_))))))
        (declare (not safe))
        (let ((_%object223298223303%_
               (##unchecked-structure-ref _%self209801223288%_ '1 '#f 'copy))
              (_%method223299223304%_
               (##unchecked-structure-ref _%self209801223288%_ '3 '#f 'copy)))
          (_%method223299223304%_ _%object223298223303%_)))))
  (define __SymbolicTable-delete!
    (lambda (_%self209805223250%_ _%key223251%_)
      (let* ((_%self209805223259%_ _%self209805223250%_)
             (_%key223263%_ _%key223251%_))
        (declare (not safe))
        (let ((_%object223272223277%_
               (##unchecked-structure-ref
                _%self209805223259%_
                '1
                '#f
                'delete!))
              (_%method223273223278%_
               (##unchecked-structure-ref
                _%self209805223259%_
                '4
                '#f
                'delete!)))
          (_%method223273223278%_ _%object223272223277%_ _%key223263%_)))))
  (define ::SymbolicTable-delete!
    (lambda (_%self209806223217%_ _%key223218%_)
      (let* ((_%self209806223226%_
              (let ((_g226321_ _%self209806223217%_))
                (if (##structure-direct-instance-of?
                     _g226321_
                     'SymbolicTable::t)
                    _g226321_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g226321_)))))
             (_%key223233%_
              (let ((_%val223230%_ _%key223218%_))
                (if (let () (##fast-call symbolic? _%val223230%_))
                    _%val223230%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(symbolic? val)
                         'value:
                         _%val223230%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object223242223247%_
               (##unchecked-structure-ref
                _%self209806223226%_
                '1
                '#f
                'delete!))
              (_%method223243223248%_
               (##unchecked-structure-ref
                _%self209806223226%_
                '4
                '#f
                'delete!)))
          (_%method223243223248%_ _%object223242223247%_ _%key223233%_)))))
  (define __SymbolicTable-for-each
    (lambda (_%self209810223187%_ _%proc223188%_)
      (let* ((_%self209810223196%_ _%self209810223187%_)
             (_%proc223200%_ _%proc223188%_))
        (declare (not safe))
        (let ((_%object223209223214%_
               (##unchecked-structure-ref
                _%self209810223196%_
                '1
                '#f
                'for-each))
              (_%method223210223215%_
               (##unchecked-structure-ref
                _%self209810223196%_
                '5
                '#f
                'for-each)))
          (_%method223210223215%_ _%object223209223214%_ _%proc223200%_)))))
  (define ::SymbolicTable-for-each
    (lambda (_%self209811223154%_ _%proc223155%_)
      (let* ((_%self209811223163%_
              (let ((_g226322_ _%self209811223154%_))
                (if (##structure-direct-instance-of?
                     _g226322_
                     'SymbolicTable::t)
                    _g226322_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g226322_)))))
             (_%proc223170%_
              (let ((_%val223167%_ _%proc223155%_))
                (if (procedure? _%val223167%_)
                    _%val223167%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val223167%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object223179223184%_
               (##unchecked-structure-ref
                _%self209811223163%_
                '1
                '#f
                'for-each))
              (_%method223180223185%_
               (##unchecked-structure-ref
                _%self209811223163%_
                '5
                '#f
                'for-each)))
          (_%method223180223185%_ _%object223179223184%_ _%proc223170%_)))))
  (define __SymbolicTable-length
    (lambda (_%self209815223128%_)
      (let ((_%self209815223136%_ _%self209815223128%_))
        (declare (not safe))
        (let ((_%object223146223151%_
               (##unchecked-structure-ref _%self209815223136%_ '1 '#f 'length))
              (_%method223147223152%_
               (##unchecked-structure-ref
                _%self209815223136%_
                '6
                '#f
                'length)))
          (_%method223147223152%_ _%object223146223151%_)))))
  (define ::SymbolicTable-length
    (lambda (_%self209816223102%_)
      (let ((_%self209816223110%_
             (let ((_g226323_ _%self209816223102%_))
               (if (##structure-direct-instance-of?
                    _g226323_
                    'SymbolicTable::t)
                   _g226323_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g226323_))))))
        (declare (not safe))
        (let ((_%object223120223125%_
               (##unchecked-structure-ref _%self209816223110%_ '1 '#f 'length))
              (_%method223121223126%_
               (##unchecked-structure-ref
                _%self209816223110%_
                '6
                '#f
                'length)))
          (_%method223121223126%_ _%object223120223125%_)))))
  (define __SymbolicTable-new__%
    (lambda (_%self209820223062%_ _%size-hint223063%_)
      (let* ((_%self209820223071%_ _%self209820223062%_)
             (_%size-hint223075%_ _%size-hint223063%_))
        (declare (not safe))
        (let ((_%object223084223089%_
               (##unchecked-structure-ref _%self209820223071%_ '1 '#f 'new))
              (_%method223085223090%_
               (##unchecked-structure-ref _%self209820223071%_ '7 '#f 'new)))
          (_%method223085223090%_
           _%object223084223089%_
           _%size-hint223075%_)))))
  (define __SymbolicTable-new__0
    (lambda (_%self209820223095%_)
      (let ((_%size-hint223097%_ '#f))
        (__SymbolicTable-new__% _%self209820223095%_ _%size-hint223097%_))))
  (define __SymbolicTable-new
    (lambda (_g226430_ #!optional (_g226431_ '#!missing-argument))
      (cond ((##eq? _g226431_ '#!missing-argument)
             (__SymbolicTable-new__0 _g226430_))
            (else (__SymbolicTable-new__% _g226430_ _g226431_)))))
  (define ::SymbolicTable-new__%
    (lambda (_%self209821223012%_ _%size-hint223013%_)
      (let* ((_%self209821223022%_
              (let ((_g226324_ _%self209821223012%_))
                (if (##structure-direct-instance-of?
                     _g226324_
                     'SymbolicTable::t)
                    _g226324_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g226324_)))))
             (_%size-hint223034%_
              (let ((_%val223026%_ _%size-hint223013%_))
                (if (or (not _%val223026%_) (fixnum? _%val223026%_))
                    _%val223026%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val223026%_))
                      '#!void)))))
        (declare (not safe))
        (let ((_%object223043223048%_
               (##unchecked-structure-ref _%self209821223022%_ '1 '#f 'new))
              (_%method223044223049%_
               (##unchecked-structure-ref _%self209821223022%_ '7 '#f 'new)))
          (_%method223044223049%_
           _%object223043223048%_
           _%size-hint223034%_)))))
  (define ::SymbolicTable-new__0
    (lambda (_%self209821223054%_)
      (let ((_%size-hint223056%_ '#f))
        (::SymbolicTable-new__% _%self209821223054%_ _%size-hint223056%_))))
  (define ::SymbolicTable-new
    (lambda (_g226432_ #!optional (_g226433_ '#!missing-argument))
      (cond ((##eq? _g226433_ '#!missing-argument)
             (::SymbolicTable-new__0 _g226432_))
            (else (::SymbolicTable-new__% _g226432_ _g226433_)))))
  (define __SymbolicTable-ref
    (lambda (_%self209825222977%_ _%key222978%_ _%default222979%_)
      (let* ((_%self209825222987%_ _%self209825222977%_)
             (_%key222991%_ _%key222978%_)
             (_%default222994%_ _%default222979%_))
        (declare (not safe))
        (let ((_%object223003223008%_
               (##unchecked-structure-ref _%self209825222987%_ '1 '#f 'ref))
              (_%method223004223009%_
               (##unchecked-structure-ref _%self209825222987%_ '8 '#f 'ref)))
          (_%method223004223009%_
           _%object223003223008%_
           _%key222991%_
           _%default222994%_)))))
  (define ::SymbolicTable-ref
    (lambda (_%self209826222940%_ _%key222941%_ _%default222942%_)
      (let* ((_%self209826222950%_
              (let ((_g226325_ _%self209826222940%_))
                (if (##structure-direct-instance-of?
                     _g226325_
                     'SymbolicTable::t)
                    _g226325_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g226325_)))))
             (_%key222957%_
              (let ((_%val222954%_ _%key222941%_))
                (if (let () (##fast-call symbolic? _%val222954%_))
                    _%val222954%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(symbolic? val)
                         'value:
                         _%val222954%_))
                      '#!void))))
             (_%default222960%_ _%default222942%_))
        (declare (not safe))
        (let ((_%object222969222974%_
               (##unchecked-structure-ref _%self209826222950%_ '1 '#f 'ref))
              (_%method222970222975%_
               (##unchecked-structure-ref _%self209826222950%_ '8 '#f 'ref)))
          (_%method222970222975%_
           _%object222969222974%_
           _%key222957%_
           _%default222960%_)))))
  (define __SymbolicTable-set!
    (lambda (_%self209830222906%_ _%key222907%_ _%value222908%_)
      (let* ((_%self209830222916%_ _%self209830222906%_)
             (_%key222920%_ _%key222907%_)
             (_%value222923%_ _%value222908%_))
        (declare (not safe))
        (let ((_%object222932222937%_
               (##unchecked-structure-ref _%self209830222916%_ '1 '#f 'set!))
              (_%method222933222938%_
               (##unchecked-structure-ref _%self209830222916%_ '9 '#f 'set!)))
          (_%method222933222938%_
           _%object222932222937%_
           _%key222920%_
           _%value222923%_)))))
  (define ::SymbolicTable-set!
    (lambda (_%self209831222868%_ _%key222869%_ _%value222870%_)
      (let* ((_%self209831222879%_
              (let ((_g226326_ _%self209831222868%_))
                (if (##structure-direct-instance-of?
                     _g226326_
                     'SymbolicTable::t)
                    _g226326_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g226326_)))))
             (_%key222886%_
              (let ((_%val222883%_ _%key222869%_))
                (if (let () (##fast-call symbolic? _%val222883%_))
                    _%val222883%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(symbolic? val)
                         'value:
                         _%val222883%_))
                      '#!void))))
             (_%value222889%_ _%value222870%_))
        (declare (not safe))
        (let ((_%object222898222903%_
               (##unchecked-structure-ref _%self209831222879%_ '1 '#f 'set!))
              (_%method222899222904%_
               (##unchecked-structure-ref _%self209831222879%_ '9 '#f 'set!)))
          (_%method222899222904%_
           _%object222898222903%_
           _%key222886%_
           _%value222889%_)))))
  (define __SymbolicTable-update!
    (lambda (_%self209835222830%_
             _%key222831%_
             _%proc222832%_
             _%default222833%_)
      (let* ((_%self209835222841%_ _%self209835222830%_)
             (_%key222845%_ _%key222831%_)
             (_%proc222848%_ _%proc222832%_)
             (_%default222851%_ _%default222833%_))
        (declare (not safe))
        (let ((_%object222860222865%_
               (##unchecked-structure-ref
                _%self209835222841%_
                '1
                '#f
                'update!))
              (_%method222861222866%_
               (##unchecked-structure-ref
                _%self209835222841%_
                '10
                '#f
                'update!)))
          (_%method222861222866%_
           _%object222860222865%_
           _%key222845%_
           _%proc222848%_
           _%default222851%_)))))
  (define ::SymbolicTable-update!
    (lambda (_%self209836222783%_
             _%key222784%_
             _%proc222786%_
             _%default222788%_)
      (let* ((_%self209836222797%_
              (let ((_g226327_ _%self209836222783%_))
                (if (##structure-direct-instance-of?
                     _g226327_
                     'SymbolicTable::t)
                    _g226327_
                    (let ()
                      (##fast-call
                       cast-adapt
                       SymbolicTable::interface
                       _g226327_)))))
             (_%key222804%_
              (let ((_%val222801%_ _%key222784%_))
                (if (let () (##fast-call symbolic? _%val222801%_))
                    _%val222801%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(symbolic? val)
                         'value:
                         _%val222801%_))
                      '#!void))))
             (_%proc222810%_
              (let ((_%val222807%_ _%proc222786%_))
                (if (procedure? _%val222807%_)
                    _%val222807%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val222807%_))
                      '#!void))))
             (_%default222813%_ _%default222788%_))
        (declare (not safe))
        (let ((_%object222822222827%_
               (##unchecked-structure-ref
                _%self209836222797%_
                '1
                '#f
                'update!))
              (_%method222823222828%_
               (##unchecked-structure-ref
                _%self209836222797%_
                '10
                '#f
                'update!)))
          (_%method222823222828%_
           _%object222822222827%_
           _%key222804%_
           _%proc222810%_
           _%default222813%_)))))
  (let* ((_%check222779%_
          (lambda (_%x222773%_)
            (let ((_%val222776%_ _%x222773%_))
              (if (let () (##fast-call symbolic? _%val222776%_))
                  _%val222776%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       'gerbil/runtime/hash
                       'contract:
                       '(symbolic? val)
                       'value:
                       _%val222776%_))
                    '#!void)))))
         (__tmp226434 (lambda (_%_222781%_) _%check222779%_)))
    (##fast-call
     bind-method!__0
     SymbolicTable::t
     '|[:0:]#Table::check-argument-0|
     __tmp226434))
  (let* ((_%check222767%_ identity)
         (__tmp226435 (lambda (_%_222770%_) _%check222767%_)))
    (##fast-call
     bind-method!__0
     SymbolicTable::t
     '|[:0:]#Table::check-argument-1|
     __tmp226435))
  (define Locker::t
    (let ((__tmp226436 (cons interface-instance::t '())))
      (##fast-call
       make-class-type
       'Locker::t
       'Locker
       __tmp226436
       '(read-lock! read-unlock! write-lock! write-unlock!)
       '((final: . #t) (struct: . #t))
       '#f)))
  (define Locker::interface
    (let ((__obj226328 (##structure interface-descriptor::t '#f '#f '#f)))
      (let ()
        (##fast-call
         interface-descriptor:::init!
         __obj226328
         Locker::t
         '((Locker::read-lock!)
           (Locker::read-unlock!)
           (Locker::write-lock!)
           (Locker::write-unlock!))))
      __obj226328))
  (let ()
    (##fast-call
     class-type-properties-put!
     Locker::t
     'interface-descriptor:
     Locker::interface))
  (define make-Locker
    (lambda (_%obj222759%_)
      (let ((_g226329_ _%obj222759%_))
        (if (##structure-direct-instance-of? _g226329_ 'Locker::t)
            _g226329_
            (let () (##fast-call cast-adapt Locker::interface _g226329_))))))
  (define try-Locker
    (lambda (_%obj222751%_)
      (let () (##fast-call try-cast Locker::interface _%obj222751%_))))
  (define Locker?
    (lambda (_%obj222749%_)
      (let ((__tmp226437 (##type-id Locker::t)))
        (declare (not safe))
        (##structure-direct-instance-of? _%obj222749%_ __tmp226437))))
  (define is-Locker?
    (lambda (_%obj222746%_)
      (if (let () (##fast-call satisfies? Locker::interface _%obj222746%_))
          '#t
          '#f)))
  (define __Locker-read-lock!
    (lambda (_%self209844222720%_)
      (let ((_%self209844222728%_ _%self209844222720%_))
        (declare (not safe))
        (let ((_%object222738222743%_
               (##unchecked-structure-ref
                _%self209844222728%_
                '1
                '#f
                'read-lock!))
              (_%method222739222744%_
               (##unchecked-structure-ref
                _%self209844222728%_
                '2
                '#f
                'read-lock!)))
          (_%method222739222744%_ _%object222738222743%_)))))
  (define ::Locker-read-lock!
    (lambda (_%self209845222694%_)
      (let ((_%self209845222702%_
             (let ((_g226331_ _%self209845222694%_))
               (if (##structure-direct-instance-of? _g226331_ 'Locker::t)
                   _g226331_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g226331_))))))
        (declare (not safe))
        (let ((_%object222712222717%_
               (##unchecked-structure-ref
                _%self209845222702%_
                '1
                '#f
                'read-lock!))
              (_%method222713222718%_
               (##unchecked-structure-ref
                _%self209845222702%_
                '2
                '#f
                'read-lock!)))
          (_%method222713222718%_ _%object222712222717%_)))))
  (define __Locker-read-unlock!
    (lambda (_%self209849222668%_)
      (let ((_%self209849222676%_ _%self209849222668%_))
        (declare (not safe))
        (let ((_%object222686222691%_
               (##unchecked-structure-ref
                _%self209849222676%_
                '1
                '#f
                'read-unlock!))
              (_%method222687222692%_
               (##unchecked-structure-ref
                _%self209849222676%_
                '3
                '#f
                'read-unlock!)))
          (_%method222687222692%_ _%object222686222691%_)))))
  (define ::Locker-read-unlock!
    (lambda (_%self209850222642%_)
      (let ((_%self209850222650%_
             (let ((_g226332_ _%self209850222642%_))
               (if (##structure-direct-instance-of? _g226332_ 'Locker::t)
                   _g226332_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g226332_))))))
        (declare (not safe))
        (let ((_%object222660222665%_
               (##unchecked-structure-ref
                _%self209850222650%_
                '1
                '#f
                'read-unlock!))
              (_%method222661222666%_
               (##unchecked-structure-ref
                _%self209850222650%_
                '3
                '#f
                'read-unlock!)))
          (_%method222661222666%_ _%object222660222665%_)))))
  (define __Locker-write-lock!
    (lambda (_%self209854222616%_)
      (let ((_%self209854222624%_ _%self209854222616%_))
        (declare (not safe))
        (let ((_%object222634222639%_
               (##unchecked-structure-ref
                _%self209854222624%_
                '1
                '#f
                'write-lock!))
              (_%method222635222640%_
               (##unchecked-structure-ref
                _%self209854222624%_
                '4
                '#f
                'write-lock!)))
          (_%method222635222640%_ _%object222634222639%_)))))
  (define ::Locker-write-lock!
    (lambda (_%self209855222590%_)
      (let ((_%self209855222598%_
             (let ((_g226333_ _%self209855222590%_))
               (if (##structure-direct-instance-of? _g226333_ 'Locker::t)
                   _g226333_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g226333_))))))
        (declare (not safe))
        (let ((_%object222608222613%_
               (##unchecked-structure-ref
                _%self209855222598%_
                '1
                '#f
                'write-lock!))
              (_%method222609222614%_
               (##unchecked-structure-ref
                _%self209855222598%_
                '4
                '#f
                'write-lock!)))
          (_%method222609222614%_ _%object222608222613%_)))))
  (define __Locker-write-unlock!
    (lambda (_%self209859222564%_)
      (let ((_%self209859222572%_ _%self209859222564%_))
        (declare (not safe))
        (let ((_%object222582222587%_
               (##unchecked-structure-ref
                _%self209859222572%_
                '1
                '#f
                'write-unlock!))
              (_%method222583222588%_
               (##unchecked-structure-ref
                _%self209859222572%_
                '5
                '#f
                'write-unlock!)))
          (_%method222583222588%_ _%object222582222587%_)))))
  (define ::Locker-write-unlock!
    (lambda (_%self209860222538%_)
      (let ((_%self209860222546%_
             (let ((_g226334_ _%self209860222538%_))
               (if (##structure-direct-instance-of? _g226334_ 'Locker::t)
                   _g226334_
                   (let ()
                     (##fast-call cast-adapt Locker::interface _g226334_))))))
        (declare (not safe))
        (let ((_%object222556222561%_
               (##unchecked-structure-ref
                _%self209860222546%_
                '1
                '#f
                'write-unlock!))
              (_%method222557222562%_
               (##unchecked-structure-ref
                _%self209860222546%_
                '5
                '#f
                'write-unlock!)))
          (_%method222557222562%_ _%object222556222561%_)))))
  (let* ((_%klass222507%_ __table::t)
         (_%id222510%_ 'Table::template::ref)
         (_%proc222513%_ raw-table-ref)
         (_%rebind?222516%_ '#f)
         (_%id222523%_ (let ((_%val222520%_ _%id222510%_)) _%val222520%_))
         (_%proc222534%_ (let ((_%val222531%_ _%proc222513%_)) _%val222531%_)))
    (##fast-call
     __bind-method!__%
     _%klass222507%_
     _%id222523%_
     _%proc222534%_
     _%rebind?222516%_))
  (let* ((_%klass222476%_ __table::t)
         (_%id222479%_ 'Table::template::set!)
         (_%proc222482%_ raw-table-set!)
         (_%rebind?222485%_ '#f)
         (_%id222492%_ (let ((_%val222489%_ _%id222479%_)) _%val222489%_))
         (_%proc222503%_ (let ((_%val222500%_ _%proc222482%_)) _%val222500%_)))
    (##fast-call
     __bind-method!__%
     _%klass222476%_
     _%id222492%_
     _%proc222503%_
     _%rebind?222485%_))
  (let* ((_%klass222445%_ __table::t)
         (_%id222448%_ 'Table::template::update!)
         (_%proc222451%_ raw-table-update!)
         (_%rebind?222454%_ '#f)
         (_%id222461%_ (let ((_%val222458%_ _%id222448%_)) _%val222458%_))
         (_%proc222472%_ (let ((_%val222469%_ _%proc222451%_)) _%val222469%_)))
    (##fast-call
     __bind-method!__%
     _%klass222445%_
     _%id222461%_
     _%proc222472%_
     _%rebind?222454%_))
  (let* ((_%klass222414%_ __table::t)
         (_%id222417%_ 'Table::template::delete!)
         (_%proc222420%_ raw-table-delete!)
         (_%rebind?222423%_ '#f)
         (_%id222430%_ (let ((_%val222427%_ _%id222417%_)) _%val222427%_))
         (_%proc222441%_ (let ((_%val222438%_ _%proc222420%_)) _%val222438%_)))
    (##fast-call
     __bind-method!__%
     _%klass222414%_
     _%id222430%_
     _%proc222441%_
     _%rebind?222423%_))
  (let* ((_%klass222383%_ __table::t)
         (_%id222386%_ 'Table::template::for-each)
         (_%proc222389%_ raw-table-for-each)
         (_%rebind?222392%_ '#f)
         (_%id222399%_ (let ((_%val222396%_ _%id222386%_)) _%val222396%_))
         (_%proc222410%_ (let ((_%val222407%_ _%proc222389%_)) _%val222407%_)))
    (##fast-call
     __bind-method!__%
     _%klass222383%_
     _%id222399%_
     _%proc222410%_
     _%rebind?222392%_))
  (let* ((_%klass222352%_ __table::t)
         (_%id222355%_ 'Table::template::length)
         (_%proc222358%_ &raw-table-count)
         (_%rebind?222361%_ '#f)
         (_%id222368%_ (let ((_%val222365%_ _%id222355%_)) _%val222365%_))
         (_%proc222379%_ (let ((_%val222376%_ _%proc222358%_)) _%val222376%_)))
    (##fast-call
     __bind-method!__%
     _%klass222352%_
     _%id222368%_
     _%proc222379%_
     _%rebind?222361%_))
  (let* ((_%klass222321%_ __table::t)
         (_%id222324%_ 'Table::template::copy)
         (_%proc222327%_ raw-table-copy)
         (_%rebind?222330%_ '#f)
         (_%id222337%_ (let ((_%val222334%_ _%id222324%_)) _%val222334%_))
         (_%proc222348%_ (let ((_%val222345%_ _%proc222327%_)) _%val222345%_)))
    (##fast-call
     __bind-method!__%
     _%klass222321%_
     _%id222337%_
     _%proc222348%_
     _%rebind?222330%_))
  (let* ((_%klass222290%_ __table::t)
         (_%id222293%_ 'Table::template::new)
         (_%proc222296%_ raw-table-new)
         (_%rebind?222299%_ '#f)
         (_%id222306%_ (let ((_%val222303%_ _%id222293%_)) _%val222303%_))
         (_%proc222317%_ (let ((_%val222314%_ _%proc222296%_)) _%val222314%_)))
    (##fast-call
     __bind-method!__%
     _%klass222290%_
     _%id222306%_
     _%proc222317%_
     _%rebind?222299%_))
  (let* ((_%klass222259%_ __table::t)
         (_%id222262%_ 'Table::template::clear!)
         (_%proc222265%_ raw-table-clear!)
         (_%rebind?222268%_ '#f)
         (_%id222275%_ (let ((_%val222272%_ _%id222262%_)) _%val222272%_))
         (_%proc222286%_ (let ((_%val222283%_ _%proc222265%_)) _%val222283%_)))
    (##fast-call
     __bind-method!__%
     _%klass222259%_
     _%id222275%_
     _%proc222286%_
     _%rebind?222268%_))
  (let* ((_%klass222228%_ __gc-table::t)
         (_%id222231%_ 'Table::template::ref)
         (_%proc222234%_ gc-table-ref)
         (_%rebind?222237%_ '#f)
         (_%id222244%_ (let ((_%val222241%_ _%id222231%_)) _%val222241%_))
         (_%proc222255%_ (let ((_%val222252%_ _%proc222234%_)) _%val222252%_)))
    (##fast-call
     __bind-method!__%
     _%klass222228%_
     _%id222244%_
     _%proc222255%_
     _%rebind?222237%_))
  (let* ((_%klass222197%_ __gc-table::t)
         (_%id222200%_ 'Table::template::set!)
         (_%proc222203%_ gc-table-set!)
         (_%rebind?222206%_ '#f)
         (_%id222213%_ (let ((_%val222210%_ _%id222200%_)) _%val222210%_))
         (_%proc222224%_ (let ((_%val222221%_ _%proc222203%_)) _%val222221%_)))
    (##fast-call
     __bind-method!__%
     _%klass222197%_
     _%id222213%_
     _%proc222224%_
     _%rebind?222206%_))
  (let* ((_%klass222166%_ __gc-table::t)
         (_%id222169%_ 'Table::template::update!)
         (_%proc222172%_ gc-table-update!)
         (_%rebind?222175%_ '#f)
         (_%id222182%_ (let ((_%val222179%_ _%id222169%_)) _%val222179%_))
         (_%proc222193%_ (let ((_%val222190%_ _%proc222172%_)) _%val222190%_)))
    (##fast-call
     __bind-method!__%
     _%klass222166%_
     _%id222182%_
     _%proc222193%_
     _%rebind?222175%_))
  (let* ((_%klass222135%_ __gc-table::t)
         (_%id222138%_ 'Table::template::delete!)
         (_%proc222141%_ gc-table-delete!)
         (_%rebind?222144%_ '#f)
         (_%id222151%_ (let ((_%val222148%_ _%id222138%_)) _%val222148%_))
         (_%proc222162%_ (let ((_%val222159%_ _%proc222141%_)) _%val222159%_)))
    (##fast-call
     __bind-method!__%
     _%klass222135%_
     _%id222151%_
     _%proc222162%_
     _%rebind?222144%_))
  (let* ((_%klass222104%_ __gc-table::t)
         (_%id222107%_ 'Table::template::for-each)
         (_%proc222110%_ gc-table-for-each)
         (_%rebind?222113%_ '#f)
         (_%id222120%_ (let ((_%val222117%_ _%id222107%_)) _%val222117%_))
         (_%proc222131%_ (let ((_%val222128%_ _%proc222110%_)) _%val222128%_)))
    (##fast-call
     __bind-method!__%
     _%klass222104%_
     _%id222120%_
     _%proc222131%_
     _%rebind?222113%_))
  (let* ((_%klass222073%_ __gc-table::t)
         (_%id222076%_ 'Table::template::length)
         (_%proc222079%_ gc-table-length)
         (_%rebind?222082%_ '#f)
         (_%id222089%_ (let ((_%val222086%_ _%id222076%_)) _%val222086%_))
         (_%proc222100%_ (let ((_%val222097%_ _%proc222079%_)) _%val222097%_)))
    (##fast-call
     __bind-method!__%
     _%klass222073%_
     _%id222089%_
     _%proc222100%_
     _%rebind?222082%_))
  (let* ((_%klass222042%_ __gc-table::t)
         (_%id222045%_ 'Table::template::copy)
         (_%proc222048%_ gc-table-copy)
         (_%rebind?222051%_ '#f)
         (_%id222058%_ (let ((_%val222055%_ _%id222045%_)) _%val222055%_))
         (_%proc222069%_ (let ((_%val222066%_ _%proc222048%_)) _%val222066%_)))
    (##fast-call
     __bind-method!__%
     _%klass222042%_
     _%id222058%_
     _%proc222069%_
     _%rebind?222051%_))
  (let* ((_%klass222011%_ __gc-table::t)
         (_%id222014%_ 'Table::template::new)
         (_%proc222017%_ gc-table-new)
         (_%rebind?222020%_ '#f)
         (_%id222027%_ (let ((_%val222024%_ _%id222014%_)) _%val222024%_))
         (_%proc222038%_ (let ((_%val222035%_ _%proc222017%_)) _%val222035%_)))
    (##fast-call
     __bind-method!__%
     _%klass222011%_
     _%id222027%_
     _%proc222038%_
     _%rebind?222020%_))
  (let* ((_%klass221980%_ __gc-table::t)
         (_%id221983%_ 'Table::template::clear!)
         (_%proc221986%_ gc-table-clear!)
         (_%rebind?221989%_ '#f)
         (_%id221996%_ (let ((_%val221993%_ _%id221983%_)) _%val221993%_))
         (_%proc222007%_ (let ((_%val222004%_ _%proc221986%_)) _%val222004%_)))
    (##fast-call
     __bind-method!__%
     _%klass221980%_
     _%id221996%_
     _%proc222007%_
     _%rebind?221989%_))
  (define gambit-table-update!
    (lambda (_%table221973%_ _%key221974%_ _%update221975%_ _%default221976%_)
      (let ((_%result221978%_
             (table-ref _%table221973%_ _%key221974%_ _%default221976%_)))
        (table-set!
         _%table221973%_
         _%key221974%_
         (_%update221975%_ _%result221978%_)))))
  (define gambit-table-for-each
    (lambda (_%table221970%_ _%proc221971%_)
      (table-for-each _%proc221971%_ _%table221970%_)))
  (define gambit-table-clear!
    (lambda (_%table221968%_)
      (##unchecked-structure-set! _%table221968%_ '0 '5 '#f '#f)))
  (let* ((_%klass221937%_ (macro-type-table))
         (_%id221940%_ 'Table::template::ref)
         (_%proc221943%_ table-ref)
         (_%rebind?221946%_ '#f)
         (_%id221953%_ (let ((_%val221950%_ _%id221940%_)) _%val221950%_))
         (_%proc221964%_ (let ((_%val221961%_ _%proc221943%_)) _%val221961%_)))
    (##fast-call
     __bind-method!__%
     _%klass221937%_
     _%id221953%_
     _%proc221964%_
     _%rebind?221946%_))
  (let* ((_%klass221906%_ (macro-type-table))
         (_%id221909%_ 'Table::template::set!)
         (_%proc221912%_ table-set!)
         (_%rebind?221915%_ '#f)
         (_%id221922%_ (let ((_%val221919%_ _%id221909%_)) _%val221919%_))
         (_%proc221933%_ (let ((_%val221930%_ _%proc221912%_)) _%val221930%_)))
    (##fast-call
     __bind-method!__%
     _%klass221906%_
     _%id221922%_
     _%proc221933%_
     _%rebind?221915%_))
  (let* ((_%klass221875%_ (macro-type-table))
         (_%id221878%_ 'Table::template::update!)
         (_%proc221881%_ gambit-table-update!)
         (_%rebind?221884%_ '#f)
         (_%id221891%_ (let ((_%val221888%_ _%id221878%_)) _%val221888%_))
         (_%proc221902%_ (let ((_%val221899%_ _%proc221881%_)) _%val221899%_)))
    (##fast-call
     __bind-method!__%
     _%klass221875%_
     _%id221891%_
     _%proc221902%_
     _%rebind?221884%_))
  (let* ((_%klass221844%_ (macro-type-table))
         (_%id221847%_ 'Table::template::delete!)
         (_%proc221850%_ table-set!)
         (_%rebind?221853%_ '#f)
         (_%id221860%_ (let ((_%val221857%_ _%id221847%_)) _%val221857%_))
         (_%proc221871%_ (let ((_%val221868%_ _%proc221850%_)) _%val221868%_)))
    (##fast-call
     __bind-method!__%
     _%klass221844%_
     _%id221860%_
     _%proc221871%_
     _%rebind?221853%_))
  (let* ((_%klass221813%_ (macro-type-table))
         (_%id221816%_ 'Table::template::for-each)
         (_%proc221819%_ gambit-table-for-each)
         (_%rebind?221822%_ '#f)
         (_%id221829%_ (let ((_%val221826%_ _%id221816%_)) _%val221826%_))
         (_%proc221840%_ (let ((_%val221837%_ _%proc221819%_)) _%val221837%_)))
    (##fast-call
     __bind-method!__%
     _%klass221813%_
     _%id221829%_
     _%proc221840%_
     _%rebind?221822%_))
  (let* ((_%klass221782%_ (macro-type-table))
         (_%id221785%_ 'Table::template::length)
         (_%proc221788%_ table-length)
         (_%rebind?221791%_ '#f)
         (_%id221798%_ (let ((_%val221795%_ _%id221785%_)) _%val221795%_))
         (_%proc221809%_ (let ((_%val221806%_ _%proc221788%_)) _%val221806%_)))
    (##fast-call
     __bind-method!__%
     _%klass221782%_
     _%id221798%_
     _%proc221809%_
     _%rebind?221791%_))
  (let* ((_%klass221751%_ (macro-type-table))
         (_%id221754%_ 'Table::template::copy)
         (_%proc221757%_ table-copy)
         (_%rebind?221760%_ '#f)
         (_%id221767%_ (let ((_%val221764%_ _%id221754%_)) _%val221764%_))
         (_%proc221778%_ (let ((_%val221775%_ _%proc221757%_)) _%val221775%_)))
    (##fast-call
     __bind-method!__%
     _%klass221751%_
     _%id221767%_
     _%proc221778%_
     _%rebind?221760%_))
  (let* ((_%klass221720%_ (macro-type-table))
         (_%id221723%_ 'Table::template::new)
         (_%proc221726%_ table-new)
         (_%rebind?221729%_ '#f)
         (_%id221736%_ (let ((_%val221733%_ _%id221723%_)) _%val221733%_))
         (_%proc221747%_ (let ((_%val221744%_ _%proc221726%_)) _%val221744%_)))
    (##fast-call
     __bind-method!__%
     _%klass221720%_
     _%id221736%_
     _%proc221747%_
     _%rebind?221729%_))
  (let* ((_%klass221689%_ (macro-type-table))
         (_%id221692%_ 'Table::template::clear!)
         (_%proc221695%_ gambit-table-clear!)
         (_%rebind?221698%_ '#f)
         (_%id221705%_ (let ((_%val221702%_ _%id221692%_)) _%val221702%_))
         (_%proc221716%_ (let ((_%val221713%_ _%proc221695%_)) _%val221713%_)))
    (##fast-call
     __bind-method!__%
     _%klass221689%_
     _%id221705%_
     _%proc221716%_
     _%rebind?221698%_))
  (define hash-table::t
    (let* ((_%slots221654%_ '(table count free hash test seed lock))
           (_%slot-vector221656%_ (list->vector (cons '#f _%slots221654%_)))
           (_%slot-table221680%_
            (let ((_%slot-table221658%_
                   (let () (##fast-call make-symbolic-table__% '#f '0))))
              (for-each
               (lambda (_%slot221660%_ _%field221661%_)
                 (let ()
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table221658%_
                    _%slot221660%_
                    _%field221661%_))
                 (let ((__tmp226438
                        (let* ((_%sym221663%_ _%slot221660%_)
                               (_%sym221670%_
                                (let ((_%val221667%_ _%sym221663%_))
                                  (if (symbol? _%val221667%_)
                                      _%val221667%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           'gerbil/runtime/hash
                                           'contract:
                                           '(symbol? val)
                                           'value:
                                           _%val221667%_))
                                        '#!void)))))
                          (##fast-call __symbol->keyword _%sym221670%_))))
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table221658%_
                    __tmp226438
                    _%field221661%_)))
               _%slots221654%_
               (##iota (length _%slots221654%_) '1))
              _%slot-table221658%_))
           (_%flags221682%_
            (##fxior type-flag-extensible
                     type-flag-concrete
                     type-flag-id
                     class-type-flag-struct))
           (_%fields221684%_ '#())
           (_%properties221686%_
            (cons (cons 'direct-slots: _%slots221654%_) '((struct: . #t)))))
      (##structure
       class::t
       'hash-table::t
       'hash-table
       _%flags221682%_
       __table::t
       _%fields221684%_
       (cons object::t (cons t::t '()))
       _%slot-vector221656%_
       _%slot-table221680%_
       _%properties221686%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define gc-hash-table::t
    (let* ((_%slots221619%_ '(gcht immediate))
           (_%slot-vector221621%_ (list->vector (cons '#f _%slots221619%_)))
           (_%slot-table221645%_
            (let ((_%slot-table221623%_
                   (let () (##fast-call make-symbolic-table__% '#f '0))))
              (for-each
               (lambda (_%slot221625%_ _%field221626%_)
                 (let ()
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table221623%_
                    _%slot221625%_
                    _%field221626%_))
                 (let ((__tmp226439
                        (let* ((_%sym221628%_ _%slot221625%_)
                               (_%sym221635%_
                                (let ((_%val221632%_ _%sym221628%_))
                                  (if (symbol? _%val221632%_)
                                      _%val221632%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           'gerbil/runtime/hash
                                           'contract:
                                           '(symbol? val)
                                           'value:
                                           _%val221632%_))
                                        '#!void)))))
                          (##fast-call __symbol->keyword _%sym221635%_))))
                   (##fast-call
                    symbolic-table-set!
                    _%slot-table221623%_
                    __tmp226439
                    _%field221626%_)))
               _%slots221619%_
               (##iota (length _%slots221619%_) '1))
              _%slot-table221623%_))
           (_%flags221647%_
            (##fxior type-flag-extensible
                     type-flag-concrete
                     type-flag-id
                     class-type-flag-struct))
           (_%fields221649%_ '#())
           (_%properties221651%_
            (cons (cons 'direct-slots: _%slots221619%_) '((struct: . #t)))))
      (##structure
       class::t
       'gc-hash-table::t
       'gc-hash-table
       _%flags221647%_
       __gc-table::t
       _%fields221649%_
       (cons object::t (cons t::t '()))
       _%slot-vector221621%_
       _%slot-table221645%_
       _%properties221651%_
       '#f
       '#f
       '#f
       '#f
       '#f)))
  (define locked-hash-table::t
    (let ((__tmp226441 (list))
          (__tmp226440
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'locked-hash-table::t
       'locked-hash-table
       __tmp226441
       '(table lock)
       __tmp226440
       '#f)))
  (define locked-hash-table?
    (let () (##fast-call __make-class-predicate locked-hash-table::t)))
  (define locked-hash-table-table
    (let ()
      (##fast-call __make-class-slot-accessor locked-hash-table::t 'table)))
  (define locked-hash-table-lock
    (let ()
      (##fast-call __make-class-slot-accessor locked-hash-table::t 'lock)))
  (define locked-hash-table-unchecked-table-set!
    (let ()
      (##fast-call __make-class-slot-mutator locked-hash-table::t 'table)))
  (define locked-hash-table-unchecked-lock-set!
    (let ()
      (##fast-call __make-class-slot-mutator locked-hash-table::t 'lock)))
  (define &locked-hash-table-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       locked-hash-table::t
       'table)))
  (define &locked-hash-table-lock
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       locked-hash-table::t
       'lock)))
  (define &locked-hash-table-unchecked-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       locked-hash-table::t
       'table)))
  (define &locked-hash-table-unchecked-lock-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       locked-hash-table::t
       'lock)))
  (define @contract-make-locked-hash-table-table-1
    (lambda (_%table221617%_)
      (##structure-instance-of? _%table221617%_ 'Table::template::t)))
  (define __make-locked-hash-table
    (lambda (_%table221562%_ _%lock221563%_)
      (let* ((_%table221572%_ _%table221562%_) (_%lock221577%_ _%lock221563%_))
        (##structure locked-hash-table::t _%table221572%_ _%lock221577%_))))
  (define make-locked-hash-table
    (lambda (_%table221509%_ _%lock221510%_)
      (if (##structure-instance-of? _%table221509%_ 'Table::template::t)
          (let ((_%lock221520%_
                 (let ((_g226336_ _%lock221510%_))
                   (if (##structure-direct-instance-of? _g226336_ 'Locker::t)
                       _g226336_
                       (let ()
                         (##fast-call
                          cast-adapt
                          Locker::interface
                          _g226336_))))))
            (__make-locked-hash-table _%table221509%_ _%lock221520%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               'gerbil/runtime/hash
               'contract:
               'Table::instance?
               'value:
               _%table221509%_))
            '#!void))))
  (define @contract-locked-hash-table-table-set!-table-1
    (lambda (_%$obj221501%_ _%table221502%_)
      (let ((_%$obj221504%_ _%$obj221501%_))
        (##structure-instance-of? _%table221502%_ 'Table::template::t))))
  (define __locked-hash-table-table-set!
    (lambda (_%$obj221446%_ _%table221447%_)
      (let* ((_%$obj221456%_ _%$obj221446%_) (_%table221461%_ _%table221447%_))
        (##unchecked-structure-set!
         _%$obj221456%_
         _%table221461%_
         '1
         '#f
         '#f))))
  (define locked-hash-table-table-set!
    (lambda (_%$obj221389%_ _%table221390%_)
      (let ((_%$obj221403%_
             (let ((_%val221400%_ _%$obj221389%_))
               (if (##structure-direct-instance-of?
                    _%val221400%_
                    'locked-hash-table::t)
                   _%val221400%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/runtime/hash
                        'contract:
                        '(locked-hash-table? val)
                        'value:
                        _%val221400%_))
                     '#!void)))))
        (if (##structure-instance-of? _%table221390%_ 'Table::template::t)
            (__locked-hash-table-table-set! _%$obj221403%_ _%table221390%_)
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/hash
                 'contract:
                 'Table::instance?
                 'value:
                 _%table221390%_))
              '#!void)))))
  (define __locked-hash-table-lock-set!
    (lambda (_%$obj221364%_ _%lock221365%_)
      (let* ((_%$obj221374%_ _%$obj221364%_) (_%lock221379%_ _%lock221365%_))
        (##unchecked-structure-set!
         _%$obj221374%_
         _%lock221379%_
         '2
         '#f
         '#f))))
  (define locked-hash-table-lock-set!
    (lambda (_%$obj221334%_ _%lock221336%_)
      (let* ((_%$obj221349%_
              (let ((_%val221346%_ _%$obj221334%_))
                (if (##structure-direct-instance-of?
                     _%val221346%_
                     'locked-hash-table::t)
                    _%val221346%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/hash
                         'contract:
                         '(locked-hash-table? val)
                         'value:
                         _%val221346%_))
                      '#!void))))
             (_%lock221354%_
              (let ((_g226337_ _%lock221336%_))
                (if (##structure-direct-instance-of? _g226337_ 'Locker::t)
                    _g226337_
                    (let ()
                      (##fast-call cast-adapt Locker::interface _g226337_))))))
        (__locked-hash-table-lock-set! _%$obj221349%_ _%lock221354%_))))
  (define eq-hash-table::t
    (let ((__tmp226443 (list hash-table::t))
          (__tmp226442 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'eq-hash-table::t
       'eq-hash-table
       __tmp226443
       '()
       __tmp226442
       '#f)))
  (define eq-hash-table?
    (let () (##fast-call __make-class-predicate eq-hash-table::t)))
  (define make-eq-hash-table
    (lambda _%$args221331%_
      (##apply make-instance eq-hash-table::t _%$args221331%_)))
  (define eqv-hash-table::t
    (let ((__tmp226445 (list hash-table::t))
          (__tmp226444 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'eqv-hash-table::t
       'eqv-hash-table
       __tmp226445
       '()
       __tmp226444
       '#f)))
  (define eqv-hash-table?
    (let () (##fast-call __make-class-predicate eqv-hash-table::t)))
  (define make-eqv-hash-table
    (lambda _%$args221328%_
      (##apply make-instance eqv-hash-table::t _%$args221328%_)))
  (define symbol-hash-table::t
    (let ((__tmp226447 (list hash-table::t))
          (__tmp226446 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'symbol-hash-table::t
       'symbol-hash-table
       __tmp226447
       '()
       __tmp226446
       '#f)))
  (define symbol-hash-table?
    (let () (##fast-call __make-class-predicate symbol-hash-table::t)))
  (define make-symbol-hash-table
    (lambda _%$args221325%_
      (##apply make-instance symbol-hash-table::t _%$args221325%_)))
  (define string-hash-table::t
    (let ((__tmp226449 (list hash-table::t))
          (__tmp226448 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'string-hash-table::t
       'string-hash-table
       __tmp226449
       '()
       __tmp226448
       '#f)))
  (define string-hash-table?
    (let () (##fast-call __make-class-predicate string-hash-table::t)))
  (define make-string-hash-table
    (lambda _%$args221322%_
      (##apply make-instance string-hash-table::t _%$args221322%_)))
  (define immediate-hash-table::t
    (let ((__tmp226451 (list hash-table::t))
          (__tmp226450 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'immediate-hash-table::t
       'immediate-hash-table
       __tmp226451
       '()
       __tmp226450
       '#f)))
  (define immediate-hash-table?
    (let () (##fast-call __make-class-predicate immediate-hash-table::t)))
  (define make-immediate-hash-table
    (lambda _%$args221319%_
      (##apply make-instance immediate-hash-table::t _%$args221319%_)))
  (let* ((_%klass221288%_ hash-table::t)
         (_%id221291%_ 'Table::template::ref)
         (_%proc221294%_ raw-table-ref)
         (_%rebind?221297%_ '#f)
         (_%id221304%_ (let ((_%val221301%_ _%id221291%_)) _%val221301%_))
         (_%proc221315%_ (let ((_%val221312%_ _%proc221294%_)) _%val221312%_)))
    (##fast-call
     __bind-method!__%
     _%klass221288%_
     _%id221304%_
     _%proc221315%_
     _%rebind?221297%_))
  (let* ((_%klass221257%_ hash-table::t)
         (_%id221260%_ 'Table::template::set!)
         (_%proc221263%_ raw-table-set!)
         (_%rebind?221266%_ '#f)
         (_%id221273%_ (let ((_%val221270%_ _%id221260%_)) _%val221270%_))
         (_%proc221284%_ (let ((_%val221281%_ _%proc221263%_)) _%val221281%_)))
    (##fast-call
     __bind-method!__%
     _%klass221257%_
     _%id221273%_
     _%proc221284%_
     _%rebind?221266%_))
  (let* ((_%klass221226%_ hash-table::t)
         (_%id221229%_ 'Table::template::update!)
         (_%proc221232%_ raw-table-update!)
         (_%rebind?221235%_ '#f)
         (_%id221242%_ (let ((_%val221239%_ _%id221229%_)) _%val221239%_))
         (_%proc221253%_ (let ((_%val221250%_ _%proc221232%_)) _%val221250%_)))
    (##fast-call
     __bind-method!__%
     _%klass221226%_
     _%id221242%_
     _%proc221253%_
     _%rebind?221235%_))
  (let* ((_%klass221195%_ hash-table::t)
         (_%id221198%_ 'Table::template::delete!)
         (_%proc221201%_ raw-table-delete!)
         (_%rebind?221204%_ '#f)
         (_%id221211%_ (let ((_%val221208%_ _%id221198%_)) _%val221208%_))
         (_%proc221222%_ (let ((_%val221219%_ _%proc221201%_)) _%val221219%_)))
    (##fast-call
     __bind-method!__%
     _%klass221195%_
     _%id221211%_
     _%proc221222%_
     _%rebind?221204%_))
  (let* ((_%klass221164%_ hash-table::t)
         (_%id221167%_ 'Table::template::for-each)
         (_%proc221170%_ raw-table-for-each)
         (_%rebind?221173%_ '#f)
         (_%id221180%_ (let ((_%val221177%_ _%id221167%_)) _%val221177%_))
         (_%proc221191%_ (let ((_%val221188%_ _%proc221170%_)) _%val221188%_)))
    (##fast-call
     __bind-method!__%
     _%klass221164%_
     _%id221180%_
     _%proc221191%_
     _%rebind?221173%_))
  (let* ((_%klass221133%_ hash-table::t)
         (_%id221136%_ 'Table::template::length)
         (_%proc221139%_ &raw-table-count)
         (_%rebind?221142%_ '#f)
         (_%id221149%_ (let ((_%val221146%_ _%id221136%_)) _%val221146%_))
         (_%proc221160%_ (let ((_%val221157%_ _%proc221139%_)) _%val221157%_)))
    (##fast-call
     __bind-method!__%
     _%klass221133%_
     _%id221149%_
     _%proc221160%_
     _%rebind?221142%_))
  (let* ((_%klass221102%_ hash-table::t)
         (_%id221105%_ 'Table::template::copy)
         (_%proc221108%_ raw-table-copy)
         (_%rebind?221111%_ '#f)
         (_%id221118%_ (let ((_%val221115%_ _%id221105%_)) _%val221115%_))
         (_%proc221129%_ (let ((_%val221126%_ _%proc221108%_)) _%val221126%_)))
    (##fast-call
     __bind-method!__%
     _%klass221102%_
     _%id221118%_
     _%proc221129%_
     _%rebind?221111%_))
  (let* ((_%klass221071%_ hash-table::t)
         (_%id221074%_ 'Table::template::new)
         (_%proc221077%_ raw-table-new)
         (_%rebind?221080%_ '#f)
         (_%id221087%_ (let ((_%val221084%_ _%id221074%_)) _%val221084%_))
         (_%proc221098%_ (let ((_%val221095%_ _%proc221077%_)) _%val221095%_)))
    (##fast-call
     __bind-method!__%
     _%klass221071%_
     _%id221087%_
     _%proc221098%_
     _%rebind?221080%_))
  (let* ((_%klass221040%_ hash-table::t)
         (_%id221043%_ 'Table::template::clear!)
         (_%proc221046%_ raw-table-clear!)
         (_%rebind?221049%_ '#f)
         (_%id221056%_ (let ((_%val221053%_ _%id221043%_)) _%val221053%_))
         (_%proc221067%_ (let ((_%val221064%_ _%proc221046%_)) _%val221064%_)))
    (##fast-call
     __bind-method!__%
     _%klass221040%_
     _%id221056%_
     _%proc221067%_
     _%rebind?221049%_))
  (let* ((_%klass221009%_ eq-hash-table::t)
         (_%id221012%_ 'Table::template::ref)
         (_%proc221015%_ eq-table-ref)
         (_%rebind?221018%_ '#f)
         (_%id221025%_ (let ((_%val221022%_ _%id221012%_)) _%val221022%_))
         (_%proc221036%_ (let ((_%val221033%_ _%proc221015%_)) _%val221033%_)))
    (##fast-call
     __bind-method!__%
     _%klass221009%_
     _%id221025%_
     _%proc221036%_
     _%rebind?221018%_))
  (let* ((_%klass220978%_ eq-hash-table::t)
         (_%id220981%_ 'Table::template::set!)
         (_%proc220984%_ eq-table-set!)
         (_%rebind?220987%_ '#f)
         (_%id220994%_ (let ((_%val220991%_ _%id220981%_)) _%val220991%_))
         (_%proc221005%_ (let ((_%val221002%_ _%proc220984%_)) _%val221002%_)))
    (##fast-call
     __bind-method!__%
     _%klass220978%_
     _%id220994%_
     _%proc221005%_
     _%rebind?220987%_))
  (let* ((_%klass220947%_ eq-hash-table::t)
         (_%id220950%_ 'Table::template::update!)
         (_%proc220953%_ eq-table-update!)
         (_%rebind?220956%_ '#f)
         (_%id220963%_ (let ((_%val220960%_ _%id220950%_)) _%val220960%_))
         (_%proc220974%_ (let ((_%val220971%_ _%proc220953%_)) _%val220971%_)))
    (##fast-call
     __bind-method!__%
     _%klass220947%_
     _%id220963%_
     _%proc220974%_
     _%rebind?220956%_))
  (let* ((_%klass220916%_ eq-hash-table::t)
         (_%id220919%_ 'Table::template::delete!)
         (_%proc220922%_ eq-table-delete!)
         (_%rebind?220925%_ '#f)
         (_%id220932%_ (let ((_%val220929%_ _%id220919%_)) _%val220929%_))
         (_%proc220943%_ (let ((_%val220940%_ _%proc220922%_)) _%val220940%_)))
    (##fast-call
     __bind-method!__%
     _%klass220916%_
     _%id220932%_
     _%proc220943%_
     _%rebind?220925%_))
  (let* ((_%klass220885%_ eqv-hash-table::t)
         (_%id220888%_ 'Table::template::ref)
         (_%proc220891%_ eqv-table-ref)
         (_%rebind?220894%_ '#f)
         (_%id220901%_ (let ((_%val220898%_ _%id220888%_)) _%val220898%_))
         (_%proc220912%_ (let ((_%val220909%_ _%proc220891%_)) _%val220909%_)))
    (##fast-call
     __bind-method!__%
     _%klass220885%_
     _%id220901%_
     _%proc220912%_
     _%rebind?220894%_))
  (let* ((_%klass220854%_ eqv-hash-table::t)
         (_%id220857%_ 'Table::template::set!)
         (_%proc220860%_ eqv-table-set!)
         (_%rebind?220863%_ '#f)
         (_%id220870%_ (let ((_%val220867%_ _%id220857%_)) _%val220867%_))
         (_%proc220881%_ (let ((_%val220878%_ _%proc220860%_)) _%val220878%_)))
    (##fast-call
     __bind-method!__%
     _%klass220854%_
     _%id220870%_
     _%proc220881%_
     _%rebind?220863%_))
  (let* ((_%klass220823%_ eqv-hash-table::t)
         (_%id220826%_ 'Table::template::update!)
         (_%proc220829%_ eqv-table-update!)
         (_%rebind?220832%_ '#f)
         (_%id220839%_ (let ((_%val220836%_ _%id220826%_)) _%val220836%_))
         (_%proc220850%_ (let ((_%val220847%_ _%proc220829%_)) _%val220847%_)))
    (##fast-call
     __bind-method!__%
     _%klass220823%_
     _%id220839%_
     _%proc220850%_
     _%rebind?220832%_))
  (let* ((_%klass220792%_ eqv-hash-table::t)
         (_%id220795%_ 'Table::template::delete!)
         (_%proc220798%_ eqv-table-delete!)
         (_%rebind?220801%_ '#f)
         (_%id220808%_ (let ((_%val220805%_ _%id220795%_)) _%val220805%_))
         (_%proc220819%_ (let ((_%val220816%_ _%proc220798%_)) _%val220816%_)))
    (##fast-call
     __bind-method!__%
     _%klass220792%_
     _%id220808%_
     _%proc220819%_
     _%rebind?220801%_))
  (let* ((_%klass220761%_ symbol-hash-table::t)
         (_%id220764%_ 'Table::template::ref)
         (_%proc220767%_ symbolic-table-ref)
         (_%rebind?220770%_ '#f)
         (_%id220777%_ (let ((_%val220774%_ _%id220764%_)) _%val220774%_))
         (_%proc220788%_ (let ((_%val220785%_ _%proc220767%_)) _%val220785%_)))
    (##fast-call
     __bind-method!__%
     _%klass220761%_
     _%id220777%_
     _%proc220788%_
     _%rebind?220770%_))
  (let* ((_%klass220730%_ symbol-hash-table::t)
         (_%id220733%_ 'Table::template::set!)
         (_%proc220736%_ symbolic-table-set!)
         (_%rebind?220739%_ '#f)
         (_%id220746%_ (let ((_%val220743%_ _%id220733%_)) _%val220743%_))
         (_%proc220757%_ (let ((_%val220754%_ _%proc220736%_)) _%val220754%_)))
    (##fast-call
     __bind-method!__%
     _%klass220730%_
     _%id220746%_
     _%proc220757%_
     _%rebind?220739%_))
  (let* ((_%klass220699%_ symbol-hash-table::t)
         (_%id220702%_ 'Table::template::update!)
         (_%proc220705%_ symbolic-table-update!)
         (_%rebind?220708%_ '#f)
         (_%id220715%_ (let ((_%val220712%_ _%id220702%_)) _%val220712%_))
         (_%proc220726%_ (let ((_%val220723%_ _%proc220705%_)) _%val220723%_)))
    (##fast-call
     __bind-method!__%
     _%klass220699%_
     _%id220715%_
     _%proc220726%_
     _%rebind?220708%_))
  (let* ((_%klass220668%_ symbol-hash-table::t)
         (_%id220671%_ 'Table::template::delete!)
         (_%proc220674%_ symbolic-table-delete!)
         (_%rebind?220677%_ '#f)
         (_%id220684%_ (let ((_%val220681%_ _%id220671%_)) _%val220681%_))
         (_%proc220695%_ (let ((_%val220692%_ _%proc220674%_)) _%val220692%_)))
    (##fast-call
     __bind-method!__%
     _%klass220668%_
     _%id220684%_
     _%proc220695%_
     _%rebind?220677%_))
  (let* ((_%klass220637%_ string-hash-table::t)
         (_%id220640%_ 'Table::template::ref)
         (_%proc220643%_ string-table-ref)
         (_%rebind?220646%_ '#f)
         (_%id220653%_ (let ((_%val220650%_ _%id220640%_)) _%val220650%_))
         (_%proc220664%_ (let ((_%val220661%_ _%proc220643%_)) _%val220661%_)))
    (##fast-call
     __bind-method!__%
     _%klass220637%_
     _%id220653%_
     _%proc220664%_
     _%rebind?220646%_))
  (let* ((_%klass220606%_ string-hash-table::t)
         (_%id220609%_ 'Table::template::set!)
         (_%proc220612%_ string-table-set!)
         (_%rebind?220615%_ '#f)
         (_%id220622%_ (let ((_%val220619%_ _%id220609%_)) _%val220619%_))
         (_%proc220633%_ (let ((_%val220630%_ _%proc220612%_)) _%val220630%_)))
    (##fast-call
     __bind-method!__%
     _%klass220606%_
     _%id220622%_
     _%proc220633%_
     _%rebind?220615%_))
  (let* ((_%klass220575%_ string-hash-table::t)
         (_%id220578%_ 'Table::template::update!)
         (_%proc220581%_ string-table-update!)
         (_%rebind?220584%_ '#f)
         (_%id220591%_ (let ((_%val220588%_ _%id220578%_)) _%val220588%_))
         (_%proc220602%_ (let ((_%val220599%_ _%proc220581%_)) _%val220599%_)))
    (##fast-call
     __bind-method!__%
     _%klass220575%_
     _%id220591%_
     _%proc220602%_
     _%rebind?220584%_))
  (let* ((_%klass220544%_ string-hash-table::t)
         (_%id220547%_ 'Table::template::delete!)
         (_%proc220550%_ string-table-delete!)
         (_%rebind?220553%_ '#f)
         (_%id220560%_ (let ((_%val220557%_ _%id220547%_)) _%val220557%_))
         (_%proc220571%_ (let ((_%val220568%_ _%proc220550%_)) _%val220568%_)))
    (##fast-call
     __bind-method!__%
     _%klass220544%_
     _%id220560%_
     _%proc220571%_
     _%rebind?220553%_))
  (let* ((_%klass220513%_ immediate-hash-table::t)
         (_%id220516%_ 'Table::template::ref)
         (_%proc220519%_ immediate-table-ref)
         (_%rebind?220522%_ '#f)
         (_%id220529%_ (let ((_%val220526%_ _%id220516%_)) _%val220526%_))
         (_%proc220540%_ (let ((_%val220537%_ _%proc220519%_)) _%val220537%_)))
    (##fast-call
     __bind-method!__%
     _%klass220513%_
     _%id220529%_
     _%proc220540%_
     _%rebind?220522%_))
  (let* ((_%klass220482%_ immediate-hash-table::t)
         (_%id220485%_ 'Table::template::set!)
         (_%proc220488%_ immediate-table-set!)
         (_%rebind?220491%_ '#f)
         (_%id220498%_ (let ((_%val220495%_ _%id220485%_)) _%val220495%_))
         (_%proc220509%_ (let ((_%val220506%_ _%proc220488%_)) _%val220506%_)))
    (##fast-call
     __bind-method!__%
     _%klass220482%_
     _%id220498%_
     _%proc220509%_
     _%rebind?220491%_))
  (let* ((_%klass220451%_ immediate-hash-table::t)
         (_%id220454%_ 'Table::template::update!)
         (_%proc220457%_ immediate-table-update!)
         (_%rebind?220460%_ '#f)
         (_%id220467%_ (let ((_%val220464%_ _%id220454%_)) _%val220464%_))
         (_%proc220478%_ (let ((_%val220475%_ _%proc220457%_)) _%val220475%_)))
    (##fast-call
     __bind-method!__%
     _%klass220451%_
     _%id220467%_
     _%proc220478%_
     _%rebind?220460%_))
  (let* ((_%klass220420%_ immediate-hash-table::t)
         (_%id220423%_ 'Table::template::delete!)
         (_%proc220426%_ immediate-table-delete!)
         (_%rebind?220429%_ '#f)
         (_%id220436%_ (let ((_%val220433%_ _%id220423%_)) _%val220433%_))
         (_%proc220447%_ (let ((_%val220444%_ _%proc220426%_)) _%val220444%_)))
    (##fast-call
     __bind-method!__%
     _%klass220420%_
     _%id220436%_
     _%proc220447%_
     _%rebind?220429%_))
  (let* ((_%klass220389%_ gc-hash-table::t)
         (_%id220392%_ 'Table::template::ref)
         (_%proc220395%_ gc-table-ref)
         (_%rebind?220398%_ '#f)
         (_%id220405%_ (let ((_%val220402%_ _%id220392%_)) _%val220402%_))
         (_%proc220416%_ (let ((_%val220413%_ _%proc220395%_)) _%val220413%_)))
    (##fast-call
     __bind-method!__%
     _%klass220389%_
     _%id220405%_
     _%proc220416%_
     _%rebind?220398%_))
  (let* ((_%klass220358%_ gc-hash-table::t)
         (_%id220361%_ 'Table::template::set!)
         (_%proc220364%_ gc-table-set!)
         (_%rebind?220367%_ '#f)
         (_%id220374%_ (let ((_%val220371%_ _%id220361%_)) _%val220371%_))
         (_%proc220385%_ (let ((_%val220382%_ _%proc220364%_)) _%val220382%_)))
    (##fast-call
     __bind-method!__%
     _%klass220358%_
     _%id220374%_
     _%proc220385%_
     _%rebind?220367%_))
  (let* ((_%klass220327%_ gc-hash-table::t)
         (_%id220330%_ 'Table::template::update!)
         (_%proc220333%_ gc-table-update!)
         (_%rebind?220336%_ '#f)
         (_%id220343%_ (let ((_%val220340%_ _%id220330%_)) _%val220340%_))
         (_%proc220354%_ (let ((_%val220351%_ _%proc220333%_)) _%val220351%_)))
    (##fast-call
     __bind-method!__%
     _%klass220327%_
     _%id220343%_
     _%proc220354%_
     _%rebind?220336%_))
  (let* ((_%klass220296%_ gc-hash-table::t)
         (_%id220299%_ 'Table::template::delete!)
         (_%proc220302%_ gc-table-delete!)
         (_%rebind?220305%_ '#f)
         (_%id220312%_ (let ((_%val220309%_ _%id220299%_)) _%val220309%_))
         (_%proc220323%_ (let ((_%val220320%_ _%proc220302%_)) _%val220320%_)))
    (##fast-call
     __bind-method!__%
     _%klass220296%_
     _%id220312%_
     _%proc220323%_
     _%rebind?220305%_))
  (let* ((_%klass220265%_ gc-hash-table::t)
         (_%id220268%_ 'Table::template::for-each)
         (_%proc220271%_ gc-table-for-each)
         (_%rebind?220274%_ '#f)
         (_%id220281%_ (let ((_%val220278%_ _%id220268%_)) _%val220278%_))
         (_%proc220292%_ (let ((_%val220289%_ _%proc220271%_)) _%val220289%_)))
    (##fast-call
     __bind-method!__%
     _%klass220265%_
     _%id220281%_
     _%proc220292%_
     _%rebind?220274%_))
  (let* ((_%klass220234%_ gc-hash-table::t)
         (_%id220237%_ 'Table::template::length)
         (_%proc220240%_ gc-table-length)
         (_%rebind?220243%_ '#f)
         (_%id220250%_ (let ((_%val220247%_ _%id220237%_)) _%val220247%_))
         (_%proc220261%_ (let ((_%val220258%_ _%proc220240%_)) _%val220258%_)))
    (##fast-call
     __bind-method!__%
     _%klass220234%_
     _%id220250%_
     _%proc220261%_
     _%rebind?220243%_))
  (let* ((_%klass220203%_ gc-hash-table::t)
         (_%id220206%_ 'Table::template::copy)
         (_%proc220209%_ gc-table-copy)
         (_%rebind?220212%_ '#f)
         (_%id220219%_ (let ((_%val220216%_ _%id220206%_)) _%val220216%_))
         (_%proc220230%_ (let ((_%val220227%_ _%proc220209%_)) _%val220227%_)))
    (##fast-call
     __bind-method!__%
     _%klass220203%_
     _%id220219%_
     _%proc220230%_
     _%rebind?220212%_))
  (let* ((_%klass220172%_ gc-hash-table::t)
         (_%id220175%_ 'Table::template::new)
         (_%proc220178%_ gc-table-new)
         (_%rebind?220181%_ '#f)
         (_%id220188%_ (let ((_%val220185%_ _%id220175%_)) _%val220185%_))
         (_%proc220199%_ (let ((_%val220196%_ _%proc220178%_)) _%val220196%_)))
    (##fast-call
     __bind-method!__%
     _%klass220172%_
     _%id220188%_
     _%proc220199%_
     _%rebind?220181%_))
  (let* ((_%klass220141%_ gc-hash-table::t)
         (_%id220144%_ 'Table::template::clear!)
         (_%proc220147%_ gc-table-clear!)
         (_%rebind?220150%_ '#f)
         (_%id220157%_ (let ((_%val220154%_ _%id220144%_)) _%val220154%_))
         (_%proc220168%_ (let ((_%val220165%_ _%proc220147%_)) _%val220165%_)))
    (##fast-call
     __bind-method!__%
     _%klass220141%_
     _%id220157%_
     _%proc220168%_
     _%rebind?220150%_))
  (define hash-table? Table::instance?)
  (define is-hash-table?
    (lambda (_%obj220136%_)
      (let ((_%$e220138%_
             (##structure-instance-of? _%obj220136%_ 'Table::template::t)))
        (if _%$e220138%_
            _%$e220138%_
            (let ()
              (declare (not safe))
              (is-Table::template? _%obj220136%_))))))
  (define __locked-table-ref
    (lambda (_%self220058%_ _%key220059%_ _%default220060%_)
      (let* ((_%self220070%_ _%self220058%_)
             (_%key220075%_ _%key220059%_)
             (_%default220078%_ _%default220060%_)
             (_%lock220089%_
              (##unchecked-structure-ref _%self220070%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self209846220095%_ _%lock220089%_))
             (declare (not safe))
             (let ((_%object220098220103%_
                    (##unchecked-structure-ref
                     _%$%self209846220095%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method220099220104%_
                    (##unchecked-structure-ref
                     _%$%self209846220095%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method220099220104%_ _%object220098220103%_))))
         (lambda ()
           (let* ((_%$%self209338220107%_
                   (##unchecked-structure-ref _%self220070%_ '1 '#f '#f))
                  (_%key220110%_ _%key220075%_)
                  (_%default220113%_ _%default220078%_))
             (declare (not safe))
             (let ((_%object220116220121%_
                    (##unchecked-structure-ref
                     _%$%self209338220107%_
                     '1
                     '#f
                     'ref))
                   (_%method220117220122%_
                    (##unchecked-structure-ref
                     _%$%self209338220107%_
                     '8
                     '#f
                     'ref)))
               (_%method220117220122%_
                _%object220116220121%_
                _%key220110%_
                _%default220113%_))))
         (lambda ()
           (let ((_%$%self209851220125%_ _%lock220089%_))
             (declare (not safe))
             (let ((_%object220128220133%_
                    (##unchecked-structure-ref
                     _%$%self209851220125%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method220129220134%_
                    (##unchecked-structure-ref
                     _%$%self209851220125%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method220129220134%_ _%object220128220133%_))))))))
  (define locked-table-ref
    (lambda (_%self220024%_ _%key220025%_ _%default220026%_)
      (let* ((_%self220036%_ _%self220024%_)
             (_%key220041%_ _%key220025%_)
             (_%default220044%_ _%default220026%_))
        (declare (not safe))
        (__locked-table-ref _%self220036%_ _%key220041%_ _%default220044%_))))
  (define locked-hash-table::Table::template::ref locked-table-ref)
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::ref
     locked-hash-table::Table::template::ref
     '#f))
  (define _%locked-hash-table::Table::template::set!210102%_
    (lambda (_%self219819%_ _%key219820%_ _%value219821%_)
      (let* ((_%self219831%_ _%self219819%_)
             (_%key219836%_ _%key219820%_)
             (_%value219839%_ _%value219821%_)
             (_%lock219850%_
              (##unchecked-structure-ref _%self219831%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self209856219857%_ _%lock219850%_))
             (declare (not safe))
             (let ((_%object219860219865%_
                    (##unchecked-structure-ref
                     _%$%self209856219857%_
                     '1
                     '#f
                     'write-lock!))
                   (_%method219861219866%_
                    (##unchecked-structure-ref
                     _%$%self209856219857%_
                     '4
                     '#f
                     'write-lock!)))
               (_%method219861219866%_ _%object219860219865%_))))
         (lambda ()
           (let* ((_%$%self209343219869%_
                   (##unchecked-structure-ref _%self219831%_ '1 '#f '#f))
                  (_%key219872%_ _%key219836%_)
                  (_%value219875%_ _%value219839%_))
             (declare (not safe))
             (let ((_%object219878219883%_
                    (##unchecked-structure-ref
                     _%$%self209343219869%_
                     '1
                     '#f
                     'set!))
                   (_%method219879219884%_
                    (##unchecked-structure-ref
                     _%$%self209343219869%_
                     '9
                     '#f
                     'set!)))
               (_%method219879219884%_
                _%object219878219883%_
                _%key219872%_
                _%value219875%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self209861219887%_ _%lock219850%_))
             (declare (not safe))
             (let ((_%object219890219895%_
                    (##unchecked-structure-ref
                     _%$%self209861219887%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%method219891219896%_
                    (##unchecked-structure-ref
                     _%$%self209861219887%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%method219891219896%_ _%object219890219895%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::set!
     _%locked-hash-table::Table::template::set!210102%_
     '#f))
  (define _%locked-hash-table::Table::template::update!210104%_
    (lambda (_%self219610%_ _%key219611%_ _%update219612%_ _%default219613%_)
      (let* ((_%self219623%_ _%self219610%_)
             (_%key219628%_ _%key219611%_)
             (_%update219631%_ _%update219612%_)
             (_%default219634%_ _%default219613%_)
             (_%lock219645%_
              (##unchecked-structure-ref _%self219623%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self209856219652%_ _%lock219645%_))
             (declare (not safe))
             (let ((_%object219655219660%_
                    (##unchecked-structure-ref
                     _%$%self209856219652%_
                     '1
                     '#f
                     'write-lock!))
                   (_%method219656219661%_
                    (##unchecked-structure-ref
                     _%$%self209856219652%_
                     '4
                     '#f
                     'write-lock!)))
               (_%method219656219661%_ _%object219655219660%_))))
         (lambda ()
           (let* ((_%$%self209348219664%_
                   (##unchecked-structure-ref _%self219623%_ '1 '#f '#f))
                  (_%key219667%_ _%key219628%_)
                  (_%proc219670%_ _%update219631%_)
                  (_%default219673%_ _%default219634%_))
             (declare (not safe))
             (let ((_%object219676219681%_
                    (##unchecked-structure-ref
                     _%$%self209348219664%_
                     '1
                     '#f
                     'update!))
                   (_%method219677219682%_
                    (##unchecked-structure-ref
                     _%$%self209348219664%_
                     '10
                     '#f
                     'update!)))
               (_%method219677219682%_
                _%object219676219681%_
                _%key219667%_
                _%proc219670%_
                _%default219673%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self209861219685%_ _%lock219645%_))
             (declare (not safe))
             (let ((_%object219688219693%_
                    (##unchecked-structure-ref
                     _%$%self209861219685%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%method219689219694%_
                    (##unchecked-structure-ref
                     _%$%self209861219685%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%method219689219694%_ _%object219688219693%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::update!
     _%locked-hash-table::Table::template::update!210104%_
     '#f))
  (define _%locked-hash-table::Table::template::delete!210106%_
    (lambda (_%self219415%_ _%key219416%_)
      (let* ((_%self219426%_ _%self219415%_)
             (_%key219431%_ _%key219416%_)
             (_%lock219442%_
              (##unchecked-structure-ref _%self219426%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self209856219449%_ _%lock219442%_))
             (declare (not safe))
             (let ((_%object219452219457%_
                    (##unchecked-structure-ref
                     _%$%self209856219449%_
                     '1
                     '#f
                     'write-lock!))
                   (_%method219453219458%_
                    (##unchecked-structure-ref
                     _%$%self209856219449%_
                     '4
                     '#f
                     'write-lock!)))
               (_%method219453219458%_ _%object219452219457%_))))
         (lambda ()
           (let* ((_%$%self209318219461%_
                   (##unchecked-structure-ref _%self219426%_ '1 '#f '#f))
                  (_%key219464%_ _%key219431%_))
             (declare (not safe))
             (let ((_%object219467219472%_
                    (##unchecked-structure-ref
                     _%$%self209318219461%_
                     '1
                     '#f
                     'delete!))
                   (_%method219468219473%_
                    (##unchecked-structure-ref
                     _%$%self209318219461%_
                     '4
                     '#f
                     'delete!)))
               (_%method219468219473%_ _%object219467219472%_ _%key219464%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self209861219476%_ _%lock219442%_))
             (declare (not safe))
             (let ((_%object219479219484%_
                    (##unchecked-structure-ref
                     _%$%self209861219476%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%method219480219485%_
                    (##unchecked-structure-ref
                     _%$%self209861219476%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%method219480219485%_ _%object219479219484%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::delete!
     _%locked-hash-table::Table::template::delete!210106%_
     '#f))
  (define _%locked-hash-table::Table::template::for-each210108%_
    (lambda (_%self219220%_ _%proc219221%_)
      (let* ((_%self219231%_ _%self219220%_)
             (_%proc219236%_ _%proc219221%_)
             (_%lock219247%_
              (##unchecked-structure-ref _%self219231%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self209846219254%_ _%lock219247%_))
             (declare (not safe))
             (let ((_%object219257219262%_
                    (##unchecked-structure-ref
                     _%$%self209846219254%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method219258219263%_
                    (##unchecked-structure-ref
                     _%$%self209846219254%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method219258219263%_ _%object219257219262%_))))
         (lambda ()
           (let* ((_%$%self209323219266%_
                   (##unchecked-structure-ref _%self219231%_ '1 '#f '#f))
                  (_%proc219269%_ _%proc219236%_))
             (declare (not safe))
             (let ((_%object219272219277%_
                    (##unchecked-structure-ref
                     _%$%self209323219266%_
                     '1
                     '#f
                     'for-each))
                   (_%method219273219278%_
                    (##unchecked-structure-ref
                     _%$%self209323219266%_
                     '5
                     '#f
                     'for-each)))
               (_%method219273219278%_ _%object219272219277%_ _%proc219269%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self209851219281%_ _%lock219247%_))
             (declare (not safe))
             (let ((_%object219284219289%_
                    (##unchecked-structure-ref
                     _%$%self209851219281%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method219285219290%_
                    (##unchecked-structure-ref
                     _%$%self209851219281%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method219285219290%_ _%object219284219289%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::for-each
     _%locked-hash-table::Table::template::for-each210108%_
     '#f))
  (define _%locked-hash-table::Table::template::length210110%_
    (lambda (_%self219032%_)
      (let* ((_%self219042%_ _%self219032%_)
             (_%lock219055%_
              (##unchecked-structure-ref _%self219042%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self209846219062%_ _%lock219055%_))
             (declare (not safe))
             (let ((_%object219065219070%_
                    (##unchecked-structure-ref
                     _%$%self209846219062%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method219066219071%_
                    (##unchecked-structure-ref
                     _%$%self209846219062%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method219066219071%_ _%object219065219070%_))))
         (lambda ()
           (let ((_%$%self209328219074%_
                  (##unchecked-structure-ref _%self219042%_ '1 '#f '#f)))
             (declare (not safe))
             (let ((_%object219077219082%_
                    (##unchecked-structure-ref
                     _%$%self209328219074%_
                     '1
                     '#f
                     'length))
                   (_%method219078219083%_
                    (##unchecked-structure-ref
                     _%$%self209328219074%_
                     '6
                     '#f
                     'length)))
               (_%method219078219083%_ _%object219077219082%_))))
         (lambda ()
           (let ((_%$%self209851219086%_ _%lock219055%_))
             (declare (not safe))
             (let ((_%object219089219094%_
                    (##unchecked-structure-ref
                     _%$%self209851219086%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method219090219095%_
                    (##unchecked-structure-ref
                     _%$%self209851219086%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method219090219095%_ _%object219089219094%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::length
     _%locked-hash-table::Table::template::length210110%_
     '#f))
  (define _%locked-hash-table::Table::template::copy210112%_
    (lambda (_%self218838%_)
      (let* ((_%self218848%_ _%self218838%_)
             (_%lock218861%_
              (##unchecked-structure-ref _%self218848%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self209846218868%_ _%lock218861%_))
             (declare (not safe))
             (let ((_%object218871218876%_
                    (##unchecked-structure-ref
                     _%$%self209846218868%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method218872218877%_
                    (##unchecked-structure-ref
                     _%$%self209846218868%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method218872218877%_ _%object218871218876%_))))
         (lambda ()
           (let* ((_%table218880%_
                   (let ((__tmp226452
                          (##unchecked-structure-ref
                           _%self218848%_
                           '1
                           '#f
                           '#f)))
                     (declare (not safe))
                     (__hash-copy __tmp226452)))
                  (_%lock218883%_
                   (##unchecked-structure-ref _%self218848%_ '2 '#f '#f)))
             (if (##structure-instance-of? _%table218880%_ 'Table::template::t)
                 (let ((_%lock218888%_ _%lock218883%_))
                   (__make-locked-hash-table _%table218880%_ _%lock218888%_))
                 (begin
                   (let ()
                     (declare (not safe))
                     (raise-contract-violation-error
                      '"contract violation"
                      'context:
                      'gerbil/runtime/hash
                      'contract:
                      'Table::instance?
                      'value:
                      _%table218880%_))
                   '#!void))))
         (lambda ()
           (let ((_%$%self209851218898%_ _%lock218861%_))
             (declare (not safe))
             (let ((_%object218901218906%_
                    (##unchecked-structure-ref
                     _%$%self209851218898%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method218902218907%_
                    (##unchecked-structure-ref
                     _%$%self209851218898%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method218902218907%_ _%object218901218906%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::copy
     _%locked-hash-table::Table::template::copy210112%_
     '#f))
  (define _%locked-hash-table::Table::template::new210114%_
    (lambda (_%self218609%_ _%size-hint218610%_)
      (let* ((_%self218620%_ _%self218609%_)
             (_%size-hint218625%_ _%size-hint218610%_)
             (_%lock218636%_
              (##unchecked-structure-ref _%self218620%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self209846218643%_ _%lock218636%_))
             (declare (not safe))
             (let ((_%object218646218651%_
                    (##unchecked-structure-ref
                     _%$%self209846218643%_
                     '1
                     '#f
                     'read-lock!))
                   (_%method218647218652%_
                    (##unchecked-structure-ref
                     _%$%self209846218643%_
                     '2
                     '#f
                     'read-lock!)))
               (_%method218647218652%_ _%object218646218651%_))))
         (lambda ()
           (let* ((_%table218687%_
                   (let* ((_%exemplar218655%_
                           (##unchecked-structure-ref
                            _%self218620%_
                            '1
                            '#f
                            '#f))
                          (_%obj218672%_
                           (let* ((_%$%self209333218658%_
                                   (##unchecked-structure-ref
                                    _%self218620%_
                                    '1
                                    '#f
                                    '#f))
                                  (_%size-hint218661%_ _%size-hint218625%_))
                             (declare (not safe))
                             (let ((_%object218664218669%_
                                    (##unchecked-structure-ref
                                     _%$%self209333218658%_
                                     '1
                                     '#f
                                     'new))
                                   (_%method218665218670%_
                                    (##unchecked-structure-ref
                                     _%$%self209333218658%_
                                     '7
                                     '#f
                                     'new)))
                               (_%method218665218670%_
                                _%object218664218669%_
                                _%size-hint218661%_))))
                          (_%exemplar218679%_
                           (let ((_%val218676%_ _%exemplar218655%_))
                             (if (##structure-instance-of?
                                  _%val218676%_
                                  'interface-instance::t)
                                 _%val218676%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/runtime/hash
                                      'contract:
                                      '(interface-instance? val)
                                      'value:
                                      _%val218676%_))
                                   '#!void)))))
                     (##fast-call __cast-to _%exemplar218679%_ _%obj218672%_)))
                  (_%lock218690%_
                   (##unchecked-structure-ref _%self218620%_ '2 '#f '#f)))
             (if (##structure-instance-of? _%table218687%_ 'Table::template::t)
                 (let ((_%lock218695%_ _%lock218690%_))
                   (__make-locked-hash-table _%table218687%_ _%lock218695%_))
                 (begin
                   (let ()
                     (declare (not safe))
                     (raise-contract-violation-error
                      '"contract violation"
                      'context:
                      'gerbil/runtime/hash
                      'contract:
                      'Table::instance?
                      'value:
                      _%table218687%_))
                   '#!void))))
         (lambda ()
           (let ((_%$%self209851218704%_ _%lock218636%_))
             (declare (not safe))
             (let ((_%object218707218712%_
                    (##unchecked-structure-ref
                     _%$%self209851218704%_
                     '1
                     '#f
                     'read-unlock!))
                   (_%method218708218713%_
                    (##unchecked-structure-ref
                     _%$%self209851218704%_
                     '3
                     '#f
                     'read-unlock!)))
               (_%method218708218713%_ _%object218707218712%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::new
     _%locked-hash-table::Table::template::new210114%_
     '#f))
  (define _%locked-hash-table::Table::template::clear!210116%_
    (lambda (_%self218421%_)
      (let* ((_%self218431%_ _%self218421%_)
             (_%lock218444%_
              (##unchecked-structure-ref _%self218431%_ '2 '#f '#f)))
        (##dynamic-wind
         (lambda ()
           (let ((_%$%self209856218451%_ _%lock218444%_))
             (declare (not safe))
             (let ((_%object218454218459%_
                    (##unchecked-structure-ref
                     _%$%self209856218451%_
                     '1
                     '#f
                     'write-lock!))
                   (_%method218455218460%_
                    (##unchecked-structure-ref
                     _%$%self209856218451%_
                     '4
                     '#f
                     'write-lock!)))
               (_%method218455218460%_ _%object218454218459%_))))
         (lambda ()
           (let ((_%$%self209308218463%_
                  (##unchecked-structure-ref _%self218431%_ '1 '#f '#f)))
             (declare (not safe))
             (let ((_%object218466218471%_
                    (##unchecked-structure-ref
                     _%$%self209308218463%_
                     '1
                     '#f
                     'clear!))
                   (_%method218467218472%_
                    (##unchecked-structure-ref
                     _%$%self209308218463%_
                     '2
                     '#f
                     'clear!)))
               (_%method218467218472%_ _%object218466218471%_)))
           '#!void)
         (lambda ()
           (let ((_%$%self209861218475%_ _%lock218444%_))
             (declare (not safe))
             (let ((_%object218478218483%_
                    (##unchecked-structure-ref
                     _%$%self209861218475%_
                     '1
                     '#f
                     'write-unlock!))
                   (_%method218479218484%_
                    (##unchecked-structure-ref
                     _%$%self209861218475%_
                     '5
                     '#f
                     'write-unlock!)))
               (_%method218479218484%_ _%object218478218483%_))))))))
  (let ()
    (##fast-call
     bind-method!__%
     locked-hash-table::t
     'Table::template::clear!
     _%locked-hash-table::Table::template::clear!210116%_
     '#f))
  (let* ((_%klass218267%_ (macro-type-mutex))
         (_%id218270%_ 'Locker::read-lock!)
         (_%proc218273%_ mutex-lock!)
         (_%rebind?218276%_ '#f)
         (_%id218283%_ (let ((_%val218280%_ _%id218270%_)) _%val218280%_))
         (_%proc218294%_ (let ((_%val218291%_ _%proc218273%_)) _%val218291%_)))
    (##fast-call
     __bind-method!__%
     _%klass218267%_
     _%id218283%_
     _%proc218294%_
     _%rebind?218276%_))
  (let* ((_%klass218236%_ (macro-type-mutex))
         (_%id218239%_ 'Locker::read-unlock!)
         (_%proc218242%_ mutex-unlock!)
         (_%rebind?218245%_ '#f)
         (_%id218252%_ (let ((_%val218249%_ _%id218239%_)) _%val218249%_))
         (_%proc218263%_ (let ((_%val218260%_ _%proc218242%_)) _%val218260%_)))
    (##fast-call
     __bind-method!__%
     _%klass218236%_
     _%id218252%_
     _%proc218263%_
     _%rebind?218245%_))
  (let* ((_%klass218205%_ (macro-type-mutex))
         (_%id218208%_ 'Locker::write-lock!)
         (_%proc218211%_ mutex-lock!)
         (_%rebind?218214%_ '#f)
         (_%id218221%_ (let ((_%val218218%_ _%id218208%_)) _%val218218%_))
         (_%proc218232%_ (let ((_%val218229%_ _%proc218211%_)) _%val218229%_)))
    (##fast-call
     __bind-method!__%
     _%klass218205%_
     _%id218221%_
     _%proc218232%_
     _%rebind?218214%_))
  (let* ((_%klass218174%_ (macro-type-mutex))
         (_%id218177%_ 'Locker::write-unlock!)
         (_%proc218180%_ mutex-unlock!)
         (_%rebind?218183%_ '#f)
         (_%id218190%_ (let ((_%val218187%_ _%id218177%_)) _%val218187%_))
         (_%proc218201%_ (let ((_%val218198%_ _%proc218180%_)) _%val218198%_)))
    (##fast-call
     __bind-method!__%
     _%klass218174%_
     _%id218190%_
     _%proc218201%_
     _%rebind?218183%_))
  (define make-generic-hash-table__%
    (lambda (_%table218146%_
             _%count218147%_
             _%free218148%_
             _%hash218149%_
             _%test218150%_
             _%seed218151%_
             _%lock218152%_)
      (##structure
       hash-table::t
       _%table218146%_
       _%count218147%_
       _%free218148%_
       _%hash218149%_
       _%test218150%_
       _%seed218151%_
       (let () (##fast-call ensure-lock _%lock218152%_)))))
  (define make-generic-hash-table__0
    (lambda (_%table218157%_
             _%count218158%_
             _%free218159%_
             _%hash218160%_
             _%test218161%_
             _%seed218162%_)
      (let ((_%lock218164%_ '#f))
        (make-generic-hash-table__%
         _%table218157%_
         _%count218158%_
         _%free218159%_
         _%hash218160%_
         _%test218161%_
         _%seed218162%_
         _%lock218164%_))))
  (define make-generic-hash-table
    (lambda (_g226453_
             _g226454_
             _g226455_
             _g226456_
             _g226457_
             _g226458_
             #!optional
             (_g226459_ '#!missing-argument))
      (cond ((##eq? _g226459_ '#!missing-argument)
             (make-generic-hash-table__0
              _g226453_
              _g226454_
              _g226455_
              _g226456_
              _g226457_
              _g226458_))
            (else
             (make-generic-hash-table__%
              _g226453_
              _g226454_
              _g226455_
              _g226456_
              _g226457_
              _g226458_
              _g226459_)))))
  (define make-hash-storage__%
    (lambda (_%@@keywords217980%_
             _%$%size-hint217971217981%_
             _%$%seed217972217982%_
             _%$%test217973217983%_
             _%$%hash217974217984%_
             _%$%lock217975217985%_
             _%$%weak-keys217976217986%_
             _%$%weak-values217977217987%_)
      (let* ((_%size-hint217989%_
              (if (eq? _%$%size-hint217971217981%_ absent-value)
                  '#f
                  _%$%size-hint217971217981%_))
             (_%seed217991%_
              (if (eq? _%$%seed217972217982%_ absent-value)
                  '#f
                  _%$%seed217972217982%_))
             (_%test217993%_
              (if (eq? _%$%test217973217983%_ absent-value)
                  equal?
                  _%$%test217973217983%_))
             (_%hash217995%_
              (if (eq? _%$%hash217974217984%_ absent-value)
                  '#f
                  _%$%hash217974217984%_))
             (_%lock217997%_
              (if (eq? _%$%lock217975217985%_ absent-value)
                  '#f
                  _%$%lock217975217985%_))
             (_%weak-keys217999%_
              (if (eq? _%$%weak-keys217976217986%_ absent-value)
                  '#f
                  _%$%weak-keys217976217986%_))
             (_%weak-values218001%_
              (if (eq? _%$%weak-values217977217987%_ absent-value)
                  '#f
                  _%$%weak-values217977217987%_)))
        (letrec ((_%table-seed218003%_
                  (lambda ()
                    (if (fixnum? _%seed217991%_)
                        _%seed217991%_
                        (random-integer (macro-max-fixnum32)))))
                 (_%finish218004%_
                  (lambda (_%raw218103%_)
                    (if _%lock217997%_
                        (let* ((_%table218105%_
                                (let ((_g226338_ _%raw218103%_))
                                  (if (##structure-direct-instance-of?
                                       _g226338_
                                       'HashTable::t)
                                      _g226338_
                                      (let ()
                                        (##fast-call
                                         cast-adapt
                                         HashTable::interface
                                         _g226338_)))))
                               (_%lock218108%_ _%lock217997%_)
                               (_%lock218113%_
                                (let ((_g226339_ _%lock218108%_))
                                  (if (##structure-direct-instance-of?
                                       _g226339_
                                       'Locker::t)
                                      _g226339_
                                      (let ()
                                        (##fast-call
                                         cast-adapt
                                         Locker::interface
                                         _g226339_))))))
                          (__make-locked-hash-table
                           _%table218105%_
                           _%lock218113%_))
                        _%raw218103%_)))
                 (_%make218005%_
                  (lambda (_%kons218094%_ _%hash218095%_ _%test218096%_)
                    (let* ((_%size218098%_
                            (let ()
                              (##fast-call
                               raw-table-size-hint->size
                               _%size-hint217989%_)))
                           (_%table218100%_
                            (##make-vector _%size218098%_ (macro-unused-obj)))
                           (__tmp226460
                            (_%kons218094%_
                             _%table218100%_
                             '0
                             (##fxquotient _%size218098%_ '2)
                             _%hash218095%_
                             _%test218096%_
                             (let ()
                               (declare (not safe))
                               (_%table-seed218003%_))
                             '#f)))
                      (declare (not safe))
                      (_%finish218004%_ __tmp226460))))
                 (_%make-gc-hash-table218006%_
                  (lambda ()
                    (let ((__tmp226461
                           (let ()
                             (##fast-call
                              make-gc-table__1
                              _%size-hint217989%_
                              gc-hash-table::t))))
                      (declare (not safe))
                      (_%finish218004%_ __tmp226461))))
                 (_%make-gambit-table218007%_
                  (lambda ()
                    (let* ((_%size218075%_
                            (let ((_%$e218072%_ _%size-hint217989%_))
                              (if _%$e218072%_
                                  _%$e218072%_
                                  (macro-absent-obj))))
                           (_%test218080%_
                            (let ((_%$e218077%_ _%test217993%_))
                              (if _%$e218077%_ _%$e218077%_ equal?)))
                           (_%hash218088%_
                            (let ((_%$e218082%_ _%hash217995%_))
                              (if _%$e218082%_
                                  _%$e218082%_
                                  (if (eq? _%test218080%_ eq?)
                                      eq?-hash
                                      (if (eq? _%test218080%_ eqv?)
                                          eqv?-hash
                                          equal?-hash)))))
                           (_%ht218090%_
                            (make-table
                             'size:
                             _%size218075%_
                             'test:
                             _%test218080%_
                             'hash:
                             _%hash218088%_
                             'weak-keys:
                             _%weak-keys217999%_
                             'weak-values:
                             _%weak-values218001%_)))
                      (declare (not safe))
                      (_%finish218004%_ _%ht218090%_)))))
          (if (or _%weak-keys217999%_ _%weak-values218001%_)
              (let () (declare (not safe)) (_%make-gambit-table218007%_))
              (if (and (or (eq? _%test217993%_ eq?) (eq? _%test217993%_ ##eq?))
                       (or (not _%hash217995%_)
                           (eq? _%hash217995%_ eq?-hash)
                           (eq? _%hash217995%_ eq-hash))
                       (not _%seed217991%_))
                  (let () (declare (not safe)) (_%make-gc-hash-table218006%_))
                  (if (and (or (eq? _%test217993%_ eq?)
                               (eq? _%test217993%_ ##eq?))
                           (or (not _%hash217995%_)
                               (eq? _%hash217995%_ eq?-hash)
                               (eq? _%hash217995%_ eq-hash)))
                      (let ()
                        (declare (not safe))
                        (_%make218005%_ make-eq-hash-table eq-hash eq?))
                      (if (and (or (eq? _%test217993%_ eqv?)
                                   (eq? _%test217993%_ ##eqv?))
                               (or (not _%hash217995%_)
                                   (eq? _%hash217995%_ eqv?-hash)
                                   (eq? _%hash217995%_ eqv-hash)))
                          (let ()
                            (declare (not safe))
                            (_%make218005%_ make-eqv-hash-table eqv-hash eqv?))
                          (if (and (or (eq? _%test217993%_ eq?)
                                       (eq? _%test217993%_ ##eq?))
                                   (or (eq? _%hash217995%_ symbolic-hash)
                                       (eq? _%hash217995%_ ##symbol-hash)))
                              (let ()
                                (declare (not safe))
                                (_%make218005%_
                                 make-symbol-hash-table
                                 symbolic-hash
                                 eq?))
                              (if (and (or (eq? _%test217993%_ eq?)
                                           (eq? _%test217993%_ ##eq?))
                                       (eq? _%hash217995%_ immediate-hash))
                                  (let ()
                                    (declare (not safe))
                                    (_%make218005%_
                                     make-immediate-hash-table
                                     immediate-hash
                                     eq?))
                                  (if (and (or (eq? _%test217993%_ equal?)
                                               (eq? _%test217993%_ ##equal?)
                                               (eq? _%test217993%_ string=?)
                                               (eq? _%test217993%_ ##string=?))
                                           (or (eq? _%hash217995%_ string-hash)
                                               (eq? _%hash217995%_
                                                    ##string=?-hash)))
                                      (let ()
                                        (declare (not safe))
                                        (_%make218005%_
                                         make-string-hash-table
                                         string-hash
                                         ##string=?))
                                      (if (and (eq? _%test217993%_ equal?)
                                               (not _%hash217995%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%make218005%_
                                             make-generic-hash-table
                                             equal?-hash
                                             equal?))
                                          (if (procedure? _%test217993%_)
                                              (if (procedure? _%hash217995%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make218005%_
                                                     make-generic-hash-table
                                                     _%hash217995%_
                                                     _%test217993%_))
                                                  (let ()
                                                    (let ()
                                                      (declare (not safe))
                                                      (error '"bad hash table hash function; expected procedure"
                                                             _%hash217995%_))
                                                    '#!void))
                                              (let ()
                                                (let ()
                                                  (declare (not safe))
                                                  (error '"bad hash table test function; expected procedure"
                                                         _%test217993%_))
                                                '#!void))))))))))))))
  (define make-hash-storage__@
    (letrec ((_g226469_
              (lambda (_g226470_
                       #!optional
                       (_g226472_ '#!missing-argument)
                       #!rest
                       _g226471_)
                (if (##vector? _g226470_)
                    (let _g226473_ ((_g226475_ _g226472_) (_g226476_ #f))
                      (cond ((##not (##pair? _g226475_))
                             (##apply make-hash-storage__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g226472_))
                            ((##keyword? (##car _g226475_))
                             (let _g226474_ ((_g226475_ _g226475_)
                                             (_g226462_ absent-value)
                                             (_g226463_ absent-value)
                                             (_g226464_ absent-value)
                                             (_g226465_ absent-value)
                                             (_g226466_ absent-value)
                                             (_g226467_ absent-value)
                                             (_g226468_ absent-value))
                               (if (##pair? _g226475_)
                                   (let ((_g226477_ (##car _g226475_))
                                         (_g226478_ (##cdr _g226475_)))
                                     (cond ((##not (##pair? _g226478_))
                                            (##apply keyword-dispatch
                                                     _g226470_
                                                     _g226469_
                                                     _g226472_))
                                           ((and (##eq? _g226477_ 'size:)
                                                 (##eq? _g226462_
                                                        absent-value))
                                            (_g226474_
                                             (##cdr _g226478_)
                                             (##car _g226478_)
                                             _g226463_
                                             _g226464_
                                             _g226465_
                                             _g226466_
                                             _g226467_
                                             _g226468_))
                                           ((and (##eq? _g226477_ 'seed:)
                                                 (##eq? _g226463_
                                                        absent-value))
                                            (_g226474_
                                             (##cdr _g226478_)
                                             _g226462_
                                             (##car _g226478_)
                                             _g226464_
                                             _g226465_
                                             _g226466_
                                             _g226467_
                                             _g226468_))
                                           ((and (##eq? _g226477_ 'test:)
                                                 (##eq? _g226464_
                                                        absent-value))
                                            (_g226474_
                                             (##cdr _g226478_)
                                             _g226462_
                                             _g226463_
                                             (##car _g226478_)
                                             _g226465_
                                             _g226466_
                                             _g226467_
                                             _g226468_))
                                           ((and (##eq? _g226477_ 'hash:)
                                                 (##eq? _g226465_
                                                        absent-value))
                                            (_g226474_
                                             (##cdr _g226478_)
                                             _g226462_
                                             _g226463_
                                             _g226464_
                                             (##car _g226478_)
                                             _g226466_
                                             _g226467_
                                             _g226468_))
                                           ((and (##eq? _g226477_ 'lock:)
                                                 (##eq? _g226466_
                                                        absent-value))
                                            (_g226474_
                                             (##cdr _g226478_)
                                             _g226462_
                                             _g226463_
                                             _g226464_
                                             _g226465_
                                             (##car _g226478_)
                                             _g226467_
                                             _g226468_))
                                           ((and (##eq? _g226477_ 'weak-keys:)
                                                 (##eq? _g226467_
                                                        absent-value))
                                            (_g226474_
                                             (##cdr _g226478_)
                                             _g226462_
                                             _g226463_
                                             _g226464_
                                             _g226465_
                                             _g226466_
                                             (##car _g226478_)
                                             _g226468_))
                                           ((and (##eq? _g226477_
                                                        'weak-values:)
                                                 (##eq? _g226468_
                                                        absent-value))
                                            (_g226474_
                                             (##cdr _g226478_)
                                             _g226462_
                                             _g226463_
                                             _g226464_
                                             _g226465_
                                             _g226466_
                                             _g226467_
                                             (##car _g226478_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g226470_
                                                     _g226469_
                                                     _g226472_))))
                                   (if _g226476_
                                       (begin
                                         (##set-cdr! _g226476_ '())
                                         (##apply make-hash-storage__%
                                                  #f
                                                  _g226462_
                                                  _g226463_
                                                  _g226464_
                                                  _g226465_
                                                  _g226466_
                                                  _g226467_
                                                  _g226468_
                                                  _g226472_))
                                       (make-hash-storage__%
                                        #f
                                        _g226462_
                                        _g226463_
                                        _g226464_
                                        _g226465_
                                        _g226466_
                                        _g226467_
                                        _g226468_)))))
                            ((or (##eq? (##car _g226475_) '#!key)
                                 (##eq? (##car _g226475_) '#!rest))
                             (##apply keyword-dispatch
                                      _g226470_
                                      _g226469_
                                      _g226472_))
                            (else (_g226473_ (##cdr _g226475_) _g226475_))))
                    (##apply make-hash-storage__%
                             _g226470_
                             (symbolic-table-ref _g226470_ 'size: absent-value)
                             (symbolic-table-ref _g226470_ 'seed: absent-value)
                             (symbolic-table-ref _g226470_ 'test: absent-value)
                             (symbolic-table-ref _g226470_ 'hash: absent-value)
                             (symbolic-table-ref _g226470_ 'lock: absent-value)
                             (symbolic-table-ref
                              _g226470_
                              'weak-keys:
                              absent-value)
                             (symbolic-table-ref
                              _g226470_
                              'weak-values:
                              absent-value)
                             (if (##eq? _g226472_ '#!missing-argument)
                                 _g226471_
                                 (##cons _g226472_ _g226471_)))))))
      _g226469_))
  (define make-hash-storage
    (lambda _%$%args217978218142%_
      (make-hash-storage__@
       '#(weak-values:
          #f
          lock:
          #f
          #f
          #f
          #f
          test:
          weak-keys:
          #f
          #f
          hash:
          #f
          #f
          #f
          #f
          #f
          #f
          seed:
          #f
          size:
          #f)
       _%$%args217978218142%_)))
  (define __make-hash-table::construct
    (lambda (_%make217947%_
             _%size217949%_
             _%seed217950%_
             _%test217951%_
             _%hash217952%_
             _%lock217953%_
             _%weak-keys217954%_
             _%weak-values217955%_)
      (_%make217947%_
       (make-hash-storage__%
        '#f
        _%size217949%_
        _%seed217950%_
        _%test217951%_
        _%hash217952%_
        _%lock217953%_
        _%weak-keys217954%_
        _%weak-values217955%_))))
  (define make-hash-table__%
    (lambda (_%@@keywords217892%_
             _%$%size217883217893%_
             _%$%seed217884217895%_
             _%$%test217885217897%_
             _%$%hash217886217899%_
             _%$%lock217887217901%_
             _%$%weak-keys217888217903%_
             _%$%weak-values217889217905%_)
      (let* ((_%size217908%_
              (if (eq? _%$%size217883217893%_ absent-value)
                  '#f
                  _%$%size217883217893%_))
             (_%seed217911%_
              (if (eq? _%$%seed217884217895%_ absent-value)
                  '#f
                  _%$%seed217884217895%_))
             (_%test217914%_
              (if (eq? _%$%test217885217897%_ absent-value)
                  equal?
                  _%$%test217885217897%_))
             (_%hash217917%_
              (if (eq? _%$%hash217886217899%_ absent-value)
                  '#f
                  _%$%hash217886217899%_))
             (_%lock217920%_
              (if (eq? _%$%lock217887217901%_ absent-value)
                  '#f
                  _%$%lock217887217901%_))
             (_%weak-keys217923%_
              (if (eq? _%$%weak-keys217888217903%_ absent-value)
                  '#f
                  _%$%weak-keys217888217903%_))
             (_%weak-values217926%_
              (if (eq? _%$%weak-values217889217905%_ absent-value)
                  '#f
                  _%$%weak-values217889217905%_)))
        (declare (not safe))
        (__make-hash-table::construct
         make-HashTable
         _%size217908%_
         _%seed217911%_
         _%test217914%_
         _%hash217917%_
         _%lock217920%_
         _%weak-keys217923%_
         _%weak-values217926%_))))
  (define make-hash-table__@
    (letrec ((_g226486_
              (lambda (_g226487_
                       #!optional
                       (_g226489_ '#!missing-argument)
                       #!rest
                       _g226488_)
                (if (##vector? _g226487_)
                    (let _g226490_ ((_g226492_ _g226489_) (_g226493_ #f))
                      (cond ((##not (##pair? _g226492_))
                             (##apply make-hash-table__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g226489_))
                            ((##keyword? (##car _g226492_))
                             (let _g226491_ ((_g226492_ _g226492_)
                                             (_g226479_ absent-value)
                                             (_g226480_ absent-value)
                                             (_g226481_ absent-value)
                                             (_g226482_ absent-value)
                                             (_g226483_ absent-value)
                                             (_g226484_ absent-value)
                                             (_g226485_ absent-value))
                               (if (##pair? _g226492_)
                                   (let ((_g226494_ (##car _g226492_))
                                         (_g226495_ (##cdr _g226492_)))
                                     (cond ((##not (##pair? _g226495_))
                                            (##apply keyword-dispatch
                                                     _g226487_
                                                     _g226486_
                                                     _g226489_))
                                           ((and (##eq? _g226494_ 'size:)
                                                 (##eq? _g226479_
                                                        absent-value))
                                            (_g226491_
                                             (##cdr _g226495_)
                                             (##car _g226495_)
                                             _g226480_
                                             _g226481_
                                             _g226482_
                                             _g226483_
                                             _g226484_
                                             _g226485_))
                                           ((and (##eq? _g226494_ 'seed:)
                                                 (##eq? _g226480_
                                                        absent-value))
                                            (_g226491_
                                             (##cdr _g226495_)
                                             _g226479_
                                             (##car _g226495_)
                                             _g226481_
                                             _g226482_
                                             _g226483_
                                             _g226484_
                                             _g226485_))
                                           ((and (##eq? _g226494_ 'test:)
                                                 (##eq? _g226481_
                                                        absent-value))
                                            (_g226491_
                                             (##cdr _g226495_)
                                             _g226479_
                                             _g226480_
                                             (##car _g226495_)
                                             _g226482_
                                             _g226483_
                                             _g226484_
                                             _g226485_))
                                           ((and (##eq? _g226494_ 'hash:)
                                                 (##eq? _g226482_
                                                        absent-value))
                                            (_g226491_
                                             (##cdr _g226495_)
                                             _g226479_
                                             _g226480_
                                             _g226481_
                                             (##car _g226495_)
                                             _g226483_
                                             _g226484_
                                             _g226485_))
                                           ((and (##eq? _g226494_ 'lock:)
                                                 (##eq? _g226483_
                                                        absent-value))
                                            (_g226491_
                                             (##cdr _g226495_)
                                             _g226479_
                                             _g226480_
                                             _g226481_
                                             _g226482_
                                             (##car _g226495_)
                                             _g226484_
                                             _g226485_))
                                           ((and (##eq? _g226494_ 'weak-keys:)
                                                 (##eq? _g226484_
                                                        absent-value))
                                            (_g226491_
                                             (##cdr _g226495_)
                                             _g226479_
                                             _g226480_
                                             _g226481_
                                             _g226482_
                                             _g226483_
                                             (##car _g226495_)
                                             _g226485_))
                                           ((and (##eq? _g226494_
                                                        'weak-values:)
                                                 (##eq? _g226485_
                                                        absent-value))
                                            (_g226491_
                                             (##cdr _g226495_)
                                             _g226479_
                                             _g226480_
                                             _g226481_
                                             _g226482_
                                             _g226483_
                                             _g226484_
                                             (##car _g226495_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g226487_
                                                     _g226486_
                                                     _g226489_))))
                                   (if _g226493_
                                       (begin
                                         (##set-cdr! _g226493_ '())
                                         (##apply make-hash-table__%
                                                  #f
                                                  _g226479_
                                                  _g226480_
                                                  _g226481_
                                                  _g226482_
                                                  _g226483_
                                                  _g226484_
                                                  _g226485_
                                                  _g226489_))
                                       (make-hash-table__%
                                        #f
                                        _g226479_
                                        _g226480_
                                        _g226481_
                                        _g226482_
                                        _g226483_
                                        _g226484_
                                        _g226485_)))))
                            ((or (##eq? (##car _g226492_) '#!key)
                                 (##eq? (##car _g226492_) '#!rest))
                             (##apply keyword-dispatch
                                      _g226487_
                                      _g226486_
                                      _g226489_))
                            (else (_g226490_ (##cdr _g226492_) _g226492_))))
                    (##apply make-hash-table__%
                             _g226487_
                             (symbolic-table-ref _g226487_ 'size: absent-value)
                             (symbolic-table-ref _g226487_ 'seed: absent-value)
                             (symbolic-table-ref _g226487_ 'test: absent-value)
                             (symbolic-table-ref _g226487_ 'hash: absent-value)
                             (symbolic-table-ref _g226487_ 'lock: absent-value)
                             (symbolic-table-ref
                              _g226487_
                              'weak-keys:
                              absent-value)
                             (symbolic-table-ref
                              _g226487_
                              'weak-values:
                              absent-value)
                             (if (##eq? _g226489_ '#!missing-argument)
                                 _g226488_
                                 (##cons _g226489_ _g226488_)))))))
      _g226486_))
  (define make-hash-table
    (lambda _%$%args217890217940%_
      (make-hash-table__@
       '#(weak-values:
          #f
          lock:
          #f
          #f
          #f
          #f
          test:
          weak-keys:
          #f
          #f
          hash:
          #f
          #f
          #f
          #f
          #f
          #f
          seed:
          #f
          size:
          #f)
       _%$%args217890217940%_)))
  (define __make-hash-table-eq::construct
    (lambda (_%make217864%_ _%args217866%_)
      (_%make217864%_
       (let ((_g226340_ make-hash-storage)
             (_g226341_ 'test:)
             (_g226342_ eq?)
             (_g226343_ _%args217866%_))
         (if (list? _g226343_)
             (##apply _g226340_ _g226341_ _g226342_ _g226343_)
             (apply _g226340_ _g226341_ _g226342_ _g226343_))))))
  (define make-hash-table-eq
    (lambda _%args217855%_
      (let ()
        (declare (not safe))
        (__make-hash-table-eq::construct make-HashTable _%args217855%_))))
  (define __make-hash-table-eqv::construct
    (lambda (_%make217837%_ _%args217839%_)
      (_%make217837%_
       (let ((_g226344_ make-hash-storage)
             (_g226345_ 'test:)
             (_g226346_ eqv?)
             (_g226347_ _%args217839%_))
         (if (list? _g226347_)
             (##apply _g226344_ _g226345_ _g226346_ _g226347_)
             (apply _g226344_ _g226345_ _g226346_ _g226347_))))))
  (define make-hash-table-eqv
    (lambda _%args217828%_
      (let ()
        (declare (not safe))
        (__make-hash-table-eqv::construct make-HashTable _%args217828%_))))
  (define __make-hash-table-immediate::construct
    (lambda (_%make217810%_ _%args217812%_)
      (_%make217810%_
       (let ((_g226348_ make-hash-storage)
             (_g226349_ 'test:)
             (_g226350_ eq?)
             (_g226351_ 'hash:)
             (_g226352_ immediate-hash)
             (_g226353_ _%args217812%_))
         (if (list? _g226353_)
             (##apply _g226348_
                      _g226349_
                      _g226350_
                      _g226351_
                      _g226352_
                      _g226353_)
             (apply _g226348_
                    _g226349_
                    _g226350_
                    _g226351_
                    _g226352_
                    _g226353_))))))
  (define make-hash-table-immediate
    (lambda _%args217801%_
      (let ()
        (declare (not safe))
        (__make-hash-table-immediate::construct
         make-HashTable
         _%args217801%_))))
  (define __make-hash-table-symbolic::construct
    (lambda (_%make217783%_ _%args217785%_)
      (_%make217783%_
       (let ((_g226354_ make-hash-storage)
             (_g226355_ 'test:)
             (_g226356_ eq?)
             (_g226357_ 'hash:)
             (_g226358_ symbolic-hash)
             (_g226359_ _%args217785%_))
         (if (list? _g226359_)
             (##apply _g226354_
                      _g226355_
                      _g226356_
                      _g226357_
                      _g226358_
                      _g226359_)
             (apply _g226354_
                    _g226355_
                    _g226356_
                    _g226357_
                    _g226358_
                    _g226359_))))))
  (define make-hash-table-symbolic
    (lambda _%args217775%_
      (let ()
        (declare (not safe))
        (__make-hash-table-symbolic::construct
         make-SymbolicTable
         _%args217775%_))))
  (define __make-hash-table-string::construct
    (lambda (_%make217757%_ _%args217759%_)
      (_%make217757%_
       (let ((_g226360_ make-hash-storage)
             (_g226361_ 'test:)
             (_g226362_ string=?)
             (_g226363_ 'hash:)
             (_g226364_ string-hash)
             (_g226365_ _%args217759%_))
         (if (list? _g226365_)
             (##apply _g226360_
                      _g226361_
                      _g226362_
                      _g226363_
                      _g226364_
                      _g226365_)
             (apply _g226360_
                    _g226361_
                    _g226362_
                    _g226363_
                    _g226364_
                    _g226365_))))))
  (define make-hash-table-string
    (lambda _%args217749%_
      (let ()
        (declare (not safe))
        (__make-hash-table-string::construct
         make-StringTable
         _%args217749%_))))
  (define __list->hash-table!
    (lambda (_%lst217637%_ _%h217638%_)
      (let ((_%h217648%_ _%h217638%_))
        (for-each
         (lambda (_%el217661%_)
           (let* ((_%$%el217663217670%_ _%el217661%_)
                  (_%$%E217665217674%_
                   (lambda ()
                     (let ()
                       (declare (not safe))
                       (error '"No clause matching"
                              _%$%el217663217670%_
                              '([k . v])))
                     '#!void))
                  (_%$%K217666217737%_
                   (lambda (_%v217677%_ _%k217678%_)
                     (let* ((_%$%instance217679217681%_ _%h217648%_)
                            (_%key217684%_ _%k217678%_)
                            (_%value217687%_ _%v217677%_)
                            (_%key217699%_
                             (let ((_%owner217691%_ _%$%instance217679217681%_)
                                   (_%candidate217693%_ _%key217684%_))
                               ((let* ((_%obj217696%_ _%owner217691%_)
                                       (__method226366
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj217696%_
                                           '|[:0:]#Table::check-argument-0|))))
                                  (if __method226366
                                      (let ()
                                        (declare (not safe))
                                        (__method226366 _%obj217696%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj217696%_
                                                 '|[:0:]#Table::check-argument-0|))
                                        '#!void)))
                                _%candidate217693%_)))
                            (_%key217701%_ _%key217699%_)
                            (_%value217723%_
                             (let ((_%owner217715%_ _%$%instance217679217681%_)
                                   (_%candidate217717%_ _%value217687%_))
                               ((let* ((_%obj217720%_ _%owner217715%_)
                                       (__method226367
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj217720%_
                                           '|[:0:]#Table::check-argument-1|))))
                                  (if __method226367
                                      (let ()
                                        (declare (not safe))
                                        (__method226367 _%obj217720%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj217720%_
                                                 '|[:0:]#Table::check-argument-1|))
                                        '#!void)))
                                _%candidate217717%_)))
                            (_%value217725%_ _%value217723%_))
                       (declare (not safe))
                       (let ((_%object217729217734%_
                              (##unchecked-structure-ref
                               _%$%instance217679217681%_
                               '1
                               '#f
                               'set!))
                             (_%method217730217735%_
                              (##unchecked-structure-ref
                               _%$%instance217679217681%_
                               '9
                               '#f
                               'set!)))
                         (_%method217730217735%_
                          _%object217729217734%_
                          _%key217701%_
                          _%value217725%_))))))
             (if (pair? _%$%el217663217670%_)
                 (let ((_%$%hd217667217740%_ (##car _%$%el217663217670%_))
                       (_%$%tl217668217742%_ (##cdr _%$%el217663217670%_)))
                   (let* ((_%k217745%_ _%$%hd217667217740%_)
                          (_%v217747%_ _%$%tl217668217742%_))
                     (declare (not safe))
                     (_%$%K217666217737%_ _%v217747%_ _%k217745%_)))
                 (let () (declare (not safe)) (_%$%E217665217674%_)))))
         _%lst217637%_)
        _%h217648%_)))
  (define list->hash-table!
    (lambda (_%lst217610%_ _%h217611%_)
      (if (##structure-instance-of? _%h217611%_ 'Table::template::t)
          (let ()
            (declare (not safe))
            (__list->hash-table! _%lst217610%_ _%h217611%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@421.53-421.54"
               'contract:
               '(Table::template? h)
               'value:
               _%h217611%_))
            '#!void))))
  (define _%__$%fill-typed-alist!211192211209%_
    (lambda (_%lst217527%_ _%h217528%_)
      (let* ((_%lst217538%_ _%lst217527%_) (_%h217543%_ _%h217528%_))
        (for-each
         (lambda (_%el217554%_)
           (let* ((_%$%el217561217568%_ _%el217554%_)
                  (_%$%E217563217572%_
                   (lambda ()
                     (let ()
                       (declare (not safe))
                       (error '"No clause matching"
                              _%$%el217561217568%_
                              '([k . v])))
                     '#!void))
                  (_%$%K217564217595%_
                   (lambda (_%v217575%_ _%k217576%_)
                     (let* ((_%$%self209343217578%_ _%h217543%_)
                            (_%key217581%_ _%k217576%_)
                            (_%value217584%_ _%v217575%_))
                       (declare (not safe))
                       (let ((_%object217587217592%_
                              (##unchecked-structure-ref
                               _%$%self209343217578%_
                               '1
                               '#f
                               'set!))
                             (_%method217588217593%_
                              (##unchecked-structure-ref
                               _%$%self209343217578%_
                               '9
                               '#f
                               'set!)))
                         (_%method217588217593%_
                          _%object217587217592%_
                          _%key217581%_
                          _%value217584%_))))))
             (let ((_%$%hd217565217598%_ (##car _%$%el217561217568%_))
                   (_%$%tl217566217600%_ (##cdr _%$%el217561217568%_)))
               (let* ((_%k217603%_ _%$%hd217565217598%_)
                      (_%v217605%_ _%$%tl217566217600%_))
                 (declare (not safe))
                 (_%$%K217564217595%_ _%v217605%_ _%k217603%_)))))
         _%lst217538%_)
        _%h217543%_)))
  (define _%$%fill-typed-alist!211192211211%_
    (lambda (_%lst217498%_ _%h217499%_)
      (let* ((_%lst217509%_ _%lst217498%_) (_%h217514%_ _%h217499%_))
        (declare (not safe))
        (_%__$%fill-typed-alist!211192211209%_ _%lst217509%_ _%h217514%_))))
  (define __plist->hash-table!
    (lambda (_%lst217352%_ _%h217353%_)
      (let ((_%h217363%_ _%h217353%_))
        (let _%loop217376%_ ((_%rest217379%_ _%lst217352%_))
          (let* ((_%$%rest217381217393%_ _%rest217379%_)
                 (_%$%else217384217401%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"bad property list -- uneven list"
                             _%lst217352%_)))))
            (let ((_%$%K217387217476%_
                   (lambda (_%rest217412%_ _%v217413%_ _%k217414%_)
                     (let* ((_%$%instance217415217417%_ _%h217363%_)
                            (_%key217420%_ _%k217414%_)
                            (_%value217423%_ _%v217413%_)
                            (_%key217435%_
                             (let ((_%owner217427%_ _%$%instance217415217417%_)
                                   (_%candidate217429%_ _%key217420%_))
                               ((let* ((_%obj217432%_ _%owner217427%_)
                                       (__method226368
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj217432%_
                                           '|[:0:]#Table::check-argument-0|))))
                                  (if __method226368
                                      (let ()
                                        (declare (not safe))
                                        (__method226368 _%obj217432%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj217432%_
                                                 '|[:0:]#Table::check-argument-0|))
                                        '#!void)))
                                _%candidate217429%_)))
                            (_%key217437%_ _%key217435%_)
                            (_%value217462%_
                             (let ((_%owner217454%_ _%$%instance217415217417%_)
                                   (_%candidate217456%_ _%value217423%_))
                               ((let* ((_%obj217459%_ _%owner217454%_)
                                       (__method226369
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj217459%_
                                           '|[:0:]#Table::check-argument-1|))))
                                  (if __method226369
                                      (let ()
                                        (declare (not safe))
                                        (__method226369 _%obj217459%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj217459%_
                                                 '|[:0:]#Table::check-argument-1|))
                                        '#!void)))
                                _%candidate217456%_)))
                            (_%value217464%_ _%value217462%_))
                       (declare (not safe))
                       (let ((_%object217468217473%_
                              (##unchecked-structure-ref
                               _%$%instance217415217417%_
                               '1
                               '#f
                               'set!))
                             (_%method217469217474%_
                              (##unchecked-structure-ref
                               _%$%instance217415217417%_
                               '9
                               '#f
                               'set!)))
                         (_%method217469217474%_
                          _%object217468217473%_
                          _%key217437%_
                          _%value217464%_)))
                     (let ()
                       (declare (not safe))
                       (_%loop217376%_ _%rest217412%_))))
                  (_%$%K217386217406%_ (lambda () _%h217363%_)))
              (let ((_%$%try-match217383217409%_
                     (lambda ()
                       (if (null? _%$%rest217381217393%_)
                           (let () (declare (not safe)) (_%$%K217386217406%_))
                           (let ()
                             (declare (not safe))
                             (_%$%else217384217401%_))))))
                (if (pair? _%$%rest217381217393%_)
                    (let ((_%$%tl217389217481%_ (##cdr _%$%rest217381217393%_))
                          (_%$%hd217388217479%_
                           (##car _%$%rest217381217393%_)))
                      (if (pair? _%$%tl217389217481%_)
                          (let ((_%$%tl217391217488%_
                                 (##cdr _%$%tl217389217481%_))
                                (_%$%hd217390217486%_
                                 (##car _%$%tl217389217481%_)))
                            (let ((_%k217484%_ _%$%hd217388217479%_)
                                  (_%v217491%_ _%$%hd217390217486%_)
                                  (_%rest217493%_ _%$%tl217391217488%_))
                              (let ()
                                (declare (not safe))
                                (_%$%K217387217476%_
                                 _%rest217493%_
                                 _%v217491%_
                                 _%k217484%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else217384217401%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match217383217409%_))))))))))
  (define plist->hash-table!
    (lambda (_%lst217325%_ _%h217326%_)
      (if (##structure-instance-of? _%h217326%_ 'Table::template::t)
          (let ()
            (declare (not safe))
            (__plist->hash-table! _%lst217325%_ _%h217326%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@429.54-429.55"
               'contract:
               '(Table::template? h)
               'value:
               _%h217326%_))
            '#!void))))
  (define _%__$%fill-typed-plist!211213211230%_
    (lambda (_%lst217219%_ _%h217220%_)
      (let* ((_%lst217230%_ _%lst217219%_) (_%h217235%_ _%h217220%_))
        (let _%loop217246%_ ((_%rest217249%_ _%lst217230%_))
          (let* ((_%$%rest217251217263%_ _%rest217249%_)
                 (_%$%else217254217271%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"bad property list -- uneven list"
                             _%lst217230%_)))))
            (let ((_%$%K217257217303%_
                   (lambda (_%rest217282%_ _%v217283%_ _%k217284%_)
                     (let* ((_%$%self209343217286%_ _%h217235%_)
                            (_%key217289%_ _%k217284%_)
                            (_%value217292%_ _%v217283%_))
                       (declare (not safe))
                       (let ((_%object217295217300%_
                              (##unchecked-structure-ref
                               _%$%self209343217286%_
                               '1
                               '#f
                               'set!))
                             (_%method217296217301%_
                              (##unchecked-structure-ref
                               _%$%self209343217286%_
                               '9
                               '#f
                               'set!)))
                         (_%method217296217301%_
                          _%object217295217300%_
                          _%key217289%_
                          _%value217292%_)))
                     (let ()
                       (declare (not safe))
                       (_%loop217246%_ _%rest217282%_))))
                  (_%$%K217256217276%_ (lambda () _%h217235%_)))
              (let ((_%$%try-match217253217279%_
                     (lambda ()
                       (if (null? _%$%rest217251217263%_)
                           (let () (declare (not safe)) (_%$%K217256217276%_))
                           (let ()
                             (declare (not safe))
                             (_%$%else217254217271%_))))))
                (if (pair? _%$%rest217251217263%_)
                    (let ((_%$%tl217259217308%_ (##cdr _%$%rest217251217263%_))
                          (_%$%hd217258217306%_
                           (##car _%$%rest217251217263%_)))
                      (if (pair? _%$%tl217259217308%_)
                          (let ((_%$%tl217261217315%_
                                 (##cdr _%$%tl217259217308%_))
                                (_%$%hd217260217313%_
                                 (##car _%$%tl217259217308%_)))
                            (let ((_%k217311%_ _%$%hd217258217306%_)
                                  (_%v217318%_ _%$%hd217260217313%_)
                                  (_%rest217320%_ _%$%tl217261217315%_))
                              (let ()
                                (declare (not safe))
                                (_%$%K217257217303%_
                                 _%rest217320%_
                                 _%v217318%_
                                 _%k217311%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else217254217271%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match217253217279%_))))))))))
  (define _%$%fill-typed-plist!211213211232%_
    (lambda (_%lst217190%_ _%h217191%_)
      (let* ((_%lst217201%_ _%lst217190%_) (_%h217206%_ _%h217191%_))
        (declare (not safe))
        (_%__$%fill-typed-plist!211213211230%_ _%lst217201%_ _%h217206%_))))
  (define __list->hash-table
    (lambda (_%lst217140%_ . _%args217141%_)
      (let ((_%h217160%_
             (let ((_g226370_ (##apply make-hash-storage _%args217141%_)))
               (if (##structure-direct-instance-of? _g226370_ 'HashTable::t)
                   _g226370_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226370_))))))
        (let* ((_%lst217171%_ _%lst217140%_) (_%h217174%_ _%h217160%_))
          (declare (not safe))
          (__list->hash-table! _%lst217171%_ _%h217174%_))
        _%h217160%_)))
  (define list->hash-table
    (lambda (_%lst217119%_ . _%args217121%_)
      (##apply __list->hash-table _%lst217119%_ _%args217121%_)))
  (define __list->hash-table-eq
    (lambda (_%lst217072%_ . _%args217073%_)
      (let ((_%h217092%_
             (let ((_g226371_
                    (##apply make-hash-storage 'test: eq? _%args217073%_)))
               (if (##structure-direct-instance-of? _g226371_ 'HashTable::t)
                   _g226371_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226371_))))))
        (let* ((_%lst217103%_ _%lst217072%_) (_%h217106%_ _%h217092%_))
          (declare (not safe))
          (__list->hash-table! _%lst217103%_ _%h217106%_))
        _%h217092%_)))
  (define list->hash-table-eq
    (lambda (_%lst217051%_ . _%args217053%_)
      (##apply __list->hash-table-eq _%lst217051%_ _%args217053%_)))
  (define __list->hash-table-eqv
    (lambda (_%lst217004%_ . _%args217005%_)
      (let ((_%h217024%_
             (let ((_g226372_
                    (##apply make-hash-storage 'test: eqv? _%args217005%_)))
               (if (##structure-direct-instance-of? _g226372_ 'HashTable::t)
                   _g226372_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226372_))))))
        (let* ((_%lst217035%_ _%lst217004%_) (_%h217038%_ _%h217024%_))
          (declare (not safe))
          (__list->hash-table! _%lst217035%_ _%h217038%_))
        _%h217024%_)))
  (define list->hash-table-eqv
    (lambda (_%lst216983%_ . _%args216985%_)
      (##apply __list->hash-table-eqv _%lst216983%_ _%args216985%_)))
  (define __list->hash-table-symbolic
    (lambda (_%lst216936%_ . _%args216937%_)
      (let ((_%h216956%_
             (let ((_g226373_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             symbolic-hash
                             _%args216937%_)))
               (if (##structure-direct-instance-of?
                    _g226373_
                    'SymbolicTable::t)
                   _g226373_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g226373_))))))
        (let* ((_%lst216967%_ _%lst216936%_) (_%h216970%_ _%h216956%_))
          (declare (not safe))
          (__list->hash-table! _%lst216967%_ _%h216970%_))
        _%h216956%_)))
  (define list->hash-table-symbolic
    (lambda (_%lst216915%_ . _%args216917%_)
      (##apply __list->hash-table-symbolic _%lst216915%_ _%args216917%_)))
  (define __list->hash-table-string
    (lambda (_%lst216868%_ . _%args216869%_)
      (let ((_%h216888%_
             (let ((_g226374_
                    (##apply make-hash-storage
                             'test:
                             string=?
                             'hash:
                             string-hash
                             _%args216869%_)))
               (if (##structure-direct-instance-of? _g226374_ 'StringTable::t)
                   _g226374_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g226374_))))))
        (let* ((_%lst216899%_ _%lst216868%_) (_%h216902%_ _%h216888%_))
          (declare (not safe))
          (__list->hash-table! _%lst216899%_ _%h216902%_))
        _%h216888%_)))
  (define list->hash-table-string
    (lambda (_%lst216847%_ . _%args216849%_)
      (##apply __list->hash-table-string _%lst216847%_ _%args216849%_)))
  (define __list->hash-table-immediate
    (lambda (_%lst216800%_ . _%args216801%_)
      (let ((_%h216820%_
             (let ((_g226375_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             immediate-hash
                             _%args216801%_)))
               (if (##structure-direct-instance-of? _g226375_ 'HashTable::t)
                   _g226375_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226375_))))))
        (let* ((_%lst216831%_ _%lst216800%_) (_%h216834%_ _%h216820%_))
          (declare (not safe))
          (__list->hash-table! _%lst216831%_ _%h216834%_))
        _%h216820%_)))
  (define list->hash-table-immediate
    (lambda (_%lst216779%_ . _%args216781%_)
      (##apply __list->hash-table-immediate _%lst216779%_ _%args216781%_)))
  (define __plist->hash-table
    (lambda (_%lst216732%_ . _%args216733%_)
      (let ((_%h216752%_
             (let ((_g226376_ (##apply make-hash-storage _%args216733%_)))
               (if (##structure-direct-instance-of? _g226376_ 'HashTable::t)
                   _g226376_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226376_))))))
        (let* ((_%lst216763%_ _%lst216732%_) (_%h216766%_ _%h216752%_))
          (declare (not safe))
          (__plist->hash-table! _%lst216763%_ _%h216766%_))
        _%h216752%_)))
  (define plist->hash-table
    (lambda (_%lst216711%_ . _%args216713%_)
      (##apply __plist->hash-table _%lst216711%_ _%args216713%_)))
  (define __plist->hash-table-eq
    (lambda (_%lst216664%_ . _%args216665%_)
      (let ((_%h216684%_
             (let ((_g226377_
                    (##apply make-hash-storage 'test: eq? _%args216665%_)))
               (if (##structure-direct-instance-of? _g226377_ 'HashTable::t)
                   _g226377_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226377_))))))
        (let* ((_%lst216695%_ _%lst216664%_) (_%h216698%_ _%h216684%_))
          (declare (not safe))
          (__plist->hash-table! _%lst216695%_ _%h216698%_))
        _%h216684%_)))
  (define plist->hash-table-eq
    (lambda (_%lst216643%_ . _%args216645%_)
      (##apply __plist->hash-table-eq _%lst216643%_ _%args216645%_)))
  (define __plist->hash-table-eqv
    (lambda (_%lst216596%_ . _%args216597%_)
      (let ((_%h216616%_
             (let ((_g226378_
                    (##apply make-hash-storage 'test: eqv? _%args216597%_)))
               (if (##structure-direct-instance-of? _g226378_ 'HashTable::t)
                   _g226378_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226378_))))))
        (let* ((_%lst216627%_ _%lst216596%_) (_%h216630%_ _%h216616%_))
          (declare (not safe))
          (__plist->hash-table! _%lst216627%_ _%h216630%_))
        _%h216616%_)))
  (define plist->hash-table-eqv
    (lambda (_%lst216575%_ . _%args216577%_)
      (##apply __plist->hash-table-eqv _%lst216575%_ _%args216577%_)))
  (define __plist->hash-table-symbolic
    (lambda (_%lst216528%_ . _%args216529%_)
      (let ((_%h216548%_
             (let ((_g226379_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             symbolic-hash
                             _%args216529%_)))
               (if (##structure-direct-instance-of?
                    _g226379_
                    'SymbolicTable::t)
                   _g226379_
                   (let ()
                     (##fast-call
                      cast-adapt
                      SymbolicTable::interface
                      _g226379_))))))
        (let* ((_%lst216559%_ _%lst216528%_) (_%h216562%_ _%h216548%_))
          (declare (not safe))
          (__plist->hash-table! _%lst216559%_ _%h216562%_))
        _%h216548%_)))
  (define plist->hash-table-symbolic
    (lambda (_%lst216507%_ . _%args216509%_)
      (##apply __plist->hash-table-symbolic _%lst216507%_ _%args216509%_)))
  (define __plist->hash-table-string
    (lambda (_%lst216460%_ . _%args216461%_)
      (let ((_%h216480%_
             (let ((_g226380_
                    (##apply make-hash-storage
                             'test:
                             string=?
                             'hash:
                             string-hash
                             _%args216461%_)))
               (if (##structure-direct-instance-of? _g226380_ 'StringTable::t)
                   _g226380_
                   (let ()
                     (##fast-call
                      cast-adapt
                      StringTable::interface
                      _g226380_))))))
        (let* ((_%lst216491%_ _%lst216460%_) (_%h216494%_ _%h216480%_))
          (declare (not safe))
          (__plist->hash-table! _%lst216491%_ _%h216494%_))
        _%h216480%_)))
  (define plist->hash-table-string
    (lambda (_%lst216439%_ . _%args216441%_)
      (##apply __plist->hash-table-string _%lst216439%_ _%args216441%_)))
  (define __plist->hash-table-immediate
    (lambda (_%lst216392%_ . _%args216393%_)
      (let ((_%h216412%_
             (let ((_g226381_
                    (##apply make-hash-storage
                             'test:
                             eq?
                             'hash:
                             immediate-hash
                             _%args216393%_)))
               (if (##structure-direct-instance-of? _g226381_ 'HashTable::t)
                   _g226381_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g226381_))))))
        (let* ((_%lst216423%_ _%lst216392%_) (_%h216426%_ _%h216412%_))
          (declare (not safe))
          (__plist->hash-table! _%lst216423%_ _%h216426%_))
        _%h216412%_)))
  (define plist->hash-table-immediate
    (lambda (_%lst216371%_ . _%args216373%_)
      (##apply __plist->hash-table-immediate _%lst216371%_ _%args216373%_)))
  (define __hash-length
    (lambda (_%h216335%_)
      (let* ((_%h216345%_ _%h216335%_)
             (_%$%instance216357216359%_ _%h216345%_))
        (declare (not safe))
        (let ((_%object216363216368%_
               (##unchecked-structure-ref
                _%$%instance216357216359%_
                '1
                '#f
                'length))
              (_%method216364216369%_
               (##unchecked-structure-ref
                _%$%instance216357216359%_
                '6
                '#f
                'length)))
          (_%method216364216369%_ _%object216363216368%_)))))
  (define hash-length
    (lambda (_%h216309%_)
      (if (##structure-instance-of? _%h216309%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-length _%h216309%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@470.26-470.27"
               'contract:
               '(Table::template? h)
               'value:
               _%h216309%_))
            '#!void))))
  (define __hash-ref__case0
    (lambda (_%h216234%_ _%key216235%_)
      (let* ((_%h216245%_ _%h216234%_)
             (_%key216250%_ _%key216235%_)
             (_%result216303%_
              (let* ((_%$%instance216260216262%_ _%h216245%_)
                     (_%key216265%_ _%key216250%_)
                     (_%default216268%_ absent-obj)
                     (_%key216280%_
                      (let ((_%owner216272%_ _%$%instance216260216262%_)
                            (_%candidate216274%_ _%key216265%_))
                        _%candidate216274%_))
                     (_%key216282%_ _%key216280%_)
                     (_%default216292%_ _%default216268%_))
                (declare (not safe))
                (let ((_%object216295216300%_
                       (##unchecked-structure-ref
                        _%$%instance216260216262%_
                        '1
                        '#f
                        'ref))
                      (_%method216296216301%_
                       (##unchecked-structure-ref
                        _%$%instance216260216262%_
                        '8
                        '#f
                        'ref)))
                  (_%method216296216301%_
                   _%object216295216300%_
                   _%key216282%_
                   _%default216292%_)))))
        (if (eq? _%result216303%_ (macro-absent-obj))
            (raise-unbound-key-error
             'hash-ref
             '"unknown hash key"
             'hash:
             _%h216245%_
             'key:
             _%key216250%_)
            _%result216303%_))))
  (define hash-ref__case0
    (lambda (_%h216192%_ _%key216193%_)
      (if (##structure-instance-of? _%h216192%_ 'Table::template::t)
          (let* ((_%key216209%_ _%key216193%_)
                 (_%key216221%_
                  (let ((_%owner216213%_ _%h216192%_)
                        (_%candidate216215%_ _%key216209%_))
                    ((let* ((_%obj216218%_ _%owner216213%_)
                            (__method226382
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj216218%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method226382
                           (let ()
                             (declare (not safe))
                             (__method226382 _%obj216218%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj216218%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate216215%_))))
            (declare (not safe))
            (__hash-ref__case0 _%h216192%_ _%key216221%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@475.6-475.7"
               'contract:
               '(Table::template? h)
               'value:
               _%h216192%_))
            '#!void))))
  (define __hash-ref__case1
    (lambda (_%h216112%_ _%key216113%_ _%default216114%_)
      (let* ((_%h216124%_ _%h216112%_)
             (_%key216129%_ _%key216113%_)
             (_%default216132%_ _%default216114%_)
             (_%value216185%_
              (let* ((_%$%instance216142216144%_ _%h216124%_)
                     (_%key216147%_ _%key216129%_)
                     (_%default216150%_ _%default216132%_)
                     (_%key216162%_
                      (let ((_%owner216154%_ _%$%instance216142216144%_)
                            (_%candidate216156%_ _%key216147%_))
                        _%candidate216156%_))
                     (_%key216164%_ _%key216162%_)
                     (_%default216174%_ _%default216150%_))
                (declare (not safe))
                (let ((_%object216177216182%_
                       (##unchecked-structure-ref
                        _%$%instance216142216144%_
                        '1
                        '#f
                        'ref))
                      (_%method216178216183%_
                       (##unchecked-structure-ref
                        _%$%instance216142216144%_
                        '8
                        '#f
                        'ref)))
                  (_%method216178216183%_
                   _%object216177216182%_
                   _%key216164%_
                   _%default216174%_)))))
        (if (eq? _%value216185%_ (macro-absent-obj))
            (raise-unbound-key-error
             'hash-ref
             '"unknown hash key"
             'hash:
             _%h216124%_
             'key:
             _%key216129%_)
            _%value216185%_))))
  (define hash-ref__case1
    (lambda (_%h216066%_ _%key216067%_ _%default216068%_)
      (if (##structure-instance-of? _%h216066%_ 'Table::template::t)
          (let* ((_%key216084%_ _%key216067%_)
                 (_%default216087%_ _%default216068%_)
                 (_%key216099%_
                  (let ((_%owner216091%_ _%h216066%_)
                        (_%candidate216093%_ _%key216084%_))
                    ((let* ((_%obj216096%_ _%owner216091%_)
                            (__method226383
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj216096%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method226383
                           (let ()
                             (declare (not safe))
                             (__method226383 _%obj216096%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj216096%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate216093%_))))
            (declare (not safe))
            (__hash-ref__case1 _%h216066%_ _%key216099%_ _%default216087%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@481.6-481.7"
               'contract:
               '(Table::template? h)
               'value:
               _%h216066%_))
            '#!void))))
  (define hash-ref__0
    (lambda (_%$%arg212616215982%_ _%$%arg212617215983%_)
      (let* ((_%h215994%_ _%$%arg212616215982%_)
             (_%key215997%_ _%$%arg212617215983%_))
        (if (##structure-instance-of? _%h215994%_ 'Table::template::t)
            (let ((_%key216018%_
                   (let ((_%owner216010%_ _%h215994%_)
                         (_%candidate216012%_ _%key215997%_))
                     ((let* ((_%obj216015%_ _%owner216010%_)
                             (__method226384
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj216015%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method226384
                            (let ()
                              (declare (not safe))
                              (__method226384 _%obj216015%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj216015%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate216012%_))))
              (declare (not safe))
              (__hash-ref__case0 _%h215994%_ _%key216018%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/hash
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h215994%_))
              '#!void)))))
  (define hash-ref__1
    (lambda (_%$%arg212618216020%_ _%$%arg212619216021%_ _%$%arg212620216022%_)
      (let* ((_%h216032%_ _%$%arg212618216020%_)
             (_%key216035%_ _%$%arg212619216021%_)
             (_%default216038%_ _%$%arg212620216022%_))
        (if (##structure-instance-of? _%h216032%_ 'Table::template::t)
            (let ((_%key216060%_
                   (let ((_%owner216052%_ _%h216032%_)
                         (_%candidate216054%_ _%key216035%_))
                     ((let* ((_%obj216057%_ _%owner216052%_)
                             (__method226385
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj216057%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method226385
                            (let ()
                              (declare (not safe))
                              (__method226385 _%obj216057%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj216057%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate216054%_))))
              (declare (not safe))
              (__hash-ref__case1 _%h216032%_ _%key216060%_ _%default216038%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/hash
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h216032%_))
              '#!void)))))
  (define hash-ref
    (lambda (_g226496_ _g226497_ #!optional (_g226498_ '#!missing-argument))
      (cond ((##eq? _g226498_ '#!missing-argument)
             (hash-ref__0 _g226496_ _g226497_))
            (else (hash-ref__1 _g226496_ _g226497_ _g226498_)))))
  (define __hash-get
    (lambda (_%h215909%_ _%key215910%_)
      (let* ((_%h215920%_ _%h215909%_)
             (_%key215925%_ _%key215910%_)
             (_%$%instance215935215937%_ _%h215920%_)
             (_%key215940%_ _%key215925%_)
             (_%default215943%_ '#f)
             (_%key215955%_
              (let ((_%owner215947%_ _%$%instance215935215937%_)
                    (_%candidate215949%_ _%key215940%_))
                _%candidate215949%_))
             (_%key215957%_ _%key215955%_)
             (_%default215967%_ _%default215943%_))
        (declare (not safe))
        (let ((_%object215970215975%_
               (##unchecked-structure-ref
                _%$%instance215935215937%_
                '1
                '#f
                'ref))
              (_%method215971215976%_
               (##unchecked-structure-ref
                _%$%instance215935215937%_
                '8
                '#f
                'ref)))
          (_%method215971215976%_
           _%object215970215975%_
           _%key215957%_
           _%default215967%_)))))
  (define hash-get
    (lambda (_%h215868%_ _%key215869%_)
      (if (##structure-instance-of? _%h215868%_ 'Table::template::t)
          (let* ((_%key215885%_ _%key215869%_)
                 (_%key215897%_
                  (let ((_%owner215889%_ _%h215868%_)
                        (_%candidate215891%_ _%key215885%_))
                    ((let* ((_%obj215894%_ _%owner215889%_)
                            (__method226386
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj215894%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method226386
                           (let ()
                             (declare (not safe))
                             (__method226386 _%obj215894%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj215894%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate215891%_))))
            (declare (not safe))
            (__hash-get _%h215868%_ _%key215897%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@488.23-488.24"
               'contract:
               '(Table::template? h)
               'value:
               _%h215868%_))
            '#!void))))
  (define __hash-put!
    (lambda (_%h215781%_ _%key215782%_ _%value215783%_)
      (let* ((_%h215793%_ _%h215781%_)
             (_%key215798%_ _%key215782%_)
             (_%value215801%_ _%value215783%_))
        (let* ((_%$%instance215811215813%_ _%h215793%_)
               (_%key215816%_ _%key215798%_)
               (_%value215819%_ _%value215801%_)
               (_%key215831%_
                (let ((_%owner215823%_ _%$%instance215811215813%_)
                      (_%candidate215825%_ _%key215816%_))
                  _%candidate215825%_))
               (_%key215833%_ _%key215831%_)
               (_%value215851%_
                (let ((_%owner215843%_ _%$%instance215811215813%_)
                      (_%candidate215845%_ _%value215819%_))
                  _%candidate215845%_))
               (_%value215853%_ _%value215851%_))
          (declare (not safe))
          (let ((_%object215857215862%_
                 (##unchecked-structure-ref
                  _%$%instance215811215813%_
                  '1
                  '#f
                  'set!))
                (_%method215858215863%_
                 (##unchecked-structure-ref
                  _%$%instance215811215813%_
                  '9
                  '#f
                  'set!)))
            (_%method215858215863%_
             _%object215857215862%_
             _%key215833%_
             _%value215853%_)))
        '#!void)))
  (define hash-put!
    (lambda (_%h215725%_ _%key215726%_ _%value215727%_)
      (if (##structure-instance-of? _%h215725%_ 'Table::template::t)
          (let* ((_%key215743%_ _%key215726%_)
                 (_%value215746%_ _%value215727%_)
                 (_%key215758%_
                  (let ((_%owner215750%_ _%h215725%_)
                        (_%candidate215752%_ _%key215743%_))
                    ((let* ((_%obj215755%_ _%owner215750%_)
                            (__method226387
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj215755%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method226387
                           (let ()
                             (declare (not safe))
                             (__method226387 _%obj215755%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj215755%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate215752%_)))
                 (_%value215768%_
                  (let ((_%owner215760%_ _%h215725%_)
                        (_%candidate215762%_ _%value215746%_))
                    ((let* ((_%obj215765%_ _%owner215760%_)
                            (__method226388
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj215765%_
                                '|[:0:]#Table::check-argument-1|))))
                       (if __method226388
                           (let ()
                             (declare (not safe))
                             (__method226388 _%obj215765%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj215765%_
                                      '|[:0:]#Table::check-argument-1|))
                             '#!void)))
                     _%candidate215762%_))))
            (declare (not safe))
            (__hash-put! _%h215725%_ _%key215758%_ _%value215768%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@492.24-492.25"
               'contract:
               '(Table::template? h)
               'value:
               _%h215725%_))
            '#!void))))
  (define __hash-update!__case0
    (lambda (_%h215620%_ _%key215621%_ _%update215622%_)
      (let* ((_%h215633%_ _%h215620%_)
             (_%key215638%_ _%key215621%_)
             (_%update215641%_ _%update215622%_))
        (let* ((_%$%instance215651215654%_ _%h215633%_)
               (_%key215657%_ _%key215638%_)
               (_%proc215660%_ _%update215641%_)
               (_%default215663%_ '#!void)
               (_%key215675%_
                (let ((_%owner215667%_ _%$%instance215651215654%_)
                      (_%candidate215669%_ _%key215657%_))
                  _%candidate215669%_))
               (_%key215677%_ _%key215675%_)
               (_%proc215705%_
                (begin
                  (let ((_%val215688%_ _%proc215660%_)) _%val215688%_)
                  (let ((_%owner215691%_ _%$%instance215651215654%_)
                        (_%candidate215693%_ _%proc215660%_))
                    _%candidate215693%_)))
               (_%proc215707%_ _%proc215705%_)
               (_%default215711%_ _%default215663%_))
          (declare (not safe))
          (let ((_%object215714215719%_
                 (##unchecked-structure-ref
                  _%$%instance215651215654%_
                  '1
                  '#f
                  'update!))
                (_%method215715215720%_
                 (##unchecked-structure-ref
                  _%$%instance215651215654%_
                  '10
                  '#f
                  'update!)))
            (_%method215715215720%_
             _%object215714215719%_
             _%key215677%_
             _%proc215707%_
             _%default215711%_)))
        '#!void)))
  (define hash-update!__case0
    (lambda (_%h215554%_ _%key215555%_ _%update215556%_)
      (if (##structure-instance-of? _%h215554%_ 'Table::template::t)
          (let ((_%key215573%_ _%key215555%_))
            (if (procedure? _%update215556%_)
                (let* ((_%update215577%_ _%update215556%_)
                       (_%key215590%_
                        (let ((_%owner215582%_ _%h215554%_)
                              (_%candidate215584%_ _%key215573%_))
                          ((let* ((_%obj215587%_ _%owner215582%_)
                                  (__method226389
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj215587%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method226389
                                 (let ()
                                   (declare (not safe))
                                   (__method226389 _%obj215587%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj215587%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate215584%_)))
                       (_%update215606%_
                        (let ((_%owner215592%_ _%h215554%_)
                              (_%candidate215594%_ _%update215577%_))
                          (let ((_%check215600%_
                                 (let* ((_%obj215597%_ _%owner215592%_)
                                        (__method226390
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj215597%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method226390
                                       (let ()
                                         (declare (not safe))
                                         (__method226390 _%obj215597%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj215597%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check215600%_ identity)
                                _%candidate215594%_
                                (lambda (_%$%arg215565215603%_)
                                  (_%check215600%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate215594%_
                                      _%$%arg215565215603%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case0
                   _%h215554%_
                   _%key215590%_
                   _%update215606%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/hash.ss\"@498.34-498.40"
                     'contract:
                     'procedure?
                     'value:
                     _%update215556%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@498.6-498.7"
               'contract:
               '(Table::template? h)
               'value:
               _%h215554%_))
            '#!void))))
  (define __hash-update!__case1
    (lambda (_%h215444%_ _%key215445%_ _%update215446%_ _%default215447%_)
      (let* ((_%h215458%_ _%h215444%_)
             (_%key215463%_ _%key215445%_)
             (_%update215466%_ _%update215446%_)
             (_%default215469%_ _%default215447%_))
        (let* ((_%$%instance215479215482%_ _%h215458%_)
               (_%key215485%_ _%key215463%_)
               (_%proc215488%_ _%update215466%_)
               (_%default215491%_ _%default215469%_)
               (_%key215503%_
                (let ((_%owner215495%_ _%$%instance215479215482%_)
                      (_%candidate215497%_ _%key215485%_))
                  _%candidate215497%_))
               (_%key215505%_ _%key215503%_)
               (_%proc215533%_
                (begin
                  (let ((_%val215516%_ _%proc215488%_)) _%val215516%_)
                  (let ((_%owner215519%_ _%$%instance215479215482%_)
                        (_%candidate215521%_ _%proc215488%_))
                    _%candidate215521%_)))
               (_%proc215535%_ _%proc215533%_)
               (_%default215539%_ _%default215491%_))
          (declare (not safe))
          (let ((_%object215542215547%_
                 (##unchecked-structure-ref
                  _%$%instance215479215482%_
                  '1
                  '#f
                  'update!))
                (_%method215543215548%_
                 (##unchecked-structure-ref
                  _%$%instance215479215482%_
                  '10
                  '#f
                  'update!)))
            (_%method215543215548%_
             _%object215542215547%_
             _%key215505%_
             _%proc215535%_
             _%default215539%_)))
        '#!void)))
  (define hash-update!__case1
    (lambda (_%h215374%_ _%key215375%_ _%update215376%_ _%default215377%_)
      (if (##structure-instance-of? _%h215374%_ 'Table::template::t)
          (let ((_%key215394%_ _%key215375%_))
            (if (procedure? _%update215376%_)
                (let* ((_%update215398%_ _%update215376%_)
                       (_%default215402%_ _%default215377%_)
                       (_%key215414%_
                        (let ((_%owner215406%_ _%h215374%_)
                              (_%candidate215408%_ _%key215394%_))
                          ((let* ((_%obj215411%_ _%owner215406%_)
                                  (__method226391
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj215411%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method226391
                                 (let ()
                                   (declare (not safe))
                                   (__method226391 _%obj215411%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj215411%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate215408%_)))
                       (_%update215430%_
                        (let ((_%owner215416%_ _%h215374%_)
                              (_%candidate215418%_ _%update215398%_))
                          (let ((_%check215424%_
                                 (let* ((_%obj215421%_ _%owner215416%_)
                                        (__method226392
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj215421%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method226392
                                       (let ()
                                         (declare (not safe))
                                         (__method226392 _%obj215421%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj215421%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check215424%_ identity)
                                _%candidate215418%_
                                (lambda (_%$%arg215386215427%_)
                                  (_%check215424%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate215418%_
                                      _%$%arg215386215427%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case1
                   _%h215374%_
                   _%key215414%_
                   _%update215430%_
                   _%default215402%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/hash.ss\"@502.34-502.40"
                     'contract:
                     'procedure?
                     'value:
                     _%update215376%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@502.6-502.7"
               'contract:
               '(Table::template? h)
               'value:
               _%h215374%_))
            '#!void))))
  (define hash-update!__0
    (lambda (_%$%arg212844215244%_ _%$%arg212845215245%_ _%$%arg212846215246%_)
      (let* ((_%h215257%_ _%$%arg212844215244%_)
             (_%key215260%_ _%$%arg212845215245%_)
             (_%update215263%_ _%$%arg212846215246%_))
        (if (##structure-instance-of? _%h215257%_ 'Table::template::t)
            (if (procedure? _%update215263%_)
                (let* ((_%key215287%_
                        (let ((_%owner215279%_ _%h215257%_)
                              (_%candidate215281%_ _%key215260%_))
                          ((let* ((_%obj215284%_ _%owner215279%_)
                                  (__method226393
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj215284%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method226393
                                 (let ()
                                   (declare (not safe))
                                   (__method226393 _%obj215284%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj215284%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate215281%_)))
                       (_%update215303%_
                        (let ((_%owner215289%_ _%h215257%_)
                              (_%candidate215291%_ _%update215263%_))
                          (let ((_%check215297%_
                                 (let* ((_%obj215294%_ _%owner215289%_)
                                        (__method226394
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj215294%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method226394
                                       (let ()
                                         (declare (not safe))
                                         (__method226394 _%obj215294%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj215294%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check215297%_ identity)
                                _%candidate215291%_
                                (lambda (_%$%arg215266215300%_)
                                  (_%check215297%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate215291%_
                                      _%$%arg215266215300%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case0
                   _%h215257%_
                   _%key215287%_
                   _%update215303%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     'gerbil/runtime/hash
                     'contract:
                     'procedure?
                     'value:
                     _%update215263%_))
                  '#!void))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/hash
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h215257%_))
              '#!void)))))
  (define hash-update!__1
    (lambda (_%$%arg212847215305%_
             _%$%arg212848215306%_
             _%$%arg212849215307%_
             _%$%arg212850215308%_)
      (let* ((_%h215318%_ _%$%arg212847215305%_)
             (_%key215321%_ _%$%arg212848215306%_)
             (_%update215324%_ _%$%arg212849215307%_)
             (_%default215327%_ _%$%arg212850215308%_))
        (if (##structure-instance-of? _%h215318%_ 'Table::template::t)
            (if (procedure? _%update215324%_)
                (let* ((_%key215352%_
                        (let ((_%owner215344%_ _%h215318%_)
                              (_%candidate215346%_ _%key215321%_))
                          ((let* ((_%obj215349%_ _%owner215344%_)
                                  (__method226395
                                   (let ()
                                     (##fast-call
                                      method-ref
                                      _%obj215349%_
                                      '|[:0:]#Table::check-argument-0|))))
                             (if __method226395
                                 (let ()
                                   (declare (not safe))
                                   (__method226395 _%obj215349%_))
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (error '"Missing method"
                                            _%obj215349%_
                                            '|[:0:]#Table::check-argument-0|))
                                   '#!void)))
                           _%candidate215346%_)))
                       (_%update215368%_
                        (let ((_%owner215354%_ _%h215318%_)
                              (_%candidate215356%_ _%update215324%_))
                          (let ((_%check215362%_
                                 (let* ((_%obj215359%_ _%owner215354%_)
                                        (__method226396
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%obj215359%_
                                            '|[:0:]#Table::check-argument-1|))))
                                   (if __method226396
                                       (let ()
                                         (declare (not safe))
                                         (__method226396 _%obj215359%_))
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (error '"Missing method"
                                                  _%obj215359%_
                                                  '|[:0:]#Table::check-argument-1|))
                                         '#!void)))))
                            (if (eq? _%check215362%_ identity)
                                _%candidate215356%_
                                (lambda (_%$%arg215330215365%_)
                                  (_%check215362%_
                                   (let ()
                                     (declare (not safe))
                                     (_%candidate215356%_
                                      _%$%arg215330215365%_)))))))))
                  (declare (not safe))
                  (__hash-update!__case1
                   _%h215318%_
                   _%key215352%_
                   _%update215368%_
                   _%default215327%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     'gerbil/runtime/hash
                     'contract:
                     'procedure?
                     'value:
                     _%update215324%_))
                  '#!void))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/hash
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h215318%_))
              '#!void)))))
  (define hash-update!
    (lambda (_g226499_
             _g226500_
             _g226501_
             #!optional
             (_g226502_ '#!missing-argument))
      (cond ((##eq? _g226502_ '#!missing-argument)
             (hash-update!__0 _g226499_ _g226500_ _g226501_))
            (else (hash-update!__1 _g226499_ _g226500_ _g226501_ _g226502_)))))
  (define __hash-remove!
    (lambda (_%h215178%_ _%key215179%_)
      (let* ((_%h215189%_ _%h215178%_) (_%key215194%_ _%key215179%_))
        (let* ((_%$%instance215204215206%_ _%h215189%_)
               (_%key215209%_ _%key215194%_)
               (_%key215221%_
                (let ((_%owner215213%_ _%$%instance215204215206%_)
                      (_%candidate215215%_ _%key215209%_))
                  _%candidate215215%_))
               (_%key215223%_ _%key215221%_))
          (declare (not safe))
          (let ((_%object215232215237%_
                 (##unchecked-structure-ref
                  _%$%instance215204215206%_
                  '1
                  '#f
                  'delete!))
                (_%method215233215238%_
                 (##unchecked-structure-ref
                  _%$%instance215204215206%_
                  '4
                  '#f
                  'delete!)))
            (_%method215233215238%_ _%object215232215237%_ _%key215223%_)))
        '#!void)))
  (define hash-remove!
    (lambda (_%h215137%_ _%key215138%_)
      (if (##structure-instance-of? _%h215137%_ 'Table::template::t)
          (let* ((_%key215154%_ _%key215138%_)
                 (_%key215166%_
                  (let ((_%owner215158%_ _%h215137%_)
                        (_%candidate215160%_ _%key215154%_))
                    ((let* ((_%obj215163%_ _%owner215158%_)
                            (__method226397
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj215163%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method226397
                           (let ()
                             (declare (not safe))
                             (__method226397 _%obj215163%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj215163%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate215160%_))))
            (declare (not safe))
            (__hash-remove! _%h215137%_ _%key215166%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@507.27-507.28"
               'contract:
               '(Table::template? h)
               'value:
               _%h215137%_))
            '#!void))))
  (define __hash-key?
    (lambda (_%h215065%_ _%key215066%_)
      (let* ((_%h215076%_ _%h215065%_) (_%key215081%_ _%key215066%_))
        (not (eq? (let* ((_%$%instance215091215093%_ _%h215076%_)
                         (_%key215096%_ _%key215081%_)
                         (_%default215099%_ absent-value)
                         (_%key215111%_
                          (let ((_%owner215103%_ _%$%instance215091215093%_)
                                (_%candidate215105%_ _%key215096%_))
                            _%candidate215105%_))
                         (_%key215113%_ _%key215111%_)
                         (_%default215123%_ _%default215099%_))
                    (declare (not safe))
                    (let ((_%object215126215131%_
                           (##unchecked-structure-ref
                            _%$%instance215091215093%_
                            '1
                            '#f
                            'ref))
                          (_%method215127215132%_
                           (##unchecked-structure-ref
                            _%$%instance215091215093%_
                            '8
                            '#f
                            'ref)))
                      (_%method215127215132%_
                       _%object215126215131%_
                       _%key215113%_
                       _%default215123%_)))
                  absent-value)))))
  (define hash-key?
    (lambda (_%h215024%_ _%key215025%_)
      (if (##structure-instance-of? _%h215024%_ 'Table::template::t)
          (let* ((_%key215041%_ _%key215025%_)
                 (_%key215053%_
                  (let ((_%owner215045%_ _%h215024%_)
                        (_%candidate215047%_ _%key215041%_))
                    ((let* ((_%obj215050%_ _%owner215045%_)
                            (__method226398
                             (let ()
                               (##fast-call
                                method-ref
                                _%obj215050%_
                                '|[:0:]#Table::check-argument-0|))))
                       (if __method226398
                           (let ()
                             (declare (not safe))
                             (__method226398 _%obj215050%_))
                           (begin
                             (let ()
                               (declare (not safe))
                               (error '"Missing method"
                                      _%obj215050%_
                                      '|[:0:]#Table::check-argument-0|))
                             '#!void)))
                     _%candidate215047%_))))
            (declare (not safe))
            (__hash-key? _%h215024%_ _%key215053%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@512.24-512.25"
               'contract:
               '(Table::template? h)
               'value:
               _%h215024%_))
            '#!void))))
  (define __hash->list
    (lambda (_%h214962%_)
      (let* ((_%h214972%_ _%h214962%_) (_%lst214985%_ '()))
        (let* ((_%$%instance214986214988%_ _%h214972%_)
               (_%proc214994%_
                (lambda (_%k214991%_ _%v214992%_)
                  (set! _%lst214985%_
                        (cons (cons _%k214991%_ _%v214992%_) _%lst214985%_))))
               (_%proc215001%_
                (let ((_%val214998%_ _%proc214994%_)) _%val214998%_))
               (_%proc215003%_ _%proc215001%_))
          (declare (not safe))
          (let ((_%object215013215018%_
                 (##unchecked-structure-ref
                  _%$%instance214986214988%_
                  '1
                  '#f
                  'for-each))
                (_%method215014215019%_
                 (##unchecked-structure-ref
                  _%$%instance214986214988%_
                  '5
                  '#f
                  'for-each)))
            (_%method215014215019%_ _%object215013215018%_ _%proc215003%_)))
        _%lst214985%_)))
  (define hash->list
    (lambda (_%h214936%_)
      (if (##structure-instance-of? _%h214936%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash->list _%h214936%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@516.25-516.26"
               'contract:
               '(Table::template? h)
               'value:
               _%h214936%_))
            '#!void))))
  (define __hash->plist
    (lambda (_%h214874%_)
      (let* ((_%h214884%_ _%h214874%_) (_%lst214897%_ '()))
        (let* ((_%$%instance214898214900%_ _%h214884%_)
               (_%proc214906%_
                (lambda (_%k214903%_ _%v214904%_)
                  (set! _%lst214897%_
                        (cons _%k214903%_ (cons _%v214904%_ _%lst214897%_)))))
               (_%proc214913%_
                (let ((_%val214910%_ _%proc214906%_)) _%val214910%_))
               (_%proc214915%_ _%proc214913%_))
          (declare (not safe))
          (let ((_%object214925214930%_
                 (##unchecked-structure-ref
                  _%$%instance214898214900%_
                  '1
                  '#f
                  'for-each))
                (_%method214926214931%_
                 (##unchecked-structure-ref
                  _%$%instance214898214900%_
                  '5
                  '#f
                  'for-each)))
            (_%method214926214931%_ _%object214925214930%_ _%proc214915%_)))
        _%lst214897%_)))
  (define hash->plist
    (lambda (_%h214848%_)
      (if (##structure-instance-of? _%h214848%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash->plist _%h214848%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@522.26-522.27"
               'contract:
               '(Table::template? h)
               'value:
               _%h214848%_))
            '#!void))))
  (define __hash-for-each
    (lambda (_%proc214788%_ _%h214789%_)
      (let* ((_%proc214799%_ _%proc214788%_) (_%h214804%_ _%h214789%_))
        (let* ((_%$%instance214814214816%_ _%h214804%_)
               (_%proc214819%_ _%proc214799%_)
               (_%proc214826%_
                (let ((_%val214823%_ _%proc214819%_)) _%val214823%_))
               (_%proc214828%_ _%proc214826%_))
          (declare (not safe))
          (let ((_%object214837214842%_
                 (##unchecked-structure-ref
                  _%$%instance214814214816%_
                  '1
                  '#f
                  'for-each))
                (_%method214838214843%_
                 (##unchecked-structure-ref
                  _%$%instance214814214816%_
                  '5
                  '#f
                  'for-each)))
            (_%method214838214843%_ _%object214837214842%_ _%proc214828%_)))
        '#!void)))
  (define hash-for-each
    (lambda (_%proc214756%_ _%h214757%_)
      (if (procedure? _%proc214756%_)
          (let ((_%proc214768%_ _%proc214756%_))
            (if (##structure-instance-of? _%h214757%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-for-each _%proc214768%_ _%h214757%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/hash.ss\"@528.51-528.52"
                     'contract:
                     '(Table::template? h)
                     'value:
                     _%h214757%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@528.28-528.32"
               'contract:
               'procedure?
               'value:
               _%proc214756%_))
            '#!void))))
  (define __hash-map
    (lambda (_%proc214690%_ _%h214691%_)
      (let* ((_%proc214701%_ _%proc214690%_)
             (_%h214706%_ _%h214691%_)
             (_%result214717%_ '()))
        (let* ((_%$%instance214718214720%_ _%h214706%_)
               (_%proc214726%_
                (lambda (_%k214723%_ _%v214724%_)
                  (set! _%result214717%_
                        (cons (let ()
                                (declare (not safe))
                                (_%proc214701%_ _%k214723%_ _%v214724%_))
                              _%result214717%_))))
               (_%proc214733%_
                (let ((_%val214730%_ _%proc214726%_)) _%val214730%_))
               (_%proc214735%_ _%proc214733%_))
          (declare (not safe))
          (let ((_%object214745214750%_
                 (##unchecked-structure-ref
                  _%$%instance214718214720%_
                  '1
                  '#f
                  'for-each))
                (_%method214746214751%_
                 (##unchecked-structure-ref
                  _%$%instance214718214720%_
                  '5
                  '#f
                  'for-each)))
            (_%method214746214751%_ _%object214745214750%_ _%proc214735%_)))
        _%result214717%_)))
  (define hash-map
    (lambda (_%proc214657%_ _%h214658%_)
      (if (procedure? _%proc214657%_)
          (let ((_%proc214669%_ _%proc214657%_))
            (if (##structure-instance-of? _%h214658%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-map _%proc214669%_ _%h214658%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/hash.ss\"@533.47-533.48"
                     'contract:
                     '(Table::template? h)
                     'value:
                     _%h214658%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@533.25-533.29"
               'contract:
               'procedure?
               'value:
               _%proc214657%_))
            '#!void))))
  (define __hash-fold
    (lambda (_%proc214586%_ _%iv214587%_ _%h214588%_)
      (let* ((_%proc214598%_ _%proc214586%_)
             (_%iv214603%_ _%iv214587%_)
             (_%h214606%_ _%h214588%_)
             (_%result214617%_ _%iv214603%_))
        (let* ((_%$%instance214621214623%_ _%h214606%_)
               (_%proc214629%_
                (lambda (_%k214626%_ _%v214627%_)
                  (set! _%result214617%_
                        (let ()
                          (declare (not safe))
                          (_%proc214598%_
                           _%k214626%_
                           _%v214627%_
                           _%result214617%_)))))
               (_%proc214636%_
                (let ((_%val214633%_ _%proc214629%_)) _%val214633%_))
               (_%proc214638%_ _%proc214636%_))
          (declare (not safe))
          (let ((_%object214645214650%_
                 (##unchecked-structure-ref
                  _%$%instance214621214623%_
                  '1
                  '#f
                  'for-each))
                (_%method214646214651%_
                 (##unchecked-structure-ref
                  _%$%instance214621214623%_
                  '5
                  '#f
                  'for-each)))
            (_%method214646214651%_ _%object214645214650%_ _%proc214638%_)))
        _%result214617%_)))
  (define hash-fold
    (lambda (_%proc214548%_ _%iv214549%_ _%h214550%_)
      (if (procedure? _%proc214548%_)
          (let* ((_%proc214561%_ _%proc214548%_) (_%iv214567%_ _%iv214549%_))
            (if (##structure-instance-of? _%h214550%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-fold _%proc214561%_ _%iv214567%_ _%h214550%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/hash.ss\"@539.67-539.68"
                     'contract:
                     '(Table::template? h)
                     'value:
                     _%h214550%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@539.28-539.32"
               'contract:
               'procedure?
               'value:
               _%proc214548%_))
            '#!void))))
  (define __hash-find__case0
    (lambda (_%proc214483%_ _%h214484%_)
      (let* ((_%proc214494%_ _%proc214483%_)
             (_%h214499%_ _%h214484%_)
             (_%proc214521%_ _%proc214494%_)
             (_%h214524%_ _%h214499%_)
             (_%default-value214527%_ '#f))
        (declare (not safe))
        (__hash-find__case1
         _%proc214521%_
         _%h214524%_
         _%default-value214527%_))))
  (define hash-find__case0
    (lambda (_%proc214449%_ _%h214450%_)
      (if (procedure? _%proc214449%_)
          (let ((_%proc214461%_ _%proc214449%_))
            (if (##structure-instance-of? _%h214450%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-find__case0 _%proc214461%_ _%h214450%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/hash.ss\"@546.28-546.29"
                     'contract:
                     '(Table::template? h)
                     'value:
                     _%h214450%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@546.6-546.10"
               'contract:
               'procedure?
               'value:
               _%proc214449%_))
            '#!void))))
  (define __hash-find__case1
    (lambda (_%proc214374%_ _%h214375%_ _%default-value214376%_)
      (let* ((_%proc214386%_ _%proc214374%_)
             (_%h214391%_ _%h214375%_)
             (_%default-value214394%_ _%default-value214376%_))
        (##call-with-current-continuation
         (lambda (_%return214405%_)
           (let* ((_%$%instance214406214408%_ _%h214391%_)
                  (_%proc214417%_
                   (lambda (_%k214411%_ _%v214412%_)
                     (let ((_%$e214414%_
                            (let ()
                              (declare (not safe))
                              (_%proc214386%_ _%k214411%_ _%v214412%_))))
                       (if _%$e214414%_
                           (_%return214405%_ _%$e214414%_)
                           '#!void))))
                  (_%proc214424%_
                   (let ((_%val214421%_ _%proc214417%_)) _%val214421%_))
                  (_%proc214426%_ _%proc214424%_))
             (declare (not safe))
             (let ((_%object214436214441%_
                    (##unchecked-structure-ref
                     _%$%instance214406214408%_
                     '1
                     '#f
                     'for-each))
                   (_%method214437214442%_
                    (##unchecked-structure-ref
                     _%$%instance214406214408%_
                     '5
                     '#f
                     'for-each)))
               (_%method214437214442%_ _%object214436214441%_ _%proc214426%_)))
           _%default-value214394%_)))))
  (define hash-find__case1
    (lambda (_%proc214336%_ _%h214337%_ _%default-value214338%_)
      (if (procedure? _%proc214336%_)
          (let ((_%proc214349%_ _%proc214336%_))
            (if (##structure-instance-of? _%h214337%_ 'Table::template::t)
                (let ((_%default-value214359%_ _%default-value214338%_))
                  (declare (not safe))
                  (__hash-find__case1
                   _%proc214349%_
                   _%h214337%_
                   _%default-value214359%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     '"\"gerbil/runtime/hash.ss\"@549.28-549.29"
                     'contract:
                     '(Table::template? h)
                     'value:
                     _%h214337%_))
                  '#!void)))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@549.6-549.10"
               'contract:
               'procedure?
               'value:
               _%proc214336%_))
            '#!void))))
  (define hash-find__0
    (lambda (_%$%arg213112214263%_ _%$%arg213113214264%_)
      (let* ((_%proc214277%_ _%$%arg213112214263%_)
             (_%h214280%_ _%$%arg213113214264%_))
        (if (procedure? _%proc214277%_)
            (if (##structure-instance-of? _%h214280%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-find__case0 _%proc214277%_ _%h214280%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     'gerbil/runtime/hash
                     'contract:
                     '(Table::template? h)
                     'value:
                     _%h214280%_))
                  '#!void))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/hash
                 'contract:
                 'procedure?
                 'value:
                 _%proc214277%_))
              '#!void)))))
  (define hash-find__1
    (lambda (_%$%arg213114214295%_ _%$%arg213115214296%_ _%$%arg213116214297%_)
      (let* ((_%proc214309%_ _%$%arg213114214295%_)
             (_%h214312%_ _%$%arg213115214296%_)
             (_%default-value214315%_ _%$%arg213116214297%_))
        (if (procedure? _%proc214309%_)
            (if (##structure-instance-of? _%h214312%_ 'Table::template::t)
                (let ()
                  (declare (not safe))
                  (__hash-find__case1
                   _%proc214309%_
                   _%h214312%_
                   _%default-value214315%_))
                (begin
                  (let ()
                    (declare (not safe))
                    (raise-contract-violation-error
                     '"contract violation"
                     'context:
                     'gerbil/runtime/hash
                     'contract:
                     '(Table::template? h)
                     'value:
                     _%h214312%_))
                  '#!void))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/hash
                 'contract:
                 'procedure?
                 'value:
                 _%proc214309%_))
              '#!void)))))
  (define hash-find
    (lambda (_g226503_ _g226504_ #!optional (_g226505_ '#!missing-argument))
      (cond ((##eq? _g226505_ '#!missing-argument)
             (hash-find__0 _g226503_ _g226504_))
            (else (hash-find__1 _g226503_ _g226504_ _g226505_)))))
  (define __hash-keys
    (lambda (_%h214199%_)
      (let* ((_%h214209%_ _%h214199%_) (_%result214222%_ '()))
        (let* ((_%$%instance214223214225%_ _%h214209%_)
               (_%proc214231%_
                (lambda (_%k214228%_ _%v214229%_)
                  (set! _%result214222%_ (cons _%k214228%_ _%result214222%_))))
               (_%proc214238%_
                (let ((_%val214235%_ _%proc214231%_)) _%val214235%_))
               (_%proc214240%_ _%proc214238%_))
          (declare (not safe))
          (let ((_%object214250214255%_
                 (##unchecked-structure-ref
                  _%$%instance214223214225%_
                  '1
                  '#f
                  'for-each))
                (_%method214251214256%_
                 (##unchecked-structure-ref
                  _%$%instance214223214225%_
                  '5
                  '#f
                  'for-each)))
            (_%method214251214256%_ _%object214250214255%_ _%proc214240%_)))
        _%result214222%_)))
  (define hash-keys
    (lambda (_%h214173%_)
      (if (##structure-instance-of? _%h214173%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-keys _%h214173%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@555.24-555.25"
               'contract:
               '(Table::template? h)
               'value:
               _%h214173%_))
            '#!void))))
  (define __hash-values
    (lambda (_%h214111%_)
      (let* ((_%h214121%_ _%h214111%_) (_%result214134%_ '()))
        (let* ((_%$%instance214135214137%_ _%h214121%_)
               (_%proc214143%_
                (lambda (_%k214140%_ _%v214141%_)
                  (set! _%result214134%_ (cons _%v214141%_ _%result214134%_))))
               (_%proc214150%_
                (let ((_%val214147%_ _%proc214143%_)) _%val214147%_))
               (_%proc214152%_ _%proc214150%_))
          (declare (not safe))
          (let ((_%object214162214167%_
                 (##unchecked-structure-ref
                  _%$%instance214135214137%_
                  '1
                  '#f
                  'for-each))
                (_%method214163214168%_
                 (##unchecked-structure-ref
                  _%$%instance214135214137%_
                  '5
                  '#f
                  'for-each)))
            (_%method214163214168%_ _%object214162214167%_ _%proc214152%_)))
        _%result214134%_)))
  (define hash-values
    (lambda (_%h214085%_)
      (if (##structure-instance-of? _%h214085%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-values _%h214085%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@561.26-561.27"
               'contract:
               '(Table::template? h)
               'value:
               _%h214085%_))
            '#!void))))
  (define @contract-hash-copy-h-1
    (lambda (_%h214080%_)
      (##structure-instance-of? _%h214080%_ 'Table::template::t)))
  (define __hash-copy
    (lambda (_%h214014%_)
      (let* ((_%h214024%_ _%h214014%_)
             (__tmp226506
              (let ((_%$%self209313214067%_ _%h214024%_))
                (declare (not safe))
                (let ((_%object214070214075%_
                       (##unchecked-structure-ref
                        _%$%self209313214067%_
                        '1
                        '#f
                        'copy))
                      (_%method214071214076%_
                       (##unchecked-structure-ref
                        _%$%self209313214067%_
                        '3
                        '#f
                        'copy)))
                  (_%method214071214076%_ _%object214070214075%_)))))
        (##fast-call __cast-to _%h214024%_ __tmp226506))))
  (define hash-copy
    (lambda (_%h213959%_)
      (if (##structure-instance-of? _%h213959%_ 'Table::template::t)
          (let ((_%h213970%_ _%h213959%_))
            (declare (not safe))
            (__hash-copy _%h213970%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@576.22-576.23"
               'contract:
               'Table::instance?
               'value:
               _%h213959%_))
            '#!void))))
  (define @contract-hash-new-h-1
    (lambda (_%h213955%_)
      (##structure-instance-of? _%h213955%_ 'Table::template::t)))
  (define __hash-new
    (lambda (_%h213886%_)
      (let* ((_%h213896%_ _%h213886%_)
             (__tmp226507
              (let* ((_%$%self209333213939%_ _%h213896%_)
                     (_%size-hint213942%_ '#f))
                (declare (not safe))
                (let ((_%object213945213950%_
                       (##unchecked-structure-ref
                        _%$%self209333213939%_
                        '1
                        '#f
                        'new))
                      (_%method213946213951%_
                       (##unchecked-structure-ref
                        _%$%self209333213939%_
                        '7
                        '#f
                        'new)))
                  (_%method213946213951%_
                   _%object213945213950%_
                   _%size-hint213942%_)))))
        (##fast-call __cast-to _%h213896%_ __tmp226507))))
  (define hash-new
    (lambda (_%h213831%_)
      (if (##structure-instance-of? _%h213831%_ 'Table::template::t)
          (let ((_%h213842%_ _%h213831%_))
            (declare (not safe))
            (__hash-new _%h213842%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@580.21-580.22"
               'contract:
               'Table::instance?
               'value:
               _%h213831%_))
            '#!void))))
  (define __hash-clear!
    (lambda (_%h213793%_)
      (let ((_%h213803%_ _%h213793%_))
        (let ((_%$%instance213815213817%_ _%h213803%_))
          (declare (not safe))
          (let ((_%object213821213826%_
                 (##unchecked-structure-ref
                  _%$%instance213815213817%_
                  '1
                  '#f
                  'clear!))
                (_%method213822213827%_
                 (##unchecked-structure-ref
                  _%$%instance213815213817%_
                  '2
                  '#f
                  'clear!)))
            (_%method213822213827%_ _%object213821213826%_)))
        '#!void)))
  (define hash-clear!
    (lambda (_%h213767%_)
      (if (##structure-instance-of? _%h213767%_ 'Table::template::t)
          (let () (declare (not safe)) (__hash-clear! _%h213767%_))
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@584.26-584.27"
               'contract:
               '(Table::template? h)
               'value:
               _%h213767%_))
            '#!void))))
  (define __hash-merge
    (lambda (_%h213735%_ . _%rest213736%_)
      (let* ((_%h213746%_ _%h213735%_)
             (_%copy213759%_
              (let () (declare (not safe)) (__hash-copy _%h213746%_))))
        (##apply hash-merge! _%copy213759%_ _%rest213736%_)
        _%copy213759%_)))
  (define hash-merge
    (lambda (_%h213708%_ . _%rest213709%_)
      (if (##structure-instance-of? _%h213708%_ 'Table::template::t)
          (##apply __hash-merge _%h213708%_ _%rest213709%_)
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@589.25-589.26"
               'contract:
               '(Table::template? h)
               'value:
               _%h213708%_))
            '#!void))))
  (define __hash-merge-right
    (lambda (_%h213676%_ . _%rest213677%_)
      (let* ((_%h213687%_ _%h213676%_)
             (_%copy213700%_
              (let () (declare (not safe)) (__hash-copy _%h213687%_))))
        (##apply hash-merge-right! _%copy213700%_ _%rest213677%_)
        _%copy213700%_)))
  (define hash-merge-right
    (lambda (_%h213649%_ . _%rest213650%_)
      (if (##structure-instance-of? _%h213649%_ 'Table::template::t)
          (##apply __hash-merge-right _%h213649%_ _%rest213650%_)
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@595.31-595.32"
               'contract:
               '(Table::template? h)
               'value:
               _%h213649%_))
            '#!void))))
  (define __hash-merge!
    (lambda (_%h213508%_ . _%rest213509%_)
      (let ((_%h213519%_ _%h213508%_))
        (for-each
         (lambda (_%source213532%_)
           (let* ((_%proc213629%_
                   (lambda (_%k213542%_ _%v213543%_)
                     (if (let* ((_%h213552%_ _%h213519%_)
                                (_%key213555%_ _%k213542%_)
                                (_%key213576%_
                                 (let ((_%owner213568%_ _%h213552%_)
                                       (_%candidate213570%_ _%key213555%_))
                                   ((let* ((_%obj213573%_ _%owner213568%_)
                                           (__method226399
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%obj213573%_
                                               '|[:0:]#Table::check-argument-0|))))
                                      (if __method226399
                                          (let ()
                                            (declare (not safe))
                                            (__method226399 _%obj213573%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (error '"Missing method"
                                                     _%obj213573%_
                                                     '|[:0:]#Table::check-argument-0|))
                                            '#!void)))
                                    _%candidate213570%_))))
                           (declare (not safe))
                           (__hash-key? _%h213552%_ _%key213576%_))
                         '#!void
                         (let* ((_%$%instance213577213579%_ _%h213519%_)
                                (_%key213582%_ _%k213542%_)
                                (_%value213585%_ _%v213543%_)
                                (_%key213597%_
                                 (let ((_%owner213589%_
                                        _%$%instance213577213579%_)
                                       (_%candidate213591%_ _%key213582%_))
                                   ((let* ((_%obj213594%_ _%owner213589%_)
                                           (__method226400
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%obj213594%_
                                               '|[:0:]#Table::check-argument-0|))))
                                      (if __method226400
                                          (let ()
                                            (declare (not safe))
                                            (__method226400 _%obj213594%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (error '"Missing method"
                                                     _%obj213594%_
                                                     '|[:0:]#Table::check-argument-0|))
                                            '#!void)))
                                    _%candidate213591%_)))
                                (_%key213599%_ _%key213597%_)
                                (_%value213615%_
                                 (let ((_%owner213607%_
                                        _%$%instance213577213579%_)
                                       (_%candidate213609%_ _%value213585%_))
                                   ((let* ((_%obj213612%_ _%owner213607%_)
                                           (__method226401
                                            (let ()
                                              (##fast-call
                                               method-ref
                                               _%obj213612%_
                                               '|[:0:]#Table::check-argument-1|))))
                                      (if __method226401
                                          (let ()
                                            (declare (not safe))
                                            (__method226401 _%obj213612%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (error '"Missing method"
                                                     _%obj213612%_
                                                     '|[:0:]#Table::check-argument-1|))
                                            '#!void)))
                                    _%candidate213609%_)))
                                (_%value213617%_ _%value213615%_))
                           (declare (not safe))
                           (let ((_%object213621213626%_
                                  (##unchecked-structure-ref
                                   _%$%instance213577213579%_
                                   '1
                                   '#f
                                   'set!))
                                 (_%method213622213627%_
                                  (##unchecked-structure-ref
                                   _%$%instance213577213579%_
                                   '9
                                   '#f
                                   'set!)))
                             (_%method213622213627%_
                              _%object213621213626%_
                              _%key213599%_
                              _%value213617%_))))))
                  (_%h213632%_ _%source213532%_))
             (if (##structure-instance-of? _%h213632%_ 'Table::template::t)
                 (let ()
                   (declare (not safe))
                   (__hash-for-each _%proc213629%_ _%h213632%_))
                 (begin
                   (let ()
                     (declare (not safe))
                     (raise-contract-violation-error
                      '"contract violation"
                      'context:
                      'gerbil/runtime/hash
                      'contract:
                      '(Table::template? h)
                      'value:
                      _%h213632%_))
                   '#!void))))
         _%rest213509%_)
        _%h213519%_)))
  (define hash-merge!
    (lambda (_%h213481%_ . _%rest213482%_)
      (if (##structure-instance-of? _%h213481%_ 'Table::template::t)
          (##apply __hash-merge! _%h213481%_ _%rest213482%_)
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@601.26-601.27"
               'contract:
               '(Table::template? h)
               'value:
               _%h213481%_))
            '#!void))))
  (define __hash-merge-right!
    (lambda (_%h213371%_ . _%rest213372%_)
      (let ((_%h213382%_ _%h213371%_))
        (for-each
         (lambda (_%source213395%_)
           (let* ((_%proc213461%_
                   (lambda (_%k213405%_ _%v213406%_)
                     (let* ((_%$%instance213407213409%_ _%h213382%_)
                            (_%key213412%_ _%k213405%_)
                            (_%value213415%_ _%v213406%_)
                            (_%key213427%_
                             (let ((_%owner213419%_ _%$%instance213407213409%_)
                                   (_%candidate213421%_ _%key213412%_))
                               ((let* ((_%obj213424%_ _%owner213419%_)
                                       (__method226402
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj213424%_
                                           '|[:0:]#Table::check-argument-0|))))
                                  (if __method226402
                                      (let ()
                                        (declare (not safe))
                                        (__method226402 _%obj213424%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj213424%_
                                                 '|[:0:]#Table::check-argument-0|))
                                        '#!void)))
                                _%candidate213421%_)))
                            (_%key213429%_ _%key213427%_)
                            (_%value213447%_
                             (let ((_%owner213439%_ _%$%instance213407213409%_)
                                   (_%candidate213441%_ _%value213415%_))
                               ((let* ((_%obj213444%_ _%owner213439%_)
                                       (__method226403
                                        (let ()
                                          (##fast-call
                                           method-ref
                                           _%obj213444%_
                                           '|[:0:]#Table::check-argument-1|))))
                                  (if __method226403
                                      (let ()
                                        (declare (not safe))
                                        (__method226403 _%obj213444%_))
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (error '"Missing method"
                                                 _%obj213444%_
                                                 '|[:0:]#Table::check-argument-1|))
                                        '#!void)))
                                _%candidate213441%_)))
                            (_%value213449%_ _%value213447%_))
                       (declare (not safe))
                       (let ((_%object213453213458%_
                              (##unchecked-structure-ref
                               _%$%instance213407213409%_
                               '1
                               '#f
                               'set!))
                             (_%method213454213459%_
                              (##unchecked-structure-ref
                               _%$%instance213407213409%_
                               '9
                               '#f
                               'set!)))
                         (_%method213454213459%_
                          _%object213453213458%_
                          _%key213429%_
                          _%value213449%_)))))
                  (_%h213464%_ _%source213395%_))
             (if (##structure-instance-of? _%h213464%_ 'Table::template::t)
                 (let ()
                   (declare (not safe))
                   (__hash-for-each _%proc213461%_ _%h213464%_))
                 (begin
                   (let ()
                     (declare (not safe))
                     (raise-contract-violation-error
                      '"contract violation"
                      'context:
                      'gerbil/runtime/hash
                      'contract:
                      '(Table::template? h)
                      'value:
                      _%h213464%_))
                   '#!void))))
         _%rest213372%_)
        _%h213382%_)))
  (define hash-merge-right!
    (lambda (_%h213344%_ . _%rest213345%_)
      (if (##structure-instance-of? _%h213344%_ 'Table::template::t)
          (##apply __hash-merge-right! _%h213344%_ _%rest213345%_)
          (begin
            (let ()
              (declare (not safe))
              (raise-contract-violation-error
               '"contract violation"
               'context:
               '"\"gerbil/runtime/hash.ss\"@612.32-612.33"
               'contract:
               '(Table::template? h)
               'value:
               _%h213344%_))
            '#!void)))))
