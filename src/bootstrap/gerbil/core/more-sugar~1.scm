(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/more-sugar[1]#_g51865_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51879_|
    (##structure
     gx#syntax-quote::t
     'finally
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51881_|
    (##structure
     gx#syntax-quote::t
     'catch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51884_|
    (##structure
     gx#syntax-quote::t
     'catch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51886_|
    (##structure
     gx#syntax-quote::t
     'finally
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51920_|
    (##structure
     gx#syntax-quote::t
     'unquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51921_|
    (##structure
     gx#syntax-quote::t
     'quasiquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/more-sugar[1]#_g51922_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/more-sugar[1]#setq-macro::t|
      (make-class-type
       '|gerbil/core/more-sugar[1]#setq-macro::t|
       'setq-macro
       (list gerbil/core/macro-object#macro-object::t)
       '()
       '()
       '#f))
    (define |gerbil/core/more-sugar[1]#setq-macro?|
      (make-class-predicate |gerbil/core/more-sugar[1]#setq-macro::t|))
    (define |gerbil/core/more-sugar[1]#make-setq-macro|
      (lambda _%$args46011%_
        (apply make-instance
               |gerbil/core/more-sugar[1]#setq-macro::t|
               _%$args46011%_)))
    (define |gerbil/core/more-sugar[1]#setq-macro-macro|
      (make-class-slot-accessor
       |gerbil/core/more-sugar[1]#setq-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#setq-macro-macro-set!|
      (make-class-slot-mutator
       |gerbil/core/more-sugar[1]#setq-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#&setq-macro-macro|
      (make-class-slot-unchecked-accessor
       |gerbil/core/more-sugar[1]#setq-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#&setq-macro-macro-set!|
      (make-class-slot-unchecked-mutator
       |gerbil/core/more-sugar[1]#setq-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#setf-macro::t|
      (make-class-type
       '|gerbil/core/more-sugar[1]#setf-macro::t|
       'setf-macro
       (list gerbil/core/macro-object#macro-object::t)
       '()
       '()
       '#f))
    (define |gerbil/core/more-sugar[1]#setf-macro?|
      (make-class-predicate |gerbil/core/more-sugar[1]#setf-macro::t|))
    (define |gerbil/core/more-sugar[1]#make-setf-macro|
      (lambda _%$args46007%_
        (apply make-instance
               |gerbil/core/more-sugar[1]#setf-macro::t|
               _%$args46007%_)))
    (define |gerbil/core/more-sugar[1]#setf-macro-macro|
      (make-class-slot-accessor
       |gerbil/core/more-sugar[1]#setf-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#setf-macro-macro-set!|
      (make-class-slot-mutator
       |gerbil/core/more-sugar[1]#setf-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#&setf-macro-macro|
      (make-class-slot-unchecked-accessor
       |gerbil/core/more-sugar[1]#setf-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#&setf-macro-macro-set!|
      (make-class-slot-unchecked-mutator
       |gerbil/core/more-sugar[1]#setf-macro::t|
       'macro))
    (define |gerbil/core/more-sugar[1]#syntax-local-setf-macro?|
      (lambda (_%stx46004%_)
        (if (gx#identifier? _%stx46004%_)
            (let ((__tmp51782 (gx#syntax-local-value _%stx46004%_ false)))
              (declare (not safe))
              (class-instance?
               |gerbil/core/more-sugar[1]#setf-macro::t|
               __tmp51782))
            '#f)))
    (define |gerbil/core/more-sugar[1]#syntax-local-setq-macro?|
      (lambda (_%stx46001%_)
        (if (gx#identifier? _%stx46001%_)
            (let ((__tmp51783 (gx#syntax-local-value _%stx46001%_ false)))
              (declare (not safe))
              (class-instance?
               |gerbil/core/more-sugar[1]#setq-macro::t|
               __tmp51783))
            '#f)))
    (define |gerbil/core/more-sugar[1]#expand-set!|
      (lambda (_%stx45628%_)
        (let* ((_%__stx5117551177%_ _%stx45628%_)
               (_%$%g4563445697%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx5117551177%_))))
          (let ((_%__kont5117851179%_
                 (lambda (_%$%g4563645978%_ _%$%g4563745980%_)
                   (gx#core-apply-expander
                    (gx#syntax-local-e _%$%g4563745980%_)
                    _%stx45628%_)))
                (_%__kont5118051181%_
                 (lambda (_%$%g4565045867%_
                          _%$%g4565145869%_
                          _%$%g4565245870%_)
                   (let* ((_%$%g4589245900%_
                           (lambda (_%$%g4589345896%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g4589345896%_)))
                          (_%$%g4589145927%_
                           (lambda (_%$%g4589345904%_)
                             (cons _%$%g4589345904%_
                                   (foldr (lambda (_%$%g4591845921%_
                                                   _%$%g4591945924%_)
                                            (cons _%$%g4591845921%_
                                                  _%$%g4591945924%_))
                                          (cons _%$%g4565045867%_ '())
                                          _%$%g4565145869%_))))
                          (__tmp51784
                           (gx#stx-identifier
                            _%$%g4565245870%_
                            _%$%g4565245870%_
                            '"-set!")))
                     (declare (not safe))
                     (_%$%g4589145927%_ __tmp51784))))
                (_%__kont5118451185%_
                 (lambda (_%$%g4567445779%_)
                   (gx#core-apply-expander
                    (gx#syntax-local-e _%$%g4567445779%_)
                    _%stx45628%_)))
                (_%__kont5118651187%_
                 (lambda (_%$%g4568145734%_ _%$%g4568245736%_)
                   (cons (gx#datum->syntax '#f '%#set!)
                         (cons _%$%g4568245736%_
                               (cons _%$%g4568145734%_ '()))))))
            (let* ((_%__match5127251273%_
                    (lambda (_%$%e4568345704%_
                             _%$%hd4568445708%_
                             _%$%tl4568545711%_
                             _%$%e4568645714%_
                             _%$%hd4568745718%_
                             _%$%tl4568845721%_
                             _%$%e4568945724%_
                             _%$%hd4569045728%_
                             _%$%tl4569145731%_)
                      (let ((_%$%g4568145734%_ _%$%hd4569045728%_)
                            (_%$%g4568245736%_ _%$%hd4568745718%_))
                        (if (gx#identifier? _%$%g4568245736%_)
                            (_%__kont5118651187%_
                             _%$%g4568145734%_
                             _%$%g4568245736%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g4563445697%_))))))
                   (_%__match5126451265%_
                    (lambda (_%$%e4568345704%_
                             _%$%hd4568445708%_
                             _%$%tl4568545711%_
                             _%$%e4568645714%_
                             _%$%hd4568745718%_
                             _%$%tl4568845721%_)
                      (if (gx#stx-pair? _%$%tl4568845721%_)
                          (let ((_%$%e4568945724%_
                                 (gx#syntax-e _%$%tl4568845721%_)))
                            (let ((_%$%tl4569145731%_
                                   (##cdr _%$%e4568945724%_))
                                  (_%$%hd4569045728%_
                                   (##car _%$%e4568945724%_)))
                              (if (gx#stx-null? _%$%tl4569145731%_)
                                  (_%__match5127251273%_
                                   _%$%e4568345704%_
                                   _%$%hd4568445708%_
                                   _%$%tl4568545711%_
                                   _%$%e4568645714%_
                                   _%$%hd4568745718%_
                                   _%$%tl4568845721%_
                                   _%$%e4568945724%_
                                   _%$%hd4569045728%_
                                   _%$%tl4569145731%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4563445697%_)))))
                          (let () (declare (not safe)) (_%$%g4563445697%_)))))
                   (_%__match5125251253%_
                    (lambda (_%$%e4567545759%_
                             _%$%hd4567645763%_
                             _%$%tl4567745766%_
                             _%$%e4567845769%_
                             _%$%hd4567945773%_
                             _%$%tl4568045776%_)
                      (let ((_%$%g4567445779%_ _%$%hd4567945773%_))
                        (if (|gerbil/core/more-sugar[1]#syntax-local-setq-macro?|
                             _%$%g4567445779%_)
                            (_%__kont5118451185%_ _%$%g4567445779%_)
                            (_%__match5126451265%_
                             _%$%e4567545759%_
                             _%$%hd4567645763%_
                             _%$%tl4567745766%_
                             _%$%e4567845769%_
                             _%$%hd4567945773%_
                             _%$%tl4568045776%_)))))
                   (_%__match5124051241%_
                    (lambda (_%$%e4565345799%_
                             _%$%hd4565445803%_
                             _%$%tl4565545806%_
                             _%$%e4565645809%_
                             _%$%hd4565745813%_
                             _%$%tl4565845816%_
                             _%$%e4565945819%_
                             _%$%hd4566045823%_
                             _%$%tl4566145826%_
                             _%__splice5118251183%_
                             _%$%target4566245829%_
                             _%$%tl4566445832%_)
                      (letrec ((_%$%loop4566545835%_
                                (lambda (_%$%hd4566345839%_
                                         _%$%arg4566945842%_)
                                  (if (gx#stx-pair? _%$%hd4566345839%_)
                                      (let ((_%$%e4566645844%_
                                             (gx#syntax-e _%$%hd4566345839%_)))
                                        (let ((_%$%lp-tl4566845851%_
                                               (##cdr _%$%e4566645844%_))
                                              (_%$%lp-hd4566745848%_
                                               (##car _%$%e4566645844%_)))
                                          (let ((__tmp51785
                                                 (cons _%$%lp-hd4566745848%_
                                                       _%$%arg4566945842%_)))
                                            (declare (not safe))
                                            (_%$%loop4566545835%_
                                             _%$%lp-tl4566845851%_
                                             __tmp51785))))
                                      (let ((_%$%arg4567045854%_
                                             (reverse _%$%arg4566945842%_)))
                                        (if (gx#stx-pair? _%$%tl4565845816%_)
                                            (let ((_%$%e4567145857%_
                                                   (gx#syntax-e
                                                    _%$%tl4565845816%_)))
                                              (let ((_%$%tl4567345864%_
                                                     (##cdr _%$%e4567145857%_))
                                                    (_%$%hd4567245861%_
                                                     (##car _%$%e4567145857%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl4567345864%_)
                                                    (let ((_%$%g4565045867%_
                                                           _%$%hd4567245861%_)
                                                          (_%$%g4565145869%_
                                                           _%$%arg4567045854%_)
                                                          (_%$%g4565245870%_
                                                           _%$%hd4566045823%_))
                                                      (if (gx#identifier?
                                                           _%$%g4565245870%_)
                                                          (_%__kont5118051181%_
                                                           _%$%g4565045867%_
                                                           _%$%g4565145869%_
                                                           _%$%g4565245870%_)
                                                          (_%__match5125251253%_
                                                           _%$%e4565345799%_
                                                           _%$%hd4565445803%_
                                                           _%$%tl4565545806%_
                                                           _%$%e4565645809%_
                                                           _%$%hd4565745813%_
                                                           _%$%tl4565845816%_)))
                                                    (_%__match5125251253%_
                                                     _%$%e4565345799%_
                                                     _%$%hd4565445803%_
                                                     _%$%tl4565545806%_
                                                     _%$%e4565645809%_
                                                     _%$%hd4565745813%_
                                                     _%$%tl4565845816%_))))
                                            (_%__match5125251253%_
                                             _%$%e4565345799%_
                                             _%$%hd4565445803%_
                                             _%$%tl4565545806%_
                                             _%$%e4565645809%_
                                             _%$%hd4565745813%_
                                             _%$%tl4565845816%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4566545835%_ _%$%target4566245829%_ '())))))
                   (_%__match5123251233%_
                    (lambda (_%$%e4565345799%_
                             _%$%hd4565445803%_
                             _%$%tl4565545806%_
                             _%$%e4565645809%_
                             _%$%hd4565745813%_
                             _%$%tl4565845816%_
                             _%$%e4565945819%_
                             _%$%hd4566045823%_
                             _%$%tl4566145826%_)
                      (if (gx#stx-pair/null? _%$%tl4566145826%_)
                          (let ((_%__splice5118251183%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl4566145826%_
                                  '0)))
                            (let ((_%$%tl4566445832%_
                                   (##vector-ref _%__splice5118251183%_ '1))
                                  (_%$%target4566245829%_
                                   (##vector-ref _%__splice5118251183%_ '0)))
                              (if (gx#stx-null? _%$%tl4566445832%_)
                                  (_%__match5124051241%_
                                   _%$%e4565345799%_
                                   _%$%hd4565445803%_
                                   _%$%tl4565545806%_
                                   _%$%e4565645809%_
                                   _%$%hd4565745813%_
                                   _%$%tl4565845816%_
                                   _%$%e4565945819%_
                                   _%$%hd4566045823%_
                                   _%$%tl4566145826%_
                                   _%__splice5118251183%_
                                   _%$%target4566245829%_
                                   _%$%tl4566445832%_)
                                  (_%__match5125251253%_
                                   _%$%e4565345799%_
                                   _%$%hd4565445803%_
                                   _%$%tl4565545806%_
                                   _%$%e4565645809%_
                                   _%$%hd4565745813%_
                                   _%$%tl4565845816%_))))
                          (_%__match5125251253%_
                           _%$%e4565345799%_
                           _%$%hd4565445803%_
                           _%$%tl4565545806%_
                           _%$%e4565645809%_
                           _%$%hd4565745813%_
                           _%$%tl4565845816%_))))
                   (_%__match5121451215%_
                    (lambda (_%$%e4563845938%_
                             _%$%hd4563945942%_
                             _%$%tl4564045945%_
                             _%$%e4564145948%_
                             _%$%hd4564245952%_
                             _%$%tl4564345955%_
                             _%$%e4564445958%_
                             _%$%hd4564545962%_
                             _%$%tl4564645965%_
                             _%$%e4564745968%_
                             _%$%hd4564845972%_
                             _%$%tl4564945975%_)
                      (let ((_%$%g4563645978%_ _%$%hd4564845972%_)
                            (_%$%g4563745980%_ _%$%hd4564545962%_))
                        (if (|gerbil/core/more-sugar[1]#syntax-local-setf-macro?|
                             _%$%g4563745980%_)
                            (_%__kont5117851179%_
                             _%$%g4563645978%_
                             _%$%g4563745980%_)
                            (_%__match5123251233%_
                             _%$%e4563845938%_
                             _%$%hd4563945942%_
                             _%$%tl4564045945%_
                             _%$%e4564145948%_
                             _%$%hd4564245952%_
                             _%$%tl4564345955%_
                             _%$%e4564445958%_
                             _%$%hd4564545962%_
                             _%$%tl4564645965%_))))))
              (if (gx#stx-pair? _%__stx5117551177%_)
                  (let ((_%$%e4563845938%_ (gx#syntax-e _%__stx5117551177%_)))
                    (let ((_%$%tl4564045945%_ (##cdr _%$%e4563845938%_))
                          (_%$%hd4563945942%_ (##car _%$%e4563845938%_)))
                      (if (gx#stx-pair? _%$%tl4564045945%_)
                          (let ((_%$%e4564145948%_
                                 (gx#syntax-e _%$%tl4564045945%_)))
                            (let ((_%$%tl4564345955%_
                                   (##cdr _%$%e4564145948%_))
                                  (_%$%hd4564245952%_
                                   (##car _%$%e4564145948%_)))
                              (if (gx#stx-pair? _%$%hd4564245952%_)
                                  (let ((_%$%e4564445958%_
                                         (gx#syntax-e _%$%hd4564245952%_)))
                                    (let ((_%$%tl4564645965%_
                                           (##cdr _%$%e4564445958%_))
                                          (_%$%hd4564545962%_
                                           (##car _%$%e4564445958%_)))
                                      (if (gx#stx-pair? _%$%tl4564345955%_)
                                          (let ((_%$%e4564745968%_
                                                 (gx#syntax-e
                                                  _%$%tl4564345955%_)))
                                            (let ((_%$%tl4564945975%_
                                                   (##cdr _%$%e4564745968%_))
                                                  (_%$%hd4564845972%_
                                                   (##car _%$%e4564745968%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl4564945975%_)
                                                  (_%__match5121451215%_
                                                   _%$%e4563845938%_
                                                   _%$%hd4563945942%_
                                                   _%$%tl4564045945%_
                                                   _%$%e4564145948%_
                                                   _%$%hd4564245952%_
                                                   _%$%tl4564345955%_
                                                   _%$%e4564445958%_
                                                   _%$%hd4564545962%_
                                                   _%$%tl4564645965%_
                                                   _%$%e4564745968%_
                                                   _%$%hd4564845972%_
                                                   _%$%tl4564945975%_)
                                                  (_%__match5123251233%_
                                                   _%$%e4563845938%_
                                                   _%$%hd4563945942%_
                                                   _%$%tl4564045945%_
                                                   _%$%e4564145948%_
                                                   _%$%hd4564245952%_
                                                   _%$%tl4564345955%_
                                                   _%$%e4564445958%_
                                                   _%$%hd4564545962%_
                                                   _%$%tl4564645965%_))))
                                          (_%__match5123251233%_
                                           _%$%e4563845938%_
                                           _%$%hd4563945942%_
                                           _%$%tl4564045945%_
                                           _%$%e4564145948%_
                                           _%$%hd4564245952%_
                                           _%$%tl4564345955%_
                                           _%$%e4564445958%_
                                           _%$%hd4564545962%_
                                           _%$%tl4564645965%_))))
                                  (_%__match5125251253%_
                                   _%$%e4563845938%_
                                   _%$%hd4563945942%_
                                   _%$%tl4564045945%_
                                   _%$%e4564145948%_
                                   _%$%hd4564245952%_
                                   _%$%tl4564345955%_))))
                          (let () (declare (not safe)) (_%$%g4563445697%_)))))
                  (let () (declare (not safe)) (_%$%g4563445697%_))))))))
    (define |gerbil/core/more-sugar[1]#stx-re-source|
      (lambda (_%stx45624%_ _%src45626%_)
        (if (gx#identifier? _%stx45624%_)
            _%stx45624%_
            (gx#stx-wrap-source
             (gx#syntax-e _%stx45624%_)
             (gx#stx-source _%src45626%_)))))
    (define |gerbil/core/more-sugar[1]#stx-substitute__%|
      (lambda (_%subs45581%_ _%stx45583%_ _%id=?45584%_)
        (let _%recur45586%_ ((_%stx45589%_ _%stx45583%_))
          (if (gx#identifier? _%stx45589%_)
              (let ((_%$e45594%_
                     (assoc _%stx45589%_ _%subs45581%_ _%id=?45584%_)))
                (if _%$e45594%_ (##cdr _%$e45594%_) _%stx45589%_))
              (if (gx#stx-pair? _%stx45589%_)
                  (|gerbil/core/more-sugar[1]#stx-re-source|
                   (cons (let ((__tmp51786 (gx#stx-car _%stx45589%_)))
                           (declare (not safe))
                           (_%recur45586%_ __tmp51786))
                         (let ((__tmp51787 (gx#stx-cdr _%stx45589%_)))
                           (declare (not safe))
                           (_%recur45586%_ __tmp51787)))
                   _%stx45589%_)
                  (if (gx#stx-vector? _%stx45589%_)
                      (|gerbil/core/more-sugar[1]#stx-re-source|
                       (vector-map _%recur45586%_ (gx#syntax-e _%stx45589%_))
                       _%stx45589%_)
                      (if (gx#stx-box? _%stx45589%_)
                          (|gerbil/core/more-sugar[1]#stx-re-source|
                           (box (let ((__tmp51788
                                       (unbox (gx#syntax-e _%stx45589%_))))
                                  (declare (not safe))
                                  (_%recur45586%_ __tmp51788)))
                           _%stx45589%_)
                          _%stx45589%_)))))))
    (define |gerbil/core/more-sugar[1]#stx-substitute__0|
      (lambda (_%subs45612%_ _%stx45614%_)
        (let ((_%id=?45616%_ gx#bound-identifier=?))
          (|gerbil/core/more-sugar[1]#stx-substitute__%|
           _%subs45612%_
           _%stx45614%_
           _%id=?45616%_))))
    (define |gerbil/core/more-sugar[1]#stx-substitute|
      (lambda (_g51789_ _g51790_ #!optional (_g51791_ '#!missing-argument))
        (cond ((##eq? _g51791_ '#!missing-argument)
               (|gerbil/core/more-sugar[1]#stx-substitute__0|
                _g51789_
                _g51790_))
              (else
               (|gerbil/core/more-sugar[1]#stx-substitute__%|
                _g51789_
                _g51790_
                _g51791_)))))
    (define |gerbil/core/more-sugar[:0:]#set!|
      (lambda (_%stx46018%_)
        (|gerbil/core/more-sugar[1]#expand-set!| _%stx46018%_)))
    (define |gerbil/core/more-sugar[:0:]#values-set!|
      (lambda (_%stx46021%_)
        (let* ((_%$%g4602446048%_
                (lambda (_%$%g4602546044%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4602546044%_)))
               (_%$%g4602346222%_
                (lambda (_%$%g4602546052%_)
                  (if (gx#stx-pair? _%$%g4602546052%_)
                      (let ((_%$%e4602846055%_
                             (gx#syntax-e _%$%g4602546052%_)))
                        (let ((_%$%hd4602946059%_ (##car _%$%e4602846055%_))
                              (_%$%tl4603046062%_ (##cdr _%$%e4602846055%_)))
                          (if (gx#stx-pair/null? _%$%tl4603046062%_)
                              (if (fx>= (gx#stx-length _%$%tl4603046062%_) '1)
                                  (let ((_g51792_
                                         (gx#syntax-split-splice
                                          _%$%tl4603046062%_
                                          '1)))
                                    (begin
                                      (let ((_g51793_
                                             (if (##values? _g51792_)
                                                 (##values-length _g51792_)
                                                 1)))
                                        (if (not (##fx= _g51793_ 2))
                                            (error "Context expects 2 values"
                                                   _g51793_)))
                                      (let ((_%$%target4603146065%_
                                             (##values-ref _g51792_ 0))
                                            (_%$%tl4603346068%_
                                             (##values-ref _g51792_ 1)))
                                        (if (gx#stx-pair? _%$%tl4603346068%_)
                                            (let ((_%$%e4604046071%_
                                                   (gx#syntax-e
                                                    _%$%tl4603346068%_)))
                                              (let ((_%$%hd4604146075%_
                                                     (##car _%$%e4604046071%_))
                                                    (_%$%tl4604246078%_
                                                     (##cdr _%$%e4604046071%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl4604246078%_)
                                                    (letrec ((_%$%loop4603446081%_
                                                              (lambda (_%$%hd4603246085%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%tgt4603846088%_)
                        (if (gx#stx-pair? _%$%hd4603246085%_)
                            (let ((_%$%e4603546090%_
                                   (gx#syntax-e _%$%hd4603246085%_)))
                              (let ((_%$%lp-hd4603646094%_
                                     (##car _%$%e4603546090%_))
                                    (_%$%lp-tl4603746097%_
                                     (##cdr _%$%e4603546090%_)))
                                (let ((__tmp51794
                                       (cons _%$%lp-hd4603646094%_
                                             _%$%tgt4603846088%_)))
                                  (declare (not safe))
                                  (_%$%loop4603446081%_
                                   _%$%lp-tl4603746097%_
                                   __tmp51794))))
                            (let* ((_%$%tgt4603946100%_
                                    (reverse _%$%tgt4603846088%_))
                                   (_%$%g4612346140%_
                                    (lambda (_%$%g4612446136%_)
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g4612446136%_)))
                                   (_%$%g4612246210%_
                                    (lambda (_%$%g4612446144%_)
                                      (if (gx#stx-pair/null? _%$%g4612446144%_)
                                          (let ((_g51795_
                                                 (gx#syntax-split-splice
                                                  _%$%g4612446144%_
                                                  '0)))
                                            (begin
                                              (let ((_g51796_
                                                     (if (##values? _g51795_)
                                                         (##values-length
                                                          _g51795_)
                                                         1)))
                                                (if (not (##fx= _g51796_ 2))
                                                    (error "Context expects 2 values"
                                                           _g51796_)))
                                              (let ((_%$%target4612646147%_
                                                     (##values-ref _g51795_ 0))
                                                    (_%$%tl4612846150%_
                                                     (##values-ref
                                                      _g51795_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl4612846150%_)
                                                    (letrec ((_%$%loop4612946153%_
                                                              (lambda (_%$%hd4612746157%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%$e4613346160%_)
                        (if (gx#stx-pair? _%$%hd4612746157%_)
                            (let ((_%$%e4613046162%_
                                   (gx#syntax-e _%$%hd4612746157%_)))
                              (let ((_%$%lp-hd4613146166%_
                                     (##car _%$%e4613046162%_))
                                    (_%$%lp-tl4613246169%_
                                     (##cdr _%$%e4613046162%_)))
                                (let ((__tmp51797
                                       (cons _%$%lp-hd4613146166%_
                                             _%$%$e4613346160%_)))
                                  (declare (not safe))
                                  (_%$%loop4612946153%_
                                   _%$%lp-tl4613246169%_
                                   __tmp51797))))
                            (let ((_%$%$e4613446172%_
                                   (reverse _%$%$e4613346160%_)))
                              (cons (gx#datum->syntax '#f 'let-values)
                                    (cons (cons (cons (foldr (lambda (_%$%g4619046196%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g4619146199%_)
                       (cons _%$%g4619046196%_ _%$%g4619146199%_))
                     '()
                     _%$%$e4613446172%_)
              (cons _%$%hd4604146075%_ '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())
                                          (begin
                                            (gx#syntax-check-splice-targets
                                             _%$%$e4613446172%_
                                             _%$%tgt4603946100%_)
                                            (foldr (lambda (_%$%g4619246202%_
                                                            _%$%g4619346205%_
                                                            _%$%g4619446207%_)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'set!)
                         (cons _%$%g4619346205%_ (cons _%$%g4619246202%_ '())))
                   _%$%g4619446207%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()
                                                   _%$%$e4613446172%_
                                                   _%$%tgt4603946100%_)))))))))
              (let ()
                (declare (not safe))
                (_%$%loop4612946153%_ _%$%target4612646147%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4612346140%_
                                                       _%$%g4612446144%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4612346140%_
                                             _%$%g4612446144%_)))))
                                   (__tmp51798
                                    (gx#gentemps
                                     (foldr (lambda (_%$%g4621346216%_
                                                     _%$%g4621446219%_)
                                              (cons _%$%g4621346216%_
                                                    _%$%g4621446219%_))
                                            '()
                                            _%$%tgt4603946100%_))))
                              (declare (not safe))
                              (_%$%g4612246210%_ __tmp51798))))))
              (let ()
                (declare (not safe))
                (_%$%loop4603446081%_ _%$%target4603146065%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4602446048%_
                                                       _%$%g4602546052%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g4602446048%_
                                               _%$%g4602546052%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4602446048%_ _%$%g4602546052%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%g4602446048%_ _%$%g4602546052%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4602446048%_ _%$%g4602546052%_))))))
          (declare (not safe))
          (_%$%g4602346222%_ _%stx46021%_))))
    (define |gerbil/core/more-sugar[:0:]#parameterize|
      (lambda (_%$stx46228%_)
        (let* ((_%__stx5127551277%_ _%$stx46228%_)
               (_%$%g4623446322%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx5127551277%_))))
          (let ((_%__kont5127851279%_
                 (lambda (_%$%g4623646662%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons '()
                               (foldr (lambda (_%$%g4667846681%_
                                               _%$%g4667946684%_)
                                        (cons _%$%g4667846681%_
                                              _%$%g4667946684%_))
                                      '()
                                      _%$%g4623646662%_)))))
                (_%__kont5128251283%_
                 (lambda (_%$%g4625246572%_
                          _%$%g4625346574%_
                          _%$%g4625446575%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters)
                         (cons (cons (gx#datum->syntax '#f 'lambda)
                                     (cons '()
                                           (foldr (lambda (_%$%g4659846601%_
                                                           _%$%g4659946604%_)
                                                    (cons _%$%g4659846601%_
                                                          _%$%g4659946604%_))
                                                  '()
                                                  _%$%g4625246572%_)))
                               (cons _%$%g4625446575%_
                                     (cons _%$%g4625346574%_ '()))))))
                (_%__kont5128651287%_
                 (lambda (_%$%g4627946435%_
                          _%$%g4628046437%_
                          _%$%g4628146438%_
                          _%$%g4628246439%_
                          _%$%g4628346440%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters)
                         (cons (cons (gx#datum->syntax '#f 'lambda)
                                     (cons '()
                                           (cons (cons _%$%g4628346440%_
                                                       (cons (foldr (lambda (_%$%g4647046475%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g4647146478%_)
                              (cons _%$%g4647046475%_ _%$%g4647146478%_))
                            '()
                            _%$%g4628046437%_)
                     (foldr (lambda (_%$%g4647246481%_ _%$%g4647346484%_)
                              (cons _%$%g4647246481%_ _%$%g4647346484%_))
                            '()
                            _%$%g4627946435%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (cons _%$%g4628246439%_
                                     (cons _%$%g4628146438%_ '())))))))
            (let* ((_%__match5139651397%_
                    (lambda (_%$%e4628446329%_
                             _%$%hd4628546333%_
                             _%$%tl4628646336%_
                             _%$%e4628746339%_
                             _%$%hd4628846343%_
                             _%$%tl4628946346%_
                             _%$%e4629046349%_
                             _%$%hd4629146353%_
                             _%$%tl4629246356%_
                             _%$%e4629346359%_
                             _%$%hd4629446363%_
                             _%$%tl4629546366%_
                             _%$%e4629646369%_
                             _%$%hd4629746373%_
                             _%$%tl4629846376%_
                             _%__splice5128851289%_
                             _%$%target4629946379%_
                             _%$%tl4630146382%_)
                      (letrec ((_%$%loop4630246385%_
                                (lambda (_%$%hd4630046389%_
                                         _%$%rest4630646392%_)
                                  (if (gx#stx-pair? _%$%hd4630046389%_)
                                      (let ((_%$%e4630346394%_
                                             (gx#syntax-e _%$%hd4630046389%_)))
                                        (let ((_%$%lp-tl4630546401%_
                                               (##cdr _%$%e4630346394%_))
                                              (_%$%lp-hd4630446398%_
                                               (##car _%$%e4630346394%_)))
                                          (let ((__tmp51799
                                                 (cons _%$%lp-hd4630446398%_
                                                       _%$%rest4630646392%_)))
                                            (declare (not safe))
                                            (_%$%loop4630246385%_
                                             _%$%lp-tl4630546401%_
                                             __tmp51799))))
                                      (let ((_%$%rest4630746404%_
                                             (reverse _%$%rest4630646392%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl4628946346%_)
                                            (let ((_%__splice5129051291%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl4628946346%_
                                                    '0)))
                                              (let ((_%$%tl4631046410%_
                                                     (##vector-ref
                                                      _%__splice5129051291%_
                                                      '1))
                                                    (_%$%target4630846407%_
                                                     (##vector-ref
                                                      _%__splice5129051291%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl4631046410%_)
                                                    (letrec ((_%$%loop4631146413%_
                                                              (lambda (_%$%hd4630946417%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body4631546420%_)
                        (if (gx#stx-pair? _%$%hd4630946417%_)
                            (let ((_%$%e4631246422%_
                                   (gx#syntax-e _%$%hd4630946417%_)))
                              (let ((_%$%lp-tl4631446429%_
                                     (##cdr _%$%e4631246422%_))
                                    (_%$%lp-hd4631346426%_
                                     (##car _%$%e4631246422%_)))
                                (let ((__tmp51800
                                       (cons _%$%lp-hd4631346426%_
                                             _%$%body4631546420%_)))
                                  (declare (not safe))
                                  (_%$%loop4631146413%_
                                   _%$%lp-tl4631446429%_
                                   __tmp51800))))
                            (let ((_%$%body4631646432%_
                                   (reverse _%$%body4631546420%_)))
                              (_%__kont5128651287%_
                               _%$%body4631646432%_
                               _%$%rest4630746404%_
                               _%$%hd4629746373%_
                               _%$%hd4629446363%_
                               _%$%hd4628546333%_))))))
              (let ()
                (declare (not safe))
                (_%$%loop4631146413%_ _%$%target4630846407%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4623446322%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g4623446322%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4630246385%_ _%$%target4629946379%_ '())))))
                   (_%__match5138851389%_
                    (lambda (_%$%e4628446329%_
                             _%$%hd4628546333%_
                             _%$%tl4628646336%_
                             _%$%e4628746339%_
                             _%$%hd4628846343%_
                             _%$%tl4628946346%_
                             _%$%e4629046349%_
                             _%$%hd4629146353%_
                             _%$%tl4629246356%_
                             _%$%e4629346359%_
                             _%$%hd4629446363%_
                             _%$%tl4629546366%_
                             _%$%e4629646369%_
                             _%$%hd4629746373%_
                             _%$%tl4629846376%_)
                      (if (gx#stx-pair/null? _%$%tl4629246356%_)
                          (let ((_%__splice5128851289%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl4629246356%_
                                  '0)))
                            (let ((_%$%tl4630146382%_
                                   (##vector-ref _%__splice5128851289%_ '1))
                                  (_%$%target4629946379%_
                                   (##vector-ref _%__splice5128851289%_ '0)))
                              (if (gx#stx-null? _%$%tl4630146382%_)
                                  (_%__match5139651397%_
                                   _%$%e4628446329%_
                                   _%$%hd4628546333%_
                                   _%$%tl4628646336%_
                                   _%$%e4628746339%_
                                   _%$%hd4628846343%_
                                   _%$%tl4628946346%_
                                   _%$%e4629046349%_
                                   _%$%hd4629146353%_
                                   _%$%tl4629246356%_
                                   _%$%e4629346359%_
                                   _%$%hd4629446363%_
                                   _%$%tl4629546366%_
                                   _%$%e4629646369%_
                                   _%$%hd4629746373%_
                                   _%$%tl4629846376%_
                                   _%__splice5128851289%_
                                   _%$%target4629946379%_
                                   _%$%tl4630146382%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4623446322%_)))))
                          (let () (declare (not safe)) (_%$%g4623446322%_)))))
                   (_%__match5135651357%_
                    (lambda (_%$%e4625546494%_
                             _%$%hd4625646498%_
                             _%$%tl4625746501%_
                             _%$%e4625846504%_
                             _%$%hd4625946508%_
                             _%$%tl4626046511%_
                             _%$%e4626146514%_
                             _%$%hd4626246518%_
                             _%$%tl4626346521%_
                             _%$%e4626446524%_
                             _%$%hd4626546528%_
                             _%$%tl4626646531%_
                             _%$%e4626746534%_
                             _%$%hd4626846538%_
                             _%$%tl4626946541%_
                             _%__splice5128451285%_
                             _%$%target4627046544%_
                             _%$%tl4627246547%_)
                      (letrec ((_%$%loop4627346550%_
                                (lambda (_%$%hd4627146554%_
                                         _%$%body4627746557%_)
                                  (if (gx#stx-pair? _%$%hd4627146554%_)
                                      (let ((_%$%e4627446559%_
                                             (gx#syntax-e _%$%hd4627146554%_)))
                                        (let ((_%$%lp-tl4627646566%_
                                               (##cdr _%$%e4627446559%_))
                                              (_%$%lp-hd4627546563%_
                                               (##car _%$%e4627446559%_)))
                                          (let ((__tmp51801
                                                 (cons _%$%lp-hd4627546563%_
                                                       _%$%body4627746557%_)))
                                            (declare (not safe))
                                            (_%$%loop4627346550%_
                                             _%$%lp-tl4627646566%_
                                             __tmp51801))))
                                      (let ((_%$%body4627846569%_
                                             (reverse _%$%body4627746557%_)))
                                        (_%__kont5128251283%_
                                         _%$%body4627846569%_
                                         _%$%hd4626846538%_
                                         _%$%hd4626546528%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4627346550%_ _%$%target4627046544%_ '())))))
                   (_%__match5132651327%_
                    (lambda (_%$%e4625546494%_
                             _%$%hd4625646498%_
                             _%$%tl4625746501%_
                             _%$%e4625846504%_
                             _%$%hd4625946508%_
                             _%$%tl4626046511%_)
                      (if (gx#stx-pair? _%$%hd4625946508%_)
                          (let ((_%$%e4626146514%_
                                 (gx#syntax-e _%$%hd4625946508%_)))
                            (let ((_%$%tl4626346521%_
                                   (##cdr _%$%e4626146514%_))
                                  (_%$%hd4626246518%_
                                   (##car _%$%e4626146514%_)))
                              (if (gx#stx-pair? _%$%hd4626246518%_)
                                  (let ((_%$%e4626446524%_
                                         (gx#syntax-e _%$%hd4626246518%_)))
                                    (let ((_%$%tl4626646531%_
                                           (##cdr _%$%e4626446524%_))
                                          (_%$%hd4626546528%_
                                           (##car _%$%e4626446524%_)))
                                      (if (gx#stx-pair? _%$%tl4626646531%_)
                                          (let ((_%$%e4626746534%_
                                                 (gx#syntax-e
                                                  _%$%tl4626646531%_)))
                                            (let ((_%$%tl4626946541%_
                                                   (##cdr _%$%e4626746534%_))
                                                  (_%$%hd4626846538%_
                                                   (##car _%$%e4626746534%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl4626946541%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl4626346521%_)
                                                      (if (gx#stx-pair/null?
                                                           _%$%tl4626046511%_)
                                                          (let ((_%__splice5128451285%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-split-splice->vector
                          _%$%tl4626046511%_
                          '0)))
                    (let ((_%$%tl4627246547%_
                           (##vector-ref _%__splice5128451285%_ '1))
                          (_%$%target4627046544%_
                           (##vector-ref _%__splice5128451285%_ '0)))
                      (if (gx#stx-null? _%$%tl4627246547%_)
                          (_%__match5135651357%_
                           _%$%e4625546494%_
                           _%$%hd4625646498%_
                           _%$%tl4625746501%_
                           _%$%e4625846504%_
                           _%$%hd4625946508%_
                           _%$%tl4626046511%_
                           _%$%e4626146514%_
                           _%$%hd4626246518%_
                           _%$%tl4626346521%_
                           _%$%e4626446524%_
                           _%$%hd4626546528%_
                           _%$%tl4626646531%_
                           _%$%e4626746534%_
                           _%$%hd4626846538%_
                           _%$%tl4626946541%_
                           _%__splice5128451285%_
                           _%$%target4627046544%_
                           _%$%tl4627246547%_)
                          (_%__match5138851389%_
                           _%$%e4625546494%_
                           _%$%hd4625646498%_
                           _%$%tl4625746501%_
                           _%$%e4625846504%_
                           _%$%hd4625946508%_
                           _%$%tl4626046511%_
                           _%$%e4626146514%_
                           _%$%hd4626246518%_
                           _%$%tl4626346521%_
                           _%$%e4626446524%_
                           _%$%hd4626546528%_
                           _%$%tl4626646531%_
                           _%$%e4626746534%_
                           _%$%hd4626846538%_
                           _%$%tl4626946541%_))))
                  (_%__match5138851389%_
                   _%$%e4625546494%_
                   _%$%hd4625646498%_
                   _%$%tl4625746501%_
                   _%$%e4625846504%_
                   _%$%hd4625946508%_
                   _%$%tl4626046511%_
                   _%$%e4626146514%_
                   _%$%hd4626246518%_
                   _%$%tl4626346521%_
                   _%$%e4626446524%_
                   _%$%hd4626546528%_
                   _%$%tl4626646531%_
                   _%$%e4626746534%_
                   _%$%hd4626846538%_
                   _%$%tl4626946541%_))
              (_%__match5138851389%_
               _%$%e4625546494%_
               _%$%hd4625646498%_
               _%$%tl4625746501%_
               _%$%e4625846504%_
               _%$%hd4625946508%_
               _%$%tl4626046511%_
               _%$%e4626146514%_
               _%$%hd4626246518%_
               _%$%tl4626346521%_
               _%$%e4626446524%_
               _%$%hd4626546528%_
               _%$%tl4626646531%_
               _%$%e4626746534%_
               _%$%hd4626846538%_
               _%$%tl4626946541%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g4623446322%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4623446322%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4623446322%_)))))
                          (let () (declare (not safe)) (_%$%g4623446322%_)))))
                   (_%__match5131451315%_
                    (lambda (_%$%e4623746614%_
                             _%$%hd4623846618%_
                             _%$%tl4623946621%_
                             _%$%e4624046624%_
                             _%$%hd4624146628%_
                             _%$%tl4624246631%_
                             _%__splice5128051281%_
                             _%$%target4624346634%_
                             _%$%tl4624546637%_)
                      (letrec ((_%$%loop4624646640%_
                                (lambda (_%$%hd4624446644%_
                                         _%$%body4625046647%_)
                                  (if (gx#stx-pair? _%$%hd4624446644%_)
                                      (let ((_%$%e4624746649%_
                                             (gx#syntax-e _%$%hd4624446644%_)))
                                        (let ((_%$%lp-tl4624946656%_
                                               (##cdr _%$%e4624746649%_))
                                              (_%$%lp-hd4624846653%_
                                               (##car _%$%e4624746649%_)))
                                          (let ((__tmp51802
                                                 (cons _%$%lp-hd4624846653%_
                                                       _%$%body4625046647%_)))
                                            (declare (not safe))
                                            (_%$%loop4624646640%_
                                             _%$%lp-tl4624946656%_
                                             __tmp51802))))
                                      (let ((_%$%body4625146659%_
                                             (reverse _%$%body4625046647%_)))
                                        (_%__kont5127851279%_
                                         _%$%body4625146659%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop4624646640%_
                           _%$%target4624346634%_
                           '()))))))
              (if (gx#stx-pair? _%__stx5127551277%_)
                  (let ((_%$%e4623746614%_ (gx#syntax-e _%__stx5127551277%_)))
                    (let ((_%$%tl4623946621%_ (##cdr _%$%e4623746614%_))
                          (_%$%hd4623846618%_ (##car _%$%e4623746614%_)))
                      (if (gx#stx-pair? _%$%tl4623946621%_)
                          (let ((_%$%e4624046624%_
                                 (gx#syntax-e _%$%tl4623946621%_)))
                            (let ((_%$%tl4624246631%_
                                   (##cdr _%$%e4624046624%_))
                                  (_%$%hd4624146628%_
                                   (##car _%$%e4624046624%_)))
                              (if (gx#stx-null? _%$%hd4624146628%_)
                                  (if (gx#stx-pair/null? _%$%tl4624246631%_)
                                      (let ((_%__splice5128051281%_
                                             (gx#syntax-split-splice->vector
                                              _%$%tl4624246631%_
                                              '0)))
                                        (let ((_%$%tl4624546637%_
                                               (##vector-ref
                                                _%__splice5128051281%_
                                                '1))
                                              (_%$%target4624346634%_
                                               (##vector-ref
                                                _%__splice5128051281%_
                                                '0)))
                                          (if (gx#stx-null? _%$%tl4624546637%_)
                                              (_%__match5131451315%_
                                               _%$%e4623746614%_
                                               _%$%hd4623846618%_
                                               _%$%tl4623946621%_
                                               _%$%e4624046624%_
                                               _%$%hd4624146628%_
                                               _%$%tl4624246631%_
                                               _%__splice5128051281%_
                                               _%$%target4624346634%_
                                               _%$%tl4624546637%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4623446322%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4623446322%_)))
                                  (_%__match5132651327%_
                                   _%$%e4623746614%_
                                   _%$%hd4623846618%_
                                   _%$%tl4623946621%_
                                   _%$%e4624046624%_
                                   _%$%hd4624146628%_
                                   _%$%tl4624246631%_))))
                          (let () (declare (not safe)) (_%$%g4623446322%_)))))
                  (let () (declare (not safe)) (_%$%g4623446322%_))))))))
    (define |gerbil/core/more-sugar[:0:]#let/cc|
      (lambda (_%$stx46695%_)
        (let* ((_%$%g4669946723%_
                (lambda (_%$%g4670046719%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4670046719%_)))
               (_%$%g4669846806%_
                (lambda (_%$%g4670046727%_)
                  (if (gx#stx-pair? _%$%g4670046727%_)
                      (let ((_%$%e4670346730%_
                             (gx#syntax-e _%$%g4670046727%_)))
                        (let ((_%$%hd4670446734%_ (##car _%$%e4670346730%_))
                              (_%$%tl4670546737%_ (##cdr _%$%e4670346730%_)))
                          (if (gx#stx-pair? _%$%tl4670546737%_)
                              (let ((_%$%e4670646740%_
                                     (gx#syntax-e _%$%tl4670546737%_)))
                                (let ((_%$%hd4670746744%_
                                       (##car _%$%e4670646740%_))
                                      (_%$%tl4670846747%_
                                       (##cdr _%$%e4670646740%_)))
                                  (if (gx#stx-pair/null? _%$%tl4670846747%_)
                                      (let ((_g51803_
                                             (gx#syntax-split-splice
                                              _%$%tl4670846747%_
                                              '0)))
                                        (begin
                                          (let ((_g51804_
                                                 (if (##values? _g51803_)
                                                     (##values-length _g51803_)
                                                     1)))
                                            (if (not (##fx= _g51804_ 2))
                                                (error "Context expects 2 values"
                                                       _g51804_)))
                                          (let ((_%$%target4670946750%_
                                                 (##values-ref _g51803_ 0))
                                                (_%$%tl4671146753%_
                                                 (##values-ref _g51803_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4671146753%_)
                                                (letrec ((_%$%loop4671246756%_
                                                          (lambda (_%$%hd4671046760%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4671646763%_)
                    (if (gx#stx-pair? _%$%hd4671046760%_)
                        (let ((_%$%e4671346765%_
                               (gx#syntax-e _%$%hd4671046760%_)))
                          (let ((_%$%lp-hd4671446769%_
                                 (##car _%$%e4671346765%_))
                                (_%$%lp-tl4671546772%_
                                 (##cdr _%$%e4671346765%_)))
                            (let ((__tmp51805
                                   (cons _%$%lp-hd4671446769%_
                                         _%$%body4671646763%_)))
                              (declare (not safe))
                              (_%$%loop4671246756%_
                               _%$%lp-tl4671546772%_
                               __tmp51805))))
                        (let ((_%$%body4671746775%_
                               (reverse _%$%body4671646763%_)))
                          (if (gx#identifier? _%$%hd4670746744%_)
                              (cons (gx#datum->syntax '#f 'call/cc)
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons (cons _%$%hd4670746744%_
                                                            '())
                                                      (foldr (lambda (_%$%g4679746800%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g4679846803%_)
                       (cons _%$%g4679746800%_ _%$%g4679846803%_))
                     '()
                     _%$%body4671746775%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (let ()
                                (declare (not safe))
                                (_%$%g4669946723%_ _%$%g4670046727%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4671246756%_
                                                     _%$%target4670946750%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4669946723%_
                                                   _%$%g4670046727%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4669946723%_
                                         _%$%g4670046727%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4669946723%_ _%$%g4670046727%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4669946723%_ _%$%g4670046727%_))))))
          (declare (not safe))
          (_%$%g4669846806%_ _%$stx46695%_))))
    (define |gerbil/core/more-sugar[:0:]#unwind-protect|
      (lambda (_%$stx46811%_)
        (let* ((_%$%g4681546843%_
                (lambda (_%$%g4681646839%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4681646839%_)))
               (_%$%g4681446940%_
                (lambda (_%$%g4681646847%_)
                  (if (gx#stx-pair? _%$%g4681646847%_)
                      (let ((_%$%e4682046850%_
                             (gx#syntax-e _%$%g4681646847%_)))
                        (let ((_%$%hd4682146854%_ (##car _%$%e4682046850%_))
                              (_%$%tl4682246857%_ (##cdr _%$%e4682046850%_)))
                          (if (gx#stx-pair? _%$%tl4682246857%_)
                              (let ((_%$%e4682346860%_
                                     (gx#syntax-e _%$%tl4682246857%_)))
                                (let ((_%$%hd4682446864%_
                                       (##car _%$%e4682346860%_))
                                      (_%$%tl4682546867%_
                                       (##cdr _%$%e4682346860%_)))
                                  (if (gx#stx-pair? _%$%tl4682546867%_)
                                      (let ((_%$%e4682646870%_
                                             (gx#syntax-e _%$%tl4682546867%_)))
                                        (let ((_%$%hd4682746874%_
                                               (##car _%$%e4682646870%_))
                                              (_%$%tl4682846877%_
                                               (##cdr _%$%e4682646870%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4682846877%_)
                                              (let ((_g51806_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4682846877%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51807_
                                                         (if (##values?
                                                              _g51806_)
                                                             (##values-length
                                                              _g51806_)
                                                             1)))
                                                    (if (not (##fx= _g51807_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51807_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4682946880%_
                                                         (##values-ref
                                                          _g51806_
                                                          0))
                                                        (_%$%tl4683146883%_
                                                         (##values-ref
                                                          _g51806_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4683146883%_)
                                                        (letrec ((_%$%loop4683246886%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4683046890%_ _%$%rest4683646893%_)
                            (if (gx#stx-pair? _%$%hd4683046890%_)
                                (let ((_%$%e4683346895%_
                                       (gx#syntax-e _%$%hd4683046890%_)))
                                  (let ((_%$%lp-hd4683446899%_
                                         (##car _%$%e4683346895%_))
                                        (_%$%lp-tl4683546902%_
                                         (##cdr _%$%e4683346895%_)))
                                    (let ((__tmp51808
                                           (cons _%$%lp-hd4683446899%_
                                                 _%$%rest4683646893%_)))
                                      (declare (not safe))
                                      (_%$%loop4683246886%_
                                       _%$%lp-tl4683546902%_
                                       __tmp51808))))
                                (let ((_%$%rest4683746905%_
                                       (reverse _%$%rest4683646893%_)))
                                  (cons (gx#datum->syntax
                                         '#f
                                         'with-unwind-protect)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'lambda)
                                                    (cons '()
                                                          (cons _%$%hd4682446864%_
                                                                '())))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'lambda)
                                                          (cons '()
                                                                (cons _%$%hd4682746874%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (foldr (lambda (_%$%g4693146934%_
                                              _%$%g4693246937%_)
                                       (cons _%$%g4693146934%_
                                             _%$%g4693246937%_))
                                     '()
                                     _%$%rest4683746905%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4683246886%_ _%$%target4682946880%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4681546843%_ _%$%g4681646847%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4681546843%_
                                                 _%$%g4681646847%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4681546843%_
                                         _%$%g4681646847%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4681546843%_ _%$%g4681646847%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4681546843%_ _%$%g4681646847%_))))))
          (declare (not safe))
          (_%$%g4681446940%_ _%$stx46811%_))))
    (define |gerbil/core/more-sugar[:0:]#unwind-protect!|
      (lambda (_%$stx46945%_)
        (let* ((_%$%g4694946977%_
                (lambda (_%$%g4695046973%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4695046973%_)))
               (_%$%g4694847074%_
                (lambda (_%$%g4695046981%_)
                  (if (gx#stx-pair? _%$%g4695046981%_)
                      (let ((_%$%e4695446984%_
                             (gx#syntax-e _%$%g4695046981%_)))
                        (let ((_%$%hd4695546988%_ (##car _%$%e4695446984%_))
                              (_%$%tl4695646991%_ (##cdr _%$%e4695446984%_)))
                          (if (gx#stx-pair? _%$%tl4695646991%_)
                              (let ((_%$%e4695746994%_
                                     (gx#syntax-e _%$%tl4695646991%_)))
                                (let ((_%$%hd4695846998%_
                                       (##car _%$%e4695746994%_))
                                      (_%$%tl4695947001%_
                                       (##cdr _%$%e4695746994%_)))
                                  (if (gx#stx-pair? _%$%tl4695947001%_)
                                      (let ((_%$%e4696047004%_
                                             (gx#syntax-e _%$%tl4695947001%_)))
                                        (let ((_%$%hd4696147008%_
                                               (##car _%$%e4696047004%_))
                                              (_%$%tl4696247011%_
                                               (##cdr _%$%e4696047004%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4696247011%_)
                                              (let ((_g51809_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4696247011%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51810_
                                                         (if (##values?
                                                              _g51809_)
                                                             (##values-length
                                                              _g51809_)
                                                             1)))
                                                    (if (not (##fx= _g51810_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51810_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4696347014%_
                                                         (##values-ref
                                                          _g51809_
                                                          0))
                                                        (_%$%tl4696547017%_
                                                         (##values-ref
                                                          _g51809_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4696547017%_)
                                                        (letrec ((_%$%loop4696647020%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4696447024%_ _%$%rest4697047027%_)
                            (if (gx#stx-pair? _%$%hd4696447024%_)
                                (let ((_%$%e4696747029%_
                                       (gx#syntax-e _%$%hd4696447024%_)))
                                  (let ((_%$%lp-hd4696847033%_
                                         (##car _%$%e4696747029%_))
                                        (_%$%lp-tl4696947036%_
                                         (##cdr _%$%e4696747029%_)))
                                    (let ((__tmp51811
                                           (cons _%$%lp-hd4696847033%_
                                                 _%$%rest4697047027%_)))
                                      (declare (not safe))
                                      (_%$%loop4696647020%_
                                       _%$%lp-tl4696947036%_
                                       __tmp51811))))
                                (let ((_%$%rest4697147039%_
                                       (reverse _%$%rest4697047027%_)))
                                  (cons (gx#datum->syntax
                                         '#f
                                         'with-unwind-protect!)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'lambda)
                                                    (cons '()
                                                          (cons _%$%hd4695846998%_
                                                                '())))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'lambda)
                                                          (cons '()
                                                                (cons _%$%hd4696147008%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (foldr (lambda (_%$%g4706547068%_
                                              _%$%g4706647071%_)
                                       (cons _%$%g4706547068%_
                                             _%$%g4706647071%_))
                                     '()
                                     _%$%rest4697147039%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4696647020%_ _%$%target4696347014%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4694946977%_ _%$%g4695046981%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4694946977%_
                                                 _%$%g4695046981%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4694946977%_
                                         _%$%g4695046981%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4694946977%_ _%$%g4695046981%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4694946977%_ _%$%g4695046981%_))))))
          (declare (not safe))
          (_%$%g4694847074%_ _%$stx46945%_))))
    (define |gerbil/core/more-sugar[:0:]#do|
      (lambda (_%$stx47079%_)
        (let* ((_%$%g4708347154%_
                (lambda (_%$%g4708447150%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4708447150%_)))
               (_%$%g4708247431%_
                (lambda (_%$%g4708447158%_)
                  (if (gx#stx-pair? _%$%g4708447158%_)
                      (let ((_%$%e4709147161%_
                             (gx#syntax-e _%$%g4708447158%_)))
                        (let ((_%$%hd4709247165%_ (##car _%$%e4709147161%_))
                              (_%$%tl4709347168%_ (##cdr _%$%e4709147161%_)))
                          (if (gx#stx-pair? _%$%tl4709347168%_)
                              (let ((_%$%e4709447171%_
                                     (gx#syntax-e _%$%tl4709347168%_)))
                                (let ((_%$%hd4709547175%_
                                       (##car _%$%e4709447171%_))
                                      (_%$%tl4709647178%_
                                       (##cdr _%$%e4709447171%_)))
                                  (if (gx#stx-pair/null? _%$%hd4709547175%_)
                                      (let ((_g51812_
                                             (gx#syntax-split-splice
                                              _%$%hd4709547175%_
                                              '0)))
                                        (begin
                                          (let ((_g51813_
                                                 (if (##values? _g51812_)
                                                     (##values-length _g51812_)
                                                     1)))
                                            (if (not (##fx= _g51813_ 2))
                                                (error "Context expects 2 values"
                                                       _g51813_)))
                                          (let ((_%$%target4709747181%_
                                                 (##values-ref _g51812_ 0))
                                                (_%$%tl4709947184%_
                                                 (##values-ref _g51812_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4709947184%_)
                                                (letrec ((_%$%loop4710047187%_
                                                          (lambda (_%$%hd4709847191%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%step4710447194%_
                           _%$%init4710547195%_
                           _%$%var4710647196%_)
                    (if (gx#stx-pair? _%$%hd4709847191%_)
                        (let ((_%$%e4710147198%_
                               (gx#syntax-e _%$%hd4709847191%_)))
                          (let ((_%$%lp-hd4710247202%_
                                 (##car _%$%e4710147198%_))
                                (_%$%lp-tl4710347205%_
                                 (##cdr _%$%e4710147198%_)))
                            (if (gx#stx-pair? _%$%lp-hd4710247202%_)
                                (let ((_%$%e4711047208%_
                                       (gx#syntax-e _%$%lp-hd4710247202%_)))
                                  (let ((_%$%hd4711147212%_
                                         (##car _%$%e4711047208%_))
                                        (_%$%tl4711247215%_
                                         (##cdr _%$%e4711047208%_)))
                                    (if (gx#stx-pair? _%$%tl4711247215%_)
                                        (let ((_%$%e4711347218%_
                                               (gx#syntax-e
                                                _%$%tl4711247215%_)))
                                          (let ((_%$%hd4711447222%_
                                                 (##car _%$%e4711347218%_))
                                                (_%$%tl4711547225%_
                                                 (##cdr _%$%e4711347218%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl4711547225%_)
                                                (let ((_g51814_
                                                       (gx#syntax-split-splice
                                                        _%$%tl4711547225%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g51815_
                                                           (if (##values?
                                                                _g51814_)
                                                               (##values-length
                                                                _g51814_)
                                                               1)))
                                                      (if (not (##fx= _g51815_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g51815_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target4711647228%_
                                                           (##values-ref
                                                            _g51814_
                                                            0))
                                                          (_%$%tl4711847231%_
                                                           (##values-ref
                                                            _g51814_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl4711847231%_)
                                                          (letrec ((_%$%loop4711947234%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd4711747238%_ _%$%step4712347241%_)
                              (if (gx#stx-pair? _%$%hd4711747238%_)
                                  (let ((_%$%e4712047243%_
                                         (gx#syntax-e _%$%hd4711747238%_)))
                                    (let ((_%$%lp-hd4712147247%_
                                           (##car _%$%e4712047243%_))
                                          (_%$%lp-tl4712247250%_
                                           (##cdr _%$%e4712047243%_)))
                                      (let ((__tmp51816
                                             (cons _%$%lp-hd4712147247%_
                                                   _%$%step4712347241%_)))
                                        (declare (not safe))
                                        (_%$%loop4711947234%_
                                         _%$%lp-tl4712247250%_
                                         __tmp51816))))
                                  (let ((_%$%step4712447253%_
                                         (reverse _%$%step4712347241%_)))
                                    (let ((__tmp51819
                                           (cons _%$%step4712447253%_
                                                 _%$%step4710447194%_))
                                          (__tmp51818
                                           (cons _%$%hd4711447222%_
                                                 _%$%init4710547195%_))
                                          (__tmp51817
                                           (cons _%$%hd4711147212%_
                                                 _%$%var4710647196%_)))
                                      (declare (not safe))
                                      (_%$%loop4710047187%_
                                       _%$%lp-tl4710347205%_
                                       __tmp51819
                                       __tmp51818
                                       __tmp51817)))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop4711947234%_ _%$%target4711647228%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g4708347154%_ _%$%g4708447158%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4708347154%_
                                                   _%$%g4708447158%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4708347154%_
                                           _%$%g4708447158%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4708347154%_ _%$%g4708447158%_)))))
                        (let ((_%$%step4710747256%_
                               (reverse _%$%step4710447194%_))
                              (_%$%init4710847258%_
                               (reverse _%$%init4710547195%_))
                              (_%$%var4710947259%_
                               (reverse _%$%var4710647196%_)))
                          (if (gx#stx-pair? _%$%tl4709647178%_)
                              (let ((_%$%e4712547261%_
                                     (gx#syntax-e _%$%tl4709647178%_)))
                                (let ((_%$%hd4712647265%_
                                       (##car _%$%e4712547261%_))
                                      (_%$%tl4712747268%_
                                       (##cdr _%$%e4712547261%_)))
                                  (if (gx#stx-pair? _%$%hd4712647265%_)
                                      (let ((_%$%e4712847271%_
                                             (gx#syntax-e _%$%hd4712647265%_)))
                                        (let ((_%$%hd4712947275%_
                                               (##car _%$%e4712847271%_))
                                              (_%$%tl4713047278%_
                                               (##cdr _%$%e4712847271%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4713047278%_)
                                              (let ((_g51820_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4713047278%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51821_
                                                         (if (##values?
                                                              _g51820_)
                                                             (##values-length
                                                              _g51820_)
                                                             1)))
                                                    (if (not (##fx= _g51821_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51821_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4713147281%_
                                                         (##values-ref
                                                          _g51820_
                                                          0))
                                                        (_%$%tl4713347284%_
                                                         (##values-ref
                                                          _g51820_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4713347284%_)
                                                        (letrec ((_%$%loop4713447287%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4713247291%_ _%$%fini4713847294%_)
                            (if (gx#stx-pair? _%$%hd4713247291%_)
                                (let ((_%$%e4713547296%_
                                       (gx#syntax-e _%$%hd4713247291%_)))
                                  (let ((_%$%lp-hd4713647300%_
                                         (##car _%$%e4713547296%_))
                                        (_%$%lp-tl4713747303%_
                                         (##cdr _%$%e4713547296%_)))
                                    (let ((__tmp51822
                                           (cons _%$%lp-hd4713647300%_
                                                 _%$%fini4713847294%_)))
                                      (declare (not safe))
                                      (_%$%loop4713447287%_
                                       _%$%lp-tl4713747303%_
                                       __tmp51822))))
                                (let ((_%$%fini4713947306%_
                                       (reverse _%$%fini4713847294%_)))
                                  (if (gx#stx-pair/null? _%$%tl4712747268%_)
                                      (let ((_g51823_
                                             (gx#syntax-split-splice
                                              _%$%tl4712747268%_
                                              '0)))
                                        (begin
                                          (let ((_g51824_
                                                 (if (##values? _g51823_)
                                                     (##values-length _g51823_)
                                                     1)))
                                            (if (not (##fx= _g51824_ 2))
                                                (error "Context expects 2 values"
                                                       _g51824_)))
                                          (let ((_%$%target4714047309%_
                                                 (##values-ref _g51823_ 0))
                                                (_%$%tl4714247312%_
                                                 (##values-ref _g51823_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4714247312%_)
                                                (letrec ((_%$%loop4714347315%_
                                                          (lambda (_%$%hd4714147319%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4714747322%_)
                    (if (gx#stx-pair? _%$%hd4714147319%_)
                        (let ((_%$%e4714447324%_
                               (gx#syntax-e _%$%hd4714147319%_)))
                          (let ((_%$%lp-hd4714547328%_
                                 (##car _%$%e4714447324%_))
                                (_%$%lp-tl4714647331%_
                                 (##cdr _%$%e4714447324%_)))
                            (let ((__tmp51825
                                   (cons _%$%lp-hd4714547328%_
                                         _%$%body4714747322%_)))
                              (declare (not safe))
                              (_%$%loop4714347315%_
                               _%$%lp-tl4714647331%_
                               __tmp51825))))
                        (let ((_%$%body4714847334%_
                               (reverse _%$%body4714747322%_)))
                          (if (gx#stx-andmap
                               gx#identifier?
                               (foldr (lambda (_%$%g4737647379%_
                                               _%$%g4737747382%_)
                                        (cons _%$%g4737647379%_
                                              _%$%g4737747382%_))
                                      '()
                                      _%$%var4710947259%_))
                              (cons (gx#datum->syntax '#f 'let)
                                    (cons (gx#datum->syntax '#f '$loop)
                                          (cons (begin
                                                  (gx#syntax-check-splice-targets
                                                   _%$%init4710847258%_
                                                   _%$%var4710947259%_)
                                                  (foldr (lambda (_%$%g4738447397%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4738547400%_
                          _%$%g4738647402%_)
                   (cons (cons _%$%g4738547400%_ (cons _%$%g4738447397%_ '()))
                         _%$%g4738647402%_))
                 '()
                 _%$%init4710847258%_
                 _%$%var4710947259%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'if)
                                                            (cons _%$%hd4712947275%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (cons (gx#datum->syntax '#f 'begin)
                                      (cons '#!void
                                            (foldr (lambda (_%$%g4738747405%_
                                                            _%$%g4738847408%_)
                                                     (cons _%$%g4738747405%_
                                                           _%$%g4738847408%_))
                                                   '()
                                                   _%$%fini4713947306%_)))
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons '()
                                                  (foldr (lambda (_%$%g4738947411%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4739047414%_)
                   (cons _%$%g4738947411%_ _%$%g4739047414%_))
                 (cons (cons (gx#datum->syntax '#f '$loop)
                             (begin
                               (gx#syntax-check-splice-targets
                                _%$%step4710747256%_
                                _%$%var4710947259%_)
                               (foldr (lambda (_%$%g4739147417%_
                                               _%$%g4739247420%_
                                               _%$%g4739347422%_)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'begin)
                                                    (cons _%$%g4739247420%_
                                                          (foldr (lambda (_%$%g4739447425%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g4739547428%_)
                           (cons _%$%g4739447425%_ _%$%g4739547428%_))
                         '()
                         _%$%g4739147417%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              _%$%g4739347422%_))
                                      '()
                                      _%$%step4710747256%_
                                      _%$%var4710947259%_)))
                       '())
                 _%$%body4714847334%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%g4708347154%_ _%$%g4708447158%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4714347315%_
                                                     _%$%target4714047309%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4708347154%_
                                                   _%$%g4708447158%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4708347154%_
                                         _%$%g4708447158%_))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4713447287%_ _%$%target4713147281%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4708347154%_ _%$%g4708447158%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4708347154%_
                                                 _%$%g4708447158%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4708347154%_
                                         _%$%g4708447158%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4708347154%_ _%$%g4708447158%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4710047187%_
                                                     _%$%target4709747181%_
                                                     '()
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4708347154%_
                                                   _%$%g4708447158%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4708347154%_
                                         _%$%g4708447158%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4708347154%_ _%$%g4708447158%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4708347154%_ _%$%g4708447158%_))))))
          (declare (not safe))
          (_%$%g4708247431%_ _%$stx47079%_))))
    (define |gerbil/core/more-sugar[:0:]#do-while|
      (lambda (_%$stx47439%_)
        (let* ((_%$%g4744347514%_
                (lambda (_%$%g4744447510%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4744447510%_)))
               (_%$%g4744247791%_
                (lambda (_%$%g4744447518%_)
                  (if (gx#stx-pair? _%$%g4744447518%_)
                      (let ((_%$%e4745147521%_
                             (gx#syntax-e _%$%g4744447518%_)))
                        (let ((_%$%hd4745247525%_ (##car _%$%e4745147521%_))
                              (_%$%tl4745347528%_ (##cdr _%$%e4745147521%_)))
                          (if (gx#stx-pair? _%$%tl4745347528%_)
                              (let ((_%$%e4745447531%_
                                     (gx#syntax-e _%$%tl4745347528%_)))
                                (let ((_%$%hd4745547535%_
                                       (##car _%$%e4745447531%_))
                                      (_%$%tl4745647538%_
                                       (##cdr _%$%e4745447531%_)))
                                  (if (gx#stx-pair/null? _%$%hd4745547535%_)
                                      (let ((_g51826_
                                             (gx#syntax-split-splice
                                              _%$%hd4745547535%_
                                              '0)))
                                        (begin
                                          (let ((_g51827_
                                                 (if (##values? _g51826_)
                                                     (##values-length _g51826_)
                                                     1)))
                                            (if (not (##fx= _g51827_ 2))
                                                (error "Context expects 2 values"
                                                       _g51827_)))
                                          (let ((_%$%target4745747541%_
                                                 (##values-ref _g51826_ 0))
                                                (_%$%tl4745947544%_
                                                 (##values-ref _g51826_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4745947544%_)
                                                (letrec ((_%$%loop4746047547%_
                                                          (lambda (_%$%hd4745847551%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%step4746447554%_
                           _%$%init4746547555%_
                           _%$%var4746647556%_)
                    (if (gx#stx-pair? _%$%hd4745847551%_)
                        (let ((_%$%e4746147558%_
                               (gx#syntax-e _%$%hd4745847551%_)))
                          (let ((_%$%lp-hd4746247562%_
                                 (##car _%$%e4746147558%_))
                                (_%$%lp-tl4746347565%_
                                 (##cdr _%$%e4746147558%_)))
                            (if (gx#stx-pair? _%$%lp-hd4746247562%_)
                                (let ((_%$%e4747047568%_
                                       (gx#syntax-e _%$%lp-hd4746247562%_)))
                                  (let ((_%$%hd4747147572%_
                                         (##car _%$%e4747047568%_))
                                        (_%$%tl4747247575%_
                                         (##cdr _%$%e4747047568%_)))
                                    (if (gx#stx-pair? _%$%tl4747247575%_)
                                        (let ((_%$%e4747347578%_
                                               (gx#syntax-e
                                                _%$%tl4747247575%_)))
                                          (let ((_%$%hd4747447582%_
                                                 (##car _%$%e4747347578%_))
                                                (_%$%tl4747547585%_
                                                 (##cdr _%$%e4747347578%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl4747547585%_)
                                                (let ((_g51828_
                                                       (gx#syntax-split-splice
                                                        _%$%tl4747547585%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g51829_
                                                           (if (##values?
                                                                _g51828_)
                                                               (##values-length
                                                                _g51828_)
                                                               1)))
                                                      (if (not (##fx= _g51829_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g51829_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target4747647588%_
                                                           (##values-ref
                                                            _g51828_
                                                            0))
                                                          (_%$%tl4747847591%_
                                                           (##values-ref
                                                            _g51828_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl4747847591%_)
                                                          (letrec ((_%$%loop4747947594%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd4747747598%_ _%$%step4748347601%_)
                              (if (gx#stx-pair? _%$%hd4747747598%_)
                                  (let ((_%$%e4748047603%_
                                         (gx#syntax-e _%$%hd4747747598%_)))
                                    (let ((_%$%lp-hd4748147607%_
                                           (##car _%$%e4748047603%_))
                                          (_%$%lp-tl4748247610%_
                                           (##cdr _%$%e4748047603%_)))
                                      (let ((__tmp51830
                                             (cons _%$%lp-hd4748147607%_
                                                   _%$%step4748347601%_)))
                                        (declare (not safe))
                                        (_%$%loop4747947594%_
                                         _%$%lp-tl4748247610%_
                                         __tmp51830))))
                                  (let ((_%$%step4748447613%_
                                         (reverse _%$%step4748347601%_)))
                                    (let ((__tmp51833
                                           (cons _%$%step4748447613%_
                                                 _%$%step4746447554%_))
                                          (__tmp51832
                                           (cons _%$%hd4747447582%_
                                                 _%$%init4746547555%_))
                                          (__tmp51831
                                           (cons _%$%hd4747147572%_
                                                 _%$%var4746647556%_)))
                                      (declare (not safe))
                                      (_%$%loop4746047547%_
                                       _%$%lp-tl4746347565%_
                                       __tmp51833
                                       __tmp51832
                                       __tmp51831)))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop4747947594%_ _%$%target4747647588%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g4744347514%_ _%$%g4744447518%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4744347514%_
                                                   _%$%g4744447518%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4744347514%_
                                           _%$%g4744447518%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4744347514%_ _%$%g4744447518%_)))))
                        (let ((_%$%step4746747616%_
                               (reverse _%$%step4746447554%_))
                              (_%$%init4746847618%_
                               (reverse _%$%init4746547555%_))
                              (_%$%var4746947619%_
                               (reverse _%$%var4746647556%_)))
                          (if (gx#stx-pair? _%$%tl4745647538%_)
                              (let ((_%$%e4748547621%_
                                     (gx#syntax-e _%$%tl4745647538%_)))
                                (let ((_%$%hd4748647625%_
                                       (##car _%$%e4748547621%_))
                                      (_%$%tl4748747628%_
                                       (##cdr _%$%e4748547621%_)))
                                  (if (gx#stx-pair? _%$%hd4748647625%_)
                                      (let ((_%$%e4748847631%_
                                             (gx#syntax-e _%$%hd4748647625%_)))
                                        (let ((_%$%hd4748947635%_
                                               (##car _%$%e4748847631%_))
                                              (_%$%tl4749047638%_
                                               (##cdr _%$%e4748847631%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl4749047638%_)
                                              (let ((_g51834_
                                                     (gx#syntax-split-splice
                                                      _%$%tl4749047638%_
                                                      '0)))
                                                (begin
                                                  (let ((_g51835_
                                                         (if (##values?
                                                              _g51834_)
                                                             (##values-length
                                                              _g51834_)
                                                             1)))
                                                    (if (not (##fx= _g51835_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            2))
                (error "Context expects 2 values" _g51835_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%target4749147641%_
                                                         (##values-ref
                                                          _g51834_
                                                          0))
                                                        (_%$%tl4749347644%_
                                                         (##values-ref
                                                          _g51834_
                                                          1)))
                                                    (if (gx#stx-null?
                                                         _%$%tl4749347644%_)
                                                        (letrec ((_%$%loop4749447647%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4749247651%_ _%$%fini4749847654%_)
                            (if (gx#stx-pair? _%$%hd4749247651%_)
                                (let ((_%$%e4749547656%_
                                       (gx#syntax-e _%$%hd4749247651%_)))
                                  (let ((_%$%lp-hd4749647660%_
                                         (##car _%$%e4749547656%_))
                                        (_%$%lp-tl4749747663%_
                                         (##cdr _%$%e4749547656%_)))
                                    (let ((__tmp51836
                                           (cons _%$%lp-hd4749647660%_
                                                 _%$%fini4749847654%_)))
                                      (declare (not safe))
                                      (_%$%loop4749447647%_
                                       _%$%lp-tl4749747663%_
                                       __tmp51836))))
                                (let ((_%$%fini4749947666%_
                                       (reverse _%$%fini4749847654%_)))
                                  (if (gx#stx-pair/null? _%$%tl4748747628%_)
                                      (let ((_g51837_
                                             (gx#syntax-split-splice
                                              _%$%tl4748747628%_
                                              '0)))
                                        (begin
                                          (let ((_g51838_
                                                 (if (##values? _g51837_)
                                                     (##values-length _g51837_)
                                                     1)))
                                            (if (not (##fx= _g51838_ 2))
                                                (error "Context expects 2 values"
                                                       _g51838_)))
                                          (let ((_%$%target4750047669%_
                                                 (##values-ref _g51837_ 0))
                                                (_%$%tl4750247672%_
                                                 (##values-ref _g51837_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4750247672%_)
                                                (letrec ((_%$%loop4750347675%_
                                                          (lambda (_%$%hd4750147679%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4750747682%_)
                    (if (gx#stx-pair? _%$%hd4750147679%_)
                        (let ((_%$%e4750447684%_
                               (gx#syntax-e _%$%hd4750147679%_)))
                          (let ((_%$%lp-hd4750547688%_
                                 (##car _%$%e4750447684%_))
                                (_%$%lp-tl4750647691%_
                                 (##cdr _%$%e4750447684%_)))
                            (let ((__tmp51839
                                   (cons _%$%lp-hd4750547688%_
                                         _%$%body4750747682%_)))
                              (declare (not safe))
                              (_%$%loop4750347675%_
                               _%$%lp-tl4750647691%_
                               __tmp51839))))
                        (let ((_%$%body4750847694%_
                               (reverse _%$%body4750747682%_)))
                          (if (gx#stx-andmap
                               gx#identifier?
                               (foldr (lambda (_%$%g4773647739%_
                                               _%$%g4773747742%_)
                                        (cons _%$%g4773647739%_
                                              _%$%g4773747742%_))
                                      '()
                                      _%$%var4746947619%_))
                              (cons (gx#datum->syntax '#f 'let)
                                    (cons (gx#datum->syntax '#f '$loop)
                                          (cons (begin
                                                  (gx#syntax-check-splice-targets
                                                   _%$%init4746847618%_
                                                   _%$%var4746947619%_)
                                                  (foldr (lambda (_%$%g4774447757%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4774547760%_
                          _%$%g4774647762%_)
                   (cons (cons _%$%g4774547760%_ (cons _%$%g4774447757%_ '()))
                         _%$%g4774647762%_))
                 '()
                 _%$%init4746847618%_
                 _%$%var4746947619%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (foldr (lambda (_%$%g4774747765%_
                                                                _%$%g4774847768%_)
                                                         (cons _%$%g4774747765%_
                                                               _%$%g4774847768%_))
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'if)
                           (cons _%$%hd4748947635%_
                                 (cons (cons (gx#datum->syntax '#f '$loop)
                                             (begin
                                               (gx#syntax-check-splice-targets
                                                _%$%step4746747616%_
                                                _%$%var4746947619%_)
                                               (foldr (lambda (_%$%g4774947771%_
                                                               _%$%g4775047774%_
                                                               _%$%g4775147776%_)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'begin)
                            (cons _%$%g4775047774%_
                                  (foldr (lambda (_%$%g4775247779%_
                                                  _%$%g4775347782%_)
                                           (cons _%$%g4775247779%_
                                                 _%$%g4775347782%_))
                                         '()
                                         _%$%g4774947771%_)))
                      _%$%g4775147776%_))
              '()
              _%$%step4746747616%_
              _%$%var4746947619%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'begin)
                                                   (cons '#!void
                                                         (foldr (lambda (_%$%g4775447785%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g4775547788%_)
                          (cons _%$%g4775447785%_ _%$%g4775547788%_))
                        '()
                        _%$%fini4749947666%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '()))))
                     '())
               _%$%body4750847694%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%g4744347514%_ _%$%g4744447518%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4750347675%_
                                                     _%$%target4750047669%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4744347514%_
                                                   _%$%g4744447518%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4744347514%_
                                         _%$%g4744447518%_))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4749447647%_ _%$%target4749147641%_ '())))
                (let ()
                  (declare (not safe))
                  (_%$%g4744347514%_ _%$%g4744447518%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g4744347514%_
                                                 _%$%g4744447518%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4744347514%_
                                         _%$%g4744447518%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4744347514%_ _%$%g4744447518%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4746047547%_
                                                     _%$%target4745747541%_
                                                     '()
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4744347514%_
                                                   _%$%g4744447518%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4744347514%_
                                         _%$%g4744447518%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4744347514%_ _%$%g4744447518%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4744347514%_ _%$%g4744447518%_))))))
          (declare (not safe))
          (_%$%g4744247791%_ _%$stx47439%_))))
    (define |gerbil/core/more-sugar[:0:]#while|
      (lambda (_%$stx47799%_)
        (let* ((_%$%g4780347827%_
                (lambda (_%$%g4780447823%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4780447823%_)))
               (_%$%g4780247910%_
                (lambda (_%$%g4780447831%_)
                  (if (gx#stx-pair? _%$%g4780447831%_)
                      (let ((_%$%e4780747834%_
                             (gx#syntax-e _%$%g4780447831%_)))
                        (let ((_%$%hd4780847838%_ (##car _%$%e4780747834%_))
                              (_%$%tl4780947841%_ (##cdr _%$%e4780747834%_)))
                          (if (gx#stx-pair? _%$%tl4780947841%_)
                              (let ((_%$%e4781047844%_
                                     (gx#syntax-e _%$%tl4780947841%_)))
                                (let ((_%$%hd4781147848%_
                                       (##car _%$%e4781047844%_))
                                      (_%$%tl4781247851%_
                                       (##cdr _%$%e4781047844%_)))
                                  (if (gx#stx-pair/null? _%$%tl4781247851%_)
                                      (let ((_g51840_
                                             (gx#syntax-split-splice
                                              _%$%tl4781247851%_
                                              '0)))
                                        (begin
                                          (let ((_g51841_
                                                 (if (##values? _g51840_)
                                                     (##values-length _g51840_)
                                                     1)))
                                            (if (not (##fx= _g51841_ 2))
                                                (error "Context expects 2 values"
                                                       _g51841_)))
                                          (let ((_%$%target4781347854%_
                                                 (##values-ref _g51840_ 0))
                                                (_%$%tl4781547857%_
                                                 (##values-ref _g51840_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4781547857%_)
                                                (letrec ((_%$%loop4781647860%_
                                                          (lambda (_%$%hd4781447864%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4782047867%_)
                    (if (gx#stx-pair? _%$%hd4781447864%_)
                        (let ((_%$%e4781747869%_
                               (gx#syntax-e _%$%hd4781447864%_)))
                          (let ((_%$%lp-hd4781847873%_
                                 (##car _%$%e4781747869%_))
                                (_%$%lp-tl4781947876%_
                                 (##cdr _%$%e4781747869%_)))
                            (let ((__tmp51842
                                   (cons _%$%lp-hd4781847873%_
                                         _%$%body4782047867%_)))
                              (declare (not safe))
                              (_%$%loop4781647860%_
                               _%$%lp-tl4781947876%_
                               __tmp51842))))
                        (let ((_%$%body4782147879%_
                               (reverse _%$%body4782047867%_)))
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (gx#datum->syntax '#f 'lp)
                                      (cons '()
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'when)
                                                        (cons _%$%hd4781147848%_
                                                              (foldr (lambda (_%$%g4790147904%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g4790247907%_)
                               (cons _%$%g4790147904%_ _%$%g4790247907%_))
                             (cons (cons (gx#datum->syntax '#f 'lp) '()) '())
                             _%$%body4782147879%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4781647860%_
                                                     _%$%target4781347854%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4780347827%_
                                                   _%$%g4780447831%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4780347827%_
                                         _%$%g4780447831%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4780347827%_ _%$%g4780447831%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4780347827%_ _%$%g4780447831%_))))))
          (declare (not safe))
          (_%$%g4780247910%_ _%$stx47799%_))))
    (define |gerbil/core/more-sugar[:0:]#until|
      (lambda (_%$stx47915%_)
        (let* ((_%$%g4791947943%_
                (lambda (_%$%g4792047939%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4792047939%_)))
               (_%$%g4791848026%_
                (lambda (_%$%g4792047947%_)
                  (if (gx#stx-pair? _%$%g4792047947%_)
                      (let ((_%$%e4792347950%_
                             (gx#syntax-e _%$%g4792047947%_)))
                        (let ((_%$%hd4792447954%_ (##car _%$%e4792347950%_))
                              (_%$%tl4792547957%_ (##cdr _%$%e4792347950%_)))
                          (if (gx#stx-pair? _%$%tl4792547957%_)
                              (let ((_%$%e4792647960%_
                                     (gx#syntax-e _%$%tl4792547957%_)))
                                (let ((_%$%hd4792747964%_
                                       (##car _%$%e4792647960%_))
                                      (_%$%tl4792847967%_
                                       (##cdr _%$%e4792647960%_)))
                                  (if (gx#stx-pair/null? _%$%tl4792847967%_)
                                      (let ((_g51843_
                                             (gx#syntax-split-splice
                                              _%$%tl4792847967%_
                                              '0)))
                                        (begin
                                          (let ((_g51844_
                                                 (if (##values? _g51843_)
                                                     (##values-length _g51843_)
                                                     1)))
                                            (if (not (##fx= _g51844_ 2))
                                                (error "Context expects 2 values"
                                                       _g51844_)))
                                          (let ((_%$%target4792947970%_
                                                 (##values-ref _g51843_ 0))
                                                (_%$%tl4793147973%_
                                                 (##values-ref _g51843_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4793147973%_)
                                                (letrec ((_%$%loop4793247976%_
                                                          (lambda (_%$%hd4793047980%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body4793647983%_)
                    (if (gx#stx-pair? _%$%hd4793047980%_)
                        (let ((_%$%e4793347985%_
                               (gx#syntax-e _%$%hd4793047980%_)))
                          (let ((_%$%lp-hd4793447989%_
                                 (##car _%$%e4793347985%_))
                                (_%$%lp-tl4793547992%_
                                 (##cdr _%$%e4793347985%_)))
                            (let ((__tmp51845
                                   (cons _%$%lp-hd4793447989%_
                                         _%$%body4793647983%_)))
                              (declare (not safe))
                              (_%$%loop4793247976%_
                               _%$%lp-tl4793547992%_
                               __tmp51845))))
                        (let ((_%$%body4793747995%_
                               (reverse _%$%body4793647983%_)))
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (gx#datum->syntax '#f 'lp)
                                      (cons '()
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'unless)
                                                        (cons _%$%hd4792747964%_
                                                              (foldr (lambda (_%$%g4801748020%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g4801848023%_)
                               (cons _%$%g4801748020%_ _%$%g4801848023%_))
                             (cons (cons (gx#datum->syntax '#f 'lp) '()) '())
                             _%$%body4793747995%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4793247976%_
                                                     _%$%target4792947970%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4791947943%_
                                                   _%$%g4792047947%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4791947943%_
                                         _%$%g4792047947%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4791947943%_ _%$%g4792047947%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4791947943%_ _%$%g4792047947%_))))))
          (declare (not safe))
          (_%$%g4791848026%_ _%$stx47915%_))))
    (define |gerbil/core/more-sugar[:0:]#catch|
      (lambda (_%$stx48031%_)
        (let ((_%$%g4803448041%_
               (lambda (_%$%g4803548037%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g4803548037%_))))
          (declare (not safe))
          (_%$%g4803448041%_ _%$stx48031%_))))
    (define |gerbil/core/more-sugar[:0:]#finally|
      (lambda (_%$stx48045%_)
        (let ((_%$%g4804848055%_
               (lambda (_%$%g4804948051%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g4804948051%_))))
          (declare (not safe))
          (_%$%g4804848055%_ _%$stx48045%_))))
    (define |gerbil/core/more-sugar[:0:]#try|
      (lambda (_%stx48059%_)
        (letrec ((_%generate-thunk48062%_
                  (lambda (_%body49381%_)
                    (if (null? _%body49381%_)
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; missing body"
                         _%stx48059%_)
                        (let* ((_%$%g4938449401%_
                                (lambda (_%$%g4938549397%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g4938549397%_)))
                               (_%$%g4938349460%_
                                (lambda (_%$%g4938549405%_)
                                  (if (gx#stx-pair/null? _%$%g4938549405%_)
                                      (let ((_g51846_
                                             (gx#syntax-split-splice
                                              _%$%g4938549405%_
                                              '0)))
                                        (begin
                                          (let ((_g51847_
                                                 (if (##values? _g51846_)
                                                     (##values-length _g51846_)
                                                     1)))
                                            (if (not (##fx= _g51847_ 2))
                                                (error "Context expects 2 values"
                                                       _g51847_)))
                                          (let ((_%$%target4938749408%_
                                                 (##values-ref _g51846_ 0))
                                                (_%$%tl4938949411%_
                                                 (##values-ref _g51846_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4938949411%_)
                                                (letrec ((_%$%loop4939049414%_
                                                          (lambda (_%$%hd4938849418%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%e4939449421%_)
                    (if (gx#stx-pair? _%$%hd4938849418%_)
                        (let ((_%$%e4939149423%_
                               (gx#syntax-e _%$%hd4938849418%_)))
                          (let ((_%$%lp-hd4939249427%_
                                 (##car _%$%e4939149423%_))
                                (_%$%lp-tl4939349430%_
                                 (##cdr _%$%e4939149423%_)))
                            (let ((__tmp51848
                                   (cons _%$%lp-hd4939249427%_
                                         _%$%e4939449421%_)))
                              (declare (not safe))
                              (_%$%loop4939049414%_
                               _%$%lp-tl4939349430%_
                               __tmp51848))))
                        (let ((_%$%e4939549433%_ (reverse _%$%e4939449421%_)))
                          (cons (gx#datum->syntax '#f 'lambda)
                                (cons '()
                                      (foldr (lambda (_%$%g4945149454%_
                                                      _%$%g4945249457%_)
                                               (cons _%$%g4945149454%_
                                                     _%$%g4945249457%_))
                                             '()
                                             _%$%e4939549433%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4939049414%_
                                                     _%$%target4938749408%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4938449401%_
                                                   _%$%g4938549405%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4938449401%_
                                         _%$%g4938549405%_)))))
                               (__tmp51849 (reverse _%body49381%_)))
                          (declare (not safe))
                          (_%$%g4938349460%_ __tmp51849)))))
                 (_%generate-fini48064%_
                  (lambda (_%thunk49264%_ _%fini49266%_)
                    (let* ((_%$%g4926849292%_
                            (lambda (_%$%g4926949288%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g4926949288%_)))
                           (_%$%g4926749377%_
                            (lambda (_%$%g4926949296%_)
                              (if (gx#stx-pair? _%$%g4926949296%_)
                                  (let ((_%$%e4927249299%_
                                         (gx#syntax-e _%$%g4926949296%_)))
                                    (let ((_%$%hd4927349303%_
                                           (##car _%$%e4927249299%_))
                                          (_%$%tl4927449306%_
                                           (##cdr _%$%e4927249299%_)))
                                      (if (gx#stx-pair? _%$%tl4927449306%_)
                                          (let ((_%$%e4927549309%_
                                                 (gx#syntax-e
                                                  _%$%tl4927449306%_)))
                                            (let ((_%$%hd4927649313%_
                                                   (##car _%$%e4927549309%_))
                                                  (_%$%tl4927749316%_
                                                   (##cdr _%$%e4927549309%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%hd4927649313%_)
                                                  (let ((_g51850_
                                                         (gx#syntax-split-splice
                                                          _%$%hd4927649313%_
                                                          '0)))
                                                    (begin
                                                      (let ((_g51851_
                                                             (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _g51850_)
                         (##values-length _g51850_)
                         1)))
                (if (not (##fx= _g51851_ 2))
                    (error "Context expects 2 values" _g51851_)))
              (let ((_%$%target4927849319%_ (##values-ref _g51850_ 0))
                    (_%$%tl4928049322%_ (##values-ref _g51850_ 1)))
                (if (gx#stx-null? _%$%tl4928049322%_)
                    (letrec ((_%$%loop4928149325%_
                              (lambda (_%$%hd4927949329%_ _%$%e4928549332%_)
                                (if (gx#stx-pair? _%$%hd4927949329%_)
                                    (let ((_%$%e4928249334%_
                                           (gx#syntax-e _%$%hd4927949329%_)))
                                      (let ((_%$%lp-hd4928349338%_
                                             (##car _%$%e4928249334%_))
                                            (_%$%lp-tl4928449341%_
                                             (##cdr _%$%e4928249334%_)))
                                        (let ((__tmp51852
                                               (cons _%$%lp-hd4928349338%_
                                                     _%$%e4928549332%_)))
                                          (declare (not safe))
                                          (_%$%loop4928149325%_
                                           _%$%lp-tl4928449341%_
                                           __tmp51852))))
                                    (let ((_%$%e4928649344%_
                                           (reverse _%$%e4928549332%_)))
                                      (if (gx#stx-null? _%$%tl4927749316%_)
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'with-unwind-protect)
                                                (cons _%$%hd4927349303%_
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'lambda)
                          (cons '()
                                (foldr (lambda (_%$%g4936849371%_
                                                _%$%g4936949374%_)
                                         (cons _%$%g4936849371%_
                                               _%$%g4936949374%_))
                                       '()
                                       _%$%e4928649344%_)))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4926849292%_
                                             _%$%g4926949296%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop4928149325%_ _%$%target4927849319%_ '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g4926849292%_ _%$%g4926949296%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g4926849292%_
                                                     _%$%g4926949296%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4926849292%_
                                             _%$%g4926949296%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4926849292%_ _%$%g4926949296%_)))))
                           (__tmp51853 (list _%thunk49264%_ _%fini49266%_)))
                      (declare (not safe))
                      (_%$%g4926749377%_ __tmp51853))))
                 (_%generate-catch48065%_
                  (lambda (_%handlers48679%_ _%thunk48681%_)
                    (let* ((_%$%g4868348691%_
                            (lambda (_%$%g4868448687%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g4868448687%_)))
                           (_%$%g4868249260%_
                            (lambda (_%$%g4868448695%_)
                              (let _%lp48710%_ ((_%rest48713%_
                                                 _%handlers48679%_)
                                                (_%clauses48715%_ '()))
                                (let* ((_%$%rest4871648724%_ _%rest48713%_)
                                       (_%$%else4871848855%_
                                        (lambda ()
                                          (let* ((_%$%g4873648760%_
                                                  (lambda (_%$%g4873748756%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g4873748756%_)))
                                                 (_%$%g4873548851%_
                                                  (lambda (_%$%g4873748764%_)
                                                    (if (gx#stx-pair?
                                                         _%$%g4873748764%_)
                                                        (let ((_%$%e4874048767%_
                                                               (gx#syntax-e
                                                                _%$%g4873748764%_)))
                                                          (let ((_%$%hd4874148771%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4874048767%_))
                        (_%$%tl4874248774%_ (##cdr _%$%e4874048767%_)))
                    (if (gx#stx-pair/null? _%$%hd4874148771%_)
                        (let ((_g51854_
                               (gx#syntax-split-splice _%$%hd4874148771%_ '0)))
                          (begin
                            (let ((_g51855_
                                   (if (##values? _g51854_)
                                       (##values-length _g51854_)
                                       1)))
                              (if (not (##fx= _g51855_ 2))
                                  (error "Context expects 2 values" _g51855_)))
                            (let ((_%$%target4874348777%_
                                   (##values-ref _g51854_ 0))
                                  (_%$%tl4874548780%_
                                   (##values-ref _g51854_ 1)))
                              (if (gx#stx-null? _%$%tl4874548780%_)
                                  (letrec ((_%$%loop4874648783%_
                                            (lambda (_%$%hd4874448787%_
                                                     _%$%clause4875048790%_)
                                              (if (gx#stx-pair?
                                                   _%$%hd4874448787%_)
                                                  (let ((_%$%e4874748792%_
                                                         (gx#syntax-e
                                                          _%$%hd4874448787%_)))
                                                    (let ((_%$%lp-hd4874848796%_
                                                           (##car _%$%e4874748792%_))
                                                          (_%$%lp-tl4874948799%_
                                                           (##cdr _%$%e4874748792%_)))
                                                      (let ((__tmp51856
                                                             (cons _%$%lp-hd4874848796%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause4875048790%_)))
                (declare (not safe))
                (_%$%loop4874648783%_ _%$%lp-tl4874948799%_ __tmp51856))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%clause4875148802%_
                                                         (reverse _%$%clause4875048790%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl4874248774%_)
                                                        (let ((_%$%e4875248805%_
                                                               (gx#syntax-e
                                                                _%$%tl4874248774%_)))
                                                          (let ((_%$%hd4875348809%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4875248805%_))
                        (_%$%tl4875448812%_ (##cdr _%$%e4875248805%_)))
                    (if (gx#stx-null? _%$%tl4875448812%_)
                        (cons (gx#datum->syntax '#f 'with-catch)
                              (cons (cons (gx#datum->syntax '#f 'lambda)
                                          (cons (cons _%$%g4868448695%_ '())
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'cond)
                                                            (foldr (lambda (_%$%g4884248845%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%g4884348848%_)
                             (cons _%$%g4884248845%_ _%$%g4884348848%_))
                           (cons (cons (gx#datum->syntax '#f 'else)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'raise)
                                                   (cons _%$%g4868448695%_
                                                         '()))
                                             '()))
                                 '())
                           _%$%clause4875148802%_))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (cons _%$%hd4875348809%_ '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g4873648760%_ _%$%g4873748764%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g4873648760%_ _%$%g4873748764%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop4874648783%_
                                       _%$%target4874348777%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g4873648760%_ _%$%g4873748764%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4873648760%_ _%$%g4873748764%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g4873648760%_ _%$%g4873748764%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp51857
                                                  (list _%clauses48715%_
                                                        _%thunk48681%_)))
                                            (declare (not safe))
                                            (_%$%g4873548851%_ __tmp51857))))
                                       (_%$%K4872049244%_
                                        (lambda (_%rest48859%_ _%hd48861%_)
                                          (let* ((_%__stx5139951401%_
                                                  _%hd48861%_)
                                                 (_%$%g4886648936%_
                                                  (lambda ()
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%__stx5139951401%_))))
                                            (let ((_%__kont5140251403%_
                                                   (lambda (_%$%g4886849223%_
                                                            _%$%g4886949225%_)
                                                     (let ((__tmp51858
                                                            (cons (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                             '#f
                                             '?)
                                            (cons _%$%g4886949225%_ '()))
                                      (cons _%$%g4868448695%_ '()))
                                (cons (gx#datum->syntax '#f '=>)
                                      (cons _%$%g4886849223%_ '())))
                          _%clauses48715%_)))
               (declare (not safe))
               (_%lp48710%_ _%rest48859%_ __tmp51858))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont5140451405%_
                                                   (lambda (_%$%g4887949155%_
                                                            _%$%g4888049157%_
                                                            _%$%g4888149158%_)
                                                     (let ((__tmp51859
                                                            (cons (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                             '#f
                                             '?)
                                            (cons _%$%g4888149158%_ '()))
                                      (cons _%$%g4868448695%_ '()))
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (cons _%$%g4888049157%_
                                                              (cons _%$%g4868448695%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g4917749180%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4917849183%_)
                   (cons _%$%g4917749180%_ _%$%g4917849183%_))
                 '()
                 _%$%g4887949155%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))
                          _%clauses48715%_)))
               (declare (not safe))
               (_%lp48710%_ _%rest48859%_ __tmp51859))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont5140851409%_
                                                   (lambda (_%$%g4890049063%_
                                                            _%$%g4890149065%_)
                                                     (let ((__tmp51860
                                                            (cons (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (cons _%$%g4890149065%_
                                                              (cons _%$%g4868448695%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g4908149084%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g4908249087%_)
                   (cons _%$%g4908149084%_ _%$%g4908249087%_))
                 '()
                 _%$%g4890049063%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))
                          _%clauses48715%_)))
               (declare (not safe))
               (_%lp48710%_ _%rest48859%_ __tmp51860))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont5141251413%_
                                                   (lambda (_%$%g4891748981%_
                                                            _%$%g4891848983%_)
                                                     (let ((__tmp51861
                                                            (cons (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (cons (gx#datum->syntax '#f 'begin)
                                            (foldr (lambda (_%$%g4899949002%_
                                                            _%$%g4900049005%_)
                                                     (cons _%$%g4899949002%_
                                                           _%$%g4900049005%_))
                                                   '()
                                                   _%$%g4891748981%_))
                                      '()))
                          _%clauses48715%_)))
               (declare (not safe))
               (_%lp48710%_ _%rest48859%_ __tmp51861)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%__match5150451505%_
                                                      (lambda (_%$%e4891948943%_
                                                               _%$%hd4892048947%_
                                                               _%$%tl4892148950%_
                                                               _%__splice5141451415%_
                                                               _%$%target4892248953%_
                                                               _%$%tl4892448956%_)
                                                        (letrec ((_%$%loop4892548959%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4892348963%_ _%$%body4892948966%_)
                            (if (gx#stx-pair? _%$%hd4892348963%_)
                                (let ((_%$%e4892648968%_
                                       (gx#syntax-e _%$%hd4892348963%_)))
                                  (let ((_%$%lp-tl4892848975%_
                                         (##cdr _%$%e4892648968%_))
                                        (_%$%lp-hd4892748972%_
                                         (##car _%$%e4892648968%_)))
                                    (let ((__tmp51862
                                           (cons _%$%lp-hd4892748972%_
                                                 _%$%body4892948966%_)))
                                      (declare (not safe))
                                      (_%$%loop4892548959%_
                                       _%$%lp-tl4892848975%_
                                       __tmp51862))))
                                (let ((_%$%body4893048978%_
                                       (reverse _%$%body4892948966%_)))
                                  (let ((_%$%g4891748981%_
                                         _%$%body4893048978%_)
                                        (_%$%g4891848983%_ _%$%hd4892048947%_))
                                    (if (gx#underscore? _%$%g4891848983%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont5141251413%_
                                           _%$%g4891748981%_
                                           _%$%g4891848983%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4886648936%_)))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4892548959%_ _%$%target4892248953%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5149651497%_
                                                      (lambda (_%$%e4891948943%_
                                                               _%$%hd4892048947%_
                                                               _%$%tl4892148950%_)
                                                        (if (gx#stx-pair/null?
                                                             _%$%tl4892148950%_)
                                                            (let ((_%__splice5141451415%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-split-splice->vector
                            _%$%tl4892148950%_
                            '0)))
                      (let ((_%$%tl4892448956%_
                             (##vector-ref _%__splice5141451415%_ '1))
                            (_%$%target4892248953%_
                             (##vector-ref _%__splice5141451415%_ '0)))
                        (if (gx#stx-null? _%$%tl4892448956%_)
                            (let ()
                              (declare (not safe))
                              (_%__match5150451505%_
                               _%$%e4891948943%_
                               _%$%hd4892048947%_
                               _%$%tl4892148950%_
                               _%__splice5141451415%_
                               _%$%target4892248953%_
                               _%$%tl4892448956%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g4886648936%_)))))
                    (let () (declare (not safe)) (_%$%g4886648936%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5149051491%_
                                                      (lambda (_%$%e4890249015%_
                                                               _%$%hd4890349019%_
                                                               _%$%tl4890449022%_
                                                               _%$%e4890549025%_
                                                               _%$%hd4890649029%_
                                                               _%$%tl4890749032%_
                                                               _%__splice5141051411%_
                                                               _%$%target4890849035%_
                                                               _%$%tl4891049038%_)
                                                        (letrec ((_%$%loop4891149041%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4890949045%_ _%$%body4891549048%_)
                            (if (gx#stx-pair? _%$%hd4890949045%_)
                                (let ((_%$%e4891249050%_
                                       (gx#syntax-e _%$%hd4890949045%_)))
                                  (let ((_%$%lp-tl4891449057%_
                                         (##cdr _%$%e4891249050%_))
                                        (_%$%lp-hd4891349054%_
                                         (##car _%$%e4891249050%_)))
                                    (let ((__tmp51863
                                           (cons _%$%lp-hd4891349054%_
                                                 _%$%body4891549048%_)))
                                      (declare (not safe))
                                      (_%$%loop4891149041%_
                                       _%$%lp-tl4891449057%_
                                       __tmp51863))))
                                (let ((_%$%body4891649060%_
                                       (reverse _%$%body4891549048%_)))
                                  (let ((_%$%g4890049063%_
                                         _%$%body4891649060%_)
                                        (_%$%g4890149065%_ _%$%hd4890649029%_))
                                    (if (gx#identifier? _%$%g4890149065%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont5140851409%_
                                           _%$%g4890049063%_
                                           _%$%g4890149065%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match5150451505%_
                                           _%$%e4890249015%_
                                           _%$%hd4890349019%_
                                           _%$%tl4890449022%_
                                           _%__splice5141051411%_
                                           _%$%target4890849035%_
                                           _%$%tl4891049038%_)))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4891149041%_ _%$%target4890849035%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5148051481%_
                                                      (lambda (_%$%e4890249015%_
                                                               _%$%hd4890349019%_
                                                               _%$%tl4890449022%_
                                                               _%$%e4890549025%_
                                                               _%$%hd4890649029%_
                                                               _%$%tl4890749032%_)
                                                        (if (gx#stx-null?
                                                             _%$%tl4890749032%_)
                                                            (if (gx#stx-pair/null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl4890449022%_)
                        (let ((_%__splice5141051411%_
                               (gx#syntax-split-splice->vector
                                _%$%tl4890449022%_
                                '0)))
                          (let ((_%$%tl4891049038%_
                                 (##vector-ref _%__splice5141051411%_ '1))
                                (_%$%target4890849035%_
                                 (##vector-ref _%__splice5141051411%_ '0)))
                            (if (gx#stx-null? _%$%tl4891049038%_)
                                (let ()
                                  (declare (not safe))
                                  (_%__match5149051491%_
                                   _%$%e4890249015%_
                                   _%$%hd4890349019%_
                                   _%$%tl4890449022%_
                                   _%$%e4890549025%_
                                   _%$%hd4890649029%_
                                   _%$%tl4890749032%_
                                   _%__splice5141051411%_
                                   _%$%target4890849035%_
                                   _%$%tl4891049038%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4886648936%_)))))
                        (let () (declare (not safe)) (_%$%g4886648936%_)))
                    (let ()
                      (declare (not safe))
                      (_%__match5149651497%_
                       _%$%e4890249015%_
                       _%$%hd4890349019%_
                       _%$%tl4890449022%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5146851469%_
                                                      (lambda (_%$%e4888249097%_
                                                               _%$%hd4888349101%_
                                                               _%$%tl4888449104%_
                                                               _%$%e4888549107%_
                                                               _%$%hd4888649111%_
                                                               _%$%tl4888749114%_
                                                               _%$%e4888849117%_
                                                               _%$%hd4888949121%_
                                                               _%$%tl4889049124%_
                                                               _%__splice5140651407%_
                                                               _%$%target4889149127%_
                                                               _%$%tl4889349130%_)
                                                        (letrec ((_%$%loop4889449133%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%hd4889249137%_ _%$%body4889849140%_)
                            (if (gx#stx-pair? _%$%hd4889249137%_)
                                (let ((_%$%e4889549142%_
                                       (gx#syntax-e _%$%hd4889249137%_)))
                                  (let ((_%$%lp-tl4889749149%_
                                         (##cdr _%$%e4889549142%_))
                                        (_%$%lp-hd4889649146%_
                                         (##car _%$%e4889549142%_)))
                                    (let ((__tmp51864
                                           (cons _%$%lp-hd4889649146%_
                                                 _%$%body4889849140%_)))
                                      (declare (not safe))
                                      (_%$%loop4889449133%_
                                       _%$%lp-tl4889749149%_
                                       __tmp51864))))
                                (let ((_%$%body4889949152%_
                                       (reverse _%$%body4889849140%_)))
                                  (let ((_%$%g4887949155%_
                                         _%$%body4889949152%_)
                                        (_%$%g4888049157%_ _%$%hd4888949121%_)
                                        (_%$%g4888149158%_ _%$%hd4888649111%_))
                                    (if (gx#identifier? _%$%g4888049157%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont5140451405%_
                                           _%$%g4887949155%_
                                           _%$%g4888049157%_
                                           _%$%g4888149158%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match5150451505%_
                                           _%$%e4888249097%_
                                           _%$%hd4888349101%_
                                           _%$%tl4888449104%_
                                           _%__splice5140651407%_
                                           _%$%target4889149127%_
                                           _%$%tl4889349130%_)))))))))
                  (let ()
                    (declare (not safe))
                    (_%$%loop4889449133%_ _%$%target4889149127%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match5144651447%_
                                                      (lambda (_%$%e4888249097%_
                                                               _%$%hd4888349101%_
                                                               _%$%tl4888449104%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd4888349101%_)
                                                            (let ((_%$%e4888549107%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd4888349101%_)))
                      (let ((_%$%tl4888749114%_ (##cdr _%$%e4888549107%_))
                            (_%$%hd4888649111%_ (##car _%$%e4888549107%_)))
                        (if (gx#stx-pair? _%$%tl4888749114%_)
                            (let ((_%$%e4888849117%_
                                   (gx#syntax-e _%$%tl4888749114%_)))
                              (let ((_%$%tl4889049124%_
                                     (##cdr _%$%e4888849117%_))
                                    (_%$%hd4888949121%_
                                     (##car _%$%e4888849117%_)))
                                (if (gx#stx-null? _%$%tl4889049124%_)
                                    (if (gx#stx-pair/null? _%$%tl4888449104%_)
                                        (let ((_%__splice5140651407%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl4888449104%_
                                                '0)))
                                          (let ((_%$%tl4889349130%_
                                                 (##vector-ref
                                                  _%__splice5140651407%_
                                                  '1))
                                                (_%$%target4889149127%_
                                                 (##vector-ref
                                                  _%__splice5140651407%_
                                                  '0)))
                                            (if (gx#stx-null?
                                                 _%$%tl4889349130%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__match5146851469%_
                                                   _%$%e4888249097%_
                                                   _%$%hd4888349101%_
                                                   _%$%tl4888449104%_
                                                   _%$%e4888549107%_
                                                   _%$%hd4888649111%_
                                                   _%$%tl4888749114%_
                                                   _%$%e4888849117%_
                                                   _%$%hd4888949121%_
                                                   _%$%tl4889049124%_
                                                   _%__splice5140651407%_
                                                   _%$%target4889149127%_
                                                   _%$%tl4889349130%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4886648936%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4886648936%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5149651497%_
                                       _%$%e4888249097%_
                                       _%$%hd4888349101%_
                                       _%$%tl4888449104%_)))))
                            (let ()
                              (declare (not safe))
                              (_%__match5148051481%_
                               _%$%e4888249097%_
                               _%$%hd4888349101%_
                               _%$%tl4888449104%_
                               _%$%e4888549107%_
                               _%$%hd4888649111%_
                               _%$%tl4888749114%_)))))
                    (let ()
                      (declare (not safe))
                      (_%__match5149651497%_
                       _%$%e4888249097%_
                       _%$%hd4888349101%_
                       _%$%tl4888449104%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (gx#stx-pair?
                                                     _%__stx5139951401%_)
                                                    (let ((_%$%e4887049193%_
                                                           (gx#syntax-e
                                                            _%__stx5139951401%_)))
                                                      (let ((_%$%tl4887249200%_
                                                             (##cdr _%$%e4887049193%_))
                                                            (_%$%hd4887149197%_
                                                             (##car _%$%e4887049193%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl4887249200%_)
                                                            (let ((_%$%e4887349203%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl4887249200%_)))
                      (let ((_%$%tl4887549210%_ (##cdr _%$%e4887349203%_))
                            (_%$%hd4887449207%_ (##car _%$%e4887349203%_)))
                        (if (gx#identifier? _%$%hd4887449207%_)
                            (if (gx#free-identifier=?
                                 |gerbil/core/more-sugar[1]#_g51865_|
                                 _%$%hd4887449207%_)
                                (if (gx#stx-pair? _%$%tl4887549210%_)
                                    (let ((_%$%e4887649213%_
                                           (gx#syntax-e _%$%tl4887549210%_)))
                                      (let ((_%$%tl4887849220%_
                                             (##cdr _%$%e4887649213%_))
                                            (_%$%hd4887749217%_
                                             (##car _%$%e4887649213%_)))
                                        (if (gx#stx-null? _%$%tl4887849220%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont5140251403%_
                                               _%$%hd4887749217%_
                                               _%$%hd4887149197%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%__match5144651447%_
                                               _%$%e4887049193%_
                                               _%$%hd4887149197%_
                                               _%$%tl4887249200%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5144651447%_
                                       _%$%e4887049193%_
                                       _%$%hd4887149197%_
                                       _%$%tl4887249200%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%__match5144651447%_
                                   _%$%e4887049193%_
                                   _%$%hd4887149197%_
                                   _%$%tl4887249200%_)))
                            (let ()
                              (declare (not safe))
                              (_%__match5144651447%_
                               _%$%e4887049193%_
                               _%$%hd4887149197%_
                               _%$%tl4887249200%_)))))
                    (let ()
                      (declare (not safe))
                      (_%__match5144651447%_
                       _%$%e4887049193%_
                       _%$%hd4887149197%_
                       _%$%tl4887249200%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g4886648936%_)))))))))
                                  (if (pair? _%$%rest4871648724%_)
                                      (let ((_%$%hd4872149248%_
                                             (##car _%$%rest4871648724%_))
                                            (_%$%tl4872249251%_
                                             (##cdr _%$%rest4871648724%_)))
                                        (let* ((_%hd49254%_ _%$%hd4872149248%_)
                                               (_%rest49257%_
                                                _%$%tl4872249251%_))
                                          (declare (not safe))
                                          (_%$%K4872049244%_
                                           _%rest49257%_
                                           _%hd49254%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else4871848855%_)))))))
                           (__tmp51866 (gx#genident)))
                      (declare (not safe))
                      (_%$%g4868249260%_ __tmp51866)))))
          (let* ((_%$%g4806748087%_
                  (lambda (_%$%g4806848083%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g4806848083%_)))
                 (_%$%g4806648675%_
                  (lambda (_%$%g4806848091%_)
                    (if (gx#stx-pair? _%$%g4806848091%_)
                        (let ((_%$%e4807048094%_
                               (gx#syntax-e _%$%g4806848091%_)))
                          (let ((_%$%hd4807148098%_ (##car _%$%e4807048094%_))
                                (_%$%tl4807248101%_ (##cdr _%$%e4807048094%_)))
                            (if (gx#stx-pair/null? _%$%tl4807248101%_)
                                (let ((_g51867_
                                       (gx#syntax-split-splice
                                        _%$%tl4807248101%_
                                        '0)))
                                  (begin
                                    (let ((_g51868_
                                           (if (##values? _g51867_)
                                               (##values-length _g51867_)
                                               1)))
                                      (if (not (##fx= _g51868_ 2))
                                          (error "Context expects 2 values"
                                                 _g51868_)))
                                    (let ((_%$%target4807348104%_
                                           (##values-ref _g51867_ 0))
                                          (_%$%tl4807548107%_
                                           (##values-ref _g51867_ 1)))
                                      (if (gx#stx-null? _%$%tl4807548107%_)
                                          (letrec ((_%$%loop4807648110%_
                                                    (lambda (_%$%hd4807448114%_
                                                             _%$%e4808048117%_)
                                                      (if (gx#stx-pair?
                                                           _%$%hd4807448114%_)
                                                          (let ((_%$%e4807748119%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%hd4807448114%_)))
                    (let ((_%$%lp-hd4807848123%_ (##car _%$%e4807748119%_))
                          (_%$%lp-tl4807948126%_ (##cdr _%$%e4807748119%_)))
                      (let ((__tmp51869
                             (cons _%$%lp-hd4807848123%_ _%$%e4808048117%_)))
                        (declare (not safe))
                        (_%$%loop4807648110%_
                         _%$%lp-tl4807948126%_
                         __tmp51869))))
                  (let ((_%$%e4808148129%_ (reverse _%$%e4808048117%_)))
                    (let _%lp48149%_ ((_%rest48152%_
                                       (foldr (lambda (_%$%g4866648669%_
                                                       _%$%g4866748672%_)
                                                (cons _%$%g4866648669%_
                                                      _%$%g4866748672%_))
                                              '()
                                              _%$%e4808148129%_))
                                      (_%body48154%_ '()))
                      (let* ((_%__stx5162551627%_ _%rest48152%_)
                             (_%$%g4815748169%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx5162551627%_))))
                        (let ((_%__kont5162851629%_
                               (lambda (_%$%g4815948197%_ _%$%g4816048199%_)
                                 (let* ((_%__stx5157351575%_ _%$%g4816048199%_)
                                        (_%$%g4821648249%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx5157351575%_))))
                                   (let ((_%__kont5157651577%_
                                          (lambda (_%$%g4821848636%_)
                                            (if (gx#stx-null?
                                                 _%$%g4815948197%_)
                                                (let ((__tmp51871
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%generate-thunk48062%_
                                                          _%body48154%_)))
                                                      (__tmp51870
                                                       (foldr (lambda (_%$%g4865048653%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g4865148656%_)
                        (cons _%$%g4865048653%_ _%$%g4865148656%_))
                      '()
                      _%$%g4821848636%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%generate-fini48064%_
                                                   __tmp51871
                                                   __tmp51870))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Misplaced finally clause"
                                                 _%stx48059%_))))
                                         (_%__kont5158051581%_
                                          (lambda (_%$%g4823148305%_)
                                            (let _%lp48322%_ ((_%rest48325%_
                                                               _%$%g4815948197%_)
                                                              (_%handlers48327%_
                                                               (cons (foldr (lambda (_%$%g4858248585%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                             _%$%g4858348588%_)
                                      (cons _%$%g4858248585%_
                                            _%$%g4858348588%_))
                                    '()
                                    _%$%g4823148305%_)
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%__stx5150751509%_
                                                      _%rest48325%_)
                                                     (_%$%g4833148371%_
                                                      (lambda ()
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%__stx5150751509%_))))
                                                (let ((_%__kont5151051511%_
                                                       (lambda (_%$%g4833348552%_
                                                                _%$%g4833448554%_)
                                                         (let ((__tmp51872
                                                                (cons (foldr (lambda (_%$%g4857048573%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              _%$%g4857148576%_)
                                       (cons _%$%g4857048573%_
                                             _%$%g4857148576%_))
                                     '()
                                     _%$%g4833448554%_)
                              _%handlers48327%_)))
                   (declare (not safe))
                   (_%lp48322%_ _%$%g4833348552%_ __tmp51872))))
              (_%__kont5151451515%_
               (lambda (_%$%g4835048437%_)
                 (let* ((_%$%g4845848466%_
                         (lambda (_%$%g4845948462%_)
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%$%g4845948462%_)))
                        (_%$%g4845748493%_
                         (lambda (_%$%g4845948470%_)
                           (let ((__tmp51874
                                  (cons (gx#datum->syntax '#f 'lambda)
                                        (cons '()
                                              (cons _%$%g4845948470%_ '()))))
                                 (__tmp51873
                                  (foldr (lambda (_%$%g4848448487%_
                                                  _%$%g4848548490%_)
                                           (cons _%$%g4848448487%_
                                                 _%$%g4848548490%_))
                                         '()
                                         _%$%g4835048437%_)))
                             (declare (not safe))
                             (_%generate-fini48064%_ __tmp51874 __tmp51873))))
                        (__tmp51875
                         (let ((__tmp51876
                                (let ()
                                  (declare (not safe))
                                  (_%generate-thunk48062%_ _%body48154%_))))
                           (declare (not safe))
                           (_%generate-catch48065%_
                            _%handlers48327%_
                            __tmp51876))))
                   (declare (not safe))
                   (_%$%g4845748493%_ __tmp51875))))
              (_%__kont5151851519%_
               (lambda ()
                 (let ((__tmp51877
                        (let ()
                          (declare (not safe))
                          (_%generate-thunk48062%_ _%body48154%_))))
                   (declare (not safe))
                   (_%generate-catch48065%_ _%handlers48327%_ __tmp51877)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%$%g4833048382%_
                                                          (lambda ()
                                                            (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%__stx5150751509%_)
                        (let () (declare (not safe)) (_%__kont5151851519%_))
                        (let () (declare (not safe)) (_%$%g4833148371%_)))))
                 (_%__match5156851569%_
                  (lambda (_%$%e4835148389%_
                           _%$%hd4835248393%_
                           _%$%tl4835348396%_
                           _%$%e4835448399%_
                           _%$%hd4835548403%_
                           _%$%tl4835648406%_
                           _%__splice5151651517%_
                           _%$%target4835748409%_
                           _%$%tl4835948412%_)
                    (letrec ((_%$%loop4836048415%_
                              (lambda (_%$%hd4835848419%_ _%$%fini4836448422%_)
                                (if (gx#stx-pair? _%$%hd4835848419%_)
                                    (let ((_%$%e4836148424%_
                                           (gx#syntax-e _%$%hd4835848419%_)))
                                      (let ((_%$%lp-tl4836348431%_
                                             (##cdr _%$%e4836148424%_))
                                            (_%$%lp-hd4836248428%_
                                             (##car _%$%e4836148424%_)))
                                        (let ((__tmp51878
                                               (cons _%$%lp-hd4836248428%_
                                                     _%$%fini4836448422%_)))
                                          (declare (not safe))
                                          (_%$%loop4836048415%_
                                           _%$%lp-tl4836348431%_
                                           __tmp51878))))
                                    (let ((_%$%fini4836548434%_
                                           (reverse _%$%fini4836448422%_)))
                                      (if (gx#stx-null? _%$%tl4835348396%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont5151451515%_
                                             _%$%fini4836548434%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4833148371%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop4836048415%_ _%$%target4835748409%_ '())))))
                 (_%__match5155851559%_
                  (lambda (_%$%e4835148389%_
                           _%$%hd4835248393%_
                           _%$%tl4835348396%_
                           _%$%e4835448399%_
                           _%$%hd4835548403%_
                           _%$%tl4835648406%_)
                    (if (gx#free-identifier=?
                         |gerbil/core/more-sugar[1]#_g51879_|
                         _%$%hd4835548403%_)
                        (if (gx#stx-pair/null? _%$%tl4835648406%_)
                            (let ((_%__splice5151651517%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl4835648406%_
                                    '0)))
                              (let ((_%$%tl4835948412%_
                                     (##vector-ref _%__splice5151651517%_ '1))
                                    (_%$%target4835748409%_
                                     (##vector-ref _%__splice5151651517%_ '0)))
                                (if (gx#stx-null? _%$%tl4835948412%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5156851569%_
                                       _%$%e4835148389%_
                                       _%$%hd4835248393%_
                                       _%$%tl4835348396%_
                                       _%$%e4835448399%_
                                       _%$%hd4835548403%_
                                       _%$%tl4835648406%_
                                       _%__splice5151651517%_
                                       _%$%target4835748409%_
                                       _%$%tl4835948412%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g4833148371%_)))))
                            (let () (declare (not safe)) (_%$%g4833148371%_)))
                        (let () (declare (not safe)) (_%$%g4833148371%_)))))
                 (_%__match5154451545%_
                  (lambda (_%$%e4833548504%_
                           _%$%hd4833648508%_
                           _%$%tl4833748511%_
                           _%$%e4833848514%_
                           _%$%hd4833948518%_
                           _%$%tl4834048521%_
                           _%__splice5151251513%_
                           _%$%target4834148524%_
                           _%$%tl4834348527%_)
                    (letrec ((_%$%loop4834448530%_
                              (lambda (_%$%hd4834248534%_
                                       _%$%handler4834848537%_)
                                (if (gx#stx-pair? _%$%hd4834248534%_)
                                    (let ((_%$%e4834548539%_
                                           (gx#syntax-e _%$%hd4834248534%_)))
                                      (let ((_%$%lp-tl4834748546%_
                                             (##cdr _%$%e4834548539%_))
                                            (_%$%lp-hd4834648543%_
                                             (##car _%$%e4834548539%_)))
                                        (let ((__tmp51880
                                               (cons _%$%lp-hd4834648543%_
                                                     _%$%handler4834848537%_)))
                                          (declare (not safe))
                                          (_%$%loop4834448530%_
                                           _%$%lp-tl4834748546%_
                                           __tmp51880))))
                                    (let ((_%$%handler4834948549%_
                                           (reverse _%$%handler4834848537%_)))
                                      (declare (not safe))
                                      (_%__kont5151051511%_
                                       _%$%tl4833748511%_
                                       _%$%handler4834948549%_))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop4834448530%_ _%$%target4834148524%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (gx#stx-pair?
                                                         _%__stx5150751509%_)
                                                        (let ((_%$%e4833548504%_
                                                               (gx#syntax-e
                                                                _%__stx5150751509%_)))
                                                          (let ((_%$%tl4833748511%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e4833548504%_))
                        (_%$%hd4833648508%_ (##car _%$%e4833548504%_)))
                    (if (gx#stx-pair? _%$%hd4833648508%_)
                        (let ((_%$%e4833848514%_
                               (gx#syntax-e _%$%hd4833648508%_)))
                          (let ((_%$%tl4834048521%_ (##cdr _%$%e4833848514%_))
                                (_%$%hd4833948518%_ (##car _%$%e4833848514%_)))
                            (if (gx#identifier? _%$%hd4833948518%_)
                                (if (gx#free-identifier=?
                                     |gerbil/core/more-sugar[1]#_g51881_|
                                     _%$%hd4833948518%_)
                                    (if (gx#stx-pair/null? _%$%tl4834048521%_)
                                        (let ((_%__splice5151251513%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl4834048521%_
                                                '0)))
                                          (let ((_%$%tl4834348527%_
                                                 (##vector-ref
                                                  _%__splice5151251513%_
                                                  '1))
                                                (_%$%target4834148524%_
                                                 (##vector-ref
                                                  _%__splice5151251513%_
                                                  '0)))
                                            (if (gx#stx-null?
                                                 _%$%tl4834348527%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__match5154451545%_
                                                   _%$%e4833548504%_
                                                   _%$%hd4833648508%_
                                                   _%$%tl4833748511%_
                                                   _%$%e4833848514%_
                                                   _%$%hd4833948518%_
                                                   _%$%tl4834048521%_
                                                   _%__splice5151251513%_
                                                   _%$%target4834148524%_
                                                   _%$%tl4834348527%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4833148371%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4833148371%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__match5155851559%_
                                       _%$%e4833548504%_
                                       _%$%hd4833648508%_
                                       _%$%tl4833748511%_
                                       _%$%e4833848514%_
                                       _%$%hd4833948518%_
                                       _%$%tl4834048521%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4833148371%_)))))
                        (let () (declare (not safe)) (_%$%g4833148371%_)))))
                (let () (declare (not safe)) (_%$%g4833048382%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (_%__kont5158451585%_
                                          (lambda ()
                                            (let ((__tmp51882
                                                   (cons _%$%g4816048199%_
                                                         _%body48154%_)))
                                              (declare (not safe))
                                              (_%lp48149%_
                                               _%$%g4815948197%_
                                               __tmp51882)))))
                                     (let* ((_%__match5162251623%_
                                             (lambda (_%$%e4823248267%_
                                                      _%$%hd4823348271%_
                                                      _%$%tl4823448274%_
                                                      _%__splice5158251583%_
                                                      _%$%target4823548277%_
                                                      _%$%tl4823748280%_)
                                               (letrec ((_%$%loop4823848283%_
                                                         (lambda (_%$%hd4823648287%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%handler4824248290%_)
                   (if (gx#stx-pair? _%$%hd4823648287%_)
                       (let ((_%$%e4823948292%_
                              (gx#syntax-e _%$%hd4823648287%_)))
                         (let ((_%$%lp-tl4824148299%_
                                (##cdr _%$%e4823948292%_))
                               (_%$%lp-hd4824048296%_
                                (##car _%$%e4823948292%_)))
                           (let ((__tmp51883
                                  (cons _%$%lp-hd4824048296%_
                                        _%$%handler4824248290%_)))
                             (declare (not safe))
                             (_%$%loop4823848283%_
                              _%$%lp-tl4824148299%_
                              __tmp51883))))
                       (let ((_%$%handler4824348302%_
                              (reverse _%$%handler4824248290%_)))
                         (declare (not safe))
                         (_%__kont5158051581%_ _%$%handler4824348302%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop4823848283%_
                                                    _%$%target4823548277%_
                                                    '())))))
                                            (_%__match5161251613%_
                                             (lambda (_%$%e4823248267%_
                                                      _%$%hd4823348271%_
                                                      _%$%tl4823448274%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/more-sugar[1]#_g51884_|
                                                    _%$%hd4823348271%_)
                                                   (if (gx#stx-pair/null?
                                                        _%$%tl4823448274%_)
                                                       (let ((_%__splice5158251583%_
                                                              (gx#syntax-split-splice->vector
                                                               _%$%tl4823448274%_
                                                               '0)))
                                                         (let ((_%$%tl4823748280%_
                                                                (##vector-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%__splice5158251583%_
                         '1))
                       (_%$%target4823548277%_
                        (##vector-ref _%__splice5158251583%_ '0)))
                   (if (gx#stx-null? _%$%tl4823748280%_)
                       (let ()
                         (declare (not safe))
                         (_%__match5162251623%_
                          _%$%e4823248267%_
                          _%$%hd4823348271%_
                          _%$%tl4823448274%_
                          _%__splice5158251583%_
                          _%$%target4823548277%_
                          _%$%tl4823748280%_))
                       (let () (declare (not safe)) (_%__kont5158451585%_)))))
               (let () (declare (not safe)) (_%__kont5158451585%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5158451585%_)))))
                                            (_%__match5160451605%_
                                             (lambda (_%$%e4821948598%_
                                                      _%$%hd4822048602%_
                                                      _%$%tl4822148605%_
                                                      _%__splice5157851579%_
                                                      _%$%target4822248608%_
                                                      _%$%tl4822448611%_)
                                               (letrec ((_%$%loop4822548614%_
                                                         (lambda (_%$%hd4822348618%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%fini4822948621%_)
                   (if (gx#stx-pair? _%$%hd4822348618%_)
                       (let ((_%$%e4822648623%_
                              (gx#syntax-e _%$%hd4822348618%_)))
                         (let ((_%$%lp-tl4822848630%_
                                (##cdr _%$%e4822648623%_))
                               (_%$%lp-hd4822748627%_
                                (##car _%$%e4822648623%_)))
                           (let ((__tmp51885
                                  (cons _%$%lp-hd4822748627%_
                                        _%$%fini4822948621%_)))
                             (declare (not safe))
                             (_%$%loop4822548614%_
                              _%$%lp-tl4822848630%_
                              __tmp51885))))
                       (let ((_%$%fini4823048633%_
                              (reverse _%$%fini4822948621%_)))
                         (declare (not safe))
                         (_%__kont5157651577%_ _%$%fini4823048633%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop4822548614%_
                                                    _%$%target4822248608%_
                                                    '()))))))
                                       (if (gx#stx-pair? _%__stx5157351575%_)
                                           (let ((_%$%e4821948598%_
                                                  (gx#syntax-e
                                                   _%__stx5157351575%_)))
                                             (let ((_%$%tl4822148605%_
                                                    (##cdr _%$%e4821948598%_))
                                                   (_%$%hd4822048602%_
                                                    (##car _%$%e4821948598%_)))
                                               (if (gx#identifier?
                                                    _%$%hd4822048602%_)
                                                   (if (gx#free-identifier=?
                                                        |gerbil/core/more-sugar[1]#_g51886_|
                                                        _%$%hd4822048602%_)
                                                       (if (gx#stx-pair/null?
                                                            _%$%tl4822148605%_)
                                                           (let ((_%__splice5157851579%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-split-splice->vector
                           _%$%tl4822148605%_
                           '0)))
                     (let ((_%$%tl4822448611%_
                            (##vector-ref _%__splice5157851579%_ '1))
                           (_%$%target4822248608%_
                            (##vector-ref _%__splice5157851579%_ '0)))
                       (if (gx#stx-null? _%$%tl4822448611%_)
                           (let ()
                             (declare (not safe))
                             (_%__match5160451605%_
                              _%$%e4821948598%_
                              _%$%hd4822048602%_
                              _%$%tl4822148605%_
                              _%__splice5157851579%_
                              _%$%target4822248608%_
                              _%$%tl4822448611%_))
                           (let ()
                             (declare (not safe))
                             (_%__kont5158451585%_)))))
                   (let () (declare (not safe)) (_%__kont5158451585%_)))
               (let ()
                 (declare (not safe))
                 (_%__match5161251613%_
                  _%$%e4821948598%_
                  _%$%hd4822048602%_
                  _%$%tl4822148605%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5158451585%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%__kont5158451585%_))))))))
                              (_%__kont5163051631%_
                               (lambda ()
                                 (cons 'begin (reverse _%body48154%_)))))
                          (let ((_%$%g4815648180%_
                                 (lambda ()
                                   (if (gx#stx-null? _%__stx5162551627%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%__kont5163051631%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g4815748169%_))))))
                            (if (gx#stx-pair? _%__stx5162551627%_)
                                (let ((_%$%e4816148187%_
                                       (gx#syntax-e _%__stx5162551627%_)))
                                  (let ((_%$%tl4816348194%_
                                         (##cdr _%$%e4816148187%_))
                                        (_%$%hd4816248191%_
                                         (##car _%$%e4816148187%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont5162851629%_
                                       _%$%tl4816348194%_
                                       _%$%hd4816248191%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4815648180%_))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop4807648110%_
                                               _%$%target4807348104%_
                                               '())))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g4806748087%_
                                             _%$%g4806848091%_))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4806748087%_ _%$%g4806848091%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4806748087%_ _%$%g4806848091%_))))))
            (declare (not safe))
            (_%$%g4806648675%_ _%stx48059%_)))))
    (define |gerbil/core/more-sugar[:0:]#spawn!|
      (lambda (_%$stx49475%_)
        (let* ((_%$%g4947949503%_
                (lambda (_%$%g4948049499%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4948049499%_)))
               (_%$%g4947849586%_
                (lambda (_%$%g4948049507%_)
                  (if (gx#stx-pair? _%$%g4948049507%_)
                      (let ((_%$%e4948349510%_
                             (gx#syntax-e _%$%g4948049507%_)))
                        (let ((_%$%hd4948449514%_ (##car _%$%e4948349510%_))
                              (_%$%tl4948549517%_ (##cdr _%$%e4948349510%_)))
                          (if (gx#stx-pair? _%$%tl4948549517%_)
                              (let ((_%$%e4948649520%_
                                     (gx#syntax-e _%$%tl4948549517%_)))
                                (let ((_%$%hd4948749524%_
                                       (##car _%$%e4948649520%_))
                                      (_%$%tl4948849527%_
                                       (##cdr _%$%e4948649520%_)))
                                  (if (gx#stx-pair/null? _%$%tl4948849527%_)
                                      (let ((_g51887_
                                             (gx#syntax-split-splice
                                              _%$%tl4948849527%_
                                              '0)))
                                        (begin
                                          (let ((_g51888_
                                                 (if (##values? _g51887_)
                                                     (##values-length _g51887_)
                                                     1)))
                                            (if (not (##fx= _g51888_ 2))
                                                (error "Context expects 2 values"
                                                       _g51888_)))
                                          (let ((_%$%target4948949530%_
                                                 (##values-ref _g51887_ 0))
                                                (_%$%tl4949149533%_
                                                 (##values-ref _g51887_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl4949149533%_)
                                                (letrec ((_%$%loop4949249536%_
                                                          (lambda (_%$%hd4949049540%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%rest4949649543%_)
                    (if (gx#stx-pair? _%$%hd4949049540%_)
                        (let ((_%$%e4949349545%_
                               (gx#syntax-e _%$%hd4949049540%_)))
                          (let ((_%$%lp-hd4949449549%_
                                 (##car _%$%e4949349545%_))
                                (_%$%lp-tl4949549552%_
                                 (##cdr _%$%e4949349545%_)))
                            (let ((__tmp51889
                                   (cons _%$%lp-hd4949449549%_
                                         _%$%rest4949649543%_)))
                              (declare (not safe))
                              (_%$%loop4949249536%_
                               _%$%lp-tl4949549552%_
                               __tmp51889))))
                        (let ((_%$%rest4949749555%_
                               (reverse _%$%rest4949649543%_)))
                          (cons (gx#datum->syntax '#f 'spawn)
                                (cons (cons (gx#datum->syntax '#f 'lambda)
                                            (cons '()
                                                  (cons _%$%hd4948749524%_
                                                        (foldr (lambda (_%$%g4957749580%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g4957849583%_)
                         (cons _%$%g4957749580%_ _%$%g4957849583%_))
                       '()
                       _%$%rest4949749555%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop4949249536%_
                                                     _%$%target4948949530%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4947949503%_
                                                   _%$%g4948049507%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4947949503%_
                                         _%$%g4948049507%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4947949503%_ _%$%g4948049507%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4947949503%_ _%$%g4948049507%_))))))
          (declare (not safe))
          (_%$%g4947849586%_ _%$stx49475%_))))
    (define |gerbil/core/more-sugar[:0:]#hash|
      (lambda (_%$stx49591%_)
        (let* ((_%$%g4959549624%_
                (lambda (_%$%g4959649620%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4959649620%_)))
               (_%$%g4959449720%_
                (lambda (_%$%g4959649628%_)
                  (if (gx#stx-pair? _%$%g4959649628%_)
                      (let ((_%$%e4959949631%_
                             (gx#syntax-e _%$%g4959649628%_)))
                        (let ((_%$%hd4960049635%_ (##car _%$%e4959949631%_))
                              (_%$%tl4960149638%_ (##cdr _%$%e4959949631%_)))
                          (if (gx#stx-pair/null? _%$%tl4960149638%_)
                              (let ((_g51890_
                                     (gx#syntax-split-splice
                                      _%$%tl4960149638%_
                                      '0)))
                                (begin
                                  (let ((_g51891_
                                         (if (##values? _g51890_)
                                             (##values-length _g51890_)
                                             1)))
                                    (if (not (##fx= _g51891_ 2))
                                        (error "Context expects 2 values"
                                               _g51891_)))
                                  (let ((_%$%target4960249641%_
                                         (##values-ref _g51890_ 0))
                                        (_%$%tl4960449644%_
                                         (##values-ref _g51890_ 1)))
                                    (if (gx#stx-null? _%$%tl4960449644%_)
                                        (letrec ((_%$%loop4960549647%_
                                                  (lambda (_%$%hd4960349651%_
                                                           _%$%val4960949654%_
                                                           _%$%key4961049655%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd4960349651%_)
                                                        (let ((_%$%e4960649657%_
                                                               (gx#syntax-e
                                                                _%$%hd4960349651%_)))
                                                          (let ((_%$%lp-hd4960749661%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4960649657%_))
                        (_%$%lp-tl4960849664%_ (##cdr _%$%e4960649657%_)))
                    (if (gx#stx-pair? _%$%lp-hd4960749661%_)
                        (let ((_%$%e4961349667%_
                               (gx#syntax-e _%$%lp-hd4960749661%_)))
                          (let ((_%$%hd4961449671%_ (##car _%$%e4961349667%_))
                                (_%$%tl4961549674%_ (##cdr _%$%e4961349667%_)))
                            (if (gx#stx-pair? _%$%tl4961549674%_)
                                (let ((_%$%e4961649677%_
                                       (gx#syntax-e _%$%tl4961549674%_)))
                                  (let ((_%$%hd4961749681%_
                                         (##car _%$%e4961649677%_))
                                        (_%$%tl4961849684%_
                                         (##cdr _%$%e4961649677%_)))
                                    (if (gx#stx-null? _%$%tl4961849684%_)
                                        (let ((__tmp51893
                                               (cons _%$%hd4961749681%_
                                                     _%$%val4960949654%_))
                                              (__tmp51892
                                               (cons _%$%hd4961449671%_
                                                     _%$%key4961049655%_)))
                                          (declare (not safe))
                                          (_%$%loop4960549647%_
                                           _%$%lp-tl4960849664%_
                                           __tmp51893
                                           __tmp51892))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4959549624%_
                                           _%$%g4959649628%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4959549624%_ _%$%g4959649628%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4959549624%_ _%$%g4959649628%_)))))
                (let ((_%$%val4961149687%_ (reverse _%$%val4960949654%_))
                      (_%$%key4961249689%_ (reverse _%$%key4961049655%_)))
                  (cons (gx#datum->syntax '#f '~hash-table)
                        (cons (gx#datum->syntax '#f 'make-hash-table)
                              (begin
                                (gx#syntax-check-splice-targets
                                 _%$%val4961149687%_
                                 _%$%key4961249689%_)
                                (foldr (lambda (_%$%g4970849712%_
                                                _%$%g4970949715%_
                                                _%$%g4971049717%_)
                                         (cons (cons _%$%g4970949715%_
                                                     (cons _%$%g4970849712%_
                                                           '()))
                                               _%$%g4971049717%_))
                                       '()
                                       _%$%val4961149687%_
                                       _%$%key4961249689%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop4960549647%_
                                             _%$%target4960249641%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4959549624%_
                                           _%$%g4959649628%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4959549624%_ _%$%g4959649628%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4959549624%_ _%$%g4959649628%_))))))
          (declare (not safe))
          (_%$%g4959449720%_ _%$stx49591%_))))
    (define |gerbil/core/more-sugar[:0:]#hash-eq|
      (lambda (_%$stx49725%_)
        (let* ((_%$%g4972949758%_
                (lambda (_%$%g4973049754%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4973049754%_)))
               (_%$%g4972849854%_
                (lambda (_%$%g4973049762%_)
                  (if (gx#stx-pair? _%$%g4973049762%_)
                      (let ((_%$%e4973349765%_
                             (gx#syntax-e _%$%g4973049762%_)))
                        (let ((_%$%hd4973449769%_ (##car _%$%e4973349765%_))
                              (_%$%tl4973549772%_ (##cdr _%$%e4973349765%_)))
                          (if (gx#stx-pair/null? _%$%tl4973549772%_)
                              (let ((_g51894_
                                     (gx#syntax-split-splice
                                      _%$%tl4973549772%_
                                      '0)))
                                (begin
                                  (let ((_g51895_
                                         (if (##values? _g51894_)
                                             (##values-length _g51894_)
                                             1)))
                                    (if (not (##fx= _g51895_ 2))
                                        (error "Context expects 2 values"
                                               _g51895_)))
                                  (let ((_%$%target4973649775%_
                                         (##values-ref _g51894_ 0))
                                        (_%$%tl4973849778%_
                                         (##values-ref _g51894_ 1)))
                                    (if (gx#stx-null? _%$%tl4973849778%_)
                                        (letrec ((_%$%loop4973949781%_
                                                  (lambda (_%$%hd4973749785%_
                                                           _%$%val4974349788%_
                                                           _%$%key4974449789%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd4973749785%_)
                                                        (let ((_%$%e4974049791%_
                                                               (gx#syntax-e
                                                                _%$%hd4973749785%_)))
                                                          (let ((_%$%lp-hd4974149795%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4974049791%_))
                        (_%$%lp-tl4974249798%_ (##cdr _%$%e4974049791%_)))
                    (if (gx#stx-pair? _%$%lp-hd4974149795%_)
                        (let ((_%$%e4974749801%_
                               (gx#syntax-e _%$%lp-hd4974149795%_)))
                          (let ((_%$%hd4974849805%_ (##car _%$%e4974749801%_))
                                (_%$%tl4974949808%_ (##cdr _%$%e4974749801%_)))
                            (if (gx#stx-pair? _%$%tl4974949808%_)
                                (let ((_%$%e4975049811%_
                                       (gx#syntax-e _%$%tl4974949808%_)))
                                  (let ((_%$%hd4975149815%_
                                         (##car _%$%e4975049811%_))
                                        (_%$%tl4975249818%_
                                         (##cdr _%$%e4975049811%_)))
                                    (if (gx#stx-null? _%$%tl4975249818%_)
                                        (let ((__tmp51897
                                               (cons _%$%hd4975149815%_
                                                     _%$%val4974349788%_))
                                              (__tmp51896
                                               (cons _%$%hd4974849805%_
                                                     _%$%key4974449789%_)))
                                          (declare (not safe))
                                          (_%$%loop4973949781%_
                                           _%$%lp-tl4974249798%_
                                           __tmp51897
                                           __tmp51896))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4972949758%_
                                           _%$%g4973049762%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4972949758%_ _%$%g4973049762%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4972949758%_ _%$%g4973049762%_)))))
                (let ((_%$%val4974549821%_ (reverse _%$%val4974349788%_))
                      (_%$%key4974649823%_ (reverse _%$%key4974449789%_)))
                  (cons (gx#datum->syntax '#f '~hash-table)
                        (cons (gx#datum->syntax '#f 'make-hash-table-eq)
                              (begin
                                (gx#syntax-check-splice-targets
                                 _%$%val4974549821%_
                                 _%$%key4974649823%_)
                                (foldr (lambda (_%$%g4984249846%_
                                                _%$%g4984349849%_
                                                _%$%g4984449851%_)
                                         (cons (cons _%$%g4984349849%_
                                                     (cons _%$%g4984249846%_
                                                           '()))
                                               _%$%g4984449851%_))
                                       '()
                                       _%$%val4974549821%_
                                       _%$%key4974649823%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop4973949781%_
                                             _%$%target4973649775%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4972949758%_
                                           _%$%g4973049762%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4972949758%_ _%$%g4973049762%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4972949758%_ _%$%g4973049762%_))))))
          (declare (not safe))
          (_%$%g4972849854%_ _%$stx49725%_))))
    (define |gerbil/core/more-sugar[:0:]#hash-eqv|
      (lambda (_%$stx49859%_)
        (let* ((_%$%g4986349892%_
                (lambda (_%$%g4986449888%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4986449888%_)))
               (_%$%g4986249988%_
                (lambda (_%$%g4986449896%_)
                  (if (gx#stx-pair? _%$%g4986449896%_)
                      (let ((_%$%e4986749899%_
                             (gx#syntax-e _%$%g4986449896%_)))
                        (let ((_%$%hd4986849903%_ (##car _%$%e4986749899%_))
                              (_%$%tl4986949906%_ (##cdr _%$%e4986749899%_)))
                          (if (gx#stx-pair/null? _%$%tl4986949906%_)
                              (let ((_g51898_
                                     (gx#syntax-split-splice
                                      _%$%tl4986949906%_
                                      '0)))
                                (begin
                                  (let ((_g51899_
                                         (if (##values? _g51898_)
                                             (##values-length _g51898_)
                                             1)))
                                    (if (not (##fx= _g51899_ 2))
                                        (error "Context expects 2 values"
                                               _g51899_)))
                                  (let ((_%$%target4987049909%_
                                         (##values-ref _g51898_ 0))
                                        (_%$%tl4987249912%_
                                         (##values-ref _g51898_ 1)))
                                    (if (gx#stx-null? _%$%tl4987249912%_)
                                        (letrec ((_%$%loop4987349915%_
                                                  (lambda (_%$%hd4987149919%_
                                                           _%$%val4987749922%_
                                                           _%$%key4987849923%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd4987149919%_)
                                                        (let ((_%$%e4987449925%_
                                                               (gx#syntax-e
                                                                _%$%hd4987149919%_)))
                                                          (let ((_%$%lp-hd4987549929%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e4987449925%_))
                        (_%$%lp-tl4987649932%_ (##cdr _%$%e4987449925%_)))
                    (if (gx#stx-pair? _%$%lp-hd4987549929%_)
                        (let ((_%$%e4988149935%_
                               (gx#syntax-e _%$%lp-hd4987549929%_)))
                          (let ((_%$%hd4988249939%_ (##car _%$%e4988149935%_))
                                (_%$%tl4988349942%_ (##cdr _%$%e4988149935%_)))
                            (if (gx#stx-pair? _%$%tl4988349942%_)
                                (let ((_%$%e4988449945%_
                                       (gx#syntax-e _%$%tl4988349942%_)))
                                  (let ((_%$%hd4988549949%_
                                         (##car _%$%e4988449945%_))
                                        (_%$%tl4988649952%_
                                         (##cdr _%$%e4988449945%_)))
                                    (if (gx#stx-null? _%$%tl4988649952%_)
                                        (let ((__tmp51901
                                               (cons _%$%hd4988549949%_
                                                     _%$%val4987749922%_))
                                              (__tmp51900
                                               (cons _%$%hd4988249939%_
                                                     _%$%key4987849923%_)))
                                          (declare (not safe))
                                          (_%$%loop4987349915%_
                                           _%$%lp-tl4987649932%_
                                           __tmp51901
                                           __tmp51900))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4986349892%_
                                           _%$%g4986449896%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g4986349892%_ _%$%g4986449896%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g4986349892%_ _%$%g4986449896%_)))))
                (let ((_%$%val4987949955%_ (reverse _%$%val4987749922%_))
                      (_%$%key4988049957%_ (reverse _%$%key4987849923%_)))
                  (cons (gx#datum->syntax '#f '~hash-table)
                        (cons (gx#datum->syntax '#f 'make-hash-table-eqv)
                              (begin
                                (gx#syntax-check-splice-targets
                                 _%$%val4987949955%_
                                 _%$%key4988049957%_)
                                (foldr (lambda (_%$%g4997649980%_
                                                _%$%g4997749983%_
                                                _%$%g4997849985%_)
                                         (cons (cons _%$%g4997749983%_
                                                     (cons _%$%g4997649980%_
                                                           '()))
                                               _%$%g4997849985%_))
                                       '()
                                       _%$%val4987949955%_
                                       _%$%key4988049957%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop4987349915%_
                                             _%$%target4987049909%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g4986349892%_
                                           _%$%g4986449896%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4986349892%_ _%$%g4986449896%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4986349892%_ _%$%g4986449896%_))))))
          (declare (not safe))
          (_%$%g4986249988%_ _%$stx49859%_))))
    (define |gerbil/core/more-sugar[:0:]#~hash-table|
      (lambda (_%stx49993%_)
        (let* ((_%$%g4999650020%_
                (lambda (_%$%g4999750016%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g4999750016%_)))
               (_%$%g4999550261%_
                (lambda (_%$%g4999750024%_)
                  (if (gx#stx-pair? _%$%g4999750024%_)
                      (let ((_%$%e5000050027%_
                             (gx#syntax-e _%$%g4999750024%_)))
                        (let ((_%$%hd5000150031%_ (##car _%$%e5000050027%_))
                              (_%$%tl5000250034%_ (##cdr _%$%e5000050027%_)))
                          (if (gx#stx-pair? _%$%tl5000250034%_)
                              (let ((_%$%e5000350037%_
                                     (gx#syntax-e _%$%tl5000250034%_)))
                                (let ((_%$%hd5000450041%_
                                       (##car _%$%e5000350037%_))
                                      (_%$%tl5000550044%_
                                       (##cdr _%$%e5000350037%_)))
                                  (if (gx#stx-pair/null? _%$%tl5000550044%_)
                                      (let ((_g51902_
                                             (gx#syntax-split-splice
                                              _%$%tl5000550044%_
                                              '0)))
                                        (begin
                                          (let ((_g51903_
                                                 (if (##values? _g51902_)
                                                     (##values-length _g51902_)
                                                     1)))
                                            (if (not (##fx= _g51903_ 2))
                                                (error "Context expects 2 values"
                                                       _g51903_)))
                                          (let ((_%$%target5000650047%_
                                                 (##values-ref _g51902_ 0))
                                                (_%$%tl5000850050%_
                                                 (##values-ref _g51902_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl5000850050%_)
                                                (letrec ((_%$%loop5000950053%_
                                                          (lambda (_%$%hd5000750057%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%entry5001350060%_)
                    (if (gx#stx-pair? _%$%hd5000750057%_)
                        (let ((_%$%e5001050062%_
                               (gx#syntax-e _%$%hd5000750057%_)))
                          (let ((_%$%lp-hd5001150066%_
                                 (##car _%$%e5001050062%_))
                                (_%$%lp-tl5001250069%_
                                 (##cdr _%$%e5001050062%_)))
                            (let ((__tmp51904
                                   (cons _%$%lp-hd5001150066%_
                                         _%$%entry5001350060%_)))
                              (declare (not safe))
                              (_%$%loop5000950053%_
                               _%$%lp-tl5001250069%_
                               __tmp51904))))
                        (let* ((_%$%entry5001450072%_
                                (reverse _%$%entry5001350060%_))
                               (_%$%g5009550103%_
                                (lambda (_%$%g5009650099%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g5009650099%_)))
                               (_%$%g5009450249%_
                                (lambda (_%$%g5009650107%_)
                                  (let* ((_%$%g5012250148%_
                                          (lambda (_%$%g5012350144%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g5012350144%_)))
                                         (_%$%g5012150237%_
                                          (lambda (_%$%g5012350152%_)
                                            (if (gx#stx-pair/null?
                                                 _%$%g5012350152%_)
                                                (let ((_g51905_
                                                       (gx#syntax-split-splice
                                                        _%$%g5012350152%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g51906_
                                                           (if (##values?
                                                                _g51905_)
                                                               (##values-length
                                                                _g51905_)
                                                               1)))
                                                      (if (not (##fx= _g51906_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g51906_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target5012650155%_
                                                           (##values-ref
                                                            _g51905_
                                                            0))
                                                          (_%$%tl5012850158%_
                                                           (##values-ref
                                                            _g51905_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl5012850158%_)
                                                          (letrec ((_%$%loop5012950161%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd5012750165%_
                                     _%$%val5013350168%_
                                     _%$%key5013450169%_)
                              (if (gx#stx-pair? _%$%hd5012750165%_)
                                  (let ((_%$%e5013050171%_
                                         (gx#syntax-e _%$%hd5012750165%_)))
                                    (let ((_%$%lp-hd5013150175%_
                                           (##car _%$%e5013050171%_))
                                          (_%$%lp-tl5013250178%_
                                           (##cdr _%$%e5013050171%_)))
                                      (if (gx#stx-pair? _%$%lp-hd5013150175%_)
                                          (let ((_%$%e5013750181%_
                                                 (gx#syntax-e
                                                  _%$%lp-hd5013150175%_)))
                                            (let ((_%$%hd5013850185%_
                                                   (##car _%$%e5013750181%_))
                                                  (_%$%tl5013950188%_
                                                   (##cdr _%$%e5013750181%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl5013950188%_)
                                                  (let ((_%$%e5014050191%_
                                                         (gx#syntax-e
                                                          _%$%tl5013950188%_)))
                                                    (let ((_%$%hd5014150195%_
                                                           (##car _%$%e5014050191%_))
                                                          (_%$%tl5014250198%_
                                                           (##cdr _%$%e5014050191%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl5014250198%_)
                                                          (let ((__tmp51908
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%hd5014150195%_ _%$%val5013350168%_))
                        (__tmp51907
                         (cons _%$%hd5013850185%_ _%$%key5013450169%_)))
                    (declare (not safe))
                    (_%$%loop5012950161%_
                     _%$%lp-tl5013250178%_
                     __tmp51908
                     __tmp51907))
                  (let ()
                    (declare (not safe))
                    (_%$%g5012250148%_ _%$%g5012350152%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g5012250148%_
                                                     _%$%g5012350152%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g5012250148%_
                                             _%$%g5012350152%_)))))
                                  (let ((_%$%val5013550201%_
                                         (reverse _%$%val5013350168%_))
                                        (_%$%key5013650203%_
                                         (reverse _%$%key5013450169%_)))
                                    (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'ht)
                                                      (cons (cons _%$%hd5000450041%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons 'size: (cons _%$%g5009650107%_ '())))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (begin
                                                  (gx#syntax-check-splice-targets
                                                   _%$%val5013550201%_
                                                   _%$%key5013650203%_)
                                                  (foldr (lambda (_%$%g5022550229%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g5022650232%_
                          _%$%g5022750234%_)
                   (cons (cons (gx#datum->syntax '#f 'hash-put!)
                               (cons (gx#datum->syntax '#f 'ht)
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'quasiquote)
                                                 (cons _%$%g5022650232%_ '()))
                                           (cons _%$%g5022550229%_ '()))))
                         _%$%g5022750234%_))
                 (cons (gx#datum->syntax '#f 'ht) '())
                 _%$%val5013550201%_
                 _%$%key5013650203%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    (let ()
                      (declare (not safe))
                      (_%$%loop5012950161%_ _%$%target5012650155%_ '() '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g5012250148%_ _%$%g5012350152%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g5012250148%_
                                                   _%$%g5012350152%_)))))
                                         (__tmp51909
                                          (foldr (lambda (_%$%g5024050243%_
                                                          _%$%g5024150246%_)
                                                   (cons _%$%g5024050243%_
                                                         _%$%g5024150246%_))
                                                 '()
                                                 _%$%entry5001450072%_)))
                                    (declare (not safe))
                                    (_%$%g5012150237%_ __tmp51909))))
                               (__tmp51910
                                (gx#stx-length
                                 (foldr (lambda (_%$%g5025250255%_
                                                 _%$%g5025350258%_)
                                          (cons _%$%g5025250255%_
                                                _%$%g5025350258%_))
                                        '()
                                        _%$%entry5001450072%_))))
                          (declare (not safe))
                          (_%$%g5009450249%_ __tmp51910))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop5000950053%_
                                                     _%$%target5000650047%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g4999650020%_
                                                   _%$%g4999750024%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g4999650020%_
                                         _%$%g4999750024%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g4999650020%_ _%$%g4999750024%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g4999650020%_ _%$%g4999750024%_))))))
          (declare (not safe))
          (_%$%g4999550261%_ _%stx49993%_))))
    (define |gerbil/core/more-sugar[:0:]#@bytes|
      (lambda (_%stx50267%_)
        (let* ((_%$%g5027050284%_
                (lambda (_%$%g5027150280%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5027150280%_)))
               (_%$%g5026950356%_
                (lambda (_%$%g5027150288%_)
                  (if (gx#stx-pair? _%$%g5027150288%_)
                      (let ((_%$%e5027350291%_
                             (gx#syntax-e _%$%g5027150288%_)))
                        (let ((_%$%hd5027450295%_ (##car _%$%e5027350291%_))
                              (_%$%tl5027550298%_ (##cdr _%$%e5027350291%_)))
                          (if (gx#stx-pair? _%$%tl5027550298%_)
                              (let ((_%$%e5027650301%_
                                     (gx#syntax-e _%$%tl5027550298%_)))
                                (let ((_%$%hd5027750305%_
                                       (##car _%$%e5027650301%_))
                                      (_%$%tl5027850308%_
                                       (##cdr _%$%e5027650301%_)))
                                  (if (gx#stx-null? _%$%tl5027850308%_)
                                      (if (gx#stx-string? _%$%hd5027750305%_)
                                          (let* ((_%$%g5032550333%_
                                                  (lambda (_%$%g5032650329%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g5032650329%_)))
                                                 (_%$%g5032450352%_
                                                  (lambda (_%$%g5032650337%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%g5032650337%_
                                                                '()))))
                                                 (__tmp51911
                                                  (string->bytes
                                                   (gx#stx-e
                                                    _%$%hd5027750305%_))))
                                            (declare (not safe))
                                            (_%$%g5032450352%_ __tmp51911))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g5027050284%_
                                             _%$%g5027150288%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5027050284%_
                                         _%$%g5027150288%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5027050284%_ _%$%g5027150288%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5027050284%_ _%$%g5027150288%_))))))
          (declare (not safe))
          (_%$%g5026950356%_ _%stx50267%_))))
    (define |gerbil/core/more-sugar[:0:]#@eval|
      (lambda (_%stx50360%_)
        (let* ((_%$%g5036350377%_
                (lambda (_%$%g5036450373%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5036450373%_)))
               (_%$%g5036250449%_
                (lambda (_%$%g5036450381%_)
                  (if (gx#stx-pair? _%$%g5036450381%_)
                      (let ((_%$%e5036650384%_
                             (gx#syntax-e _%$%g5036450381%_)))
                        (let ((_%$%hd5036750388%_ (##car _%$%e5036650384%_))
                              (_%$%tl5036850391%_ (##cdr _%$%e5036650384%_)))
                          (if (gx#stx-pair? _%$%tl5036850391%_)
                              (let ((_%$%e5036950394%_
                                     (gx#syntax-e _%$%tl5036850391%_)))
                                (let ((_%$%hd5037050398%_
                                       (##car _%$%e5036950394%_))
                                      (_%$%tl5037150401%_
                                       (##cdr _%$%e5036950394%_)))
                                  (if (gx#stx-null? _%$%tl5037150401%_)
                                      (let* ((_%$%g5041850426%_
                                              (lambda (_%$%g5041950422%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g5041950422%_)))
                                             (_%$%g5041750445%_
                                              (lambda (_%$%g5041950430%_)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'quote)
                                                      (cons _%$%g5041950430%_
                                                            '()))))
                                             (__tmp51912
                                              (gx#eval-syntax+1
                                               _%$%hd5037050398%_)))
                                        (declare (not safe))
                                        (_%$%g5041750445%_ __tmp51912))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5036350377%_
                                         _%$%g5036450381%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5036350377%_ _%$%g5036450381%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5036350377%_ _%$%g5036450381%_))))))
          (declare (not safe))
          (_%$%g5036250449%_ _%stx50360%_))))
    (define |gerbil/core/more-sugar[:0:]#include-js|
      (lambda (_%stx50453%_)
        (let* ((_%$%g5045650470%_
                (lambda (_%$%g5045750466%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5045750466%_)))
               (_%$%g5045550561%_
                (lambda (_%$%g5045750474%_)
                  (if (gx#stx-pair? _%$%g5045750474%_)
                      (let ((_%$%e5045950477%_
                             (gx#syntax-e _%$%g5045750474%_)))
                        (let ((_%$%hd5046050481%_ (##car _%$%e5045950477%_))
                              (_%$%tl5046150484%_ (##cdr _%$%e5045950477%_)))
                          (if (gx#stx-pair? _%$%tl5046150484%_)
                              (let ((_%$%e5046250487%_
                                     (gx#syntax-e _%$%tl5046150484%_)))
                                (let ((_%$%hd5046350491%_
                                       (##car _%$%e5046250487%_))
                                      (_%$%tl5046450494%_
                                       (##cdr _%$%e5046250487%_)))
                                  (if (gx#stx-null? _%$%tl5046450494%_)
                                      (if (gx#stx-string? _%$%hd5046350491%_)
                                          (if (eq? (gx#current-compilation-target)
                                                   'js)
                                              (let* ((_%file50511%_
                                                      (gx#core-resolve-path
                                                       _%$%hd5046350491%_
                                                       (gx#stx-source
                                                        _%stx50453%_)))
                                                     (_%text50514%_
                                                      (read-file-string
                                                       _%file50511%_))
                                                     (_%text50517%_
                                                      (string-join
                                                       (string-split
                                                        _%text50514%_
                                                        '#\@)
                                                       '"@@"))
                                                     (_%expr50520%_
                                                      (string-append
                                                       '"@host2foreign@(\n"
                                                       _%text50517%_
                                                       '"\n)"))
                                                     (_%$%g5052550533%_
                                                      (lambda (_%$%g5052650529%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g5052650529%_)))
                                                     (_%$%g5052450557%_
                                                      (lambda (_%$%g5052650537%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               '##inline-host-expression)
                                                              (cons _%$%g5052650537%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g5052450557%_
                                                 _%expr50520%_))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"include-js needs the js compilation target"
                                               _%stx50453%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g5045650470%_
                                             _%$%g5045750474%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5045650470%_
                                         _%$%g5045750474%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5045650470%_ _%$%g5045750474%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5045650470%_ _%$%g5045750474%_))))))
          (declare (not safe))
          (_%$%g5045550561%_ _%stx50453%_))))
    (define |gerbil/core/more-sugar[:0:]#eval-when-compile|
      (lambda (_%stx50565%_)
        (let* ((_%$%g5056850582%_
                (lambda (_%$%g5056950578%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5056950578%_)))
               (_%$%g5056750623%_
                (lambda (_%$%g5056950586%_)
                  (if (gx#stx-pair? _%$%g5056950586%_)
                      (let ((_%$%e5057150589%_
                             (gx#syntax-e _%$%g5056950586%_)))
                        (let ((_%$%hd5057250593%_ (##car _%$%e5057150589%_))
                              (_%$%tl5057350596%_ (##cdr _%$%e5057150589%_)))
                          (if (gx#stx-pair? _%$%tl5057350596%_)
                              (let ((_%$%e5057450599%_
                                     (gx#syntax-e _%$%tl5057350596%_)))
                                (let ((_%$%hd5057550603%_
                                       (##car _%$%e5057450599%_))
                                      (_%$%tl5057650606%_
                                       (##cdr _%$%e5057450599%_)))
                                  (if (gx#stx-null? _%$%tl5057650606%_)
                                      (let ()
                                        (if (gx#current-expander-compiling?)
                                            (gx#eval-syntax _%$%hd5057550603%_)
                                            '#!void)
                                        (cons (gx#datum->syntax '#f 'void)
                                              '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5056850582%_
                                         _%$%g5056950586%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5056850582%_ _%$%g5056950586%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5056850582%_ _%$%g5056950586%_))))))
          (declare (not safe))
          (_%$%g5056750623%_ _%stx50565%_))))
    (define |gerbil/core/more-sugar[:0:]#with-id|
      (lambda (_%stx50627%_)
        (let* ((_%$%g5063050663%_
                (lambda (_%$%g5063150659%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g5063150659%_)))
               (_%$%g5062951168%_
                (lambda (_%$%g5063150667%_)
                  (if (gx#stx-pair? _%$%g5063150667%_)
                      (let ((_%$%e5063450670%_
                             (gx#syntax-e _%$%g5063150667%_)))
                        (let ((_%$%hd5063550674%_ (##car _%$%e5063450670%_))
                              (_%$%tl5063650677%_ (##cdr _%$%e5063450670%_)))
                          (if (gx#stx-pair? _%$%tl5063650677%_)
                              (let ((_%$%e5063750680%_
                                     (gx#syntax-e _%$%tl5063650677%_)))
                                (let ((_%$%hd5063850684%_
                                       (##car _%$%e5063750680%_))
                                      (_%$%tl5063950687%_
                                       (##cdr _%$%e5063750680%_)))
                                  (if (gx#stx-pair/null? _%$%hd5063850684%_)
                                      (let ((_g51913_
                                             (gx#syntax-split-splice
                                              _%$%hd5063850684%_
                                              '0)))
                                        (begin
                                          (let ((_g51914_
                                                 (if (##values? _g51913_)
                                                     (##values-length _g51913_)
                                                     1)))
                                            (if (not (##fx= _g51914_ 2))
                                                (error "Context expects 2 values"
                                                       _g51914_)))
                                          (let ((_%$%target5064050690%_
                                                 (##values-ref _g51913_ 0))
                                                (_%$%tl5064250693%_
                                                 (##values-ref _g51913_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl5064250693%_)
                                                (letrec ((_%$%loop5064350696%_
                                                          (lambda (_%$%hd5064150700%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause5064750703%_)
                    (if (gx#stx-pair? _%$%hd5064150700%_)
                        (let ((_%$%e5064450705%_
                               (gx#syntax-e _%$%hd5064150700%_)))
                          (let ((_%$%lp-hd5064550709%_
                                 (##car _%$%e5064450705%_))
                                (_%$%lp-tl5064650712%_
                                 (##cdr _%$%e5064450705%_)))
                            (let ((__tmp51915
                                   (cons _%$%lp-hd5064550709%_
                                         _%$%clause5064750703%_)))
                              (declare (not safe))
                              (_%$%loop5064350696%_
                               _%$%lp-tl5064650712%_
                               __tmp51915))))
                        (let ((_%$%clause5064850715%_
                               (reverse _%$%clause5064750703%_)))
                          (if (gx#stx-pair/null? _%$%tl5063950687%_)
                              (let ((_g51916_
                                     (gx#syntax-split-splice
                                      _%$%tl5063950687%_
                                      '0)))
                                (begin
                                  (let ((_g51917_
                                         (if (##values? _g51916_)
                                             (##values-length _g51916_)
                                             1)))
                                    (if (not (##fx= _g51917_ 2))
                                        (error "Context expects 2 values"
                                               _g51917_)))
                                  (let ((_%$%target5064950718%_
                                         (##values-ref _g51916_ 0))
                                        (_%$%tl5065150721%_
                                         (##values-ref _g51916_ 1)))
                                    (if (gx#stx-null? _%$%tl5065150721%_)
                                        (letrec ((_%$%loop5065250724%_
                                                  (lambda (_%$%hd5065050728%_
                                                           _%$%body5065650731%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd5065050728%_)
                                                        (let ((_%$%e5065350733%_
                                                               (gx#syntax-e
                                                                _%$%hd5065050728%_)))
                                                          (let ((_%$%lp-hd5065450737%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e5065350733%_))
                        (_%$%lp-tl5065550740%_ (##cdr _%$%e5065350733%_)))
                    (let ((__tmp51918
                           (cons _%$%lp-hd5065450737%_ _%$%body5065650731%_)))
                      (declare (not safe))
                      (_%$%loop5065250724%_
                       _%$%lp-tl5065550740%_
                       __tmp51918))))
                (let* ((_%$%body5065750743%_ (reverse _%$%body5065650731%_))
                       (_%subs51157%_
                        (map (lambda (_%clause50770%_)
                               (let* ((_%__stx5164351645%_ _%clause50770%_)
                                      (_%$%g5077650847%_
                                       (lambda ()
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx5164351645%_))))
                                 (let ((_%__kont5164651647%_
                                        (lambda (_%$%g5077851126%_
                                                 _%$%g5077951128%_)
                                          (cons _%$%g5077951128%_
                                                (gx#syntax-local-temp
                                                 (gx#stx-e
                                                  _%$%g5077851126%_)))))
                                       (_%__kont5164851649%_
                                        (lambda (_%$%g5079251060%_
                                                 _%$%g5079351062%_)
                                          (cons _%$%g5079351062%_
                                                (gx#genident 'local-id))))
                                       (_%__kont5165051651%_
                                        (lambda (_%$%g5080650994%_
                                                 _%$%g5080750996%_)
                                          (cons _%$%g5080750996%_
                                                (gx#syntax-local-introduce
                                                 _%$%g5080650994%_))))
                                       (_%__kont5165251653%_
                                        (lambda (_%$%g5082050912%_
                                                 _%$%g5082150914%_
                                                 _%$%g5082250915%_
                                                 _%$%g5082350916%_)
                                          (cons _%$%g5082350916%_
                                                (gx#stx-identifier
                                                 _%$%g5082250915%_
                                                 (cons _%$%g5082150914%_
                                                       (foldr (lambda (_%$%g5093850941%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g5093950944%_)
                        (cons _%$%g5093850941%_ _%$%g5093950944%_))
                      '()
                      _%$%g5082050912%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let* ((_%__match5177851779%_
                                           (lambda (_%$%e5082450854%_
                                                    _%$%hd5082550858%_
                                                    _%$%tl5082650861%_
                                                    _%$%e5082750864%_
                                                    _%$%hd5082850868%_
                                                    _%$%tl5082950871%_
                                                    _%$%e5083050874%_
                                                    _%$%hd5083150878%_
                                                    _%$%tl5083250881%_
                                                    _%__splice5165451655%_
                                                    _%$%target5083350884%_
                                                    _%$%tl5083550887%_)
                                             (letrec ((_%$%loop5083650890%_
                                                       (lambda (_%$%hd5083450894%_
                                                                _%$%components5084050897%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd5083450894%_)
                                                             (let ((_%$%e5083750899%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd5083450894%_)))
                       (let ((_%$%lp-tl5083950906%_ (##cdr _%$%e5083750899%_))
                             (_%$%lp-hd5083850903%_ (##car _%$%e5083750899%_)))
                         (let ((__tmp51919
                                (cons _%$%lp-hd5083850903%_
                                      _%$%components5084050897%_)))
                           (declare (not safe))
                           (_%$%loop5083650890%_
                            _%$%lp-tl5083950906%_
                            __tmp51919))))
                     (let ((_%$%components5084150909%_
                            (reverse _%$%components5084050897%_)))
                       (let ((_%$%g5082050912%_ _%$%components5084150909%_)
                             (_%$%g5082150914%_ _%$%hd5083150878%_)
                             (_%$%g5082250915%_ _%$%hd5082850868%_)
                             (_%$%g5082350916%_ _%$%hd5082550858%_))
                         (if (gx#identifier? _%$%g5082350916%_)
                             (let ()
                               (declare (not safe))
                               (_%__kont5165251653%_
                                _%$%g5082050912%_
                                _%$%g5082150914%_
                                _%$%g5082250915%_
                                _%$%g5082350916%_))
                             (let ()
                               (declare (not safe))
                               (_%$%g5077650847%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop5083650890%_
                                                  _%$%target5083350884%_
                                                  '())))))
                                          (_%__match5176451765%_
                                           (lambda (_%$%e5082450854%_
                                                    _%$%hd5082550858%_
                                                    _%$%tl5082650861%_
                                                    _%$%e5082750864%_
                                                    _%$%hd5082850868%_
                                                    _%$%tl5082950871%_)
                                             (if (gx#stx-pair?
                                                  _%$%tl5082950871%_)
                                                 (let ((_%$%e5083050874%_
                                                        (gx#syntax-e
                                                         _%$%tl5082950871%_)))
                                                   (let ((_%$%tl5083250881%_
                                                          (##cdr _%$%e5083050874%_))
                                                         (_%$%hd5083150878%_
                                                          (##car _%$%e5083050874%_)))
                                                     (if (gx#stx-pair/null?
                                                          _%$%tl5083250881%_)
                                                         (let ((_%__splice5165451655%_
                                                                (gx#syntax-split-splice->vector
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl5083250881%_
                         '0)))
                   (let ((_%$%tl5083550887%_
                          (##vector-ref _%__splice5165451655%_ '1))
                         (_%$%target5083350884%_
                          (##vector-ref _%__splice5165451655%_ '0)))
                     (if (gx#stx-null? _%$%tl5083550887%_)
                         (let ()
                           (declare (not safe))
                           (_%__match5177851779%_
                            _%$%e5082450854%_
                            _%$%hd5082550858%_
                            _%$%tl5082650861%_
                            _%$%e5082750864%_
                            _%$%hd5082850868%_
                            _%$%tl5082950871%_
                            _%$%e5083050874%_
                            _%$%hd5083150878%_
                            _%$%tl5083250881%_
                            _%__splice5165451655%_
                            _%$%target5083350884%_
                            _%$%tl5083550887%_))
                         (let () (declare (not safe)) (_%$%g5077650847%_)))))
                 (let () (declare (not safe)) (_%$%g5077650847%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g5077650847%_)))))
                                          (_%__match5175251753%_
                                           (lambda (_%$%e5080850954%_
                                                    _%$%hd5080950958%_
                                                    _%$%tl5081050961%_
                                                    _%$%e5081150964%_
                                                    _%$%hd5081250968%_
                                                    _%$%tl5081350971%_
                                                    _%$%e5081450974%_
                                                    _%$%hd5081550978%_
                                                    _%$%tl5081650981%_
                                                    _%$%e5081750984%_
                                                    _%$%hd5081850988%_
                                                    _%$%tl5081950991%_)
                                             (let ((_%$%g5080650994%_
                                                    _%$%hd5081850988%_)
                                                   (_%$%g5080750996%_
                                                    _%$%hd5080950958%_))
                                               (if (and (gx#identifier?
                                                         _%$%g5080750996%_)
                                                        (gx#identifier?
                                                         _%$%g5080650994%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5165051651%_
                                                      _%$%g5080650994%_
                                                      _%$%g5080750996%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5077650847%_))))))
                                          (_%__match5174051741%_
                                           (lambda (_%$%e5080850954%_
                                                    _%$%hd5080950958%_
                                                    _%$%tl5081050961%_
                                                    _%$%e5081150964%_
                                                    _%$%hd5081250968%_
                                                    _%$%tl5081350971%_
                                                    _%$%e5081450974%_
                                                    _%$%hd5081550978%_
                                                    _%$%tl5081650981%_)
                                             (if (gx#free-identifier=?
                                                  |gerbil/core/more-sugar[1]#_g51920_|
                                                  _%$%hd5081550978%_)
                                                 (if (gx#stx-pair?
                                                      _%$%tl5081650981%_)
                                                     (let ((_%$%e5081750984%_
                                                            (gx#syntax-e
                                                             _%$%tl5081650981%_)))
                                                       (let ((_%$%tl5081950991%_
                                                              (##cdr _%$%e5081750984%_))
                                                             (_%$%hd5081850988%_
                                                              (##car _%$%e5081750984%_)))
                                                         (if (gx#stx-null?
                                                              _%$%tl5081950991%_)
                                                             (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%tl5081350971%_)
                         (let ()
                           (declare (not safe))
                           (_%__match5175251753%_
                            _%$%e5080850954%_
                            _%$%hd5080950958%_
                            _%$%tl5081050961%_
                            _%$%e5081150964%_
                            _%$%hd5081250968%_
                            _%$%tl5081350971%_
                            _%$%e5081450974%_
                            _%$%hd5081550978%_
                            _%$%tl5081650981%_
                            _%$%e5081750984%_
                            _%$%hd5081850988%_
                            _%$%tl5081950991%_))
                         (let ()
                           (declare (not safe))
                           (_%__match5176451765%_
                            _%$%e5080850954%_
                            _%$%hd5080950958%_
                            _%$%tl5081050961%_
                            _%$%e5081150964%_
                            _%$%hd5081250968%_
                            _%$%tl5081350971%_)))
                     (let ()
                       (declare (not safe))
                       (_%__match5176451765%_
                        _%$%e5080850954%_
                        _%$%hd5080950958%_
                        _%$%tl5081050961%_
                        _%$%e5081150964%_
                        _%$%hd5081250968%_
                        _%$%tl5081350971%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%__match5176451765%_
                                                        _%$%e5080850954%_
                                                        _%$%hd5080950958%_
                                                        _%$%tl5081050961%_
                                                        _%$%e5081150964%_
                                                        _%$%hd5081250968%_
                                                        _%$%tl5081350971%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__match5176451765%_
                                                    _%$%e5080850954%_
                                                    _%$%hd5080950958%_
                                                    _%$%tl5081050961%_
                                                    _%$%e5081150964%_
                                                    _%$%hd5081250968%_
                                                    _%$%tl5081350971%_)))))
                                          (_%__match5172051721%_
                                           (lambda (_%$%e5079451020%_
                                                    _%$%hd5079551024%_
                                                    _%$%tl5079651027%_
                                                    _%$%e5079751030%_
                                                    _%$%hd5079851034%_
                                                    _%$%tl5079951037%_
                                                    _%$%e5080051040%_
                                                    _%$%hd5080151044%_
                                                    _%$%tl5080251047%_
                                                    _%$%e5080351050%_
                                                    _%$%hd5080451054%_
                                                    _%$%tl5080551057%_)
                                             (let ((_%$%g5079251060%_
                                                    _%$%hd5080451054%_)
                                                   (_%$%g5079351062%_
                                                    _%$%hd5079551024%_))
                                               (if (and (gx#identifier?
                                                         _%$%g5079351062%_)
                                                        (gx#identifier?
                                                         _%$%g5079251060%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5164851649%_
                                                      _%$%g5079251060%_
                                                      _%$%g5079351062%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5077650847%_))))))
                                          (_%__match5170851709%_
                                           (lambda (_%$%e5079451020%_
                                                    _%$%hd5079551024%_
                                                    _%$%tl5079651027%_
                                                    _%$%e5079751030%_
                                                    _%$%hd5079851034%_
                                                    _%$%tl5079951037%_
                                                    _%$%e5080051040%_
                                                    _%$%hd5080151044%_
                                                    _%$%tl5080251047%_)
                                             (if (gx#free-identifier=?
                                                  |gerbil/core/more-sugar[1]#_g51921_|
                                                  _%$%hd5080151044%_)
                                                 (if (gx#stx-pair?
                                                      _%$%tl5080251047%_)
                                                     (let ((_%$%e5080351050%_
                                                            (gx#syntax-e
                                                             _%$%tl5080251047%_)))
                                                       (let ((_%$%tl5080551057%_
                                                              (##cdr _%$%e5080351050%_))
                                                             (_%$%hd5080451054%_
                                                              (##car _%$%e5080351050%_)))
                                                         (if (gx#stx-null?
                                                              _%$%tl5080551057%_)
                                                             (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%tl5079951037%_)
                         (let ()
                           (declare (not safe))
                           (_%__match5172051721%_
                            _%$%e5079451020%_
                            _%$%hd5079551024%_
                            _%$%tl5079651027%_
                            _%$%e5079751030%_
                            _%$%hd5079851034%_
                            _%$%tl5079951037%_
                            _%$%e5080051040%_
                            _%$%hd5080151044%_
                            _%$%tl5080251047%_
                            _%$%e5080351050%_
                            _%$%hd5080451054%_
                            _%$%tl5080551057%_))
                         (let ()
                           (declare (not safe))
                           (_%__match5176451765%_
                            _%$%e5079451020%_
                            _%$%hd5079551024%_
                            _%$%tl5079651027%_
                            _%$%e5079751030%_
                            _%$%hd5079851034%_
                            _%$%tl5079951037%_)))
                     (let ()
                       (declare (not safe))
                       (_%__match5176451765%_
                        _%$%e5079451020%_
                        _%$%hd5079551024%_
                        _%$%tl5079651027%_
                        _%$%e5079751030%_
                        _%$%hd5079851034%_
                        _%$%tl5079951037%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%__match5176451765%_
                                                        _%$%e5079451020%_
                                                        _%$%hd5079551024%_
                                                        _%$%tl5079651027%_
                                                        _%$%e5079751030%_
                                                        _%$%hd5079851034%_
                                                        _%$%tl5079951037%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__match5174051741%_
                                                    _%$%e5079451020%_
                                                    _%$%hd5079551024%_
                                                    _%$%tl5079651027%_
                                                    _%$%e5079751030%_
                                                    _%$%hd5079851034%_
                                                    _%$%tl5079951037%_
                                                    _%$%e5080051040%_
                                                    _%$%hd5080151044%_
                                                    _%$%tl5080251047%_)))))
                                          (_%__match5168851689%_
                                           (lambda (_%$%e5078051086%_
                                                    _%$%hd5078151090%_
                                                    _%$%tl5078251093%_
                                                    _%$%e5078351096%_
                                                    _%$%hd5078451100%_
                                                    _%$%tl5078551103%_
                                                    _%$%e5078651106%_
                                                    _%$%hd5078751110%_
                                                    _%$%tl5078851113%_
                                                    _%$%e5078951116%_
                                                    _%$%hd5079051120%_
                                                    _%$%tl5079151123%_)
                                             (let ((_%$%g5077851126%_
                                                    _%$%hd5079051120%_)
                                                   (_%$%g5077951128%_
                                                    _%$%hd5078151090%_))
                                               (if (and (gx#identifier?
                                                         _%$%g5077951128%_)
                                                        (gx#identifier?
                                                         _%$%g5077851126%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont5164651647%_
                                                      _%$%g5077851126%_
                                                      _%$%g5077951128%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5077650847%_)))))))
                                     (if (gx#stx-pair? _%__stx5164351645%_)
                                         (let ((_%$%e5078051086%_
                                                (gx#syntax-e
                                                 _%__stx5164351645%_)))
                                           (let ((_%$%tl5078251093%_
                                                  (##cdr _%$%e5078051086%_))
                                                 (_%$%hd5078151090%_
                                                  (##car _%$%e5078051086%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl5078251093%_)
                                                 (let ((_%$%e5078351096%_
                                                        (gx#syntax-e
                                                         _%$%tl5078251093%_)))
                                                   (let ((_%$%tl5078551103%_
                                                          (##cdr _%$%e5078351096%_))
                                                         (_%$%hd5078451100%_
                                                          (##car _%$%e5078351096%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%hd5078451100%_)
                                                         (let ((_%$%e5078651106%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd5078451100%_)))
                   (let ((_%$%tl5078851113%_ (##cdr _%$%e5078651106%_))
                         (_%$%hd5078751110%_ (##car _%$%e5078651106%_)))
                     (if (gx#identifier? _%$%hd5078751110%_)
                         (if (gx#free-identifier=?
                              |gerbil/core/more-sugar[1]#_g51922_|
                              _%$%hd5078751110%_)
                             (if (gx#stx-pair? _%$%tl5078851113%_)
                                 (let ((_%$%e5078951116%_
                                        (gx#syntax-e _%$%tl5078851113%_)))
                                   (let ((_%$%tl5079151123%_
                                          (##cdr _%$%e5078951116%_))
                                         (_%$%hd5079051120%_
                                          (##car _%$%e5078951116%_)))
                                     (if (gx#stx-null? _%$%tl5079151123%_)
                                         (if (gx#stx-null? _%$%tl5078551103%_)
                                             (let ()
                                               (declare (not safe))
                                               (_%__match5168851689%_
                                                _%$%e5078051086%_
                                                _%$%hd5078151090%_
                                                _%$%tl5078251093%_
                                                _%$%e5078351096%_
                                                _%$%hd5078451100%_
                                                _%$%tl5078551103%_
                                                _%$%e5078651106%_
                                                _%$%hd5078751110%_
                                                _%$%tl5078851113%_
                                                _%$%e5078951116%_
                                                _%$%hd5079051120%_
                                                _%$%tl5079151123%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%__match5176451765%_
                                                _%$%e5078051086%_
                                                _%$%hd5078151090%_
                                                _%$%tl5078251093%_
                                                _%$%e5078351096%_
                                                _%$%hd5078451100%_
                                                _%$%tl5078551103%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%__match5176451765%_
                                            _%$%e5078051086%_
                                            _%$%hd5078151090%_
                                            _%$%tl5078251093%_
                                            _%$%e5078351096%_
                                            _%$%hd5078451100%_
                                            _%$%tl5078551103%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%__match5176451765%_
                                    _%$%e5078051086%_
                                    _%$%hd5078151090%_
                                    _%$%tl5078251093%_
                                    _%$%e5078351096%_
                                    _%$%hd5078451100%_
                                    _%$%tl5078551103%_)))
                             (let ()
                               (declare (not safe))
                               (_%__match5170851709%_
                                _%$%e5078051086%_
                                _%$%hd5078151090%_
                                _%$%tl5078251093%_
                                _%$%e5078351096%_
                                _%$%hd5078451100%_
                                _%$%tl5078551103%_
                                _%$%e5078651106%_
                                _%$%hd5078751110%_
                                _%$%tl5078851113%_)))
                         (let ()
                           (declare (not safe))
                           (_%__match5176451765%_
                            _%$%e5078051086%_
                            _%$%hd5078151090%_
                            _%$%tl5078251093%_
                            _%$%e5078351096%_
                            _%$%hd5078451100%_
                            _%$%tl5078551103%_)))))
                 (let ()
                   (declare (not safe))
                   (_%__match5176451765%_
                    _%$%e5078051086%_
                    _%$%hd5078151090%_
                    _%$%tl5078251093%_
                    _%$%e5078351096%_
                    _%$%hd5078451100%_
                    _%$%tl5078551103%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g5077650847%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g5077650847%_)))))))
                             (gx#syntax->list
                              (foldr (lambda (_%$%g5114851151%_
                                              _%$%g5114951154%_)
                                       (cons _%$%g5114851151%_
                                             _%$%g5114951154%_))
                                     '()
                                     _%$%clause5064850715%_)))))
                  (|gerbil/core/more-sugar[1]#stx-substitute__0|
                   _%subs51157%_
                   (cons (gx#datum->syntax '#f 'begin)
                         (foldr (lambda (_%$%g5115951162%_ _%$%g5116051165%_)
                                  (cons _%$%g5115951162%_ _%$%g5116051165%_))
                                '()
                                _%$%body5065750743%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop5065250724%_
                                             _%$%target5064950718%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g5063050663%_
                                           _%$%g5063150667%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5063050663%_ _%$%g5063150667%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop5064350696%_
                                                     _%$%target5064050690%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g5063050663%_
                                                   _%$%g5063150667%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5063050663%_
                                         _%$%g5063150667%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5063050663%_ _%$%g5063150667%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g5063050663%_ _%$%g5063150667%_))))))
          (declare (not safe))
          (_%$%g5062951168%_ _%stx50627%_))))))
