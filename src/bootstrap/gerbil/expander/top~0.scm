(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#core-expand-begin%
    (lambda (_%stx244898%_)
      (letrec ((_%expand-special244900%_
                (lambda (_%hd244902%_ _%K244903%_ _%rest244904%_ _%r244905%_)
                  (_%K244903%_
                   _%rest244904%_
                   (cons (##fast-call gx#core-expand-top _%hd244902%_)
                         _%r244905%_)))))
        (##fast-call
         gx#core-expand-block__0
         _%stx244898%_
         _%expand-special244900%_))))
  (define gx#core-expand-begin-syntax%
    (lambda (_%stx244481%_)
      (letrec* ((_%pending-types244483%_ '())
                (_%expand-special244486%_
                 (lambda (_%hd244628%_ _%K244629%_ _%rest244630%_ _%r244631%_)
                   (let* ((_%K*244635%_
                           (lambda (_%e244633%_)
                             (_%K244629%_
                              _%rest244630%_
                              (cons _%e244633%_ _%r244631%_))))
                          (_%$%e244636244698%_ _%hd244628%_)
                          (_%$%E244684244702%_
                           (lambda ()
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid syntax-case clause"
                              _%$%e244636244698%_)))
                          (_%$%E244680244744%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244636244698%_)
                                 (let ((_%$%e244685244706%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244636244698%_)))
                                   (let ((_%$%hd244686244709%_
                                          (##car _%$%e244685244706%_))
                                         (_%$%tl244687244711%_
                                          (##cdr _%$%e244685244706%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244686244709%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244686244709%_
                                               '%#bind-runtime-properties!))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl244687244711%_)
                                             (let ((_%$%e244688244714%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl244687244711%_)))
                                               (let ((_%$%hd244689244717%_
                                                      (##car _%$%e244688244714%_))
                                                     (_%$%tl244690244719%_
                                                      (##cdr _%$%e244688244714%_)))
                                                 (if (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd244689244717%_)
                                                     (let ((_%$%e244694244722%_
                                                            (##fast-call
                                                             gx#syntax-e
                                                             _%$%hd244689244717%_)))
                                                       (let ((_%$%hd244695244725%_
                                                              (##car _%$%e244694244722%_))
                                                             (_%$%tl244696244727%_
                                                              (##cdr _%$%e244694244722%_)))
                                                         (let ((_%id244730%_
                                                                _%$%hd244695244725%_))
                                                           (if (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl244696244727%_)
                                                               (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#stx-pair?
                            _%$%tl244690244719%_)
                           (let ((_%$%e244691244732%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl244690244719%_)))
                             (let ((_%$%hd244692244735%_
                                    (##car _%$%e244691244732%_))
                                   (_%$%tl244693244737%_
                                    (##cdr _%$%e244691244732%_)))
                               (let ((_%props244740%_ _%$%hd244692244735%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl244693244737%_)
                                     (let ((_%bind244742%_
                                            (##fast-call
                                             gx#resolve-identifier__0
                                             _%id244730%_)))
                                       (set! _%pending-types244483%_
                                             (gx#core-bind-head-properties!__0
                                              _%bind244742%_
                                              _%props244740%_
                                              _%pending-types244483%_))
                                       (_%K244629%_
                                        _%rest244630%_
                                        _%r244631%_))
                                     (_%$%E244684244702%_)))))
                           (_%$%E244684244702%_))
                       (_%$%E244684244702%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E244684244702%_))))
                                             (_%$%E244684244702%_))
                                         (_%$%E244684244702%_))))
                                 (_%$%E244684244702%_))))
                          (_%$%E244670244756%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244636244698%_)
                                 (let ((_%$%e244681244748%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244636244698%_)))
                                   (let ((_%$%hd244682244751%_
                                          (##car _%$%e244681244748%_))
                                         (_%$%tl244683244753%_
                                          (##cdr _%$%e244681244748%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244682244751%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244682244751%_
                                               '%#define-runtime))
                                         (_%K*244635%_
                                          (gx#core-expand-define-runtime%
                                           _%hd244628%_))
                                         (_%$%E244680244744%_))))
                                 (_%$%E244680244744%_))))
                          (_%$%E244666244792%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244636244698%_)
                                 (let ((_%$%e244671244760%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244636244698%_)))
                                   (let ((_%$%hd244672244763%_
                                          (##car _%$%e244671244760%_))
                                         (_%$%tl244673244765%_
                                          (##cdr _%$%e244671244760%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244672244763%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244672244763%_
                                               '%#define-runtime))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl244673244765%_)
                                             (let ((_%$%e244674244768%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl244673244765%_)))
                                               (let ((_%$%hd244675244771%_
                                                      (##car _%$%e244674244768%_))
                                                     (_%$%tl244676244773%_
                                                      (##cdr _%$%e244674244768%_)))
                                                 (let ((_%id244776%_
                                                        _%$%hd244675244771%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl244676244773%_)
                                                       (let ((_%$%e244677244778%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl244676244773%_)))
                                                         (let ((_%$%hd244678244781%_
                                                                (##car _%$%e244677244778%_))
                                                               (_%$%tl244679244783%_
                                                                (##cdr _%$%e244677244778%_)))
                                                           (let* ((_%eid244786%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd244678244781%_)
                          (_%props244788%_ _%$%tl244679244783%_))
                     (if (and (##fast-call gx#identifier? _%id244776%_)
                              (##fast-call gx#identifier? _%eid244786%_)
                              (##fast-call gx#stx-list? _%props244788%_)
                              (not (##fast-call gx#stx-null? _%props244788%_)))
                         (let ((_%head244790%_
                                (gx#core-expand-define-runtime%
                                 (##fast-call
                                  gx#core-cons
                                  '%#define-runtime
                                  (cons _%id244776%_
                                        (cons _%eid244786%_ '()))))))
                           (set! _%pending-types244483%_
                                 (gx#core-bind-head-properties!__%
                                  (##fast-call
                                   gx#resolve-identifier__0
                                   _%id244776%_)
                                  _%props244788%_
                                  _%pending-types244483%_
                                  '#t))
                           (_%K*244635%_ _%head244790%_))
                         (_%$%E244670244756%_)))))
               (_%$%E244670244756%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E244670244756%_))
                                         (_%$%E244670244756%_))))
                                 (_%$%E244670244756%_))))
                          (_%$%E244662244804%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244636244698%_)
                                 (let ((_%$%e244667244796%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244636244698%_)))
                                   (let ((_%$%hd244668244799%_
                                          (##car _%$%e244667244796%_))
                                         (_%$%tl244669244801%_
                                          (##cdr _%$%e244667244796%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244668244799%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244668244799%_
                                               '%#define-alias))
                                         (_%K*244635%_
                                          (gx#core-expand-define-alias%
                                           _%hd244628%_))
                                         (_%$%E244666244792%_))))
                                 (_%$%E244666244792%_))))
                          (_%$%E244652244816%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244636244698%_)
                                 (let ((_%$%e244663244808%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244636244698%_)))
                                   (let ((_%$%hd244664244811%_
                                          (##car _%$%e244663244808%_))
                                         (_%$%tl244665244813%_
                                          (##cdr _%$%e244663244808%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244664244811%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244664244811%_
                                               '%#define-syntax))
                                         (_%K*244635%_
                                          (gx#core-expand-define-syntax%
                                           _%hd244628%_))
                                         (_%$%E244662244804%_))))
                                 (_%$%E244662244804%_))))
                          (_%$%E244642244848%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244636244698%_)
                                 (let ((_%$%e244653244820%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244636244698%_)))
                                   (let ((_%$%hd244654244823%_
                                          (##car _%$%e244653244820%_))
                                         (_%$%tl244655244825%_
                                          (##cdr _%$%e244653244820%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244654244823%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244654244823%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl244655244825%_)
                                             (let ((_%$%e244656244828%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl244655244825%_)))
                                               (let ((_%$%hd244657244831%_
                                                      (##car _%$%e244656244828%_))
                                                     (_%$%tl244658244833%_
                                                      (##cdr _%$%e244656244828%_)))
                                                 (let ((_%hd-bind244836%_
                                                        _%$%hd244657244831%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl244658244833%_)
                                                       (let ((_%$%e244659244838%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl244658244833%_)))
                                                         (let ((_%$%hd244660244841%_
                                                                (##car _%$%e244659244838%_))
                                                               (_%$%tl244661244843%_
                                                                (##cdr _%$%e244659244838%_)))
                                                           (let ((_%expr244846%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd244660244841%_))
                     (if (##fast-call gx#stx-null? _%$%tl244661244843%_)
                         (if (gx#core-bind-values? _%hd-bind244836%_)
                             (begin
                               (gx#core-bind-values!__0 _%hd-bind244836%_)
                               (_%K*244635%_ _%hd244628%_))
                             (_%$%E244652244816%_))
                         (_%$%E244652244816%_)))))
               (_%$%E244652244816%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E244652244816%_))
                                         (_%$%E244652244816%_))))
                                 (_%$%E244652244816%_))))
                          (_%$%E244638244882%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244636244698%_)
                                 (let ((_%$%e244643244852%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244636244698%_)))
                                   (let ((_%$%hd244644244855%_
                                          (##car _%$%e244643244852%_))
                                         (_%$%tl244645244857%_
                                          (##cdr _%$%e244643244852%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244644244855%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244644244855%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl244645244857%_)
                                             (let ((_%$%e244646244860%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl244645244857%_)))
                                               (let ((_%$%hd244647244863%_
                                                      (##car _%$%e244646244860%_))
                                                     (_%$%tl244648244865%_
                                                      (##cdr _%$%e244646244860%_)))
                                                 (let ((_%hd-bind244868%_
                                                        _%$%hd244647244863%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl244648244865%_)
                                                       (let ((_%$%e244649244870%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl244648244865%_)))
                                                         (let ((_%$%hd244650244873%_
                                                                (##car _%$%e244649244870%_))
                                                               (_%$%tl244651244875%_
                                                                (##cdr _%$%e244649244870%_)))
                                                           (let* ((_%expr244878%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd244650244873%_)
                          (_%props244880%_ _%$%tl244651244875%_))
                     (if (and (gx#core-bind-values? _%hd-bind244868%_)
                              (##fast-call gx#stx-list? _%props244880%_)
                              (not (##fast-call gx#stx-null? _%props244880%_)))
                         (begin
                           (gx#core-bind-values!__0 _%hd-bind244868%_)
                           (_%K244629%_
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#bind-runtime-properties!
                                   (cons _%hd-bind244868%_
                                         (cons _%props244880%_ '())))
                                  _%rest244630%_)
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#define-values
                                   (cons _%hd-bind244868%_
                                         (cons _%expr244878%_ '())))
                                  _%r244631%_)))
                         (_%$%E244642244848%_)))))
               (_%$%E244642244848%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E244642244848%_))
                                         (_%$%E244642244848%_))))
                                 (_%$%E244642244848%_))))
                          (_%$%E244637244894%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e244636244698%_)
                                 (let ((_%$%e244639244886%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e244636244698%_)))
                                   (let ((_%$%hd244640244889%_
                                          (##car _%$%e244639244886%_))
                                         (_%$%tl244641244891%_
                                          (##cdr _%$%e244639244886%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd244640244889%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd244640244889%_
                                               '%#begin-syntax))
                                         (_%K*244635%_
                                          (gx#core-expand-begin-syntax%
                                           _%hd244628%_))
                                         (_%$%E244638244882%_))))
                                 (_%$%E244638244882%_)))))
                     (_%$%E244637244894%_))))
                (_%eval-body244487%_
                 (lambda (_%rbody244497%_)
                   (let _%lp244499%_ ((_%rest244501%_ _%rbody244497%_)
                                      (_%body244502%_ '())
                                      (_%ebody244503%_ '()))
                     (let* ((_%$%rest244504244512%_ _%rest244501%_)
                            (_%$%else244506244520%_
                             (lambda ()
                               (values _%body244502%_
                                       (##fast-call
                                        gx#eval-syntax*
                                        (##fast-call
                                         gx#core-quote-syntax__1
                                         (##fast-call
                                          gx#core-cons
                                          '%#begin
                                          _%ebody244503%_)
                                         (##fast-call
                                          gx#stx-source
                                          _%stx244481%_))))))
                            (_%$%K244508244616%_
                             (lambda (_%rest244523%_ _%hd244524%_)
                               (let* ((_%$%e244525244546%_ _%hd244524%_)
                                      (_%$%E244541244552%_
                                       (lambda ()
                                         (let ((_%expr244550%_
                                                (##fast-call
                                                 gx#core-expand-expression
                                                 _%hd244524%_)))
                                           (_%lp244499%_
                                            _%rest244523%_
                                            (cons _%expr244550%_
                                                  _%body244502%_)
                                            (cons _%expr244550%_
                                                  _%ebody244503%_)))))
                                      (_%$%E244537244566%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e244525244546%_)
                                             (let ((_%$%e244542244556%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e244525244546%_)))
                                               (let ((_%$%hd244543244559%_
                                                      (##car _%$%e244542244556%_))
                                                     (_%$%tl244544244561%_
                                                      (##cdr _%$%e244542244556%_)))
                                                 (let ((_%form244564%_
                                                        _%$%hd244543244559%_))
                                                   (if (##fast-call
                                                        gx#core-bound-identifier?__%
                                                        _%form244564%_
                                                        gx#special-form-binding?)
                                                       (_%lp244499%_
                                                        _%rest244523%_
                                                        (cons _%hd244524%_
                                                              _%body244502%_)
                                                        (cons _%hd244524%_
                                                              _%ebody244503%_))
                                                       (_%$%E244541244552%_)))))
                                             (_%$%E244541244552%_))))
                                      (_%$%E244527244578%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e244525244546%_)
                                             (let ((_%$%e244538244570%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e244525244546%_)))
                                               (let ((_%$%hd244539244573%_
                                                      (##car _%$%e244538244570%_))
                                                     (_%$%tl244540244575%_
                                                      (##cdr _%$%e244538244570%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd244539244573%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd244539244573%_
                                                           '%#begin-syntax))
                                                     (_%lp244499%_
                                                      _%rest244523%_
                                                      (cons _%hd244524%_
                                                            _%body244502%_)
                                                      _%ebody244503%_)
                                                     (_%$%E244537244566%_))))
                                             (_%$%E244537244566%_))))
                                      (_%$%E244526244612%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e244525244546%_)
                                             (let ((_%$%e244528244582%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e244525244546%_)))
                                               (let ((_%$%hd244529244585%_
                                                      (##car _%$%e244528244582%_))
                                                     (_%$%tl244530244587%_
                                                      (##cdr _%$%e244528244582%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd244529244585%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd244529244585%_
                                                           '%#define-values))
                                                     (if (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl244530244587%_)
                                                         (let ((_%$%e244531244590%_
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#syntax-e
                         _%$%tl244530244587%_)))
                   (let ((_%$%hd244532244593%_ (##car _%$%e244531244590%_))
                         (_%$%tl244533244595%_ (##cdr _%$%e244531244590%_)))
                     (let ((_%hd-bind244598%_ _%$%hd244532244593%_))
                       (if (##fast-call gx#stx-pair? _%$%tl244533244595%_)
                           (let ((_%$%e244534244600%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl244533244595%_)))
                             (let ((_%$%hd244535244603%_
                                    (##car _%$%e244534244600%_))
                                   (_%$%tl244536244605%_
                                    (##cdr _%$%e244534244600%_)))
                               (let ((_%expr244608%_ _%$%hd244535244603%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl244536244605%_)
                                     (let ((_%ehd244610%_
                                            (##fast-call
                                             gx#core-quote-syntax__1
                                             (cons (##fast-call
                                                    gx#core-quote-syntax__0
                                                    '%#define-values)
                                                   (cons (gx#core-quote-bind-values
                                                          _%hd-bind244598%_)
                                                         (cons (##fast-call
                                                                gx#core-expand-expression
                                                                _%expr244608%_)
                                                               '())))
                                             (##fast-call
                                              gx#stx-source
                                              _%hd244524%_))))
                                       (_%lp244499%_
                                        _%rest244523%_
                                        (cons _%ehd244610%_ _%body244502%_)
                                        (cons _%ehd244610%_ _%ebody244503%_)))
                                     (_%$%E244527244578%_)))))
                           (_%$%E244527244578%_)))))
                 (_%$%E244527244578%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E244527244578%_))))
                                             (_%$%E244527244578%_)))))
                                 (_%$%E244526244612%_)))))
                       (if (pair? _%$%rest244504244512%_)
                           (let ((_%$%hd244509244619%_
                                  (##car _%$%rest244504244512%_))
                                 (_%$%tl244510244621%_
                                  (##cdr _%$%rest244504244512%_)))
                             (let* ((_%hd244624%_ _%$%hd244509244619%_)
                                    (_%rest244626%_ _%$%tl244510244621%_))
                               (_%$%K244508244616%_
                                _%rest244626%_
                                _%hd244624%_)))
                           (_%$%else244506244520%_)))))))
        (##fast-call
         call-with-parameters__1
         (lambda ()
           (let ((_%rbody244492%_
                  (##fast-call
                   gx#core-expand-block__%
                   _%stx244481%_
                   _%expand-special244486%_
                   '#f
                   (lambda (_%expr244490%_)
                     (if (null? _%pending-types244483%_)
                         (##fast-call gx#core-expand-expression _%expr244490%_)
                         _%expr244490%_)))))
             (gx#core-bind-pending-types! _%pending-types244483%_)
             (let ((_g244931_ (_%eval-body244487%_ _%rbody244492%_)))
               (begin
                 #!void
                 (let ((_%expanded-body244494%_ (##values-ref _g244931_ 0))
                       (_%value244495%_ (##values-ref _g244931_ 1)))
                   (##fast-call
                    gx#core-quote-syntax__1
                    (if (##structure-instance-of?
                         (gx#current-expander-context)
                         'gx#module-context::t)
                        (##fast-call
                         gx#core-cons
                         '%#begin-syntax
                         _%expanded-body244494%_)
                        (cons (##fast-call gx#core-quote-syntax__0 '%#quote)
                              (cons _%value244495%_ '())))
                    (##fast-call gx#stx-source _%stx244481%_)))))))
         gx#current-expander-phi
         (fx+ (gx#current-expander-phi) '1)))))
  (define gx#core-expand-begin-foreign%
    (lambda (_%stx244451%_)
      (let* ((_%$%e244452244459%_ _%stx244451%_)
             (_%$%E244454244463%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e244452244459%_)))
             (_%$%E244453244477%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e244452244459%_)
                    (let ((_%$%e244455244467%_
                           (##fast-call gx#syntax-e _%$%e244452244459%_)))
                      (let ((_%$%hd244456244470%_ (##car _%$%e244455244467%_))
                            (_%$%tl244457244472%_ (##cdr _%$%e244455244467%_)))
                        (let ((_%body244475%_ _%$%tl244457244472%_))
                          (if (##fast-call gx#stx-list? _%body244475%_)
                              (##fast-call
                               gx#core-quote-syntax__1
                               (##fast-call
                                gx#core-cons
                                '%#begin-foreign
                                _%body244475%_)
                               (##fast-call gx#stx-source _%stx244451%_))
                              (_%$%E244454244463%_)))))
                    (_%$%E244454244463%_)))))
        (_%$%E244453244477%_))))
  (define gx#core-expand-begin-module%
    (lambda (_%stx244449%_)
      (gx#raise-syntax-error '#f '"Illegal expansion" _%stx244449%_)))
  (define gx#core-expand-begin-annotation%
    (lambda (_%stx244395%_)
      (let* ((_%$%e244396244409%_ _%stx244395%_)
             (_%$%E244398244413%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e244396244409%_)))
             (_%$%E244397244445%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e244396244409%_)
                    (let ((_%$%e244399244417%_
                           (##fast-call gx#syntax-e _%$%e244396244409%_)))
                      (let ((_%$%hd244400244420%_ (##car _%$%e244399244417%_))
                            (_%$%tl244401244422%_ (##cdr _%$%e244399244417%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl244401244422%_)
                            (let ((_%$%e244402244425%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl244401244422%_)))
                              (let ((_%$%hd244403244428%_
                                     (##car _%$%e244402244425%_))
                                    (_%$%tl244404244430%_
                                     (##cdr _%$%e244402244425%_)))
                                (let ((_%ann244433%_ _%$%hd244403244428%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl244404244430%_)
                                      (let ((_%$%e244405244435%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl244404244430%_)))
                                        (let ((_%$%hd244406244438%_
                                               (##car _%$%e244405244435%_))
                                              (_%$%tl244407244440%_
                                               (##cdr _%$%e244405244435%_)))
                                          (let ((_%expr244443%_
                                                 _%$%hd244406244438%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl244407244440%_)
                                                (##fast-call
                                                 gx#core-quote-syntax__1
                                                 (cons (##fast-call
                                                        gx#core-quote-syntax__0
                                                        '%#begin-annotation)
                                                       (cons _%ann244433%_
                                                             (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#core-expand-expression
                            _%expr244443%_)
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (##fast-call
                                                  gx#stx-source
                                                  _%stx244395%_))
                                                (_%$%E244398244413%_)))))
                                      (_%$%E244398244413%_)))))
                            (_%$%E244398244413%_))))
                    (_%$%E244398244413%_)))))
        (_%$%E244397244445%_))))
  (define gx#core-expand-local-block
    (lambda (_%stx244020%_ _%body244021%_)
      (letrec ((_%expand-special244023%_
                (lambda (_%hd244390%_ _%K244391%_ _%rest244392%_ _%r244393%_)
                  (_%K244391%_
                   '()
                   (cons (_%expand-internal244024%_
                          _%hd244390%_
                          _%rest244392%_)
                         _%r244393%_))))
               (_%expand-internal244024%_
                (lambda (_%hd244386%_ _%rest244387%_)
                  (##fast-call
                   call-with-parameters__1
                   (lambda ()
                     (_%wrap-internal244026%_
                      (##fast-call
                       gx#core-expand-block__1
                       (##fast-call
                        gx#stx-wrap-source
                        (cons '%#begin (cons _%hd244386%_ _%rest244387%_))
                        (##fast-call gx#stx-source _%stx244020%_))
                       _%expand-internal-special244025%_
                       '#f)))
                   gx#current-expander-context
                   (let ((__obj244915
                          (##structure
                           gx#local-context::t
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f)))
                     (##fast-call gx#local-context:::init!__0 __obj244915)
                     __obj244915))))
               (_%expand-internal-special244025%_
                (lambda (_%hd244182%_ _%K244183%_ _%rest244184%_ _%r244185%_)
                  (let* ((_%$%e244186244234%_ _%hd244182%_)
                         (_%$%E244229244238%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e244186244234%_)))
                         (_%$%E244216244250%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e244186244234%_)
                                (let ((_%$%e244230244242%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e244186244234%_)))
                                  (let ((_%$%hd244231244245%_
                                         (##car _%$%e244230244242%_))
                                        (_%$%tl244232244247%_
                                         (##cdr _%$%e244230244242%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd244231244245%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd244231244245%_
                                              '%#declare))
                                        (_%K244183%_
                                         _%rest244184%_
                                         (cons (gx#core-expand-declare%
                                                _%hd244182%_)
                                               _%r244185%_))
                                        (_%$%E244229244238%_))))
                                (_%$%E244229244238%_))))
                         (_%$%E244212244292%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e244186244234%_)
                                (let ((_%$%e244217244254%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e244186244234%_)))
                                  (let ((_%$%hd244218244257%_
                                         (##car _%$%e244217244254%_))
                                        (_%$%tl244219244259%_
                                         (##cdr _%$%e244217244254%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd244218244257%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd244218244257%_
                                              '%#bind-runtime-properties!))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl244219244259%_)
                                            (let ((_%$%e244220244262%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl244219244259%_)))
                                              (let ((_%$%hd244221244265%_
                                                     (##car _%$%e244220244262%_))
                                                    (_%$%tl244222244267%_
                                                     (##cdr _%$%e244220244262%_)))
                                                (if (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd244221244265%_)
                                                    (let ((_%$%e244226244270%_
                                                           (##fast-call
                                                            gx#syntax-e
                                                            _%$%hd244221244265%_)))
                                                      (let ((_%$%hd244227244273%_
                                                             (##car _%$%e244226244270%_))
                                                            (_%$%tl244228244275%_
                                                             (##cdr _%$%e244226244270%_)))
                                                        (let ((_%id244278%_
                                                               _%$%hd244227244273%_))
                                                          (if (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl244228244275%_)
                                                              (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#stx-pair?
                           _%$%tl244222244267%_)
                          (let ((_%$%e244223244280%_
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%tl244222244267%_)))
                            (let ((_%$%hd244224244283%_
                                   (##car _%$%e244223244280%_))
                                  (_%$%tl244225244285%_
                                   (##cdr _%$%e244223244280%_)))
                              (let ((_%props244288%_ _%$%hd244224244283%_))
                                (if (##fast-call
                                     gx#stx-null?
                                     _%$%tl244225244285%_)
                                    (let ((_%bind244290%_
                                           (##fast-call
                                            gx#resolve-identifier__0
                                            _%id244278%_)))
                                      (gx#core-bind-runtime-properties!__0
                                       _%bind244290%_
                                       _%props244288%_)
                                      (_%K244183%_ _%rest244184%_ _%r244185%_))
                                    (_%$%E244216244250%_)))))
                          (_%$%E244216244250%_))
                      (_%$%E244216244250%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E244216244250%_))))
                                            (_%$%E244216244250%_))
                                        (_%$%E244216244250%_))))
                                (_%$%E244216244250%_))))
                         (_%$%E244208244304%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e244186244234%_)
                                (let ((_%$%e244213244296%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e244186244234%_)))
                                  (let ((_%$%hd244214244299%_
                                         (##car _%$%e244213244296%_))
                                        (_%$%tl244215244301%_
                                         (##cdr _%$%e244213244296%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd244214244299%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd244214244299%_
                                              '%#define-alias))
                                        (begin
                                          (gx#core-expand-define-alias%
                                           _%hd244182%_)
                                          (_%K244183%_
                                           _%rest244184%_
                                           _%r244185%_))
                                        (_%$%E244212244292%_))))
                                (_%$%E244212244292%_))))
                         (_%$%E244198244316%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e244186244234%_)
                                (let ((_%$%e244209244308%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e244186244234%_)))
                                  (let ((_%$%hd244210244311%_
                                         (##car _%$%e244209244308%_))
                                        (_%$%tl244211244313%_
                                         (##cdr _%$%e244209244308%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd244210244311%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd244210244311%_
                                              '%#define-syntax))
                                        (begin
                                          (gx#core-expand-define-syntax%
                                           _%hd244182%_)
                                          (_%K244183%_
                                           _%rest244184%_
                                           _%r244185%_))
                                        (_%$%E244208244304%_))))
                                (_%$%E244208244304%_))))
                         (_%$%E244188244348%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e244186244234%_)
                                (let ((_%$%e244199244320%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e244186244234%_)))
                                  (let ((_%$%hd244200244323%_
                                         (##car _%$%e244199244320%_))
                                        (_%$%tl244201244325%_
                                         (##cdr _%$%e244199244320%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd244200244323%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd244200244323%_
                                              '%#define-values))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl244201244325%_)
                                            (let ((_%$%e244202244328%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl244201244325%_)))
                                              (let ((_%$%hd244203244331%_
                                                     (##car _%$%e244202244328%_))
                                                    (_%$%tl244204244333%_
                                                     (##cdr _%$%e244202244328%_)))
                                                (let ((_%hd-bind244336%_
                                                       _%$%hd244203244331%_))
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl244204244333%_)
                                                      (let ((_%$%e244205244338%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%tl244204244333%_)))
                                                        (let ((_%$%hd244206244341%_
                                                               (##car _%$%e244205244338%_))
                                                              (_%$%tl244207244343%_
                                                               (##cdr _%$%e244205244338%_)))
                                                          (let ((_%expr244346%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd244206244341%_))
                    (if (##fast-call gx#stx-null? _%$%tl244207244343%_)
                        (if (gx#core-bind-values? _%hd-bind244336%_)
                            (begin
                              (gx#core-bind-values!__0 _%hd-bind244336%_)
                              (_%K244183%_
                               _%rest244184%_
                               (cons _%hd244182%_ _%r244185%_)))
                            (_%$%E244198244316%_))
                        (_%$%E244198244316%_)))))
              (_%$%E244198244316%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E244198244316%_))
                                        (_%$%E244198244316%_))))
                                (_%$%E244198244316%_))))
                         (_%$%E244187244382%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e244186244234%_)
                                (let ((_%$%e244189244352%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e244186244234%_)))
                                  (let ((_%$%hd244190244355%_
                                         (##car _%$%e244189244352%_))
                                        (_%$%tl244191244357%_
                                         (##cdr _%$%e244189244352%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd244190244355%_)
                                             (##fast-call
                                              gx#core-identifier=?
                                              _%$%hd244190244355%_
                                              '%#define-values))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl244191244357%_)
                                            (let ((_%$%e244192244360%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl244191244357%_)))
                                              (let ((_%$%hd244193244363%_
                                                     (##car _%$%e244192244360%_))
                                                    (_%$%tl244194244365%_
                                                     (##cdr _%$%e244192244360%_)))
                                                (let ((_%hd-bind244368%_
                                                       _%$%hd244193244363%_))
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl244194244365%_)
                                                      (let ((_%$%e244195244370%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%tl244194244365%_)))
                                                        (let ((_%$%hd244196244373%_
                                                               (##car _%$%e244195244370%_))
                                                              (_%$%tl244197244375%_
                                                               (##cdr _%$%e244195244370%_)))
                                                          (let* ((_%expr244378%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd244196244373%_)
                         (_%props244380%_ _%$%tl244197244375%_))
                    (if (and (gx#core-bind-values? _%hd-bind244368%_)
                             (##fast-call gx#stx-list? _%props244380%_)
                             (not (##fast-call gx#stx-null? _%props244380%_)))
                        (begin
                          (gx#core-bind-values!__0 _%hd-bind244368%_)
                          (_%K244183%_
                           (cons (##fast-call
                                  gx#core-cons
                                  '%#bind-runtime-properties!
                                  (cons _%hd-bind244368%_
                                        (cons _%props244380%_ '())))
                                 _%rest244184%_)
                           (cons (##fast-call
                                  gx#core-cons
                                  '%#define-values
                                  (cons _%hd-bind244368%_
                                        (cons _%expr244378%_ '())))
                                 _%r244185%_)))
                        (_%$%E244188244348%_)))))
              (_%$%E244188244348%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E244188244348%_))
                                        (_%$%E244188244348%_))))
                                (_%$%E244188244348%_)))))
                    (_%$%E244187244382%_))))
               (_%wrap-internal244026%_
                (lambda (_%rbody244028%_)
                  (let _%lp244030%_ ((_%rest244032%_ _%rbody244028%_)
                                     (_%decls244033%_ '())
                                     (_%bind244034%_ '())
                                     (_%body244035%_ '()))
                    (let* ((_%$%e244036244043%_ _%rest244032%_)
                           (_%$%E244038244092%_
                            (lambda ()
                              (let* ((_%body244087%_
                                      (let* ((_%$%body244046244056%_
                                              _%body244035%_)
                                             (_%$%else244049244064%_
                                              (lambda ()
                                                (##fast-call
                                                 gx#core-quote-syntax__1
                                                 (##fast-call
                                                  gx#core-cons
                                                  '%#begin
                                                  _%body244035%_)
                                                 (##fast-call
                                                  gx#stx-source
                                                  _%stx244020%_)))))
                                        (let ((_%$%K244054244084%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; empty body"
                                                  _%stx244020%_)))
                                              (_%$%K244051244070%_
                                               (lambda (_%expr244068%_)
                                                 _%expr244068%_)))
                                          (let ((_%$%try-match244048244080%_
                                                 (lambda ()
                                                   (if (pair? _%$%body244046244056%_)
                                                       (let ((_%$%tl244053244075%_
                                                              (##cdr _%$%body244046244056%_))
                                                             (_%$%hd244052244073%_
                                                              (##car _%$%body244046244056%_)))
                                                         (if (null? _%$%tl244053244075%_)
                                                             (let ((_%expr244078%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd244052244073%_))
                       (_%$%K244051244070%_ _%expr244078%_))
                     (_%$%else244049244064%_)))
               (_%$%else244049244064%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (null? _%$%body244046244056%_)
                                                (_%$%K244054244084%_)
                                                (_%$%try-match244048244080%_))))))
                                     (_%body244089%_
                                      (if (null? _%bind244034%_)
                                          _%body244087%_
                                          (##fast-call
                                           gx#core-quote-syntax__1
                                           (cons (##fast-call
                                                  gx#core-quote-syntax__0
                                                  '%#letrec*-values)
                                                 (cons _%bind244034%_
                                                       (cons _%body244087%_
                                                             '())))
                                           (##fast-call
                                            gx#stx-source
                                            _%stx244020%_)))))
                                (if (null? _%decls244033%_)
                                    _%body244089%_
                                    (##fast-call
                                     gx#core-quote-syntax__1
                                     (cons (##fast-call
                                            gx#core-quote-syntax__0
                                            '%#begin-annotation)
                                           (cons _%decls244033%_
                                                 (cons _%body244089%_ '())))
                                     (##fast-call
                                      gx#stx-source
                                      _%stx244020%_))))))
                           (_%$%E244037244178%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%e244036244043%_)
                                  (let ((_%$%e244039244096%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%e244036244043%_)))
                                    (let ((_%$%hd244040244099%_
                                           (##car _%$%e244039244096%_))
                                          (_%$%tl244041244101%_
                                           (##cdr _%$%e244039244096%_)))
                                      (let* ((_%hd244104%_
                                              _%$%hd244040244099%_)
                                             (_%rest244106%_
                                              _%$%tl244041244101%_)
                                             (_%$%e244107244124%_ _%hd244104%_)
                                             (_%$%E244119244128%_
                                              (lambda ()
                                                (if (null? _%bind244034%_)
                                                    (_%lp244030%_
                                                     _%rest244106%_
                                                     _%decls244033%_
                                                     _%bind244034%_
                                                     (cons _%hd244104%_
                                                           _%body244035%_))
                                                    (_%lp244030%_
                                                     _%rest244106%_
                                                     _%decls244033%_
                                                     (cons (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%hd244104%_ '()))
                   _%bind244034%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%body244035%_))))
                                             (_%$%E244109244142%_
                                              (lambda ()
                                                (if (##fast-call
                                                     gx#stx-pair?
                                                     _%$%e244107244124%_)
                                                    (let ((_%$%e244120244132%_
                                                           (##fast-call
                                                            gx#syntax-e
                                                            _%$%e244107244124%_)))
                                                      (let ((_%$%hd244121244135%_
                                                             (##car _%$%e244120244132%_))
                                                            (_%$%tl244122244137%_
                                                             (##cdr _%$%e244120244132%_)))
                                                        (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#identifier?
                          _%$%hd244121244135%_)
                         (##fast-call
                          gx#core-identifier=?
                          _%$%hd244121244135%_
                          '%#declare))
                    (let ((_%xdecls244140%_ _%$%tl244122244137%_))
                      (_%lp244030%_
                       _%rest244106%_
                       (##fast-call
                        gx#stx-foldr
                        cons
                        _%decls244033%_
                        _%xdecls244140%_)
                       _%bind244034%_
                       _%body244035%_))
                    (_%$%E244119244128%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E244119244128%_))))
                                             (_%$%E244108244174%_
                                              (lambda ()
                                                (if (##fast-call
                                                     gx#stx-pair?
                                                     _%$%e244107244124%_)
                                                    (let ((_%$%e244110244146%_
                                                           (##fast-call
                                                            gx#syntax-e
                                                            _%$%e244107244124%_)))
                                                      (let ((_%$%hd244111244149%_
                                                             (##car _%$%e244110244146%_))
                                                            (_%$%tl244112244151%_
                                                             (##cdr _%$%e244110244146%_)))
                                                        (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#identifier?
                          _%$%hd244111244149%_)
                         (##fast-call
                          gx#core-identifier=?
                          _%$%hd244111244149%_
                          '%#define-values))
                    (if (##fast-call gx#stx-pair? _%$%tl244112244151%_)
                        (let ((_%$%e244113244154%_
                               (##fast-call gx#syntax-e _%$%tl244112244151%_)))
                          (let ((_%$%hd244114244157%_
                                 (##car _%$%e244113244154%_))
                                (_%$%tl244115244159%_
                                 (##cdr _%$%e244113244154%_)))
                            (let ((_%hd-bind244162%_ _%$%hd244114244157%_))
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl244115244159%_)
                                  (let ((_%$%e244116244164%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl244115244159%_)))
                                    (let ((_%$%hd244117244167%_
                                           (##car _%$%e244116244164%_))
                                          (_%$%tl244118244169%_
                                           (##cdr _%$%e244116244164%_)))
                                      (let ((_%expr244172%_
                                             _%$%hd244117244167%_))
                                        (if (##fast-call
                                             gx#stx-null?
                                             _%$%tl244118244169%_)
                                            (_%lp244030%_
                                             _%rest244106%_
                                             _%decls244033%_
                                             (cons (cons (gx#core-quote-bind-values
                                                          _%hd-bind244162%_)
                                                         (cons (##fast-call
                                                                gx#core-expand-expression
                                                                _%expr244172%_)
                                                               '()))
                                                   _%bind244034%_)
                                             _%body244035%_)
                                            (_%$%E244109244142%_)))))
                                  (_%$%E244109244142%_)))))
                        (_%$%E244109244142%_))
                    (_%$%E244109244142%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E244109244142%_)))))
                                        (_%$%E244108244174%_))))
                                  (_%$%E244038244092%_)))))
                      (_%$%E244037244178%_))))))
        (##fast-call
         gx#core-expand-block*
         (##fast-call
          gx#stx-wrap-source
          (cons '%#begin _%body244021%_)
          (##fast-call gx#stx-source _%stx244020%_))
         _%expand-special244023%_))))
  (define gx#core-expand-declare%
    (lambda (_%stx243958%_)
      (let* ((_%$%e243959243966%_ _%stx243958%_)
             (_%$%E243961243970%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243959243966%_)))
             (_%$%E243960244016%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243959243966%_)
                    (let ((_%$%e243962243974%_
                           (##fast-call gx#syntax-e _%$%e243959243966%_)))
                      (let ((_%$%hd243963243977%_ (##car _%$%e243962243974%_))
                            (_%$%tl243964243979%_ (##cdr _%$%e243962243974%_)))
                        (let ((_%body243982%_ _%$%tl243964243979%_))
                          (if (##fast-call gx#stx-list? _%body243982%_)
                              (##fast-call
                               gx#core-quote-syntax__1
                               (##fast-call
                                gx#core-cons
                                '%#declare
                                (##fast-call
                                 gx#stx-map1
                                 (lambda (_%decl243984%_)
                                   (let* ((_%$%e243985243992%_ _%decl243984%_)
                                          (_%$%E243987243996%_
                                           (lambda ()
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid syntax-case clause"
                                              _%$%e243985243992%_)))
                                          (_%$%E243986244012%_
                                           (lambda ()
                                             (if (##fast-call
                                                  gx#stx-pair?
                                                  _%$%e243985243992%_)
                                                 (let ((_%$%e243988244000%_
                                                        (##fast-call
                                                         gx#syntax-e
                                                         _%$%e243985243992%_)))
                                                   (let ((_%$%hd243989244003%_
                                                          (##car _%$%e243988244000%_))
                                                         (_%$%tl243990244005%_
                                                          (##cdr _%$%e243988244000%_)))
                                                     (let* ((_%head244008%_
                                                             _%$%hd243989244003%_)
                                                            (_%args244010%_
                                                             _%$%tl243990244005%_))
                                                       (if (##fast-call
                                                            gx#stx-list?
                                                            _%args244010%_)
                                                           (##fast-call
                                                            gx#stx-map1
                                                            gx#core-quote-syntax
                                                            _%decl243984%_)
                                                           (_%$%E243987243996%_)))))
                                                 (_%$%E243987243996%_)))))
                                     (_%$%E243986244012%_)))
                                 _%body243982%_))
                               (##fast-call gx#stx-source _%stx243958%_))
                              (_%$%E243961243970%_)))))
                    (_%$%E243961243970%_)))))
        (_%$%E243960244016%_))))
  (define gx#core-expand-extern%
    (lambda (_%stx243862%_)
      (let* ((_%$%e243863243870%_ _%stx243862%_)
             (_%$%E243865243874%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243863243870%_)))
             (_%$%E243864243954%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243863243870%_)
                    (let ((_%$%e243866243878%_
                           (##fast-call gx#syntax-e _%$%e243863243870%_)))
                      (let ((_%$%hd243867243881%_ (##car _%$%e243866243878%_))
                            (_%$%tl243868243883%_ (##cdr _%$%e243866243878%_)))
                        (let ((_%body243886%_ _%$%tl243868243883%_))
                          (let _%lp243888%_ ((_%rest243890%_ _%body243886%_)
                                             (_%r243891%_ '()))
                            (let* ((_%$%e243892243906%_ _%rest243890%_)
                                   (_%$%E243904243910%_
                                    (lambda ()
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; %#extern expects list of (internal external) identifier lists"
                                       _%stx243862%_)))
                                   (_%$%E243894243914%_
                                    (lambda ()
                                      (if (##fast-call
                                           gx#stx-null?
                                           _%$%e243892243906%_)
                                          (##fast-call
                                           gx#core-quote-syntax__1
                                           (##fast-call
                                            gx#core-cons
                                            '%#extern
                                            (reverse _%r243891%_))
                                           (##fast-call
                                            gx#stx-source
                                            _%stx243862%_))
                                          (_%$%E243904243910%_))))
                                   (_%$%E243893243950%_
                                    (lambda ()
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%e243892243906%_)
                                          (let ((_%$%e243895243918%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%e243892243906%_)))
                                            (let ((_%$%hd243896243921%_
                                                   (##car _%$%e243895243918%_))
                                                  (_%$%tl243897243923%_
                                                   (##cdr _%$%e243895243918%_)))
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd243896243921%_)
                                                  (let ((_%$%e243898243926%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%hd243896243921%_)))
                                                    (let ((_%$%hd243899243929%_
                                                           (##car _%$%e243898243926%_))
                                                          (_%$%tl243900243931%_
                                                           (##cdr _%$%e243898243926%_)))
                                                      (let ((_%id243934%_
                                                             _%$%hd243899243929%_))
                                                        (if (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl243900243931%_)
                                                            (let ((_%$%e243901243936%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#syntax-e _%$%tl243900243931%_)))
                      (let ((_%$%hd243902243939%_ (##car _%$%e243901243936%_))
                            (_%$%tl243903243941%_ (##cdr _%$%e243901243936%_)))
                        (let ((_%eid243944%_ _%$%hd243902243939%_))
                          (if (##fast-call gx#stx-null? _%$%tl243903243941%_)
                              (let ((_%rest243946%_ _%$%tl243897243923%_))
                                (if (and (##fast-call
                                          gx#identifier?
                                          _%id243934%_)
                                         (##fast-call
                                          gx#identifier?
                                          _%eid243944%_))
                                    (let ((_%eid243948%_
                                           (##fast-call
                                            gx#stx-e
                                            _%eid243944%_)))
                                      (gx#core-bind-extern!__0
                                       _%id243934%_
                                       _%eid243948%_)
                                      (_%lp243888%_
                                       _%rest243946%_
                                       (cons (cons (##fast-call
                                                    gx#core-quote-syntax__0
                                                    _%id243934%_)
                                                   (cons _%eid243948%_ '()))
                                             _%r243891%_)))
                                    (_%$%E243894243914%_)))
                              (_%$%E243894243914%_)))))
                    (_%$%E243894243914%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E243894243914%_))))
                                          (_%$%E243894243914%_)))))
                              (_%$%E243893243950%_))))))
                    (_%$%E243865243874%_)))))
        (_%$%E243864243954%_))))
  (define gx#core-expand-define-values%
    (lambda (_%stx243764%_)
      (let* ((_%$%e243765243788%_ _%stx243764%_)
             (_%$%E243777243792%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243765243788%_)))
             (_%$%E243767243824%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243765243788%_)
                    (let ((_%$%e243778243796%_
                           (##fast-call gx#syntax-e _%$%e243765243788%_)))
                      (let ((_%$%hd243779243799%_ (##car _%$%e243778243796%_))
                            (_%$%tl243780243801%_ (##cdr _%$%e243778243796%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243780243801%_)
                            (let ((_%$%e243781243804%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243780243801%_)))
                              (let ((_%$%hd243782243807%_
                                     (##car _%$%e243781243804%_))
                                    (_%$%tl243783243809%_
                                     (##cdr _%$%e243781243804%_)))
                                (let ((_%hd243812%_ _%$%hd243782243807%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl243783243809%_)
                                      (let ((_%$%e243784243814%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl243783243809%_)))
                                        (let ((_%$%hd243785243817%_
                                               (##car _%$%e243784243814%_))
                                              (_%$%tl243786243819%_
                                               (##cdr _%$%e243784243814%_)))
                                          (let ((_%expr243822%_
                                                 _%$%hd243785243817%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl243786243819%_)
                                                (if (gx#core-bind-values?
                                                     _%hd243812%_)
                                                    (begin
                                                      (gx#core-bind-values!__0
                                                       _%hd243812%_)
                                                      (##fast-call
                                                       gx#core-quote-syntax__1
                                                       (cons (##fast-call
                                                              gx#core-quote-syntax__0
                                                              '%#define-values)
                                                             (cons (gx#core-quote-bind-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%hd243812%_)
                           (cons (##fast-call
                                  gx#core-expand-expression
                                  _%expr243822%_)
                                 '())))
               (##fast-call gx#stx-source _%stx243764%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E243777243792%_))
                                                (_%$%E243777243792%_)))))
                                      (_%$%E243777243792%_)))))
                            (_%$%E243777243792%_))))
                    (_%$%E243777243792%_))))
             (_%$%E243766243858%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243765243788%_)
                    (let ((_%$%e243768243828%_
                           (##fast-call gx#syntax-e _%$%e243765243788%_)))
                      (let ((_%$%hd243769243831%_ (##car _%$%e243768243828%_))
                            (_%$%tl243770243833%_ (##cdr _%$%e243768243828%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243770243833%_)
                            (let ((_%$%e243771243836%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243770243833%_)))
                              (let ((_%$%hd243772243839%_
                                     (##car _%$%e243771243836%_))
                                    (_%$%tl243773243841%_
                                     (##cdr _%$%e243771243836%_)))
                                (let ((_%hd243844%_ _%$%hd243772243839%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl243773243841%_)
                                      (let ((_%$%e243774243846%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl243773243841%_)))
                                        (let ((_%$%hd243775243849%_
                                               (##car _%$%e243774243846%_))
                                              (_%$%tl243776243851%_
                                               (##cdr _%$%e243774243846%_)))
                                          (let* ((_%expr243854%_
                                                  _%$%hd243775243849%_)
                                                 (_%props243856%_
                                                  _%$%tl243776243851%_))
                                            (if (and (##fast-call
                                                      gx#stx-list?
                                                      _%props243856%_)
                                                     (not (##fast-call
                                                           gx#stx-null?
                                                           _%props243856%_)))
                                                (##fast-call
                                                 gx#core-cons
                                                 '%#begin
                                                 (cons (##fast-call
                                                        gx#core-cons
                                                        '%#define-values
                                                        (cons _%hd243844%_
                                                              (cons _%expr243854%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
               (cons (##fast-call
                      gx#core-cons
                      '%#bind-runtime-properties!
                      (cons _%hd243844%_ (cons _%props243856%_ '())))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E243767243824%_)))))
                                      (_%$%E243767243824%_)))))
                            (_%$%E243767243824%_))))
                    (_%$%E243767243824%_)))))
        (_%$%E243766243858%_))))
  (define gx#core-expand-define-runtime%
    (lambda (_%stx243703%_)
      (let* ((_%$%e243704243717%_ _%stx243703%_)
             (_%$%E243706243721%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243704243717%_)))
             (_%$%E243705243760%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243704243717%_)
                    (let ((_%$%e243707243725%_
                           (##fast-call gx#syntax-e _%$%e243704243717%_)))
                      (let ((_%$%hd243708243728%_ (##car _%$%e243707243725%_))
                            (_%$%tl243709243730%_ (##cdr _%$%e243707243725%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243709243730%_)
                            (let ((_%$%e243710243733%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243709243730%_)))
                              (let ((_%$%hd243711243736%_
                                     (##car _%$%e243710243733%_))
                                    (_%$%tl243712243738%_
                                     (##cdr _%$%e243710243733%_)))
                                (let ((_%id243741%_ _%$%hd243711243736%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl243712243738%_)
                                      (let ((_%$%e243713243743%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl243712243738%_)))
                                        (let ((_%$%hd243714243746%_
                                               (##car _%$%e243713243743%_))
                                              (_%$%tl243715243748%_
                                               (##cdr _%$%e243713243743%_)))
                                          (let* ((_%binding-id243751%_
                                                  _%$%hd243714243746%_)
                                                 (_%props243753%_
                                                  _%$%tl243715243748%_))
                                            (if (and (##fast-call
                                                      gx#identifier?
                                                      _%id243741%_)
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%binding-id243751%_)
                                                     (##fast-call
                                                      gx#stx-list?
                                                      _%props243753%_))
                                                (let* ((_%eid243755%_
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%binding-id243751%_))
                                                       (_%bind243757%_
                                                        (gx#core-bind-runtime-reference!__0
                                                         _%id243741%_
                                                         _%eid243755%_)))
                                                  (gx#core-bind-runtime-properties!__%
                                                   _%bind243757%_
                                                   _%props243753%_
                                                   '#t)
                                                  (##fast-call
                                                   gx#core-quote-syntax__0
                                                   (cons (##fast-call
                                                          gx#core-quote-syntax__0
                                                          '%#define-runtime)
                                                         (cons (##fast-call
                                                                gx#core-quote-syntax__0
                                                                _%id243741%_)
                                                               (cons _%eid243755%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E243706243721%_)))))
                                      (_%$%E243706243721%_)))))
                            (_%$%E243706243721%_))))
                    (_%$%E243706243721%_)))))
        (_%$%E243705243760%_))))
  (define gx#core-expand-bind-runtime-properties%
    (lambda (_%stx243636%_)
      (let* ((_%$%e243637243653%_ _%stx243636%_)
             (_%$%E243639243657%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243637243653%_)))
             (_%$%E243638243699%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243637243653%_)
                    (let ((_%$%e243640243661%_
                           (##fast-call gx#syntax-e _%$%e243637243653%_)))
                      (let ((_%$%hd243641243664%_ (##car _%$%e243640243661%_))
                            (_%$%tl243642243666%_ (##cdr _%$%e243640243661%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243642243666%_)
                            (let ((_%$%e243643243669%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243642243666%_)))
                              (let ((_%$%hd243644243672%_
                                     (##car _%$%e243643243669%_))
                                    (_%$%tl243645243674%_
                                     (##cdr _%$%e243643243669%_)))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%hd243644243672%_)
                                    (let ((_%$%e243649243677%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%hd243644243672%_)))
                                      (let ((_%$%hd243650243680%_
                                             (##car _%$%e243649243677%_))
                                            (_%$%tl243651243682%_
                                             (##cdr _%$%e243649243677%_)))
                                        (let ((_%id243685%_
                                               _%$%hd243650243680%_))
                                          (if (##fast-call
                                               gx#stx-null?
                                               _%$%tl243651243682%_)
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl243645243674%_)
                                                  (let ((_%$%e243646243687%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%tl243645243674%_)))
                                                    (let ((_%$%hd243647243690%_
                                                           (##car _%$%e243646243687%_))
                                                          (_%$%tl243648243692%_
                                                           (##cdr _%$%e243646243687%_)))
                                                      (let ((_%props243695%_
                                                             _%$%hd243647243690%_))
                                                        (if (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl243648243692%_)
                                                            (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              gx#identifier?
                              _%id243685%_)
                             (##fast-call gx#stx-list? _%props243695%_))
                        (let ((_%bind243697%_
                               (##fast-call
                                gx#resolve-identifier__0
                                _%id243685%_)))
                          (if (##structure-instance-of?
                               _%bind243697%_
                               'gx#runtime-binding::t)
                              '#!void
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; expected runtime binding"
                               _%stx243636%_
                               _%id243685%_
                               _%bind243697%_))
                          (gx#core-bind-runtime-properties!__0
                           _%bind243697%_
                           _%props243695%_)
                          (##fast-call gx#core-cons '%#begin '()))
                        (_%$%E243639243657%_))
                    (_%$%E243639243657%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E243639243657%_))
                                              (_%$%E243639243657%_)))))
                                    (_%$%E243639243657%_))))
                            (_%$%E243639243657%_))))
                    (_%$%E243639243657%_)))))
        (_%$%E243638243699%_))))
  (define gx#core-bind-head-properties!__%
    (lambda (_%bind243530%_
             _%props243531%_
             _%pending243532%_
             _%interface?243533%_)
      (let _%loop243535%_ ((_%rest243537%_ _%props243531%_)
                           (_%other243538%_ '())
                           (_%pending243539%_ _%pending243532%_))
        (let* ((_%$%e243540243558%_ _%rest243537%_)
               (_%$%E243556243562%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e243540243558%_)))
               (_%$%E243549243566%_
                (lambda ()
                  (if (##fast-call gx#stx-null? _%$%e243540243558%_)
                      (begin
                        (if (null? _%other243538%_)
                            '#!void
                            (gx#core-bind-runtime-properties!__%
                             _%bind243530%_
                             (reverse! _%other243538%_)
                             _%interface?243533%_))
                        _%pending243539%_)
                      (_%$%E243556243562%_))))
               (_%$%E243542243592%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e243540243558%_)
                      (let ((_%$%e243550243570%_
                             (##fast-call gx#syntax-e _%$%e243540243558%_)))
                        (let ((_%$%hd243551243573%_
                               (##car _%$%e243550243570%_))
                              (_%$%tl243552243575%_
                               (##cdr _%$%e243550243570%_)))
                          (let ((_%key243578%_ _%$%hd243551243573%_))
                            (if (##fast-call gx#stx-pair? _%$%tl243552243575%_)
                                (let ((_%$%e243553243580%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl243552243575%_)))
                                  (let ((_%$%hd243554243583%_
                                         (##car _%$%e243553243580%_))
                                        (_%$%tl243555243585%_
                                         (##cdr _%$%e243553243580%_)))
                                    (let* ((_%expr243588%_
                                            _%$%hd243554243583%_)
                                           (_%tail243590%_
                                            _%$%tl243555243585%_))
                                      (_%loop243535%_
                                       _%tail243590%_
                                       (cons _%expr243588%_
                                             (cons _%key243578%_
                                                   _%other243538%_))
                                       _%pending243539%_))))
                                (_%$%E243549243566%_)))))
                      (_%$%E243549243566%_))))
               (_%$%E243541243618%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e243540243558%_)
                      (let ((_%$%e243543243596%_
                             (##fast-call gx#syntax-e _%$%e243540243558%_)))
                        (let ((_%$%hd243544243599%_
                               (##car _%$%e243543243596%_))
                              (_%$%tl243545243601%_
                               (##cdr _%$%e243543243596%_)))
                          (let ((_%key243604%_ _%$%hd243544243599%_))
                            (if (##fast-call gx#stx-pair? _%$%tl243545243601%_)
                                (let ((_%$%e243546243606%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%tl243545243601%_)))
                                  (let ((_%$%hd243547243609%_
                                         (##car _%$%e243546243606%_))
                                        (_%$%tl243548243611%_
                                         (##cdr _%$%e243546243606%_)))
                                    (let* ((_%expr243614%_
                                            _%$%hd243547243609%_)
                                           (_%tail243616%_
                                            _%$%tl243548243611%_))
                                      (if (memq (##fast-call
                                                 gx#stx-e
                                                 _%key243604%_)
                                                '(type:
                                                  constructor-result:
                                                  inferred-type:))
                                          (_%loop243535%_
                                           _%tail243616%_
                                           _%other243538%_
                                           (cons (cons _%bind243530%_
                                                       (cons _%key243604%_
                                                             (cons _%expr243614%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%pending243539%_))
                                          (_%$%E243542243592%_)))))
                                (_%$%E243542243592%_)))))
                      (_%$%E243542243592%_)))))
          (_%$%E243541243618%_)))))
  (define gx#core-bind-head-properties!__0
    (lambda (_%bind243625%_ _%props243626%_ _%pending243627%_)
      (let ((_%interface?243629%_ '#f))
        (gx#core-bind-head-properties!__%
         _%bind243625%_
         _%props243626%_
         _%pending243627%_
         _%interface?243629%_))))
  (define gx#core-bind-head-properties!
    (lambda (_g244932_
             _g244933_
             _g244934_
             #!optional
             (_g244935_ '#!missing-argument))
      (cond ((##eq? _g244935_ '#!missing-argument)
             (gx#core-bind-head-properties!__0 _g244932_ _g244933_ _g244934_))
            (else
             (gx#core-bind-head-properties!__%
              _g244932_
              _g244933_
              _g244934_
              _g244935_)))))
  (define gx#core-bind-pending-types!
    (lambda (_%pending243521%_)
      (let ((_%entries243523%_ (reverse! _%pending243521%_)))
        (for-each
         (lambda (_%entry243525%_)
           (if (##fast-call gx#stx-eq? (cadr _%entry243525%_) 'inferred-type:)
               '#!void
               (gx#core-bind-runtime-properties!__0
                (car _%entry243525%_)
                (cdr _%entry243525%_))))
         _%entries243523%_)
        (for-each
         (lambda (_%entry243527%_)
           (if (##fast-call gx#stx-eq? (cadr _%entry243527%_) 'inferred-type:)
               (gx#core-bind-runtime-properties!__0
                (car _%entry243527%_)
                (cdr _%entry243527%_))
               '#!void))
         _%entries243523%_))))
  (define gx#core-bind-runtime-properties!__%
    (lambda (_%bind243438%_ _%props243439%_ _%interface?243440%_)
      (letrec ((_%eval-prop243442%_
                (lambda (_%prop243507%_)
                  (##fast-call gx#eval-expression+1 _%prop243507%_))))
        (let _%loop243444%_ ((_%rest243446%_ _%props243439%_)
                             (_%props243447%_ '()))
          (let* ((_%$%e243448243459%_ _%rest243446%_)
                 (_%$%E243457243463%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid syntax-case clause"
                     _%$%e243448243459%_)))
                 (_%$%E243450243470%_
                  (lambda ()
                    (if (##fast-call gx#stx-null? _%$%e243448243459%_)
                        (if (null? _%props243447%_)
                            '#!void
                            (##structure-set!
                             _%bind243438%_
                             (##fast-call
                              foldl__0
                              cons
                              (let ((_%$e243467%_
                                     (##structure-ref
                                      _%bind243438%_
                                      '4
                                      gx#binding::t
                                      '#f)))
                                (if _%$e243467%_ _%$e243467%_ '()))
                              _%props243447%_)
                             '4
                             gx#binding::t
                             '#f))
                        (_%$%E243457243463%_))))
                 (_%$%E243449243503%_
                  (lambda ()
                    (if (##fast-call gx#stx-pair? _%$%e243448243459%_)
                        (let ((_%$%e243451243474%_
                               (##fast-call gx#syntax-e _%$%e243448243459%_)))
                          (let ((_%$%hd243452243477%_
                                 (##car _%$%e243451243474%_))
                                (_%$%tl243453243479%_
                                 (##cdr _%$%e243451243474%_)))
                            (let ((_%key243482%_ _%$%hd243452243477%_))
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl243453243479%_)
                                  (let ((_%$%e243454243484%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl243453243479%_)))
                                    (let ((_%$%hd243455243487%_
                                           (##car _%$%e243454243484%_))
                                          (_%$%tl243456243489%_
                                           (##cdr _%$%e243454243484%_)))
                                      (let* ((_%prop243492%_
                                              _%$%hd243455243487%_)
                                             (_%rest243494%_
                                              _%$%tl243456243489%_))
                                        (if (##fast-call
                                             gx#stx-keyword?
                                             _%key243482%_)
                                            (let* ((_%key243496%_
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%key243482%_))
                                                   (_%$e243498%_
                                                    _%key243496%_))
                                              (if (eq? 'mutable: _%$e243498%_)
                                                  (begin
                                                    (if (and _%interface?243440%_
                                                             (##structure-instance-of?
                                                              _%bind243438%_
                                                              'gx#module-binding::t)
                                                             (eq? (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#stx-e
                           _%prop243492%_)
                          '#t))
                '#!void
                (gx#raise-syntax-error
                 '#f
                 '"Mutability is established by set! in the defining module"
                 _%rest243494%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##unchecked-structure-set!
                                                     _%bind243438%_
                                                     '#t
                                                     '7
                                                     '#f
                                                     '#f)
                                                    (_%loop243444%_
                                                     _%rest243494%_
                                                     _%props243447%_))
                                                  (if (eq? 'macro:
                                                           _%$e243498%_)
                                                      (begin
                                                        (##structure-set!
                                                         _%bind243438%_
                                                         (if (##fast-call
                                                              gx#identifier?
                                                              _%prop243492%_)
                                                             (##fast-call
                                                              gx#core-quote-syntax__0
                                                              _%prop243492%_)
                                                             (##fast-call
                                                              gx#eval-expression+1
                                                              _%prop243492%_))
                                                         '6
                                                         gx#runtime-binding::t
                                                         '#f)
                                                        (_%loop243444%_
                                                         _%rest243494%_
                                                         _%props243447%_))
                                                      (if (eq? 'inferred-type:
                                                               _%$e243498%_)
                                                          (let ((_%type243501%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#eval-expression+1 _%prop243492%_)))
                    (_%loop243444%_
                     _%rest243494%_
                     (if _%type243501%_
                         (cons _%type243501%_
                               (cons _%key243496%_ _%props243447%_))
                         _%props243447%_)))
                  (if (eq? 'type: _%$e243498%_)
                      (begin
                        (##structure-set!
                         _%bind243438%_
                         (##fast-call gx#eval-expression+1 _%prop243492%_)
                         '5
                         gx#runtime-binding::t
                         '#f)
                        (_%loop243444%_ _%rest243494%_ _%props243447%_))
                      (_%loop243444%_
                       _%rest243494%_
                       (cons (##fast-call gx#eval-expression+1 _%prop243492%_)
                             (cons _%key243496%_ _%props243447%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E243450243470%_)))))
                                  (_%$%E243450243470%_)))))
                        (_%$%E243450243470%_)))))
            (_%$%E243449243503%_))))))
  (define gx#core-bind-runtime-properties!__0
    (lambda (_%bind243512%_ _%props243513%_)
      (let ((_%interface?243515%_ '#f))
        (gx#core-bind-runtime-properties!__%
         _%bind243512%_
         _%props243513%_
         _%interface?243515%_))))
  (define gx#core-bind-runtime-properties!
    (lambda (_g244936_ _g244937_ #!optional (_g244938_ '#!missing-argument))
      (cond ((##eq? _g244938_ '#!missing-argument)
             (gx#core-bind-runtime-properties!__0 _g244936_ _g244937_))
            (else
             (gx#core-bind-runtime-properties!__%
              _g244936_
              _g244937_
              _g244938_)))))
  (define gx#core-expand-define-syntax%
    (lambda (_%stx243380%_)
      (let* ((_%$%e243381243394%_ _%stx243380%_)
             (_%$%E243383243398%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243381243394%_)))
             (_%$%E243382243433%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243381243394%_)
                    (let ((_%$%e243384243402%_
                           (##fast-call gx#syntax-e _%$%e243381243394%_)))
                      (let ((_%$%hd243385243405%_ (##car _%$%e243384243402%_))
                            (_%$%tl243386243407%_ (##cdr _%$%e243384243402%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243386243407%_)
                            (let ((_%$%e243387243410%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243386243407%_)))
                              (let ((_%$%hd243388243413%_
                                     (##car _%$%e243387243410%_))
                                    (_%$%tl243389243415%_
                                     (##cdr _%$%e243387243410%_)))
                                (let ((_%id243418%_ _%$%hd243388243413%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl243389243415%_)
                                      (let ((_%$%e243390243420%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl243389243415%_)))
                                        (let ((_%$%hd243391243423%_
                                               (##car _%$%e243390243420%_))
                                              (_%$%tl243392243425%_
                                               (##cdr _%$%e243390243420%_)))
                                          (let ((_%expr243428%_
                                                 _%$%hd243391243423%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl243392243425%_)
                                                (if (##fast-call
                                                     gx#identifier?
                                                     _%id243418%_)
                                                    (let ((_g244939_
                                                           (##fast-call
                                                            gx#core-expand-expression+1
                                                            _%expr243428%_)))
                                                      (begin
                                                        #!void
                                                        (let ((_%e-stx243430%_
                                                               (##values-ref
                                                                _g244939_
                                                                0))
                                                              (_%e243431%_
                                                               (##values-ref
                                                                _g244939_
                                                                1)))
                                                          (begin
                                                            (gx#core-bind-syntax!__0
                                                             _%id243418%_
                                                             _%e243431%_)
                                                            (##fast-call
                                                             gx#core-quote-syntax__1
                                                             (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#core-quote-syntax__0
                            '%#define-syntax)
                           (cons (##fast-call
                                  gx#core-quote-syntax__0
                                  _%id243418%_)
                                 (cons _%e-stx243430%_ '())))
                     (##fast-call gx#stx-source _%stx243380%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E243383243398%_))
                                                (_%$%E243383243398%_)))))
                                      (_%$%E243383243398%_)))))
                            (_%$%E243383243398%_))))
                    (_%$%E243383243398%_)))))
        (_%$%E243382243433%_))))
  (define gx#core-expand-define-alias%
    (lambda (_%stx243324%_)
      (let* ((_%$%e243325243338%_ _%stx243324%_)
             (_%$%E243327243342%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243325243338%_)))
             (_%$%E243326243376%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243325243338%_)
                    (let ((_%$%e243328243346%_
                           (##fast-call gx#syntax-e _%$%e243325243338%_)))
                      (let ((_%$%hd243329243349%_ (##car _%$%e243328243346%_))
                            (_%$%tl243330243351%_ (##cdr _%$%e243328243346%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243330243351%_)
                            (let ((_%$%e243331243354%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243330243351%_)))
                              (let ((_%$%hd243332243357%_
                                     (##car _%$%e243331243354%_))
                                    (_%$%tl243333243359%_
                                     (##cdr _%$%e243331243354%_)))
                                (let ((_%id243362%_ _%$%hd243332243357%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl243333243359%_)
                                      (let ((_%$%e243334243364%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl243333243359%_)))
                                        (let ((_%$%hd243335243367%_
                                               (##car _%$%e243334243364%_))
                                              (_%$%tl243336243369%_
                                               (##cdr _%$%e243334243364%_)))
                                          (let ((_%alias-id243372%_
                                                 _%$%hd243335243367%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl243336243369%_)
                                                (if (and (##fast-call
                                                          gx#identifier?
                                                          _%id243362%_)
                                                         (##fast-call
                                                          gx#identifier?
                                                          _%alias-id243372%_))
                                                    (let ((_%alias-id243374%_
                                                           (##fast-call
                                                            gx#core-quote-syntax__0
                                                            _%alias-id243372%_)))
                                                      (gx#core-bind-alias!__0
                                                       _%id243362%_
                                                       _%alias-id243374%_)
                                                      (##fast-call
                                                       gx#core-quote-syntax__0
                                                       (cons (##fast-call
                                                              gx#core-quote-syntax__0
                                                              '%#define-alias)
                                                             (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#core-quote-syntax__0
                            _%id243362%_)
                           (cons _%alias-id243374%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E243327243342%_))
                                                (_%$%E243327243342%_)))))
                                      (_%$%E243327243342%_)))))
                            (_%$%E243327243342%_))))
                    (_%$%E243327243342%_)))))
        (_%$%E243326243376%_))))
  (define gx#core-expand-lambda%__%
    (lambda (_%stx243267%_ _%wrap?243268%_)
      (let* ((_%$%e243269243279%_ _%stx243267%_)
             (_%$%E243271243283%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243269243279%_)))
             (_%$%E243270243310%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243269243279%_)
                    (let ((_%$%e243272243287%_
                           (##fast-call gx#syntax-e _%$%e243269243279%_)))
                      (let ((_%$%hd243273243290%_ (##car _%$%e243272243287%_))
                            (_%$%tl243274243292%_ (##cdr _%$%e243272243287%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243274243292%_)
                            (let ((_%$%e243275243295%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243274243292%_)))
                              (let ((_%$%hd243276243298%_
                                     (##car _%$%e243275243295%_))
                                    (_%$%tl243277243300%_
                                     (##cdr _%$%e243275243295%_)))
                                (let* ((_%hd243303%_ _%$%hd243276243298%_)
                                       (_%body243305%_ _%$%tl243277243300%_))
                                  (if (gx#core-bind-values? _%hd243303%_)
                                      (##fast-call
                                       call-with-parameters__1
                                       (lambda ()
                                         (gx#core-bind-values!__0 _%hd243303%_)
                                         (let ((_%body243308%_
                                                (cons (gx#core-quote-bind-values
                                                       _%hd243303%_)
                                                      (cons (gx#core-expand-local-block
                                                             _%stx243267%_
                                                             _%body243305%_)
                                                            '()))))
                                           (if _%wrap?243268%_
                                               (##fast-call
                                                gx#core-quote-syntax__1
                                                (##fast-call
                                                 gx#core-cons
                                                 '%#lambda
                                                 _%body243308%_)
                                                (##fast-call
                                                 gx#stx-source
                                                 _%stx243267%_))
                                               _%body243308%_)))
                                       gx#current-expander-context
                                       (let ((__obj244916
                                              (##structure
                                               gx#local-context::t
                                               '#f
                                               '#f
                                               '#f
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          gx#local-context:::init!__0
                                          __obj244916)
                                         __obj244916))
                                      (_%$%E243271243283%_)))))
                            (_%$%E243271243283%_))))
                    (_%$%E243271243283%_)))))
        (_%$%E243270243310%_))))
  (define gx#core-expand-lambda%__0
    (lambda (_%stx243317%_)
      (let ((_%wrap?243319%_ '#t))
        (gx#core-expand-lambda%__% _%stx243317%_ _%wrap?243319%_))))
  (define gx#core-expand-lambda%
    (lambda (_g244940_ #!optional (_g244941_ '#!missing-argument))
      (cond ((##eq? _g244941_ '#!missing-argument)
             (gx#core-expand-lambda%__0 _g244940_))
            (else (gx#core-expand-lambda%__% _g244940_ _g244941_)))))
  (define gx#core-expand-case-lambda%
    (lambda (_%stx243231%_)
      (let* ((_%$%e243232243239%_ _%stx243231%_)
             (_%$%E243234243243%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243232243239%_)))
             (_%$%E243233243262%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243232243239%_)
                    (let ((_%$%e243235243247%_
                           (##fast-call gx#syntax-e _%$%e243232243239%_)))
                      (let ((_%$%hd243236243250%_ (##car _%$%e243235243247%_))
                            (_%$%tl243237243252%_ (##cdr _%$%e243235243247%_)))
                        (let ((_%clauses243255%_ _%$%tl243237243252%_))
                          (if (##fast-call gx#stx-list? _%clauses243255%_)
                              (##fast-call
                               gx#core-quote-syntax__1
                               (##fast-call
                                gx#core-cons
                                '%#case-lambda
                                (##fast-call
                                 gx#stx-map1
                                 (lambda (_%clause243257%_)
                                   (gx#core-expand-lambda%__%
                                    (##fast-call
                                     gx#stx-wrap-source
                                     (cons '%#case-lambda-clause
                                           _%clause243257%_)
                                     (let ((_%$e243259%_
                                            (##fast-call
                                             gx#stx-source
                                             _%clause243257%_)))
                                       (if _%$e243259%_
                                           _%$e243259%_
                                           (##fast-call
                                            gx#stx-source
                                            _%stx243231%_))))
                                    '#f))
                                 _%clauses243255%_))
                               (##fast-call gx#stx-source _%stx243231%_))
                              (_%$%E243234243243%_)))))
                    (_%$%E243234243243%_)))))
        (_%$%E243233243262%_))))
  (define gx#core-expand-let-values%
    (lambda (_%stx243185%_)
      (let* ((_%$%e243186243196%_ _%stx243185%_)
             (_%$%E243188243200%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243186243196%_)))
             (_%$%E243187243227%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243186243196%_)
                    (let ((_%$%e243189243204%_
                           (##fast-call gx#syntax-e _%$%e243186243196%_)))
                      (let ((_%$%hd243190243207%_ (##car _%$%e243189243204%_))
                            (_%$%tl243191243209%_ (##cdr _%$%e243189243204%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243191243209%_)
                            (let ((_%$%e243192243212%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243191243209%_)))
                              (let ((_%$%hd243193243215%_
                                     (##car _%$%e243192243212%_))
                                    (_%$%tl243194243217%_
                                     (##cdr _%$%e243192243212%_)))
                                (let* ((_%hd243220%_ _%$%hd243193243215%_)
                                       (_%body243222%_ _%$%tl243194243217%_))
                                  (if (gx#core-expand-let-bind? _%hd243220%_)
                                      (let ((_%expressions243224%_
                                             (##fast-call
                                              gx#stx-map1
                                              gx#core-expand-let-bind-expression
                                              _%hd243220%_)))
                                        (##fast-call
                                         call-with-parameters__1
                                         (lambda ()
                                           (##fast-call
                                            gx#stx-for-each1
                                            gx#core-expand-let-bind-values!
                                            _%hd243220%_)
                                           (##fast-call
                                            gx#core-quote-syntax__1
                                            (cons (##fast-call
                                                   gx#core-quote-syntax__0
                                                   '%#let-values)
                                                  (cons (##fast-call
                                                         gx#stx-map2
                                                         gx#core-expand-let-bind-quote
                                                         _%hd243220%_
                                                         _%expressions243224%_)
                                                        (cons (gx#core-expand-local-block
                                                               _%stx243185%_
                                                               _%body243222%_)
                                                              '())))
                                            (##fast-call
                                             gx#stx-source
                                             _%stx243185%_)))
                                         gx#current-expander-context
                                         (let ((__obj244917
                                                (##structure
                                                 gx#local-context::t
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f)))
                                           (##fast-call
                                            gx#local-context:::init!__0
                                            __obj244917)
                                           __obj244917)))
                                      (_%$%E243188243200%_)))))
                            (_%$%E243188243200%_))))
                    (_%$%E243188243200%_)))))
        (_%$%E243187243227%_))))
  (define gx#core-expand-letrec-values%__%
    (lambda (_%stx243130%_ _%form243131%_)
      (let* ((_%$%e243132243142%_ _%stx243130%_)
             (_%$%E243134243146%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243132243142%_)))
             (_%$%E243133243171%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243132243142%_)
                    (let ((_%$%e243135243150%_
                           (##fast-call gx#syntax-e _%$%e243132243142%_)))
                      (let ((_%$%hd243136243153%_ (##car _%$%e243135243150%_))
                            (_%$%tl243137243155%_ (##cdr _%$%e243135243150%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243137243155%_)
                            (let ((_%$%e243138243158%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243137243155%_)))
                              (let ((_%$%hd243139243161%_
                                     (##car _%$%e243138243158%_))
                                    (_%$%tl243140243163%_
                                     (##cdr _%$%e243138243158%_)))
                                (let* ((_%hd243166%_ _%$%hd243139243161%_)
                                       (_%body243168%_ _%$%tl243140243163%_))
                                  (if (gx#core-expand-let-bind? _%hd243166%_)
                                      (##fast-call
                                       call-with-parameters__1
                                       (lambda ()
                                         (##fast-call
                                          gx#stx-for-each1
                                          gx#core-expand-let-bind-values!
                                          _%hd243166%_)
                                         (##fast-call
                                          gx#core-quote-syntax__1
                                          (cons (##fast-call
                                                 gx#core-quote-syntax__0
                                                 _%form243131%_)
                                                (cons (##fast-call
                                                       gx#stx-map2
                                                       gx#core-expand-let-bind-quote
                                                       _%hd243166%_
                                                       (##fast-call
                                                        gx#stx-map1
                                                        gx#core-expand-let-bind-expression
                                                        _%hd243166%_))
                                                      (cons (gx#core-expand-local-block
                                                             _%stx243130%_
                                                             _%body243168%_)
                                                            '())))
                                          (##fast-call
                                           gx#stx-source
                                           _%stx243130%_)))
                                       gx#current-expander-context
                                       (let ((__obj244918
                                              (##structure
                                               gx#local-context::t
                                               '#f
                                               '#f
                                               '#f
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          gx#local-context:::init!__0
                                          __obj244918)
                                         __obj244918))
                                      (_%$%E243134243146%_)))))
                            (_%$%E243134243146%_))))
                    (_%$%E243134243146%_)))))
        (_%$%E243133243171%_))))
  (define gx#core-expand-letrec-values%__0
    (lambda (_%stx243178%_)
      (let ((_%form243180%_ '%#letrec-values))
        (gx#core-expand-letrec-values%__% _%stx243178%_ _%form243180%_))))
  (define gx#core-expand-letrec-values%
    (lambda (_g244942_ #!optional (_g244943_ '#!missing-argument))
      (cond ((##eq? _g244943_ '#!missing-argument)
             (gx#core-expand-letrec-values%__0 _g244942_))
            (else (gx#core-expand-letrec-values%__% _g244942_ _g244943_)))))
  (define gx#core-expand-letrec*-values%
    (lambda (_%stx243127%_)
      (gx#core-expand-letrec-values%__% _%stx243127%_ '%#letrec*-values)))
  (define gx#core-expand-let-bind?
    (lambda (_%stx243042%_)
      (if (##fast-call gx#stx-list? _%stx243042%_)
          (##fast-call
           gx#stx-andmap
           (lambda (_%bind243044%_)
             (let* ((_%$%e243045243065%_ _%bind243044%_)
                    (_%$%E243054243069%_ (lambda () '#f))
                    (_%$%E243047243101%_
                     (lambda ()
                       (if (##fast-call gx#stx-pair? _%$%e243045243065%_)
                           (let ((_%$%e243055243073%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%e243045243065%_)))
                             (let ((_%$%hd243056243076%_
                                    (##car _%$%e243055243073%_))
                                   (_%$%tl243057243078%_
                                    (##cdr _%$%e243055243073%_)))
                               (if (##fast-call
                                    gx#stx-pair?
                                    _%$%hd243056243076%_)
                                   (let ((_%$%e243061243081%_
                                          (##fast-call
                                           gx#syntax-e
                                           _%$%hd243056243076%_)))
                                     (let ((_%$%hd243062243084%_
                                            (##car _%$%e243061243081%_))
                                           (_%$%tl243063243086%_
                                            (##cdr _%$%e243061243081%_)))
                                       (let ((_%id243089%_
                                              _%$%hd243062243084%_))
                                         (if (##fast-call
                                              gx#stx-null?
                                              _%$%tl243063243086%_)
                                             (if (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl243057243078%_)
                                                 (let ((_%$%e243058243091%_
                                                        (##fast-call
                                                         gx#syntax-e
                                                         _%$%tl243057243078%_)))
                                                   (let ((_%$%hd243059243094%_
                                                          (##car _%$%e243058243091%_))
                                                         (_%$%tl243060243096%_
                                                          (##cdr _%$%e243058243091%_)))
                                                     (let ((_%props243099%_
                                                            _%$%tl243060243096%_))
                                                       (if (##fast-call
                                                            gx#identifier?
                                                            _%id243089%_)
                                                           (##fast-call
                                                            gx#stx-plist?__0
                                                            _%props243099%_)
                                                           '#f))))
                                                 (_%$%E243054243069%_))
                                             (_%$%E243054243069%_)))))
                                   (_%$%E243054243069%_))))
                           (_%$%E243054243069%_))))
                    (_%$%E243046243123%_
                     (lambda ()
                       (if (##fast-call gx#stx-pair? _%$%e243045243065%_)
                           (let ((_%$%e243048243105%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%e243045243065%_)))
                             (let ((_%$%hd243049243108%_
                                    (##car _%$%e243048243105%_))
                                   (_%$%tl243050243110%_
                                    (##cdr _%$%e243048243105%_)))
                               (let ((_%hd243113%_ _%$%hd243049243108%_))
                                 (if (##fast-call
                                      gx#stx-pair?
                                      _%$%tl243050243110%_)
                                     (let ((_%$%e243051243115%_
                                            (##fast-call
                                             gx#syntax-e
                                             _%$%tl243050243110%_)))
                                       (let ((_%$%hd243052243118%_
                                              (##car _%$%e243051243115%_))
                                             (_%$%tl243053243120%_
                                              (##cdr _%$%e243051243115%_)))
                                         (if (##fast-call
                                              gx#stx-null?
                                              _%$%tl243053243120%_)
                                             (gx#core-bind-values?
                                              _%hd243113%_)
                                             (_%$%E243047243101%_))))
                                     (_%$%E243047243101%_)))))
                           (_%$%E243047243101%_)))))
               (_%$%E243046243123%_)))
           _%stx243042%_)
          '#f)))
  (define gx#core-expand-let-bind-expression
    (lambda (_%bind243001%_)
      (let* ((_%$%e243002243012%_ _%bind243001%_)
             (_%$%E243004243016%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e243002243012%_)))
             (_%$%E243003243038%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e243002243012%_)
                    (let ((_%$%e243005243020%_
                           (##fast-call gx#syntax-e _%$%e243002243012%_)))
                      (let ((_%$%hd243006243023%_ (##car _%$%e243005243020%_))
                            (_%$%tl243007243025%_ (##cdr _%$%e243005243020%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl243007243025%_)
                            (let ((_%$%e243008243028%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl243007243025%_)))
                              (let ((_%$%hd243009243031%_
                                     (##car _%$%e243008243028%_))
                                    (_%$%tl243010243033%_
                                     (##cdr _%$%e243008243028%_)))
                                (let ((_%expr243036%_ _%$%hd243009243031%_))
                                  (##fast-call
                                   gx#core-expand-expression
                                   _%expr243036%_))))
                            (_%$%E243004243016%_))))
                    (_%$%E243004243016%_)))))
        (_%$%E243003243038%_))))
  (define gx#core-expand-let-bind-values!
    (lambda (_%bind242916%_)
      (let* ((_%$%e242917242937%_ _%bind242916%_)
             (_%$%E242926242941%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242917242937%_)))
             (_%$%E242919242975%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242917242937%_)
                    (let ((_%$%e242927242945%_
                           (##fast-call gx#syntax-e _%$%e242917242937%_)))
                      (let ((_%$%hd242928242948%_ (##car _%$%e242927242945%_))
                            (_%$%tl242929242950%_ (##cdr _%$%e242927242945%_)))
                        (if (##fast-call gx#stx-pair? _%$%hd242928242948%_)
                            (let ((_%$%e242933242953%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%hd242928242948%_)))
                              (let ((_%$%hd242934242956%_
                                     (##car _%$%e242933242953%_))
                                    (_%$%tl242935242958%_
                                     (##cdr _%$%e242933242953%_)))
                                (let ((_%id242961%_ _%$%hd242934242956%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242935242958%_)
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%tl242929242950%_)
                                          (let ((_%$%e242930242963%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%tl242929242950%_)))
                                            (let ((_%$%hd242931242966%_
                                                   (##car _%$%e242930242963%_))
                                                  (_%$%tl242932242968%_
                                                   (##cdr _%$%e242930242963%_)))
                                              (let* ((_%props242971%_
                                                      _%$%tl242932242968%_)
                                                     (_%binding242973%_
                                                      (gx#core-bind-runtime!__0
                                                       _%id242961%_)))
                                                (gx#core-bind-runtime-properties!__0
                                                 _%binding242973%_
                                                 _%props242971%_))))
                                          (_%$%E242926242941%_))
                                      (_%$%E242926242941%_)))))
                            (_%$%E242926242941%_))))
                    (_%$%E242926242941%_))))
             (_%$%E242918242997%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242917242937%_)
                    (let ((_%$%e242920242979%_
                           (##fast-call gx#syntax-e _%$%e242917242937%_)))
                      (let ((_%$%hd242921242982%_ (##car _%$%e242920242979%_))
                            (_%$%tl242922242984%_ (##cdr _%$%e242920242979%_)))
                        (let ((_%hd242987%_ _%$%hd242921242982%_))
                          (if (##fast-call gx#stx-pair? _%$%tl242922242984%_)
                              (let ((_%$%e242923242989%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl242922242984%_)))
                                (let ((_%$%hd242924242992%_
                                       (##car _%$%e242923242989%_))
                                      (_%$%tl242925242994%_
                                       (##cdr _%$%e242923242989%_)))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242925242994%_)
                                      (gx#core-bind-values!__0 _%hd242987%_)
                                      (_%$%E242919242975%_))))
                              (_%$%E242919242975%_)))))
                    (_%$%E242919242975%_)))))
        (_%$%E242918242997%_))))
  (define gx#core-expand-let-bind-quote
    (lambda (_%bind242874%_ _%expr242875%_)
      (let* ((_%$%e242876242886%_ _%bind242874%_)
             (_%$%E242878242890%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242876242886%_)))
             (_%$%E242877242912%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242876242886%_)
                    (let ((_%$%e242879242894%_
                           (##fast-call gx#syntax-e _%$%e242876242886%_)))
                      (let ((_%$%hd242880242897%_ (##car _%$%e242879242894%_))
                            (_%$%tl242881242899%_ (##cdr _%$%e242879242894%_)))
                        (let ((_%hd242902%_ _%$%hd242880242897%_))
                          (if (##fast-call gx#stx-pair? _%$%tl242881242899%_)
                              (let ((_%$%e242882242904%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl242881242899%_)))
                                (let ((_%$%hd242883242907%_
                                       (##car _%$%e242882242904%_))
                                      (_%$%tl242884242909%_
                                       (##cdr _%$%e242882242904%_)))
                                  (cons (gx#core-quote-bind-values
                                         _%hd242902%_)
                                        (cons _%expr242875%_ '()))))
                              (_%$%E242878242890%_)))))
                    (_%$%E242878242890%_)))))
        (_%$%E242877242912%_))))
  (define gx#core-expand-let-syntax%
    (lambda (_%stx242828%_)
      (let* ((_%$%e242829242839%_ _%stx242828%_)
             (_%$%E242831242843%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242829242839%_)))
             (_%$%E242830242870%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242829242839%_)
                    (let ((_%$%e242832242847%_
                           (##fast-call gx#syntax-e _%$%e242829242839%_)))
                      (let ((_%$%hd242833242850%_ (##car _%$%e242832242847%_))
                            (_%$%tl242834242852%_ (##cdr _%$%e242832242847%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242834242852%_)
                            (let ((_%$%e242835242855%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242834242852%_)))
                              (let ((_%$%hd242836242858%_
                                     (##car _%$%e242835242855%_))
                                    (_%$%tl242837242860%_
                                     (##cdr _%$%e242835242855%_)))
                                (let* ((_%hd242863%_ _%$%hd242836242858%_)
                                       (_%body242865%_ _%$%tl242837242860%_))
                                  (if (gx#core-expand-let-bind-syntax?
                                       _%hd242863%_)
                                      (let ((_%expanders242867%_
                                             (##fast-call
                                              gx#stx-map1
                                              gx#core-expand-let-bind-syntax-expression
                                              _%hd242863%_)))
                                        (##fast-call
                                         call-with-parameters__1
                                         (lambda ()
                                           (##fast-call
                                            gx#stx-for-each2
                                            gx#core-expand-let-bind-syntax!
                                            _%hd242863%_
                                            _%expanders242867%_)
                                           (gx#core-expand-local-block
                                            _%stx242828%_
                                            _%body242865%_))
                                         gx#current-expander-context
                                         (let ((__obj244919
                                                (##structure
                                                 gx#local-context::t
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f
                                                 '#f)))
                                           (##fast-call
                                            gx#local-context:::init!__0
                                            __obj244919)
                                           __obj244919)))
                                      (_%$%E242831242843%_)))))
                            (_%$%E242831242843%_))))
                    (_%$%E242831242843%_)))))
        (_%$%E242830242870%_))))
  (define gx#core-expand-letrec-syntax%
    (lambda (_%stx242777%_)
      (let* ((_%$%e242778242788%_ _%stx242777%_)
             (_%$%E242780242792%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242778242788%_)))
             (_%$%E242779242824%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242778242788%_)
                    (let ((_%$%e242781242796%_
                           (##fast-call gx#syntax-e _%$%e242778242788%_)))
                      (let ((_%$%hd242782242799%_ (##car _%$%e242781242796%_))
                            (_%$%tl242783242801%_ (##cdr _%$%e242781242796%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242783242801%_)
                            (let ((_%$%e242784242804%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242783242801%_)))
                              (let ((_%$%hd242785242807%_
                                     (##car _%$%e242784242804%_))
                                    (_%$%tl242786242809%_
                                     (##cdr _%$%e242784242804%_)))
                                (let* ((_%hd242812%_ _%$%hd242785242807%_)
                                       (_%body242814%_ _%$%tl242786242809%_))
                                  (if (gx#core-expand-let-bind-syntax?
                                       _%hd242812%_)
                                      (##fast-call
                                       call-with-parameters__1
                                       (lambda ()
                                         (##fast-call
                                          gx#stx-for-each2
                                          gx#core-expand-let-bind-syntax!
                                          _%hd242812%_
                                          (make-list
                                           (##fast-call
                                            gx#stx-length
                                            _%hd242812%_)
                                           '#!void))
                                         (##fast-call
                                          gx#stx-for-each2
                                          (lambda (_%$%g242816242819%_
                                                   _%$%g242817242821%_)
                                            (gx#core-expand-let-bind-syntax!__%
                                             _%$%g242816242819%_
                                             _%$%g242817242821%_
                                             '#t))
                                          _%hd242812%_
                                          (##fast-call
                                           gx#stx-map1
                                           gx#core-expand-let-bind-syntax-expression
                                           _%hd242812%_))
                                         (gx#core-expand-local-block
                                          _%stx242777%_
                                          _%body242814%_))
                                       gx#current-expander-context
                                       (let ((__obj244920
                                              (##structure
                                               gx#local-context::t
                                               '#f
                                               '#f
                                               '#f
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          gx#local-context:::init!__0
                                          __obj244920)
                                         __obj244920))
                                      (_%$%E242780242792%_)))))
                            (_%$%E242780242792%_))))
                    (_%$%E242780242792%_)))))
        (_%$%E242779242824%_))))
  (define gx#core-expand-let-bind-syntax?
    (lambda (_%stx242734%_)
      (if (##fast-call gx#stx-list? _%stx242734%_)
          (##fast-call
           gx#stx-andmap
           (lambda (_%bind242736%_)
             (let* ((_%$%e242737242747%_ _%bind242736%_)
                    (_%$%E242739242751%_ (lambda () '#f))
                    (_%$%E242738242773%_
                     (lambda ()
                       (if (##fast-call gx#stx-pair? _%$%e242737242747%_)
                           (let ((_%$%e242740242755%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%e242737242747%_)))
                             (let ((_%$%hd242741242758%_
                                    (##car _%$%e242740242755%_))
                                   (_%$%tl242742242760%_
                                    (##cdr _%$%e242740242755%_)))
                               (let ((_%hd242763%_ _%$%hd242741242758%_))
                                 (if (##fast-call
                                      gx#stx-pair?
                                      _%$%tl242742242760%_)
                                     (let ((_%$%e242743242765%_
                                            (##fast-call
                                             gx#syntax-e
                                             _%$%tl242742242760%_)))
                                       (let ((_%$%hd242744242768%_
                                              (##car _%$%e242743242765%_))
                                             (_%$%tl242745242770%_
                                              (##cdr _%$%e242743242765%_)))
                                         (if (##fast-call
                                              gx#stx-null?
                                              _%$%tl242745242770%_)
                                             (##fast-call
                                              gx#identifier?
                                              _%hd242763%_)
                                             (_%$%E242739242751%_))))
                                     (_%$%E242739242751%_)))))
                           (_%$%E242739242751%_)))))
               (_%$%E242738242773%_)))
           _%stx242734%_)
          '#f)))
  (define gx#core-expand-let-bind-syntax-expression
    (lambda (_%bind242690%_)
      (let* ((_%$%e242691242701%_ _%bind242690%_)
             (_%$%E242693242705%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242691242701%_)))
             (_%$%E242692242730%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242691242701%_)
                    (let ((_%$%e242694242709%_
                           (##fast-call gx#syntax-e _%$%e242691242701%_)))
                      (let ((_%$%hd242695242712%_ (##car _%$%e242694242709%_))
                            (_%$%tl242696242714%_ (##cdr _%$%e242694242709%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242696242714%_)
                            (let ((_%$%e242697242717%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242696242714%_)))
                              (let ((_%$%hd242698242720%_
                                     (##car _%$%e242697242717%_))
                                    (_%$%tl242699242722%_
                                     (##cdr _%$%e242697242717%_)))
                                (let ((_%expr242725%_ _%$%hd242698242720%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242699242722%_)
                                      (let ((_g244944_
                                             (##fast-call
                                              gx#core-expand-expression+1
                                              _%expr242725%_)))
                                        (begin
                                          #!void
                                          (let ((_%_242727%_
                                                 (##values-ref _g244944_ 0))
                                                (_%e242728%_
                                                 (##values-ref _g244944_ 1)))
                                            _%e242728%_)))
                                      (_%$%E242693242705%_)))))
                            (_%$%E242693242705%_))))
                    (_%$%E242693242705%_)))))
        (_%$%E242692242730%_))))
  (define gx#core-expand-let-bind-syntax!__%
    (lambda (_%bind242635%_ _%e242636%_ _%rebind?242637%_)
      (let* ((_%$%e242638242648%_ _%bind242635%_)
             (_%$%E242640242652%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242638242648%_)))
             (_%$%E242639242674%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242638242648%_)
                    (let ((_%$%e242641242656%_
                           (##fast-call gx#syntax-e _%$%e242638242648%_)))
                      (let ((_%$%hd242642242659%_ (##car _%$%e242641242656%_))
                            (_%$%tl242643242661%_ (##cdr _%$%e242641242656%_)))
                        (let ((_%id242664%_ _%$%hd242642242659%_))
                          (if (##fast-call gx#stx-pair? _%$%tl242643242661%_)
                              (let ((_%$%e242644242666%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl242643242661%_)))
                                (let ((_%$%hd242645242669%_
                                       (##car _%$%e242644242666%_))
                                      (_%$%tl242646242671%_
                                       (##cdr _%$%e242644242666%_)))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242646242671%_)
                                      (gx#core-bind-syntax!__1
                                       _%id242664%_
                                       _%e242636%_
                                       _%rebind?242637%_)
                                      (_%$%E242640242652%_))))
                              (_%$%E242640242652%_)))))
                    (_%$%E242640242652%_)))))
        (_%$%E242639242674%_))))
  (define gx#core-expand-let-bind-syntax!__0
    (lambda (_%bind242681%_ _%e242682%_)
      (let ((_%rebind?242684%_ '#f))
        (gx#core-expand-let-bind-syntax!__%
         _%bind242681%_
         _%e242682%_
         _%rebind?242684%_))))
  (define gx#core-expand-let-bind-syntax!
    (lambda (_g244945_ _g244946_ #!optional (_g244947_ '#!missing-argument))
      (cond ((##eq? _g244947_ '#!missing-argument)
             (gx#core-expand-let-bind-syntax!__0 _g244945_ _g244946_))
            (else
             (gx#core-expand-let-bind-syntax!__%
              _g244945_
              _g244946_
              _g244947_)))))
  (define gx#core-expand-expression%
    (lambda (_%stx242593%_)
      (let* ((_%$%e242594242604%_ _%stx242593%_)
             (_%$%E242596242608%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242594242604%_)))
             (_%$%E242595242630%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242594242604%_)
                    (let ((_%$%e242597242612%_
                           (##fast-call gx#syntax-e _%$%e242594242604%_)))
                      (let ((_%$%hd242598242615%_ (##car _%$%e242597242612%_))
                            (_%$%tl242599242617%_ (##cdr _%$%e242597242612%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242599242617%_)
                            (let ((_%$%e242600242620%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242599242617%_)))
                              (let ((_%$%hd242601242623%_
                                     (##car _%$%e242600242620%_))
                                    (_%$%tl242602242625%_
                                     (##cdr _%$%e242600242620%_)))
                                (let ((_%expr242628%_ _%$%hd242601242623%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242602242625%_)
                                      (##fast-call
                                       gx#core-expand-expression
                                       _%expr242628%_)
                                      (_%$%E242596242608%_)))))
                            (_%$%E242596242608%_))))
                    (_%$%E242596242608%_)))))
        (_%$%E242595242630%_))))
  (define gx#core-expand-quote%
    (lambda (_%stx242552%_)
      (let* ((_%$%e242553242563%_ _%stx242552%_)
             (_%$%E242555242567%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242553242563%_)))
             (_%$%E242554242589%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242553242563%_)
                    (let ((_%$%e242556242571%_
                           (##fast-call gx#syntax-e _%$%e242553242563%_)))
                      (let ((_%$%hd242557242574%_ (##car _%$%e242556242571%_))
                            (_%$%tl242558242576%_ (##cdr _%$%e242556242571%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242558242576%_)
                            (let ((_%$%e242559242579%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242558242576%_)))
                              (let ((_%$%hd242560242582%_
                                     (##car _%$%e242559242579%_))
                                    (_%$%tl242561242584%_
                                     (##cdr _%$%e242559242579%_)))
                                (let ((_%e242587%_ _%$%hd242560242582%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242561242584%_)
                                      (##fast-call
                                       gx#core-quote-syntax__1
                                       (cons (##fast-call
                                              gx#core-quote-syntax__0
                                              '%#quote)
                                             (cons (##fast-call
                                                    gx#syntax->datum
                                                    _%e242587%_)
                                                   '()))
                                       (##fast-call
                                        gx#stx-source
                                        _%stx242552%_))
                                      (_%$%E242555242567%_)))))
                            (_%$%E242555242567%_))))
                    (_%$%E242555242567%_)))))
        (_%$%E242554242589%_))))
  (define gx#core-expand-quote-syntax%
    (lambda (_%stx242511%_)
      (let* ((_%$%e242512242522%_ _%stx242511%_)
             (_%$%E242514242526%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242512242522%_)))
             (_%$%E242513242548%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242512242522%_)
                    (let ((_%$%e242515242530%_
                           (##fast-call gx#syntax-e _%$%e242512242522%_)))
                      (let ((_%$%hd242516242533%_ (##car _%$%e242515242530%_))
                            (_%$%tl242517242535%_ (##cdr _%$%e242515242530%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242517242535%_)
                            (let ((_%$%e242518242538%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242517242535%_)))
                              (let ((_%$%hd242519242541%_
                                     (##car _%$%e242518242538%_))
                                    (_%$%tl242520242543%_
                                     (##cdr _%$%e242518242538%_)))
                                (let ((_%e242546%_ _%$%hd242519242541%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242520242543%_)
                                      (##fast-call
                                       gx#core-quote-syntax__1
                                       (cons (##fast-call
                                              gx#core-quote-syntax__0
                                              '%#quote-syntax)
                                             (cons (##fast-call
                                                    gx#core-quote-syntax__0
                                                    _%e242546%_)
                                                   '()))
                                       (##fast-call
                                        gx#stx-source
                                        _%stx242511%_))
                                      (_%$%E242514242526%_)))))
                            (_%$%E242514242526%_))))
                    (_%$%E242514242526%_)))))
        (_%$%E242513242548%_))))
  (define gx#core-expand-call%
    (lambda (_%stx242405%_)
      (letrec ((_%expand-runtime-call242407%_
                (lambda (_%rator-expr242508%_ _%args242509%_)
                  (##fast-call
                   gx#core-quote-syntax__1
                   (gx#core-cons*
                    '%#call
                    _%rator-expr242508%_
                    (##fast-call
                     gx#stx-map1
                     gx#core-expand-expression
                     _%args242509%_))
                   (##fast-call gx#stx-source _%stx242405%_)))))
        (let* ((_%$%e242408242418%_ _%stx242405%_)
               (_%$%E242410242422%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e242408242418%_)))
               (_%$%E242409242504%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e242408242418%_)
                      (let ((_%$%e242411242426%_
                             (##fast-call gx#syntax-e _%$%e242408242418%_)))
                        (let ((_%$%hd242412242429%_
                               (##car _%$%e242411242426%_))
                              (_%$%tl242413242431%_
                               (##cdr _%$%e242411242426%_)))
                          (if (##fast-call gx#stx-pair? _%$%tl242413242431%_)
                              (let ((_%$%e242414242434%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl242413242431%_)))
                                (let ((_%$%hd242415242437%_
                                       (##car _%$%e242414242434%_))
                                      (_%$%tl242416242439%_
                                       (##cdr _%$%e242414242434%_)))
                                  (let* ((_%rator242442%_ _%$%hd242415242437%_)
                                         (_%args242444%_ _%$%tl242416242439%_))
                                    (if (##fast-call
                                         gx#stx-list?
                                         _%args242444%_)
                                        (let* ((_%rator-expr242446%_
                                                (##fast-call
                                                 gx#core-expand-expression
                                                 _%rator242442%_))
                                               (_%$%e242447242457%_
                                                _%rator-expr242446%_)
                                               (_%$%E242449242461%_
                                                (lambda ()
                                                  (_%expand-runtime-call242407%_
                                                   _%rator-expr242446%_
                                                   _%args242444%_)))
                                               (_%$%E242448242500%_
                                                (lambda ()
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%e242447242457%_)
                                                      (let ((_%$%e242450242465%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%e242447242457%_)))
                                                        (let ((_%$%hd242451242468%_
                                                               (##car _%$%e242450242465%_))
                                                              (_%$%tl242452242470%_
                                                               (##cdr _%$%e242450242465%_)))
                                                          (if (and (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#identifier?
                            _%$%hd242451242468%_)
                           (##fast-call
                            gx#core-identifier=?
                            _%$%hd242451242468%_
                            '%#ref))
                      (if (##fast-call gx#stx-pair? _%$%tl242452242470%_)
                          (let ((_%$%e242453242473%_
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%tl242452242470%_)))
                            (let ((_%$%hd242454242476%_
                                   (##car _%$%e242453242473%_))
                                  (_%$%tl242455242478%_
                                   (##cdr _%$%e242453242473%_)))
                              (let ((_%id242481%_ _%$%hd242454242476%_))
                                (if (##fast-call
                                     gx#stx-null?
                                     _%$%tl242455242478%_)
                                    (let ((_%$e242483%_
                                           (##fast-call
                                            gx#resolve-identifier__0
                                            _%id242481%_)))
                                      (if _%$e242483%_
                                          (let ((_%bind242486%_ _%$e242483%_))
                                            (let _%again242488%_ ((_%bind242490%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%bind242486%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ((_%$e242492%_
                                                     (if (##structure-instance-of?
                                                          _%bind242490%_
                                                          'gx#runtime-binding::t)
                                                         (##unchecked-structure-ref
                                                          _%bind242490%_
                                                          '6
                                                          '#f
                                                          '#f)
                                                         '#f)))
                                                (if _%$e242492%_
                                                    (let ((_%macro242495%_
                                                           _%$e242492%_))
                                                      (##fast-call
                                                       gx#core-expand-expression
                                                       (##fast-call
                                                        gx#stx-wrap-source
                                                        (cons _%macro242495%_
                                                              _%args242444%_)
                                                        (##fast-call
                                                         gx#stx-source
                                                         _%stx242405%_))))
                                                    (if (##structure-direct-instance-of?
                                                         _%bind242490%_
                                                         'gx#import-binding::t)
                                                        (_%again242488%_
                                                         (##unchecked-structure-ref
                                                          _%bind242490%_
                                                          '5
                                                          '#f
                                                          '#f))
                                                        (_%expand-runtime-call242407%_
                                                         _%rator-expr242446%_
                                                         _%args242444%_))))))
                                          (_%expand-runtime-call242407%_
                                           _%rator-expr242446%_
                                           _%args242444%_)))
                                    (_%$%E242449242461%_)))))
                          (_%$%E242449242461%_))
                      (_%$%E242449242461%_))))
              (_%$%E242449242461%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (_%$%E242448242500%_))
                                        (_%$%E242410242422%_)))))
                              (_%$%E242410242422%_))))
                      (_%$%E242410242422%_)))))
          (_%$%E242409242504%_)))))
  (define gx#core-expand-if%
    (lambda (_%stx242338%_)
      (let* ((_%$%e242339242355%_ _%stx242338%_)
             (_%$%E242341242359%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242339242355%_)))
             (_%$%E242340242401%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242339242355%_)
                    (let ((_%$%e242342242363%_
                           (##fast-call gx#syntax-e _%$%e242339242355%_)))
                      (let ((_%$%hd242343242366%_ (##car _%$%e242342242363%_))
                            (_%$%tl242344242368%_ (##cdr _%$%e242342242363%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242344242368%_)
                            (let ((_%$%e242345242371%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242344242368%_)))
                              (let ((_%$%hd242346242374%_
                                     (##car _%$%e242345242371%_))
                                    (_%$%tl242347242376%_
                                     (##cdr _%$%e242345242371%_)))
                                (let ((_%test242379%_ _%$%hd242346242374%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl242347242376%_)
                                      (let ((_%$%e242348242381%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl242347242376%_)))
                                        (let ((_%$%hd242349242384%_
                                               (##car _%$%e242348242381%_))
                                              (_%$%tl242350242386%_
                                               (##cdr _%$%e242348242381%_)))
                                          (let ((_%K242389%_
                                                 _%$%hd242349242384%_))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl242350242386%_)
                                                (let ((_%$%e242351242391%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl242350242386%_)))
                                                  (let ((_%$%hd242352242394%_
                                                         (##car _%$%e242351242391%_))
                                                        (_%$%tl242353242396%_
                                                         (##cdr _%$%e242351242391%_)))
                                                    (let ((_%E242399%_
                                                           _%$%hd242352242394%_))
                                                      (if (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl242353242396%_)
                                                          (##fast-call
                                                           gx#core-quote-syntax__1
                                                           (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#core-quote-syntax__0
                          '%#if)
                         (cons (##fast-call
                                gx#core-expand-expression
                                _%test242379%_)
                               (cons (##fast-call
                                      gx#core-expand-expression
                                      _%K242389%_)
                                     (cons (##fast-call
                                            gx#core-expand-expression
                                            _%E242399%_)
                                           '()))))
                   (##fast-call gx#stx-source _%stx242338%_))
                  (_%$%E242341242359%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E242341242359%_)))))
                                      (_%$%E242341242359%_)))))
                            (_%$%E242341242359%_))))
                    (_%$%E242341242359%_)))))
        (_%$%E242340242401%_))))
  (define gx#core-expand-ref%
    (lambda (_%stx242297%_)
      (let* ((_%$%e242298242308%_ _%stx242297%_)
             (_%$%E242300242312%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242298242308%_)))
             (_%$%E242299242334%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242298242308%_)
                    (let ((_%$%e242301242316%_
                           (##fast-call gx#syntax-e _%$%e242298242308%_)))
                      (let ((_%$%hd242302242319%_ (##car _%$%e242301242316%_))
                            (_%$%tl242303242321%_ (##cdr _%$%e242301242316%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242303242321%_)
                            (let ((_%$%e242304242324%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242303242321%_)))
                              (let ((_%$%hd242305242327%_
                                     (##car _%$%e242304242324%_))
                                    (_%$%tl242306242329%_
                                     (##cdr _%$%e242304242324%_)))
                                (let ((_%id242332%_ _%$%hd242305242327%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242306242329%_)
                                      (if (##fast-call
                                           gx#identifier?
                                           _%id242332%_)
                                          (##fast-call
                                           gx#core-quote-syntax__1
                                           (cons (##fast-call
                                                  gx#core-quote-syntax__0
                                                  '%#ref)
                                                 (cons (gx#core-quote-runtime-ref
                                                        _%id242332%_
                                                        _%stx242297%_)
                                                       '()))
                                           (##fast-call
                                            gx#stx-source
                                            _%stx242297%_))
                                          (_%$%E242300242312%_))
                                      (_%$%E242300242312%_)))))
                            (_%$%E242300242312%_))))
                    (_%$%E242300242312%_)))))
        (_%$%E242299242334%_))))
  (define gx#core-expand-setq%
    (lambda (_%stx242201%_)
      (let* ((_%$%e242202242215%_ _%stx242201%_)
             (_%$%E242204242219%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242202242215%_)))
             (_%$%E242203242293%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242202242215%_)
                    (let ((_%$%e242205242223%_
                           (##fast-call gx#syntax-e _%$%e242202242215%_)))
                      (let ((_%$%hd242206242226%_ (##car _%$%e242205242223%_))
                            (_%$%tl242207242228%_ (##cdr _%$%e242205242223%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242207242228%_)
                            (let ((_%$%e242208242231%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242207242228%_)))
                              (let ((_%$%hd242209242234%_
                                     (##car _%$%e242208242231%_))
                                    (_%$%tl242210242236%_
                                     (##cdr _%$%e242208242231%_)))
                                (let ((_%id242239%_ _%$%hd242209242234%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl242210242236%_)
                                      (let ((_%$%e242211242241%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl242210242236%_)))
                                        (let ((_%$%hd242212242244%_
                                               (##car _%$%e242211242241%_))
                                              (_%$%tl242213242246%_
                                               (##cdr _%$%e242211242241%_)))
                                          (let ((_%expr242249%_
                                                 _%$%hd242212242244%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl242213242246%_)
                                                (if (##fast-call
                                                     gx#identifier?
                                                     _%id242239%_)
                                                    (let* ((_%bind242251%_
                                                            (##fast-call
                                                             gx#resolve-identifier__0
                                                             _%id242239%_))
                                                           (_%type242253%_
                                                            (if (##structure-instance-of?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%bind242251%_
                         'gx#runtime-binding::t)
                        (##unchecked-structure-ref _%bind242251%_ '5 '#f '#f)
                        '#f))
                   (_%check242255%_
                    (if _%type242253%_
                        (##fast-call
                         method-ref
                         _%type242253%_
                         ':check-assignment)
                        '#f))
                   (_%module?242257%_
                    (##structure-instance-of?
                     _%bind242251%_
                     'gx#module-binding::t))
                   (_%own?242275%_
                    (if _%module?242257%_
                        (eq? (##unchecked-structure-ref
                              _%bind242251%_
                              '8
                              '#f
                              '#f)
                             (##fast-call gx#core-context-top__0))
                        '#f)))
              (if (or (##structure-instance-of?
                       _%bind242251%_
                       'gx#extern-binding::t)
                      (if _%bind242251%_
                          '#f
                          (##fast-call
                           gx#core-extern-symbol?
                           (##fast-call gx#stx-e _%id242239%_))))
                  (gx#raise-syntax-error
                   '#f
                   '"Cannot assign an extern binding"
                   _%stx242201%_
                   _%id242239%_)
                  (if (and _%module?242257%_
                           (if _%own?242275%_
                               '#f
                               (not (##unchecked-structure-ref
                                     _%bind242251%_
                                     '7
                                     '#f
                                     '#f))))
                      (gx#raise-syntax-error
                       '#f
                       '"Cannot assign an imported binding without a set! in its defining module"
                       _%stx242201%_
                       _%id242239%_)
                      (if (and _%module?242257%_
                               (if _%own?242275%_ '#f (not _%check242255%_)))
                          (gx#raise-syntax-error
                           '#f
                           '"Imported assignment requires a declared binding type; use a setter from the defining module"
                           _%stx242201%_
                           _%id242239%_)
                          '#!void)))
              (let* ((_%target242284%_
                      (gx#core-quote-runtime-ref _%id242239%_ _%stx242201%_))
                     (_%guard242286%_
                      (if (##structure-instance-of?
                           _%bind242251%_
                           'gx#local-binding::t)
                          (if (##unchecked-structure-ref
                               _%bind242251%_
                               '4
                               '#f
                               '#f)
                              (##fast-call
                               pgetq__0
                               'check-assignment:
                               (##unchecked-structure-ref
                                _%bind242251%_
                                '4
                                '#f
                                '#f))
                              '#f)
                          '#f))
                     (_%value242288%_
                      (if _%guard242286%_
                          (gx#core-list '%#call _%guard242286%_ _%expr242249%_)
                          _%expr242249%_))
                     (_%rhs242290%_
                      (##fast-call
                       gx#core-expand-expression
                       (if _%check242255%_
                           (_%check242255%_
                            _%type242253%_
                            _%id242239%_
                            _%value242288%_)
                           _%value242288%_))))
                (if (##structure-instance-of?
                     _%bind242251%_
                     'gx#runtime-binding::t)
                    (##unchecked-structure-set! _%bind242251%_ '#t '7 '#f '#f)
                    '#!void)
                (##fast-call
                 gx#core-quote-syntax__1
                 (cons (##fast-call gx#core-quote-syntax__0 '%#set!)
                       (cons _%target242284%_ (cons _%rhs242290%_ '())))
                 (##fast-call gx#stx-source _%stx242201%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E242204242219%_))
                                                (_%$%E242204242219%_)))))
                                      (_%$%E242204242219%_)))))
                            (_%$%E242204242219%_))))
                    (_%$%E242204242219%_)))))
        (_%$%E242203242293%_))))
  (define gx#macro-expand-extern
    (lambda (_%stx242046%_)
      (letrec ((_%generate242048%_
                (lambda (_%body242078%_)
                  (let _%lp242080%_ ((_%rest242082%_ _%body242078%_)
                                     (_%ns242083%_
                                      (##fast-call
                                       gx#core-context-namespace__0))
                                     (_%r242084%_ '()))
                    (let* ((_%$%e242085242100%_ _%rest242082%_)
                           (_%$%E242098242104%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid syntax-case clause"
                               _%$%e242085242100%_)))
                           (_%$%E242094242108%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-null?
                                   _%$%e242085242100%_)
                                  (reverse _%r242084%_)
                                  (_%$%E242098242104%_))))
                           (_%$%E242087242165%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%e242085242100%_)
                                  (let ((_%$%e242095242112%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%e242085242100%_)))
                                    (let ((_%$%hd242096242115%_
                                           (##car _%$%e242095242112%_))
                                          (_%$%tl242097242117%_
                                           (##cdr _%$%e242095242112%_)))
                                      (let* ((_%hd242120%_
                                              _%$%hd242096242115%_)
                                             (_%rest242122%_
                                              _%$%tl242097242117%_))
                                        (if (##fast-call
                                             gx#identifier?
                                             _%hd242120%_)
                                            (_%lp242080%_
                                             _%rest242122%_
                                             _%ns242083%_
                                             (cons (cons _%hd242120%_
                                                         (cons (if _%ns242083%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#stx-identifier
                            _%hd242120%_
                            _%ns242083%_
                            '"#"
                            _%hd242120%_)
                           _%hd242120%_)
                       '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%r242084%_))
                                            (let* ((_%$%e242123242133%_
                                                    _%hd242120%_)
                                                   (_%$%E242125242137%_
                                                    (lambda ()
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid syntax-case clause"
                                                       _%$%e242123242133%_)))
                                                   (_%$%E242124242161%_
                                                    (lambda ()
                                                      (if (##fast-call
                                                           gx#stx-pair?
                                                           _%$%e242123242133%_)
                                                          (let ((_%$%e242126242141%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#syntax-e _%$%e242123242133%_)))
                    (let ((_%$%hd242127242144%_ (##car _%$%e242126242141%_))
                          (_%$%tl242128242146%_ (##cdr _%$%e242126242141%_)))
                      (let ((_%id242149%_ _%$%hd242127242144%_))
                        (if (##fast-call gx#stx-pair? _%$%tl242128242146%_)
                            (let ((_%$%e242129242151%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242128242146%_)))
                              (let ((_%$%hd242130242154%_
                                     (##car _%$%e242129242151%_))
                                    (_%$%tl242131242156%_
                                     (##cdr _%$%e242129242151%_)))
                                (let ((_%eid242159%_ _%$%hd242130242154%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl242131242156%_)
                                      (if (and (##fast-call
                                                gx#identifier?
                                                _%id242149%_)
                                               (##fast-call
                                                gx#identifier?
                                                _%eid242159%_))
                                          (_%lp242080%_
                                           _%rest242122%_
                                           _%ns242083%_
                                           (cons (cons _%id242149%_
                                                       (cons _%eid242159%_
                                                             '()))
                                                 _%r242084%_))
                                          (_%$%E242125242137%_))
                                      (_%$%E242125242137%_)))))
                            (_%$%E242125242137%_)))))
                  (_%$%E242125242137%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%E242124242161%_))))))
                                  (_%$%E242094242108%_))))
                           (_%$%E242086242197%_
                            (lambda ()
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%e242085242100%_)
                                  (let ((_%$%e242088242169%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%e242085242100%_)))
                                    (let ((_%$%hd242089242172%_
                                           (##car _%$%e242088242169%_))
                                          (_%$%tl242090242174%_
                                           (##cdr _%$%e242088242169%_)))
                                      (if (eq? (##fast-call
                                                gx#stx-e
                                                _%$%hd242089242172%_)
                                               'namespace:)
                                          (if (##fast-call
                                               gx#stx-pair?
                                               _%$%tl242090242174%_)
                                              (let ((_%$%e242091242177%_
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl242090242174%_)))
                                                (let ((_%$%hd242092242180%_
                                                       (##car _%$%e242091242177%_))
                                                      (_%$%tl242093242182%_
                                                       (##cdr _%$%e242091242177%_)))
                                                  (let* ((_%ns242185%_
                                                          _%$%hd242092242180%_)
                                                         (_%rest242187%_
                                                          _%$%tl242093242182%_)
                                                         (_%ns242195%_
                                                          (if (##fast-call
                                                               gx#identifier?
                                                               _%ns242185%_)
                                                              (symbol->string
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%ns242185%_))
                                                              (if (or (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               gx#stx-string?
                               _%ns242185%_)
                              (##fast-call gx#stx-false? _%ns242185%_))
                          (##fast-call gx#stx-e _%ns242185%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; extern expects namespace identifier"
                           _%stx242046%_
                           _%ns242185%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%lp242080%_
                                                     _%rest242187%_
                                                     _%ns242195%_
                                                     _%r242084%_))))
                                              (_%$%E242087242165%_))
                                          (_%$%E242087242165%_))))
                                  (_%$%E242087242165%_)))))
                      (_%$%E242086242197%_))))))
        (let* ((_%$%e242049242056%_ _%stx242046%_)
               (_%$%E242051242060%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e242049242056%_)))
               (_%$%E242050242074%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e242049242056%_)
                      (let ((_%$%e242052242064%_
                             (##fast-call gx#syntax-e _%$%e242049242056%_)))
                        (let ((_%$%hd242053242067%_
                               (##car _%$%e242052242064%_))
                              (_%$%tl242054242069%_
                               (##cdr _%$%e242052242064%_)))
                          (let ((_%body242072%_ _%$%tl242054242069%_))
                            (if (##fast-call gx#stx-list? _%body242072%_)
                                (##fast-call
                                 gx#core-cons
                                 '%#extern
                                 (_%generate242048%_ _%body242072%_))
                                (_%$%E242051242060%_)))))
                      (_%$%E242051242060%_)))))
          (_%$%E242050242074%_)))))
  (define gx#macro-expand-lambda%
    (lambda (_%stx242003%_)
      (let* ((_%$%e242004242014%_ _%stx242003%_)
             (_%$%E242006242018%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e242004242014%_)))
             (_%$%E242005242042%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e242004242014%_)
                    (let ((_%$%e242007242022%_
                           (##fast-call gx#syntax-e _%$%e242004242014%_)))
                      (let ((_%$%hd242008242025%_ (##car _%$%e242007242022%_))
                            (_%$%tl242009242027%_ (##cdr _%$%e242007242022%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl242009242027%_)
                            (let ((_%$%e242010242030%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl242009242027%_)))
                              (let ((_%$%hd242011242033%_
                                     (##car _%$%e242010242030%_))
                                    (_%$%tl242012242035%_
                                     (##cdr _%$%e242010242030%_)))
                                (let* ((_%hd242038%_ _%$%hd242011242033%_)
                                       (_%body242040%_ _%$%tl242012242035%_))
                                  (if (and (##fast-call
                                            gx#stx-andmap
                                            gx#identifier?
                                            _%hd242038%_)
                                           (##fast-call
                                            gx#stx-list?
                                            _%body242040%_)
                                           (not (##fast-call
                                                 gx#stx-null?
                                                 _%body242040%_)))
                                      (gx#core-cons*
                                       '%#lambda
                                       (##fast-call
                                        gx#stx-map1
                                        identity
                                        _%hd242038%_)
                                       _%body242040%_)
                                      (_%$%E242006242018%_)))))
                            (_%$%E242006242018%_))))
                    (_%$%E242006242018%_)))))
        (_%$%E242005242042%_))))
  (define gx#macro-expand-case-lambda
    (lambda (_%stx241939%_)
      (letrec ((_%generate241941%_
                (lambda (_%clause241971%_)
                  (let* ((_%$%e241972241979%_ _%clause241971%_)
                         (_%$%E241974241983%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; malformed clause"
                             _%stx241939%_
                             _%clause241971%_)))
                         (_%$%E241973241999%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e241972241979%_)
                                (let ((_%$%e241975241987%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e241972241979%_)))
                                  (let ((_%$%hd241976241990%_
                                         (##car _%$%e241975241987%_))
                                        (_%$%tl241977241992%_
                                         (##cdr _%$%e241975241987%_)))
                                    (let* ((_%hd241995%_ _%$%hd241976241990%_)
                                           (_%body241997%_
                                            _%$%tl241977241992%_))
                                      (if (and (##fast-call
                                                gx#stx-andmap
                                                gx#identifier?
                                                _%hd241995%_)
                                               (##fast-call
                                                gx#stx-list?
                                                _%body241997%_)
                                               (not (##fast-call
                                                     gx#stx-null?
                                                     _%body241997%_)))
                                          (##fast-call
                                           gx#stx-wrap-source
                                           (cons (##fast-call
                                                  gx#stx-map1
                                                  identity
                                                  _%hd241995%_)
                                                 _%body241997%_)
                                           (##fast-call
                                            gx#stx-source
                                            _%clause241971%_))
                                          (_%$%E241974241983%_)))))
                                (_%$%E241974241983%_)))))
                    (_%$%E241973241999%_)))))
        (let* ((_%$%e241942241949%_ _%stx241939%_)
               (_%$%E241944241953%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e241942241949%_)))
               (_%$%E241943241967%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e241942241949%_)
                      (let ((_%$%e241945241957%_
                             (##fast-call gx#syntax-e _%$%e241942241949%_)))
                        (let ((_%$%hd241946241960%_
                               (##car _%$%e241945241957%_))
                              (_%$%tl241947241962%_
                               (##cdr _%$%e241945241957%_)))
                          (let ((_%clauses241965%_ _%$%tl241947241962%_))
                            (if (##fast-call gx#stx-list? _%clauses241965%_)
                                (##fast-call
                                 gx#core-cons
                                 '%#case-lambda
                                 (##fast-call
                                  gx#stx-map1
                                  _%generate241941%_
                                  _%clauses241965%_))
                                (_%$%E241944241953%_)))))
                      (_%$%E241944241953%_)))))
          (_%$%E241943241967%_)))))
  (define gx#macro-expand-let-values__%
    (lambda (_%stx241796%_ _%form241797%_)
      (letrec ((_%generate241799%_
                (lambda (_%bind241842%_)
                  (let* ((_%$%e241843241863%_ _%bind241842%_)
                         (_%$%E241852241867%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; malformed binding"
                             _%stx241796%_
                             _%bind241842%_)))
                         (_%$%E241845241901%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e241843241863%_)
                                (let ((_%$%e241853241871%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e241843241863%_)))
                                  (let ((_%$%hd241854241874%_
                                         (##car _%$%e241853241871%_))
                                        (_%$%tl241855241876%_
                                         (##cdr _%$%e241853241871%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%hd241854241874%_)
                                        (let ((_%$%e241859241879%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%hd241854241874%_)))
                                          (let ((_%$%hd241860241882%_
                                                 (##car _%$%e241859241879%_))
                                                (_%$%tl241861241884%_
                                                 (##cdr _%$%e241859241879%_)))
                                            (let ((_%id241887%_
                                                   _%$%hd241860241882%_))
                                              (if (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl241861241884%_)
                                                  (if (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl241855241876%_)
                                                      (let ((_%$%e241856241889%_
                                                             (##fast-call
                                                              gx#syntax-e
                                                              _%$%tl241855241876%_)))
                                                        (let ((_%$%hd241857241892%_
                                                               (##car _%$%e241856241889%_))
                                                              (_%$%tl241858241894%_
                                                               (##cdr _%$%e241856241889%_)))
                                                          (let* ((_%expr241897%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd241857241892%_)
                         (_%props241899%_ _%$%tl241858241894%_))
                    (if (and (##fast-call gx#identifier? _%id241887%_)
                             (##fast-call gx#stx-plist?__0 _%props241899%_))
                        (cons (cons _%id241887%_ '())
                              (cons _%expr241897%_ _%props241899%_))
                        (_%$%E241852241867%_)))))
              (_%$%E241852241867%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E241852241867%_)))))
                                        (_%$%E241852241867%_))))
                                (_%$%E241852241867%_))))
                         (_%$%E241844241925%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e241843241863%_)
                                (let ((_%$%e241846241905%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e241843241863%_)))
                                  (let ((_%$%hd241847241908%_
                                         (##car _%$%e241846241905%_))
                                        (_%$%tl241848241910%_
                                         (##cdr _%$%e241846241905%_)))
                                    (let ((_%ids241913%_ _%$%hd241847241908%_))
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%tl241848241910%_)
                                          (let ((_%$%e241849241915%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%tl241848241910%_)))
                                            (let ((_%$%hd241850241918%_
                                                   (##car _%$%e241849241915%_))
                                                  (_%$%tl241851241920%_
                                                   (##cdr _%$%e241849241915%_)))
                                              (let ((_%expr241923%_
                                                     _%$%hd241850241918%_))
                                                (if (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl241851241920%_)
                                                    (if (##fast-call
                                                         gx#stx-andmap
                                                         gx#identifier?
                                                         _%ids241913%_)
                                                        (cons (##fast-call
                                                               gx#stx-map1
                                                               identity
                                                               _%ids241913%_)
                                                              (cons _%expr241923%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (_%$%E241845241901%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E241845241901%_)))))
                                          (_%$%E241845241901%_)))))
                                (_%$%E241845241901%_)))))
                    (_%$%E241844241925%_)))))
        (let* ((_%$%e241800241810%_ _%stx241796%_)
               (_%$%E241802241814%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e241800241810%_)))
               (_%$%E241801241838%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e241800241810%_)
                      (let ((_%$%e241803241818%_
                             (##fast-call gx#syntax-e _%$%e241800241810%_)))
                        (let ((_%$%hd241804241821%_
                               (##car _%$%e241803241818%_))
                              (_%$%tl241805241823%_
                               (##cdr _%$%e241803241818%_)))
                          (if (##fast-call gx#stx-pair? _%$%tl241805241823%_)
                              (let ((_%$%e241806241826%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl241805241823%_)))
                                (let ((_%$%hd241807241829%_
                                       (##car _%$%e241806241826%_))
                                      (_%$%tl241808241831%_
                                       (##cdr _%$%e241806241826%_)))
                                  (let* ((_%hd241834%_ _%$%hd241807241829%_)
                                         (_%body241836%_ _%$%tl241808241831%_))
                                    (if (and (##fast-call
                                              gx#stx-list?
                                              _%hd241834%_)
                                             (##fast-call
                                              gx#stx-list?
                                              _%body241836%_)
                                             (not (##fast-call
                                                   gx#stx-null?
                                                   _%body241836%_)))
                                        (gx#core-cons*
                                         _%form241797%_
                                         (##fast-call
                                          gx#stx-map1
                                          _%generate241799%_
                                          _%hd241834%_)
                                         _%body241836%_)
                                        (_%$%E241802241814%_)))))
                              (_%$%E241802241814%_))))
                      (_%$%E241802241814%_)))))
          (_%$%E241801241838%_)))))
  (define gx#macro-expand-let-values__0
    (lambda (_%stx241932%_)
      (let ((_%form241934%_ '%#let-values))
        (gx#macro-expand-let-values__% _%stx241932%_ _%form241934%_))))
  (define gx#macro-expand-let-values
    (lambda (_g244948_ #!optional (_g244949_ '#!missing-argument))
      (cond ((##eq? _g244949_ '#!missing-argument)
             (gx#macro-expand-let-values__0 _g244948_))
            (else (gx#macro-expand-let-values__% _g244948_ _g244949_)))))
  (define gx#macro-expand-letrec-values
    (lambda (_%stx241793%_)
      (gx#macro-expand-let-values__% _%stx241793%_ '%#letrec-values)))
  (define gx#macro-expand-letrec*-values
    (lambda (_%stx241791%_)
      (gx#macro-expand-let-values__% _%stx241791%_ '%#letrec*-values)))
  (define gx#macro-expand-if
    (lambda (_%stx241682%_)
      (let* ((_%$%e241683241709%_ _%stx241682%_)
             (_%$%E241695241713%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e241683241709%_)))
             (_%$%E241685241755%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e241683241709%_)
                    (let ((_%$%e241696241717%_
                           (##fast-call gx#syntax-e _%$%e241683241709%_)))
                      (let ((_%$%hd241697241720%_ (##car _%$%e241696241717%_))
                            (_%$%tl241698241722%_ (##cdr _%$%e241696241717%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl241698241722%_)
                            (let ((_%$%e241699241725%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl241698241722%_)))
                              (let ((_%$%hd241700241728%_
                                     (##car _%$%e241699241725%_))
                                    (_%$%tl241701241730%_
                                     (##cdr _%$%e241699241725%_)))
                                (let ((_%test241733%_ _%$%hd241700241728%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl241701241730%_)
                                      (let ((_%$%e241702241735%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl241701241730%_)))
                                        (let ((_%$%hd241703241738%_
                                               (##car _%$%e241702241735%_))
                                              (_%$%tl241704241740%_
                                               (##cdr _%$%e241702241735%_)))
                                          (let ((_%K241743%_
                                                 _%$%hd241703241738%_))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl241704241740%_)
                                                (let ((_%$%e241705241745%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl241704241740%_)))
                                                  (let ((_%$%hd241706241748%_
                                                         (##car _%$%e241705241745%_))
                                                        (_%$%tl241707241750%_
                                                         (##cdr _%$%e241705241745%_)))
                                                    (let ((_%E241753%_
                                                           _%$%hd241706241748%_))
                                                      (if (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl241707241750%_)
                                                          (gx#core-list
                                                           '%#if
                                                           _%test241733%_
                                                           _%K241743%_
                                                           _%E241753%_)
                                                          (_%$%E241695241713%_)))))
                                                (_%$%E241695241713%_)))))
                                      (_%$%E241695241713%_)))))
                            (_%$%E241695241713%_))))
                    (_%$%E241695241713%_))))
             (_%$%E241684241787%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e241683241709%_)
                    (let ((_%$%e241686241759%_
                           (##fast-call gx#syntax-e _%$%e241683241709%_)))
                      (let ((_%$%hd241687241762%_ (##car _%$%e241686241759%_))
                            (_%$%tl241688241764%_ (##cdr _%$%e241686241759%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl241688241764%_)
                            (let ((_%$%e241689241767%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl241688241764%_)))
                              (let ((_%$%hd241690241770%_
                                     (##car _%$%e241689241767%_))
                                    (_%$%tl241691241772%_
                                     (##cdr _%$%e241689241767%_)))
                                (let ((_%test241775%_ _%$%hd241690241770%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl241691241772%_)
                                      (let ((_%$%e241692241777%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl241691241772%_)))
                                        (let ((_%$%hd241693241780%_
                                               (##car _%$%e241692241777%_))
                                              (_%$%tl241694241782%_
                                               (##cdr _%$%e241692241777%_)))
                                          (let ((_%K241785%_
                                                 _%$%hd241693241780%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl241694241782%_)
                                                (gx#core-list
                                                 '%#if
                                                 _%test241775%_
                                                 _%K241785%_
                                                 '#!void)
                                                (_%$%E241685241755%_)))))
                                      (_%$%E241685241755%_)))))
                            (_%$%E241685241755%_))))
                    (_%$%E241685241755%_)))))
        (_%$%E241684241787%_))))
  (define gx#free-identifier=?
    (lambda (_%xid241679%_ _%yid241680%_)
      (gx#compile-resolved-identifier=?
       _%xid241679%_
       _%yid241680%_
       (##fast-call gx#resolve-identifier__0 _%xid241679%_)
       (##fast-call gx#resolve-identifier__0 _%yid241680%_))))
  (define gx#compile-resolved-identifier=?
    (lambda (_%xid241665%_ _%yid241666%_ _%xe241667%_ _%ye241668%_)
      (if (and _%xe241667%_ _%ye241668%_)
          (let ((_%$e241671%_ (eq? _%xe241667%_ _%ye241668%_)))
            (if _%$e241671%_
                _%$e241671%_
                (if (##structure-instance-of? _%xe241667%_ 'gx#binding::t)
                    (if (##structure-instance-of? _%ye241668%_ 'gx#binding::t)
                        (eq? (##unchecked-structure-ref
                              _%xe241667%_
                              '1
                              '#f
                              '#f)
                             (##unchecked-structure-ref
                              _%ye241668%_
                              '1
                              '#f
                              '#f))
                        '#f)
                    '#f)))
          (if (or _%xe241667%_ _%ye241668%_)
              '#f
              (##fast-call gx#stx-eq? _%xid241665%_ _%yid241666%_)))))
  (define gx#bound-identifier=?
    (lambda (_%xid241646%_ _%yid241647%_)
      (letrec ((_%context241649%_
                (lambda (_%e241663%_)
                  (if (##structure-direct-instance-of?
                       _%e241663%_
                       'gx#syntax-quote::t)
                      (##unchecked-structure-ref _%e241663%_ '3 '#f '#f)
                      (gx#current-expander-context))))
               (_%marks241650%_
                (lambda (_%e241658%_)
                  (if (symbol? _%e241658%_)
                      '()
                      (if (##structure-direct-instance-of?
                           _%e241658%_
                           'gx#identifier-wrap::t)
                          (##unchecked-structure-ref _%e241658%_ '3 '#f '#f)
                          (##unchecked-structure-ref
                           _%e241658%_
                           '4
                           '#f
                           '#f)))))
               (_%unwrap241651%_
                (lambda (_%e241656%_)
                  (if (symbol? _%e241656%_)
                      _%e241656%_
                      (##fast-call gx#syntax-local-unwrap _%e241656%_)))))
        (let ((_%x241653%_ (_%unwrap241651%_ _%xid241646%_))
              (_%y241654%_ (_%unwrap241651%_ _%yid241647%_)))
          (if (##fast-call gx#stx-eq? _%x241653%_ _%y241654%_)
              (if (eq? (_%context241649%_ _%x241653%_)
                       (_%context241649%_ _%y241654%_))
                  (equal? (_%marks241650%_ _%x241653%_)
                          (_%marks241650%_ _%y241654%_))
                  '#f)
              '#f)))))
  (define gx#underscore?
    (lambda (_%stx241644%_)
      (if (##fast-call gx#identifier? _%stx241644%_)
          (##fast-call gx#core-identifier=? _%stx241644%_ '_)
          '#f)))
  (define gx#ellipsis?
    (lambda (_%stx241642%_)
      (if (##fast-call gx#identifier? _%stx241642%_)
          (##fast-call gx#core-identifier=? _%stx241642%_ '...)
          '#f)))
  (define gx#check-duplicate-identifiers__%
    (lambda (_%stx241585%_ _%where241586%_)
      (let _%lp241588%_ ((_%rest241590%_
                          (##fast-call gx#syntax->list _%stx241585%_)))
        (let* ((_%$%rest241591241599%_ _%rest241590%_)
               (_%$%else241593241607%_ (lambda () '#t))
               (_%$%K241595241620%_
                (lambda (_%rest241610%_ _%hd241611%_)
                  (if (##fast-call gx#identifier? _%hd241611%_)
                      (if (##fast-call
                           find
                           (lambda (_%$%g241613241615%_)
                             (gx#bound-identifier=?
                              _%$%g241613241615%_
                              _%hd241611%_))
                           _%rest241610%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Duplicate identifier"
                           _%where241586%_
                           _%hd241611%_)
                          (_%lp241588%_ _%rest241610%_))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad identifier"
                       _%where241586%_
                       _%hd241611%_)))))
          (if (pair? _%$%rest241591241599%_)
              (let ((_%$%hd241596241623%_ (##car _%$%rest241591241599%_))
                    (_%$%tl241597241625%_ (##cdr _%$%rest241591241599%_)))
                (let* ((_%hd241628%_ _%$%hd241596241623%_)
                       (_%rest241630%_ _%$%tl241597241625%_))
                  (_%$%K241595241620%_ _%rest241630%_ _%hd241628%_)))
              (_%$%else241593241607%_))))))
  (define gx#check-duplicate-identifiers__0
    (lambda (_%stx241635%_)
      (let ((_%where241637%_ _%stx241635%_))
        (gx#check-duplicate-identifiers__% _%stx241635%_ _%where241637%_))))
  (define gx#check-duplicate-identifiers
    (lambda (_g244950_ #!optional (_g244951_ '#!missing-argument))
      (cond ((##eq? _g244951_ '#!missing-argument)
             (gx#check-duplicate-identifiers__0 _g244950_))
            (else (gx#check-duplicate-identifiers__% _g244950_ _g244951_)))))
  (define gx#core-bind-values?
    (lambda (_%stx241577%_)
      (##fast-call
       gx#stx-andmap
       (lambda (_%x241579%_)
         (let ((_%$e241581%_ (##fast-call gx#identifier? _%x241579%_)))
           (if _%$e241581%_
               _%$e241581%_
               (##fast-call gx#stx-false? _%x241579%_))))
       _%stx241577%_)))
  (define gx#core-bind-values!__%
    (lambda (_%stx241541%_ _%rebind?241542%_ _%phi241543%_ _%ctx241544%_)
      (##fast-call
       gx#stx-for-each1
       (lambda (_%id241546%_)
         (if (##fast-call gx#identifier? _%id241546%_)
             (gx#core-bind-runtime!__%
              _%id241546%_
              _%rebind?241542%_
              _%phi241543%_
              _%ctx241544%_)
             '#!void))
       _%stx241541%_)))
  (define gx#core-bind-values!__0
    (lambda (_%stx241551%_)
      (let* ((_%rebind?241553%_ '#f)
             (_%phi241555%_ (gx#current-expander-phi))
             (_%ctx241557%_ (gx#current-expander-context)))
        (gx#core-bind-values!__%
         _%stx241551%_
         _%rebind?241553%_
         _%phi241555%_
         _%ctx241557%_))))
  (define gx#core-bind-values!__1
    (lambda (_%stx241559%_ _%rebind?241560%_)
      (let* ((_%phi241562%_ (gx#current-expander-phi))
             (_%ctx241564%_ (gx#current-expander-context)))
        (gx#core-bind-values!__%
         _%stx241559%_
         _%rebind?241560%_
         _%phi241562%_
         _%ctx241564%_))))
  (define gx#core-bind-values!__2
    (lambda (_%stx241566%_ _%rebind?241567%_ _%phi241568%_)
      (let ((_%ctx241570%_ (gx#current-expander-context)))
        (gx#core-bind-values!__%
         _%stx241566%_
         _%rebind?241567%_
         _%phi241568%_
         _%ctx241570%_))))
  (define gx#core-bind-values!
    (lambda (_g244952_
             #!optional
             (_g244953_ '#!missing-argument)
             (_g244954_ '#!missing-argument)
             (_g244955_ '#!missing-argument))
      (cond ((##eq? _g244953_ '#!missing-argument)
             (gx#core-bind-values!__0 _g244952_))
            ((##eq? _g244954_ '#!missing-argument)
             (gx#core-bind-values!__1 _g244952_ _g244953_))
            ((##eq? _g244955_ '#!missing-argument)
             (gx#core-bind-values!__2 _g244952_ _g244953_ _g244954_))
            (else
             (gx#core-bind-values!__%
              _g244952_
              _g244953_
              _g244954_
              _g244955_)))))
  (define gx#core-quote-bind-values
    (lambda (_%stx241536%_)
      (##fast-call
       gx#stx-map1
       (lambda (_%x241538%_)
         (if (##fast-call gx#identifier? _%x241538%_)
             (##fast-call gx#core-quote-syntax__0 _%x241538%_)
             '#f))
       _%stx241536%_)))
  (define gx#core-runtime-ref?
    (lambda (_%stx241529%_)
      (if (##fast-call gx#identifier? _%stx241529%_)
          (let* ((_%bind241531%_
                  (##fast-call gx#resolve-identifier__0 _%stx241529%_))
                 (_%$e241533%_ (not _%bind241531%_)))
            (if _%$e241533%_
                _%$e241533%_
                (##structure-instance-of?
                 _%bind241531%_
                 'gx#runtime-binding::t)))
          '#f)))
  (define gx#core-quote-runtime-ref
    (lambda (_%id241508%_ _%form241509%_)
      (let* ((_%sealed241511%_
              (##fast-call gx#sealed-syntax-unwrap _%id241508%_))
             (_%ref241513%_
              (if _%sealed241511%_
                  (##structure
                   gx#syntax-quote::t
                   (##unchecked-structure-ref _%sealed241511%_ '1 '#f '#f)
                   (##unchecked-structure-ref _%sealed241511%_ '2 '#f '#f)
                   (##unchecked-structure-ref _%sealed241511%_ '3 '#f '#f)
                   (##unchecked-structure-ref _%sealed241511%_ '4 '#f '#f)
                   '#f)
                  (##fast-call gx#core-quote-syntax__0 _%id241508%_)))
             (_%phi241515%_ (gx#current-expander-phi))
             (_%bind241520%_
              (##fast-call
               gx#resolve-identifier__1
               (let ((_%$e241517%_ _%sealed241511%_))
                 (if _%$e241517%_ _%$e241517%_ _%ref241513%_))
               _%phi241515%_)))
        (if (##structure-instance-of? _%bind241520%_ 'gx#runtime-binding::t)
            (let ()
              (##unchecked-structure-set!
               _%ref241513%_
               (if (fxzero? _%phi241515%_)
                   _%bind241520%_
                   (cons _%phi241515%_ _%bind241520%_))
               '5
               '#f
               '#f)
              _%ref241513%_)
            (if _%bind241520%_
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; not a runtime binding"
                 _%form241509%_
                 _%id241508%_)
                (if (or (gx#core-context-rebind?__%
                         (##fast-call gx#core-context-top__0))
                        (##fast-call
                         gx#core-extern-symbol?
                         (##fast-call gx#stx-e _%id241508%_)))
                    _%ref241513%_
                    (gx#raise-syntax-error
                     '#f
                     '"Reference to unbound identifier"
                     _%form241509%_
                     _%id241508%_)))))))
  (define gx#core-bind-runtime!__%
    (lambda (_%id241463%_ _%rebind?241464%_ _%phi241465%_ _%ctx241466%_)
      (let* ((_%key241468%_ (##fast-call gx#core-identifier-key _%id241463%_))
             (_%eid241470%_
              (gx#make-binding-id__%
               _%key241468%_
               '#f
               _%phi241465%_
               _%ctx241466%_))
             (_%bind241476%_
              (if (##structure-instance-of?
                   _%ctx241466%_
                   'gx#module-context::t)
                  (let ((__obj244924
                         (##structure
                          gx#module-binding::t
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f)))
                    (##fast-call
                     gx#module-binding:::init!
                     __obj244924
                     _%eid241470%_
                     _%key241468%_
                     _%phi241465%_
                     _%ctx241466%_)
                    __obj244924)
                  (if (##structure-instance-of?
                       _%ctx241466%_
                       'gx#top-context::t)
                      (let ((__obj244923
                             (##structure
                              gx#top-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (gx#top-binding:::init!
                         __obj244923
                         _%eid241470%_
                         _%key241468%_
                         _%phi241465%_)
                        __obj244923)
                      (if (##structure-instance-of?
                           _%ctx241466%_
                           'gx#local-context::t)
                          (let ((__obj244922
                                 (##structure
                                  gx#local-binding::t
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f)))
                            (gx#local-binding:::init!
                             __obj244922
                             _%eid241470%_
                             _%key241468%_
                             _%phi241465%_)
                            __obj244922)
                          (let ((__obj244921
                                 (##structure
                                  gx#runtime-binding::t
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f
                                  '#f)))
                            (gx#runtime-binding:::init!
                             __obj244921
                             _%eid241470%_
                             _%key241468%_
                             _%phi241465%_)
                            __obj244921))))))
        (##fast-call
         gx#bind-identifier!__%
         _%id241463%_
         _%bind241476%_
         _%rebind?241464%_
         _%phi241465%_
         _%ctx241466%_))))
  (define gx#core-bind-runtime!__0
    (lambda (_%id241482%_)
      (let* ((_%rebind?241484%_ '#f)
             (_%phi241486%_ (gx#current-expander-phi))
             (_%ctx241488%_ (gx#current-expander-context)))
        (gx#core-bind-runtime!__%
         _%id241482%_
         _%rebind?241484%_
         _%phi241486%_
         _%ctx241488%_))))
  (define gx#core-bind-runtime!__1
    (lambda (_%id241490%_ _%rebind?241491%_)
      (let* ((_%phi241493%_ (gx#current-expander-phi))
             (_%ctx241495%_ (gx#current-expander-context)))
        (gx#core-bind-runtime!__%
         _%id241490%_
         _%rebind?241491%_
         _%phi241493%_
         _%ctx241495%_))))
  (define gx#core-bind-runtime!__2
    (lambda (_%id241497%_ _%rebind?241498%_ _%phi241499%_)
      (let ((_%ctx241501%_ (gx#current-expander-context)))
        (gx#core-bind-runtime!__%
         _%id241497%_
         _%rebind?241498%_
         _%phi241499%_
         _%ctx241501%_))))
  (define gx#core-bind-runtime!
    (lambda (_g244956_
             #!optional
             (_g244957_ '#!missing-argument)
             (_g244958_ '#!missing-argument)
             (_g244959_ '#!missing-argument))
      (cond ((##eq? _g244957_ '#!missing-argument)
             (gx#core-bind-runtime!__0 _g244956_))
            ((##eq? _g244958_ '#!missing-argument)
             (gx#core-bind-runtime!__1 _g244956_ _g244957_))
            ((##eq? _g244959_ '#!missing-argument)
             (gx#core-bind-runtime!__2 _g244956_ _g244957_ _g244958_))
            (else
             (gx#core-bind-runtime!__%
              _g244956_
              _g244957_
              _g244958_
              _g244959_)))))
  (define gx#core-bind-runtime-reference!__%
    (lambda (_%id241415%_
             _%eid241416%_
             _%rebind?241417%_
             _%phi241418%_
             _%ctx241419%_)
      (let* ((_%key241421%_ (##fast-call gx#core-identifier-key _%id241415%_))
             (_%bind241426%_
              (if (##structure-instance-of?
                   _%ctx241419%_
                   'gx#module-context::t)
                  (let ((__obj244927
                         (##structure
                          gx#module-binding::t
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f)))
                    (##fast-call
                     gx#module-binding:::init!
                     __obj244927
                     _%eid241416%_
                     _%key241421%_
                     _%phi241418%_
                     _%ctx241419%_)
                    __obj244927)
                  (if (##structure-instance-of?
                       _%ctx241419%_
                       'gx#top-context::t)
                      (let ((__obj244926
                             (##structure
                              gx#top-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (gx#top-binding:::init!
                         __obj244926
                         _%eid241416%_
                         _%key241421%_
                         _%phi241418%_)
                        __obj244926)
                      (let ((__obj244925
                             (##structure
                              gx#runtime-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (gx#runtime-binding:::init!
                         __obj244925
                         _%eid241416%_
                         _%key241421%_
                         _%phi241418%_)
                        __obj244925)))))
        (##fast-call
         gx#bind-identifier!__%
         _%id241415%_
         _%bind241426%_
         _%rebind?241417%_
         _%phi241418%_
         _%ctx241419%_))))
  (define gx#core-bind-runtime-reference!__0
    (lambda (_%id241432%_ _%eid241433%_)
      (let* ((_%rebind?241435%_ '#f)
             (_%phi241437%_ (gx#current-expander-phi))
             (_%ctx241439%_ (gx#current-expander-context)))
        (gx#core-bind-runtime-reference!__%
         _%id241432%_
         _%eid241433%_
         _%rebind?241435%_
         _%phi241437%_
         _%ctx241439%_))))
  (define gx#core-bind-runtime-reference!__1
    (lambda (_%id241441%_ _%eid241442%_ _%rebind?241443%_)
      (let* ((_%phi241445%_ (gx#current-expander-phi))
             (_%ctx241447%_ (gx#current-expander-context)))
        (gx#core-bind-runtime-reference!__%
         _%id241441%_
         _%eid241442%_
         _%rebind?241443%_
         _%phi241445%_
         _%ctx241447%_))))
  (define gx#core-bind-runtime-reference!__2
    (lambda (_%id241449%_ _%eid241450%_ _%rebind?241451%_ _%phi241452%_)
      (let ((_%ctx241454%_ (gx#current-expander-context)))
        (gx#core-bind-runtime-reference!__%
         _%id241449%_
         _%eid241450%_
         _%rebind?241451%_
         _%phi241452%_
         _%ctx241454%_))))
  (define gx#core-bind-runtime-reference!
    (lambda (_g244960_
             _g244961_
             #!optional
             (_g244962_ '#!missing-argument)
             (_g244963_ '#!missing-argument)
             (_g244964_ '#!missing-argument))
      (cond ((##eq? _g244962_ '#!missing-argument)
             (gx#core-bind-runtime-reference!__0 _g244960_ _g244961_))
            ((##eq? _g244963_ '#!missing-argument)
             (gx#core-bind-runtime-reference!__1
              _g244960_
              _g244961_
              _g244962_))
            ((##eq? _g244964_ '#!missing-argument)
             (gx#core-bind-runtime-reference!__2
              _g244960_
              _g244961_
              _g244962_
              _g244963_))
            (else
             (gx#core-bind-runtime-reference!__%
              _g244960_
              _g244961_
              _g244962_
              _g244963_
              _g244964_)))))
  (define gx#core-bind-extern!__%
    (lambda (_%id241375%_
             _%eid241376%_
             _%rebind?241377%_
             _%phi241378%_
             _%ctx241379%_)
      (##fast-call
       gx#bind-identifier!__%
       _%id241375%_
       (let ((__obj244928
              (##structure gx#extern-binding::t '#f '#f '#f '#f '#f '#f '#f)))
         (gx#extern-binding:::init!
          __obj244928
          _%eid241376%_
          (##fast-call gx#core-identifier-key _%id241375%_)
          _%phi241378%_)
         __obj244928)
       _%rebind?241377%_
       _%phi241378%_
       _%ctx241379%_)))
  (define gx#core-bind-extern!__0
    (lambda (_%id241384%_ _%eid241385%_)
      (let* ((_%rebind?241387%_ '#f)
             (_%phi241389%_ (gx#current-expander-phi))
             (_%ctx241391%_ (gx#current-expander-context)))
        (gx#core-bind-extern!__%
         _%id241384%_
         _%eid241385%_
         _%rebind?241387%_
         _%phi241389%_
         _%ctx241391%_))))
  (define gx#core-bind-extern!__1
    (lambda (_%id241393%_ _%eid241394%_ _%rebind?241395%_)
      (let* ((_%phi241397%_ (gx#current-expander-phi))
             (_%ctx241399%_ (gx#current-expander-context)))
        (gx#core-bind-extern!__%
         _%id241393%_
         _%eid241394%_
         _%rebind?241395%_
         _%phi241397%_
         _%ctx241399%_))))
  (define gx#core-bind-extern!__2
    (lambda (_%id241401%_ _%eid241402%_ _%rebind?241403%_ _%phi241404%_)
      (let ((_%ctx241406%_ (gx#current-expander-context)))
        (gx#core-bind-extern!__%
         _%id241401%_
         _%eid241402%_
         _%rebind?241403%_
         _%phi241404%_
         _%ctx241406%_))))
  (define gx#core-bind-extern!
    (lambda (_g244965_
             _g244966_
             #!optional
             (_g244967_ '#!missing-argument)
             (_g244968_ '#!missing-argument)
             (_g244969_ '#!missing-argument))
      (cond ((##eq? _g244967_ '#!missing-argument)
             (gx#core-bind-extern!__0 _g244965_ _g244966_))
            ((##eq? _g244968_ '#!missing-argument)
             (gx#core-bind-extern!__1 _g244965_ _g244966_ _g244967_))
            ((##eq? _g244969_ '#!missing-argument)
             (gx#core-bind-extern!__2 _g244965_ _g244966_ _g244967_ _g244968_))
            (else
             (gx#core-bind-extern!__%
              _g244965_
              _g244966_
              _g244967_
              _g244968_
              _g244969_)))))
  (define gx#core-bind-syntax!__%
    (lambda (_%id241329%_
             _%e241330%_
             _%rebind?241331%_
             _%phi241332%_
             _%ctx241333%_)
      (##fast-call
       gx#bind-identifier!__%
       _%id241329%_
       (let ((_%key241338%_ (##fast-call gx#core-identifier-key _%id241329%_))
             (_%e241339%_
              (if (or (##structure-instance-of? _%e241330%_ 'gx#expander::t)
                      (##structure-instance-of?
                       _%e241330%_
                       'gx#expander-context::t))
                  _%e241330%_
                  (##structure
                   gx#user-expander::t
                   _%e241330%_
                   _%ctx241333%_
                   _%phi241332%_))))
         (let ((__obj244929
                (##structure gx#syntax-binding::t '#f '#f '#f '#f '#f)))
           (##fast-call
            gx#syntax-binding:::init!
            __obj244929
            (gx#make-binding-id__%
             _%key241338%_
             '#t
             _%phi241332%_
             _%ctx241333%_)
            _%key241338%_
            _%phi241332%_
            _%e241339%_)
           __obj244929))
       _%rebind?241331%_
       _%phi241332%_
       _%ctx241333%_)))
  (define gx#core-bind-syntax!__0
    (lambda (_%id241344%_ _%e241345%_)
      (let* ((_%rebind?241347%_ '#f)
             (_%phi241349%_ (gx#current-expander-phi))
             (_%ctx241351%_ (gx#current-expander-context)))
        (gx#core-bind-syntax!__%
         _%id241344%_
         _%e241345%_
         _%rebind?241347%_
         _%phi241349%_
         _%ctx241351%_))))
  (define gx#core-bind-syntax!__1
    (lambda (_%id241353%_ _%e241354%_ _%rebind?241355%_)
      (let* ((_%phi241357%_ (gx#current-expander-phi))
             (_%ctx241359%_ (gx#current-expander-context)))
        (gx#core-bind-syntax!__%
         _%id241353%_
         _%e241354%_
         _%rebind?241355%_
         _%phi241357%_
         _%ctx241359%_))))
  (define gx#core-bind-syntax!__2
    (lambda (_%id241361%_ _%e241362%_ _%rebind?241363%_ _%phi241364%_)
      (let ((_%ctx241366%_ (gx#current-expander-context)))
        (gx#core-bind-syntax!__%
         _%id241361%_
         _%e241362%_
         _%rebind?241363%_
         _%phi241364%_
         _%ctx241366%_))))
  (define gx#core-bind-syntax!
    (lambda (_g244970_
             _g244971_
             #!optional
             (_g244972_ '#!missing-argument)
             (_g244973_ '#!missing-argument)
             (_g244974_ '#!missing-argument))
      (cond ((##eq? _g244972_ '#!missing-argument)
             (gx#core-bind-syntax!__0 _g244970_ _g244971_))
            ((##eq? _g244973_ '#!missing-argument)
             (gx#core-bind-syntax!__1 _g244970_ _g244971_ _g244972_))
            ((##eq? _g244974_ '#!missing-argument)
             (gx#core-bind-syntax!__2 _g244970_ _g244971_ _g244972_ _g244973_))
            (else
             (gx#core-bind-syntax!__%
              _g244970_
              _g244971_
              _g244972_
              _g244973_
              _g244974_)))))
  (define gx#core-bind-root-syntax!__%
    (lambda (_%id241312%_ _%e241313%_ _%rebind?241314%_)
      (gx#core-bind-syntax!__%
       _%id241312%_
       _%e241313%_
       _%rebind?241314%_
       '0
       (##fast-call gx#core-context-root__0))))
  (define gx#core-bind-root-syntax!__0
    (lambda (_%id241319%_ _%e241320%_)
      (let ((_%rebind?241322%_ '#f))
        (gx#core-bind-root-syntax!__%
         _%id241319%_
         _%e241320%_
         _%rebind?241322%_))))
  (define gx#core-bind-root-syntax!
    (lambda (_g244975_ _g244976_ #!optional (_g244977_ '#!missing-argument))
      (cond ((##eq? _g244977_ '#!missing-argument)
             (gx#core-bind-root-syntax!__0 _g244975_ _g244976_))
            (else
             (gx#core-bind-root-syntax!__% _g244975_ _g244976_ _g244977_)))))
  (define gx#core-bind-alias!__%
    (lambda (_%id241270%_
             _%alias-id241271%_
             _%rebind?241272%_
             _%phi241273%_
             _%ctx241274%_)
      (##fast-call
       gx#bind-identifier!__%
       _%id241270%_
       (let* ((_%key241276%_ (##fast-call gx#core-identifier-key _%id241270%_))
              (__obj244930
               (##structure gx#alias-binding::t '#f '#f '#f '#f '#f)))
         (##fast-call
          gx#alias-binding:::init!
          __obj244930
          (gx#make-binding-id__% _%key241276%_ '#t _%phi241273%_ _%ctx241274%_)
          _%key241276%_
          _%phi241273%_
          _%alias-id241271%_)
         __obj244930)
       _%rebind?241272%_
       _%phi241273%_
       _%ctx241274%_)))
  (define gx#core-bind-alias!__0
    (lambda (_%id241281%_ _%alias-id241282%_)
      (let* ((_%rebind?241284%_ '#f)
             (_%phi241286%_ (gx#current-expander-phi))
             (_%ctx241288%_ (gx#current-expander-context)))
        (gx#core-bind-alias!__%
         _%id241281%_
         _%alias-id241282%_
         _%rebind?241284%_
         _%phi241286%_
         _%ctx241288%_))))
  (define gx#core-bind-alias!__1
    (lambda (_%id241290%_ _%alias-id241291%_ _%rebind?241292%_)
      (let* ((_%phi241294%_ (gx#current-expander-phi))
             (_%ctx241296%_ (gx#current-expander-context)))
        (gx#core-bind-alias!__%
         _%id241290%_
         _%alias-id241291%_
         _%rebind?241292%_
         _%phi241294%_
         _%ctx241296%_))))
  (define gx#core-bind-alias!__2
    (lambda (_%id241298%_ _%alias-id241299%_ _%rebind?241300%_ _%phi241301%_)
      (let ((_%ctx241303%_ (gx#current-expander-context)))
        (gx#core-bind-alias!__%
         _%id241298%_
         _%alias-id241299%_
         _%rebind?241300%_
         _%phi241301%_
         _%ctx241303%_))))
  (define gx#core-bind-alias!
    (lambda (_g244978_
             _g244979_
             #!optional
             (_g244980_ '#!missing-argument)
             (_g244981_ '#!missing-argument)
             (_g244982_ '#!missing-argument))
      (cond ((##eq? _g244980_ '#!missing-argument)
             (gx#core-bind-alias!__0 _g244978_ _g244979_))
            ((##eq? _g244981_ '#!missing-argument)
             (gx#core-bind-alias!__1 _g244978_ _g244979_ _g244980_))
            ((##eq? _g244982_ '#!missing-argument)
             (gx#core-bind-alias!__2 _g244978_ _g244979_ _g244980_ _g244981_))
            (else
             (gx#core-bind-alias!__%
              _g244978_
              _g244979_
              _g244980_
              _g244981_
              _g244982_)))))
  (define gx#make-binding-id__%
    (lambda (_%key241220%_ _%syntax?241221%_ _%phi241222%_ _%ctx241223%_)
      (if (uninterned-symbol? _%key241220%_)
          (##gensym 'L)
          (if (pair? _%key241220%_)
              (gensym (##car _%key241220%_))
              (if (##structure-instance-of? _%ctx241223%_ 'gx#top-context::t)
                  (let ((_%ns241228%_
                         (##fast-call
                          gx#core-context-namespace__%
                          _%ctx241223%_)))
                    (if (and (fxzero? _%phi241222%_) (not _%syntax?241221%_))
                        (if _%ns241228%_
                            (make-symbol__1 _%ns241228%_ '"#" _%key241220%_)
                            _%key241220%_)
                        (if _%syntax?241221%_
                            (make-symbol__1
                             (let ((_%$e241232%_ _%ns241228%_))
                               (if _%$e241232%_ _%$e241232%_ '""))
                             '"[:"
                             (number->string _%phi241222%_)
                             '":]#"
                             _%key241220%_)
                            (make-symbol__1
                             (let ((_%$e241236%_ _%ns241228%_))
                               (if _%$e241236%_ _%$e241236%_ '""))
                             '"["
                             (number->string _%phi241222%_)
                             '"]#"
                             _%key241220%_))))
                  (gensym _%key241220%_))))))
  (define gx#make-binding-id__0
    (lambda (_%key241243%_)
      (let* ((_%syntax?241245%_ '#f)
             (_%phi241247%_ (gx#current-expander-phi))
             (_%ctx241249%_ (gx#current-expander-context)))
        (gx#make-binding-id__%
         _%key241243%_
         _%syntax?241245%_
         _%phi241247%_
         _%ctx241249%_))))
  (define gx#make-binding-id__1
    (lambda (_%key241251%_ _%syntax?241252%_)
      (let* ((_%phi241254%_ (gx#current-expander-phi))
             (_%ctx241256%_ (gx#current-expander-context)))
        (gx#make-binding-id__%
         _%key241251%_
         _%syntax?241252%_
         _%phi241254%_
         _%ctx241256%_))))
  (define gx#make-binding-id__2
    (lambda (_%key241258%_ _%syntax?241259%_ _%phi241260%_)
      (let ((_%ctx241262%_ (gx#current-expander-context)))
        (gx#make-binding-id__%
         _%key241258%_
         _%syntax?241259%_
         _%phi241260%_
         _%ctx241262%_))))
  (define gx#make-binding-id
    (lambda (_g244983_
             #!optional
             (_g244984_ '#!missing-argument)
             (_g244985_ '#!missing-argument)
             (_g244986_ '#!missing-argument))
      (cond ((##eq? _g244984_ '#!missing-argument)
             (gx#make-binding-id__0 _g244983_))
            ((##eq? _g244985_ '#!missing-argument)
             (gx#make-binding-id__1 _g244983_ _g244984_))
            ((##eq? _g244986_ '#!missing-argument)
             (gx#make-binding-id__2 _g244983_ _g244984_ _g244985_))
            (else
             (gx#make-binding-id__%
              _g244983_
              _g244984_
              _g244985_
              _g244986_))))))
