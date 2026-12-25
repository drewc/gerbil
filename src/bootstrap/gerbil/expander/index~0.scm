(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#local-table-view::t
    (##fast-call
     make-class-type
     'gx#local-table-view::t
     'local-table-view
     (list)
     '(index id boundary)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print: id))))
     '#f))
  (define gx#local-table-view?
    (##fast-call __make-class-predicate gx#local-table-view::t))
  (define gx#make-local-table-view
    (lambda _%$args235769%_
      (##apply make-instance gx#local-table-view::t _%$args235769%_)))
  (define gx#local-table-view-index
    (##fast-call __make-class-slot-accessor gx#local-table-view::t 'index))
  (define gx#local-table-view-id
    (##fast-call __make-class-slot-accessor gx#local-table-view::t 'id))
  (define gx#local-table-view-boundary
    (##fast-call __make-class-slot-accessor gx#local-table-view::t 'boundary))
  (define gx#local-table-view-index-set!
    (##fast-call __make-class-slot-mutator gx#local-table-view::t 'index))
  (define gx#local-table-view-id-set!
    (##fast-call __make-class-slot-mutator gx#local-table-view::t 'id))
  (define gx#local-table-view-boundary-set!
    (##fast-call __make-class-slot-mutator gx#local-table-view::t 'boundary))
  (define gx#&local-table-view-index
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-table-view::t
     'index))
  (define gx#&local-table-view-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-table-view::t
     'id))
  (define gx#&local-table-view-boundary
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-table-view::t
     'boundary))
  (define gx#&local-table-view-index-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-table-view::t
     'index))
  (define gx#&local-table-view-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-table-view::t
     'id))
  (define gx#&local-table-view-boundary-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-table-view::t
     'boundary))
  (define gx#current-local-index (make-parameter '#f))
  (define gx#make-local-index
    (lambda ()
      (##fast-call
       make-raw-table__0
       '#f
       (lambda (_%key235764%_)
         (if (pair? _%key235764%_)
             (##fxxor (fxarithmetic-shift-left
                       (##symbol-hash (##car _%key235764%_))
                       '1)
                      (##symbol-hash (##cdr _%key235764%_)))
             (##symbol-hash _%key235764%_)))
       (lambda (_%a235766%_ _%b235767%_)
         (if (pair? _%a235766%_)
             (if (pair? _%b235767%_)
                 (if (eq? (##car _%a235766%_) (##car _%b235767%_))
                     (eq? (##cdr _%a235766%_) (##cdr _%b235767%_))
                     '#f)
                 '#f)
             (eq? _%a235766%_ _%b235767%_))))))
  (define gx#local-name-present?
    (lambda (_%index235718%_ _%name235719%_)
      (let ((_%table235721%_ (##fast-call &raw-table-table _%index235718%_))
            (_%seed235722%_ (##fast-call &raw-table-seed _%index235718%_)))
        (let* ((_%h235724%_
                (fxxor (##symbol-hash _%name235719%_) _%seed235722%_))
               (_%size235727%_ (vector-length _%table235721%_))
               (_%entries235730%_ (##fxquotient _%size235727%_ '2))
               (_%start235733%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h235724%_ _%entries235730%_)
                 '1)))
          (let _%loop235737%_ ((_%probe235740%_ _%start235733%_)
                               (_%i235742%_ '1)
                               (_%deleted235744%_ '#f))
            (let ((_%k235747%_ (vector-ref _%table235721%_ _%probe235740%_)))
              (if (eq? _%k235747%_ (macro-unused-obj))
                  '#f
                  (if (eq? _%k235747%_ (macro-deleted-obj))
                      (_%loop235737%_
                       (let ((_%next-probe235752%_
                              (fx+ _%start235733%_
                                   _%i235742%_
                                   (let ((_g235773_ _%i235742%_)
                                         (_g235774_ _%i235742%_))
                                     (let ((_g235775_
                                            (##fx*? _g235773_ _g235774_)))
                                       (if _g235775_
                                           _g235775_
                                           (fx* _g235773_ _g235774_)))))))
                         (fxmodulo _%next-probe235752%_ _%size235727%_))
                       (let ((_g235776_ _%i235742%_) (_g235777_ '1))
                         (let ((_g235778_ (##fx+? _g235776_ _g235777_)))
                           (if _g235778_ _g235778_ (fx+ _g235776_ _g235777_))))
                       (let ((_%$e235755%_ _%deleted235744%_))
                         (if _%$e235755%_ _%$e235755%_ _%probe235740%_)))
                      (if (eq? _%name235719%_ _%k235747%_)
                          (vector-ref
                           _%table235721%_
                           (let ((_g235779_ _%probe235740%_) (_g235780_ '1))
                             (let ((_g235781_ (##fx+? _g235779_ _g235780_)))
                               (if _g235781_
                                   _g235781_
                                   (fx+ _g235779_ _g235780_)))))
                          (_%loop235737%_
                           (let ((_%next-probe235760%_
                                  (fx+ _%start235733%_
                                       _%i235742%_
                                       (let ((_g235782_ _%i235742%_)
                                             (_g235783_ _%i235742%_))
                                         (let ((_g235784_
                                                (##fx*? _g235782_ _g235783_)))
                                           (if _g235784_
                                               _g235784_
                                               (fx* _g235782_ _g235783_)))))))
                             (fxmodulo _%next-probe235760%_ _%size235727%_))
                           (let ((_g235785_ _%i235742%_) (_g235786_ '1))
                             (let ((_g235787_ (##fx+? _g235785_ _g235786_)))
                               (if _g235787_
                                   _g235787_
                                   (fx+ _g235785_ _g235786_))))
                           _%deleted235744%_))))))))))
  (define gx#probe-local-binding
    (lambda (_%index235520%_ _%id235521%_ _%name235522%_ _%default235523%_)
      (let ((_%table235676%_ (##fast-call &raw-table-table _%index235520%_))
            (_%seed235677%_ (##fast-call &raw-table-seed _%index235520%_)))
        (let* ((_%h235679%_
                (fxxor (##fxxor (fxarithmetic-shift-left
                                 (##symbol-hash _%id235521%_)
                                 '1)
                                (##symbol-hash _%name235522%_))
                       _%seed235677%_))
               (_%size235682%_ (vector-length _%table235676%_))
               (_%entries235685%_ (##fxquotient _%size235682%_ '2))
               (_%start235688%_
                (fxarithmetic-shift-left
                 (fxmodulo _%h235679%_ _%entries235685%_)
                 '1)))
          (let _%loop235692%_ ((_%probe235695%_ _%start235688%_)
                               (_%i235697%_ '1)
                               (_%deleted235699%_ '#f))
            (let ((_%k235702%_ (vector-ref _%table235676%_ _%probe235695%_)))
              (if (eq? _%k235702%_ (macro-unused-obj))
                  _%default235523%_
                  (if (eq? _%k235702%_ (macro-deleted-obj))
                      (_%loop235692%_
                       (let ((_%next-probe235707%_
                              (fx+ _%start235688%_
                                   _%i235697%_
                                   (let ((_g235790_ _%i235697%_)
                                         (_g235791_ _%i235697%_))
                                     (let ((_g235792_
                                            (##fx*? _g235790_ _g235791_)))
                                       (if _g235792_
                                           _g235792_
                                           (fx* _g235790_ _g235791_)))))))
                         (fxmodulo _%next-probe235707%_ _%size235682%_))
                       (let ((_g235793_ _%i235697%_) (_g235794_ '1))
                         (let ((_g235795_ (##fx+? _g235793_ _g235794_)))
                           (if _g235795_ _g235795_ (fx+ _g235793_ _g235794_))))
                       (let ((_%$e235710%_ _%deleted235699%_))
                         (if _%$e235710%_ _%$e235710%_ _%probe235695%_)))
                      (if (and (pair? _%k235702%_)
                               (eq? _%id235521%_ (##car _%k235702%_))
                               (eq? _%name235522%_ (##cdr _%k235702%_)))
                          (vector-ref
                           _%table235676%_
                           (let ((_g235796_ _%probe235695%_) (_g235797_ '1))
                             (let ((_g235798_ (##fx+? _g235796_ _g235797_)))
                               (if _g235798_
                                   _g235798_
                                   (fx+ _g235796_ _g235797_)))))
                          (_%loop235692%_
                           (let ((_%next-probe235715%_
                                  (fx+ _%start235688%_
                                       _%i235697%_
                                       (let ((_g235799_ _%i235697%_)
                                             (_g235800_ _%i235697%_))
                                         (let ((_g235801_
                                                (##fx*? _g235799_ _g235800_)))
                                           (if _g235801_
                                               _g235801_
                                               (fx* _g235799_ _g235800_)))))))
                             (fxmodulo _%next-probe235715%_ _%size235682%_))
                           (let ((_g235802_ _%i235697%_) (_g235803_ '1))
                             (let ((_g235804_ (##fx+? _g235802_ _g235803_)))
                               (if _g235804_
                                   _g235804_
                                   (fx+ _g235802_ _g235803_))))
                           _%deleted235699%_))))))))))
  (define gx#make-local-view__%
    (lambda (_%id235493%_
             _%parent-table235494%_
             _%super235495%_
             _%origin235496%_)
      (if (##structure-direct-instance-of?
           _%parent-table235494%_
           'gx#local-table-view::t)
          (##structure
           gx#local-table-view::t
           (##unchecked-structure-ref _%parent-table235494%_ '1 '#f '#f)
           _%id235493%_
           (##unchecked-structure-ref _%parent-table235494%_ '3 '#f '#f))
          (let ((_%index235504%_
                 (let ((_%$e235498%_
                        (if _%origin235496%_
                            (##unchecked-structure-ref
                             _%origin235496%_
                             '1
                             '#f
                             '#f)
                            '#f)))
                   (if _%$e235498%_
                       _%$e235498%_
                       (let ((_%$e235501%_ (gx#current-local-index)))
                         (if _%$e235501%_
                             _%$e235501%_
                             (gx#make-local-index)))))))
            (##structure
             gx#local-table-view::t
             _%index235504%_
             _%id235493%_
             _%super235495%_)))))
  (define gx#make-local-view__0
    (lambda (_%id235509%_ _%parent-table235510%_ _%super235511%_)
      (let ((_%origin235513%_ '#f))
        (gx#make-local-view__%
         _%id235509%_
         _%parent-table235510%_
         _%super235511%_
         _%origin235513%_))))
  (define gx#make-local-view
    (lambda (_g235806_
             _g235807_
             _g235808_
             #!optional
             (_g235809_ '#!missing-argument))
      (cond ((##eq? _g235809_ '#!missing-argument)
             (gx#make-local-view__0 _g235806_ _g235807_ _g235808_))
            (else
             (gx#make-local-view__%
              _g235806_
              _g235807_
              _g235808_
              _g235809_)))))
  (define gx#local-table-ref
    (lambda (_%view235488%_ _%key235489%_ _%default235490%_)
      (gx#probe-local-binding
       (##unchecked-structure-ref _%view235488%_ '1 '#f '#f)
       (##unchecked-structure-ref _%view235488%_ '2 '#f '#f)
       _%key235489%_
       _%default235490%_)))
  (define gx#local-table-set!
    (lambda (_%view235482%_ _%key235483%_ _%value235484%_)
      (let ((_%index235486%_
             (##unchecked-structure-ref _%view235482%_ '1 '#f '#f)))
        (if (gx#local-name-present? _%index235486%_ _%key235483%_)
            '#!void
            (##fast-call raw-table-set! _%index235486%_ _%key235483%_ '#t))
        (##fast-call
         raw-table-set!
         _%index235486%_
         (cons (##unchecked-structure-ref _%view235482%_ '2 '#f '#f)
               _%key235483%_)
         _%value235484%_))))
  (define gx#local-table-for-each
    (lambda (_%view235474%_ _%visit235475%_)
      (let ((_%id235477%_
             (##unchecked-structure-ref _%view235474%_ '2 '#f '#f)))
        (##fast-call
         raw-table-for-each
         (##unchecked-structure-ref _%view235474%_ '1 '#f '#f)
         (lambda (_%key235479%_ _%value235480%_)
           (if (and (pair? _%key235479%_)
                    (eq? (##car _%key235479%_) _%id235477%_))
               (_%visit235475%_ (##cdr _%key235479%_) _%value235480%_)
               '#!void))))))
  (define gx#context-table->list
    (lambda (_%table235465%_)
      (let ((_%entries235467%_ '()))
        (letrec ((_%collect235469%_
                  (lambda (_%key235471%_ _%value235472%_)
                    (set! _%entries235467%_
                          (cons (cons _%key235471%_ _%value235472%_)
                                _%entries235467%_)))))
          (if (##structure-direct-instance-of?
               _%table235465%_
               'gx#local-table-view::t)
              (gx#local-table-for-each _%table235465%_ _%collect235469%_)
              (##fast-call
               raw-table-for-each
               _%table235465%_
               _%collect235469%_))
          _%entries235467%_)))))
