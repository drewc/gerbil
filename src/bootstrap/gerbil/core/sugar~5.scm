(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(define |gerbil/core/sugar~Quasiquote[:0:]#quasiquote|
  (lambda (_%stx20687%_)
    (let* ((_%$%g2069020704%_
            (lambda (_%$%g2069120700%_)
              (gx#raise-syntax-error
               '#f
               '"Bad syntax; invalid match target"
               _%$%g2069120700%_)))
           (_%$%g2068920746%_
            (lambda (_%$%g2069120708%_)
              (if (gx#stx-pair? _%$%g2069120708%_)
                  (let ((_%$%e2069320711%_ (gx#syntax-e _%$%g2069120708%_)))
                    (let ((_%$%hd2069420715%_ (##car _%$%e2069320711%_))
                          (_%$%tl2069520718%_ (##cdr _%$%e2069320711%_)))
                      (if (gx#stx-pair? _%$%tl2069520718%_)
                          (let ((_%$%e2069620721%_
                                 (gx#syntax-e _%$%tl2069520718%_)))
                            (let ((_%$%hd2069720725%_
                                   (##car _%$%e2069620721%_))
                                  (_%$%tl2069820728%_
                                   (##cdr _%$%e2069620721%_)))
                              (if (gx#stx-null? _%$%tl2069820728%_)
                                  (let ()
                                    (declare (not safe))
                                    (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand
                                     _%$%hd2069720725%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2069020704%_ _%$%g2069120708%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g2069020704%_ _%$%g2069120708%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g2069020704%_ _%$%g2069120708%_))))))
      (declare (not safe))
      (_%$%g2068920746%_ _%stx20687%_))))
