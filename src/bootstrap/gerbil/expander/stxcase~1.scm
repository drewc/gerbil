(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gx[1]#_g253512_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253513_|
    (##structure
     gx#syntax-quote::t
     'expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253514_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253515_|
    (##structure
     gx#syntax-quote::t
     'make-syntax-pattern
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253516_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253517_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253518_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-depth
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253519_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-e
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253520_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253521_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-depth-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253522_|
    (##structure
     gx#syntax-quote::t
     'syntax-pattern-e-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253523_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253524_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-depth
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253525_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-e
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253526_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253527_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-depth-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g253528_|
    (##structure
     gx#syntax-quote::t
     '&syntax-pattern-e-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gx[:0:]#syntax-pattern|
      (let ((__obj253359
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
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
        (##unchecked-structure-set!
         __obj253359
         'gx#syntax-pattern::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj253359 'syntax-pattern '3 '#f '#f)
        (##unchecked-structure-set! __obj253359 |gx[1]#_g253512_| '5 '#f '#f)
        (##unchecked-structure-set! __obj253359 '(id depth) '7 '#f '#f)
        (##unchecked-structure-set! __obj253359 '(e id depth) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj253359
         (cons |gx[1]#_g253513_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj253359 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj253359 '#f '11 '#f '#f)
        (##unchecked-structure-set! __obj253359 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj253359 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj253359 |gx[1]#_g253514_| '4 '#f '#f)
        (##unchecked-structure-set! __obj253359 |gx[1]#_g253515_| '15 '#f '#f)
        (##unchecked-structure-set! __obj253359 |gx[1]#_g253516_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj253359
         (cons (cons 'id |gx[1]#_g253517_|)
               (cons (cons 'depth |gx[1]#_g253518_|)
                     (cons (cons 'e |gx[1]#_g253519_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj253359
         (cons (cons 'id |gx[1]#_g253520_|)
               (cons (cons 'depth |gx[1]#_g253521_|)
                     (cons (cons 'e |gx[1]#_g253522_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj253359
         (cons (cons 'id |gx[1]#_g253523_|)
               (cons (cons 'depth |gx[1]#_g253524_|)
                     (cons (cons 'e |gx[1]#_g253525_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj253359
         (cons (cons 'id |gx[1]#_g253526_|)
               (cons (cons 'depth |gx[1]#_g253527_|)
                     (cons (cons 'e |gx[1]#_g253528_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set! __obj253359 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj253359 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj253359 '() '22 '#f '#f)
        __obj253359))
    (define |gx[:0:]#syntax-split-splice*|
      (lambda (_%$stx251798%_)
        (let* ((_%$%g251802251824%_
                (lambda (_%$%g251803251820%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g251803251820%_))))
               (_%$%g251801251894%_
                (lambda (_%$%g251803251828%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g251803251828%_))
                      (let ((_%$%e251807251831%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g251803251828%_))))
                        (let ((_%$%hd251808251835%_
                               (##car _%$%e251807251831%_))
                              (_%$%tl251809251838%_
                               (##cdr _%$%e251807251831%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl251809251838%_))
                              (let ((_%$%e251810251841%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl251809251838%_))))
                                (let ((_%$%hd251811251845%_
                                       (##car _%$%e251810251841%_))
                                      (_%$%tl251812251848%_
                                       (##cdr _%$%e251810251841%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl251812251848%_))
                                      (let ((_%$%e251813251851%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl251812251848%_))))
                                        (let ((_%$%hd251814251855%_
                                               (##car _%$%e251813251851%_))
                                              (_%$%tl251815251858%_
                                               (##cdr _%$%e251813251851%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl251815251858%_))
                                              (let ((_%$%e251816251861%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl251815251858%_))))
                                                (let ((_%$%hd251817251865%_
                                                       (##car _%$%e251816251861%_))
                                                      (_%$%tl251818251868%_
                                                       (##cdr _%$%e251816251861%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl251818251868%_))
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'let))
                                                            (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'lp))
                          (cons (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'rest))
                                            (cons _%$%hd251811251845%_ '()))
                                      (cons (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     'r))
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f '@list))
                      '())
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '()))
                                (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'if))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'stx-pair?))
                                                        (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'rest))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'match))
                      (cons (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0 '#f 'syntax-e))
                                  (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0 '#f 'rest))
                                        '()))
                            (cons (cons (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 '@list))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'hd))
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'rest))))
                                        (cons (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'lp))
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'rest))
                                                          (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'cons))
                              (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'hd))
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'r))
                                          '())))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  '())))
                (cons (cons (let ()
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'let))
                            (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0 '#f 'lp))
                                  (cons (cons (cons _%$%hd251814251855%_
                                                    (cons _%$%hd251814251855%_
                                                          '()))
                                              (cons (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'l))
                                                          (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'r))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'r))
                        (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'rest))
                              '()))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'cond))
                                                    (cons (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'null?))
                              (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'l))
                                    '()))
                        (cons (cons _%$%hd251817251865%_
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'l))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0 '#f 'r))
                                                '())))
                              '()))
                  (cons (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'fxpositive?))
                                    (cons _%$%hd251814251855%_ '()))
                              (cons (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'lp))
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'fx1-))
                                                      (cons _%$%hd251814251855%_
                                                            '()))
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'cdr))
                                                            (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'l))
                          '()))
              (cons (cons (let ()
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'cons))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'car))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'l))
                                            '()))
                                (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'r))
                                      '())))
                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'else))
                                    (cons (cons _%$%hd251817251865%_
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'reverse!))
                                                            (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'l))
                          '()))
              (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'r))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))))
                      '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              (let ()
                (declare (not safe))
                (_%$%g251802251824%_ _%$%g251803251828%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g251802251824%_
                                                 _%$%g251803251828%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g251802251824%_
                                         _%$%g251803251828%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g251802251824%_ _%$%g251803251828%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g251802251824%_ _%$%g251803251828%_))))))
          (declare (not safe))
          (_%$%g251801251894%_ _%$stx251798%_))))))
