(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[:0:]#__load-linked-module|
    (lambda (_%$stx230304%_)
      (let* ((_%$%g230308230322%_
              (lambda (_%$%g230309230318%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g230309230318%_)))
             (_%$%g230307230364%_
              (lambda (_%$%g230309230326%_)
                (if (gx#stx-pair? _%$%g230309230326%_)
                    (let ((_%$%e230311230329%_
                           (gx#syntax-e _%$%g230309230326%_)))
                      (let ((_%$%hd230312230333%_ (##car _%$%e230311230329%_))
                            (_%$%tl230313230336%_ (##cdr _%$%e230311230329%_)))
                        (if (gx#stx-pair? _%$%tl230313230336%_)
                            (let ((_%$%e230314230339%_
                                   (gx#syntax-e _%$%tl230313230336%_)))
                              (let ((_%$%hd230315230343%_
                                     (##car _%$%e230314230339%_))
                                    (_%$%tl230316230346%_
                                     (##cdr _%$%e230314230339%_)))
                                (if (gx#stx-null? _%$%tl230316230346%_)
                                    '#f
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g230308230322%_
                                       _%$%g230309230326%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g230308230322%_ _%$%g230309230326%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g230308230322%_ _%$%g230309230326%_))))))
        (declare (not safe))
        (_%$%g230307230364%_ _%$stx230304%_))))
  (define |[:0:]#@set-load-path!|
    (let ((__tmp231656 (gx#datum->syntax '#f 'set-load-path!))
          (__tmp231655 (gx#datum->syntax '#f '__set-load-path!))
          (__tmp231654
           (cons (cons (gx#datum->syntax '#f 'paths)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (cons (gx#datum->syntax '#f 'List)
                                         (cons (gx#datum->syntax '#f ':string)
                                               '()))
                                   '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp231656
       __tmp231655
       __tmp231654)))
  (define |[:0:]#@load-module|
    (let ((__tmp231659 (gx#datum->syntax '#f 'load-module))
          (__tmp231658 (gx#datum->syntax '#f '__load-module))
          (__tmp231657
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp231659
       __tmp231658
       __tmp231657)))
  (define |[:0:]#@load-module-from-file|
    (let ((__tmp231662 (gx#datum->syntax '#f 'load-module-from-file))
          (__tmp231661 (gx#datum->syntax '#f '__load-module-from-file))
          (__tmp231660
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 (cons (cons (gx#datum->syntax '#f 'path)
                             (cons (gx#datum->syntax '#f ':)
                                   (cons (gx#datum->syntax '#f ':string) '())))
                       (cons 'linker:
                             (cons (cons (gx#datum->syntax '#f 'linker)
                                         (cons (gx#datum->syntax '#f ':?)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      ':string)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            ':=)
                                                           (cons '#f '())))))
                                   '()))))))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp231662
       __tmp231661
       __tmp231660)))
  (define |[:0:]#@reload-module-from-file|
    (let ((__tmp231665 (gx#datum->syntax '#f 'reload-module-from-file))
          (__tmp231664 (gx#datum->syntax '#f '__reload-module-from-file))
          (__tmp231663
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 (cons (cons (gx#datum->syntax '#f 'path)
                             (cons (gx#datum->syntax '#f ':)
                                   (cons (gx#datum->syntax '#f ':string) '())))
                       (cons 'linker:
                             (cons (cons (gx#datum->syntax '#f 'linker)
                                         (cons (gx#datum->syntax '#f ':?)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      ':string)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            ':=)
                                                           (cons '#f '())))))
                                   '()))))))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp231665
       __tmp231664
       __tmp231663)))
  (define |[:0:]#@reload-module!|
    (let ((__tmp231668 (gx#datum->syntax '#f 'reload-module!))
          (__tmp231667 (gx#datum->syntax '#f '__reload-module!))
          (__tmp231666
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp231668
       __tmp231667
       __tmp231666)))
  (define |[:0:]#@module-load-order|
    (let ((__tmp231671 (gx#datum->syntax '#f 'module-load-order))
          (__tmp231670 (gx#datum->syntax '#f '__module-load-order))
          (__tmp231669
           (cons (cons (gx#datum->syntax '#f 'modpath)
                       (cons (gx#datum->syntax '#f ':)
                             (cons (gx#datum->syntax '#f ':string) '())))
                 '())))
      (declare (not safe))
      (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
       __tmp231671
       __tmp231670
       __tmp231669))))
