(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#core-compile-top-syntax
    (lambda (_%stx250568%_)
      (let* ((_%$%e250569250576%_ _%stx250568%_)
             (_%$%E250571250580%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250569250576%_)))
             (_%$%E250570250594%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250569250576%_)
                    (let ((_%$%e250572250584%_
                           (##fast-call gx#syntax-e _%$%e250569250576%_)))
                      (let ((_%$%hd250573250587%_ (##car _%$%e250572250584%_))
                            (_%$%tl250574250589%_ (##cdr _%$%e250572250584%_)))
                        (let* ((_%form250592%_ _%$%hd250573250587%_)
                               (__self250597
                                (##fast-call
                                 gx#syntax-local-e__0
                                 _%form250592%_))
                               (__method250598
                                (##fast-call
                                 method-ref
                                 __self250597
                                 'compile-top-syntax)))
                          (if __method250598
                              (__method250598 __self250597 _%stx250568%_)
                              (begin
                                (error '"Missing method"
                                       __self250597
                                       'compile-top-syntax)
                                '#!void)))))
                    (_%$%E250571250580%_)))))
        (_%$%E250570250594%_))))
  (define gx#core-expander::compile-top-syntax
    (lambda (_%self250508%_ _%stx250509%_)
      (let* ((_%self250519%_ _%self250508%_)
             (_%$%self250530250538%_ _%self250519%_)
             (_%$%E250532250541%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self250530250538%_
                       '((core-expander _ _ K)))
                '#!void))
             (_%$%K250533250554%_
              (lambda (_%K250544%_)
                (let ((_%$e250546%_ (##fast-call gx#stx-source _%stx250509%_)))
                  (if _%$e250546%_
                      (##fast-call
                       gx#stx-wrap-source
                       (_%K250544%_ _%stx250509%_)
                       _%$e250546%_)
                      (_%K250544%_ _%stx250509%_)))))
             (_%$%e250534250557%_
              (##unchecked-structure-ref _%$%self250530250538%_ '1 '#f '#f))
             (_%$%e250535250560%_
              (##unchecked-structure-ref _%$%self250530250538%_ '2 '#f '#f))
             (_%$%e250536250563%_
              (##unchecked-structure-ref _%$%self250530250538%_ '3 '#f '#f))
             (_%K250566%_ _%$%e250536250563%_))
        (_%$%K250533250554%_ _%K250566%_))))
  (##fast-call
   bind-method!__%
   gx#core-expander::t
   'compile-top-syntax
   gx#core-expander::compile-top-syntax
   '#f)
  (define gx#core-compile-top-error
    (lambda (_%stx250383%_)
      (gx#raise-syntax-error 'compile '"Cannot compile form" _%stx250383%_)))
  (define gx#core-compile-top-begin%
    (lambda (_%stx250353%_)
      (let* ((_%$%e250354250361%_ _%stx250353%_)
             (_%$%E250356250365%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250354250361%_)))
             (_%$%E250355250379%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250354250361%_)
                    (let ((_%$%e250357250369%_
                           (##fast-call gx#syntax-e _%$%e250354250361%_)))
                      (let ((_%$%hd250358250372%_ (##car _%$%e250357250369%_))
                            (_%$%tl250359250374%_ (##cdr _%$%e250357250369%_)))
                        (let ((_%body250377%_ _%$%tl250359250374%_))
                          (cons '%#begin
                                (##fast-call
                                 gx#stx-map1
                                 gx#core-compile-top-syntax
                                 _%body250377%_)))))
                    (_%$%E250356250365%_)))))
        (_%$%E250355250379%_))))
  (define gx#core-compile-top-begin-syntax%
    (lambda (_%stx250322%_)
      (let* ((_%$%e250323250330%_ _%stx250322%_)
             (_%$%E250325250334%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250323250330%_)))
             (_%$%E250324250349%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250323250330%_)
                    (let ((_%$%e250326250338%_
                           (##fast-call gx#syntax-e _%$%e250323250330%_)))
                      (let ((_%$%hd250327250341%_ (##car _%$%e250326250338%_))
                            (_%$%tl250328250343%_ (##cdr _%$%e250326250338%_)))
                        (let ((_%body250346%_ _%$%tl250328250343%_))
                          (cons '%#begin-syntax
                                (##fast-call
                                 call-with-parameters__1
                                 (lambda ()
                                   (##fast-call
                                    gx#stx-map1
                                    gx#core-compile-top-syntax
                                    _%body250346%_))
                                 gx#current-expander-phi
                                 (fx+ (gx#current-expander-phi) '1))))))
                    (_%$%E250325250334%_)))))
        (_%$%E250324250349%_))))
  (define gx#core-compile-top-begin-foreign%
    (lambda (_%stx250292%_)
      (let* ((_%$%e250293250300%_ _%stx250292%_)
             (_%$%E250295250304%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250293250300%_)))
             (_%$%E250294250318%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250293250300%_)
                    (let ((_%$%e250296250308%_
                           (##fast-call gx#syntax-e _%$%e250293250300%_)))
                      (let ((_%$%hd250297250311%_ (##car _%$%e250296250308%_))
                            (_%$%tl250298250313%_ (##cdr _%$%e250296250308%_)))
                        (let ((_%body250316%_ _%$%tl250298250313%_))
                          (cons '%#begin-foreign _%body250316%_))))
                    (_%$%E250295250304%_)))))
        (_%$%E250294250318%_))))
  (define gx#core-compile-top-begin-annotation%
    (lambda (_%stx250114%_)
      (let* ((_%$%e250115250160%_ _%stx250114%_)
             (_%$%E250149250164%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250115250160%_)))
             (_%$%E250133250196%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250115250160%_)
                    (let ((_%$%e250150250168%_
                           (##fast-call gx#syntax-e _%$%e250115250160%_)))
                      (let ((_%$%hd250151250171%_ (##car _%$%e250150250168%_))
                            (_%$%tl250152250173%_ (##cdr _%$%e250150250168%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl250152250173%_)
                            (let ((_%$%e250153250176%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl250152250173%_)))
                              (let ((_%$%hd250154250179%_
                                     (##car _%$%e250153250176%_))
                                    (_%$%tl250155250181%_
                                     (##cdr _%$%e250153250176%_)))
                                (let ((_%ann250184%_ _%$%hd250154250179%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl250155250181%_)
                                      (let ((_%$%e250156250186%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl250155250181%_)))
                                        (let ((_%$%hd250157250189%_
                                               (##car _%$%e250156250186%_))
                                              (_%$%tl250158250191%_
                                               (##cdr _%$%e250156250186%_)))
                                          (let ((_%expr250194%_
                                                 _%$%hd250157250189%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl250158250191%_)
                                                (gx#core-compile-top-syntax
                                                 _%expr250194%_)
                                                (_%$%E250149250164%_)))))
                                      (_%$%E250149250164%_)))))
                            (_%$%E250149250164%_))))
                    (_%$%E250149250164%_))))
             (_%$%E250117250242%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250115250160%_)
                    (let ((_%$%e250134250200%_
                           (##fast-call gx#syntax-e _%$%e250115250160%_)))
                      (let ((_%$%hd250135250203%_ (##car _%$%e250134250200%_))
                            (_%$%tl250136250205%_ (##cdr _%$%e250134250200%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl250136250205%_)
                            (let ((_%$%e250137250208%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl250136250205%_)))
                              (let ((_%$%hd250138250211%_
                                     (##car _%$%e250137250208%_))
                                    (_%$%tl250139250213%_
                                     (##cdr _%$%e250137250208%_)))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%hd250138250211%_)
                                    (let ((_%$%e250143250216%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%hd250138250211%_)))
                                      (let ((_%$%hd250144250219%_
                                             (##car _%$%e250143250216%_))
                                            (_%$%tl250145250221%_
                                             (##cdr _%$%e250143250216%_)))
                                        (if (and (##fast-call
                                                  gx#identifier?
                                                  _%$%hd250144250219%_)
                                                 (##fast-call
                                                  gx#core-identifier=?
                                                  _%$%hd250144250219%_
                                                  '@fn-union-proof))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl250145250221%_)
                                                (let ((_%$%e250146250224%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl250145250221%_)))
                                                  (let ((_%$%hd250147250227%_
                                                         (##car _%$%e250146250224%_))
                                                        (_%$%tl250148250229%_
                                                         (##cdr _%$%e250146250224%_)))
                                                    (if (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl250148250229%_)
                                                        (if (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl250139250213%_)
                                                            (let ((_%$%e250140250232%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#syntax-e _%$%tl250139250213%_)))
                      (let ((_%$%hd250141250235%_ (##car _%$%e250140250232%_))
                            (_%$%tl250142250237%_ (##cdr _%$%e250140250232%_)))
                        (let ((_%expr250240%_ _%$%hd250141250235%_))
                          (if (##fast-call gx#stx-null? _%$%tl250142250237%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Erased union member needs a statically verified procedure signature"
                               _%stx250114%_
                               _%expr250240%_)
                              (_%$%E250133250196%_)))))
                    (_%$%E250133250196%_))
                (_%$%E250133250196%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E250133250196%_))
                                            (_%$%E250133250196%_))))
                                    (_%$%E250133250196%_))))
                            (_%$%E250133250196%_))))
                    (_%$%E250133250196%_))))
             (_%$%E250116250288%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250115250160%_)
                    (let ((_%$%e250118250246%_
                           (##fast-call gx#syntax-e _%$%e250115250160%_)))
                      (let ((_%$%hd250119250249%_ (##car _%$%e250118250246%_))
                            (_%$%tl250120250251%_ (##cdr _%$%e250118250246%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl250120250251%_)
                            (let ((_%$%e250121250254%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl250120250251%_)))
                              (let ((_%$%hd250122250257%_
                                     (##car _%$%e250121250254%_))
                                    (_%$%tl250123250259%_
                                     (##cdr _%$%e250121250254%_)))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%hd250122250257%_)
                                    (let ((_%$%e250127250262%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%hd250122250257%_)))
                                      (let ((_%$%hd250128250265%_
                                             (##car _%$%e250127250262%_))
                                            (_%$%tl250129250267%_
                                             (##cdr _%$%e250127250262%_)))
                                        (if (and (##fast-call
                                                  gx#identifier?
                                                  _%$%hd250128250265%_)
                                                 (##fast-call
                                                  gx#core-identifier=?
                                                  _%$%hd250128250265%_
                                                  '@quantified-cast))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl250129250267%_)
                                                (let ((_%$%e250130250270%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl250129250267%_)))
                                                  (let ((_%$%hd250131250273%_
                                                         (##car _%$%e250130250270%_))
                                                        (_%$%tl250132250275%_
                                                         (##cdr _%$%e250130250270%_)))
                                                    (if (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl250132250275%_)
                                                        (if (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl250123250259%_)
                                                            (let ((_%$%e250124250278%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#syntax-e _%$%tl250123250259%_)))
                      (let ((_%$%hd250125250281%_ (##car _%$%e250124250278%_))
                            (_%$%tl250126250283%_ (##cdr _%$%e250124250278%_)))
                        (let ((_%expr250286%_ _%$%hd250125250281%_))
                          (if (##fast-call gx#stx-null? _%$%tl250126250283%_)
                              (gx#raise-syntax-error
                               '#f
                               '"This erased type requires compiler verification or an explicit :-"
                               _%stx250114%_
                               _%expr250286%_)
                              (_%$%E250117250242%_)))))
                    (_%$%E250117250242%_))
                (_%$%E250117250242%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E250117250242%_))
                                            (_%$%E250117250242%_))))
                                    (_%$%E250117250242%_))))
                            (_%$%E250117250242%_))))
                    (_%$%E250117250242%_)))))
        (_%$%E250116250288%_))))
  (define gx#core-compile-top-import%
    (lambda (_%stx250084%_)
      (let* ((_%$%e250085250092%_ _%stx250084%_)
             (_%$%E250087250096%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250085250092%_)))
             (_%$%E250086250110%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250085250092%_)
                    (let ((_%$%e250088250100%_
                           (##fast-call gx#syntax-e _%$%e250085250092%_)))
                      (let ((_%$%hd250089250103%_ (##car _%$%e250088250100%_))
                            (_%$%tl250090250105%_ (##cdr _%$%e250088250100%_)))
                        (let ((_%body250108%_ _%$%tl250090250105%_))
                          (cons '%#import _%body250108%_))))
                    (_%$%E250087250096%_)))))
        (_%$%E250086250110%_))))
  (define gx#core-compile-top-module%
    (lambda (_%stx250041%_)
      (let* ((_%$%e250042250052%_ _%stx250041%_)
             (_%$%E250044250056%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250042250052%_)))
             (_%$%E250043250080%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250042250052%_)
                    (let ((_%$%e250045250060%_
                           (##fast-call gx#syntax-e _%$%e250042250052%_)))
                      (let ((_%$%hd250046250063%_ (##car _%$%e250045250060%_))
                            (_%$%tl250047250065%_ (##cdr _%$%e250045250060%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl250047250065%_)
                            (let ((_%$%e250048250068%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl250047250065%_)))
                              (let ((_%$%hd250049250071%_
                                     (##car _%$%e250048250068%_))
                                    (_%$%tl250050250073%_
                                     (##cdr _%$%e250048250068%_)))
                                (let* ((_%hd250076%_ _%$%hd250049250071%_)
                                       (_%body250078%_ _%$%tl250050250073%_))
                                  (cons '%#module
                                        (cons (##structure-ref
                                               (##fast-call
                                                gx#syntax-local-e__0
                                                _%hd250076%_)
                                               '1
                                               gx#expander-context::t
                                               '#f)
                                              (##fast-call
                                               gx#stx-map1
                                               gx#core-compile-top-syntax
                                               _%body250078%_))))))
                            (_%$%E250044250056%_))))
                    (_%$%E250044250056%_)))))
        (_%$%E250043250080%_))))
  (define gx#core-compile-top-export%
    (lambda (_%stx250011%_)
      (let* ((_%$%e250012250019%_ _%stx250011%_)
             (_%$%E250014250023%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e250012250019%_)))
             (_%$%E250013250037%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e250012250019%_)
                    (let ((_%$%e250015250027%_
                           (##fast-call gx#syntax-e _%$%e250012250019%_)))
                      (let ((_%$%hd250016250030%_ (##car _%$%e250015250027%_))
                            (_%$%tl250017250032%_ (##cdr _%$%e250015250027%_)))
                        (let ((_%body250035%_ _%$%tl250017250032%_))
                          (cons '%#export _%body250035%_))))
                    (_%$%E250014250023%_)))))
        (_%$%E250013250037%_))))
  (define gx#core-compile-top-provide%
    (lambda (_%stx249981%_)
      (let* ((_%$%e249982249989%_ _%stx249981%_)
             (_%$%E249984249993%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249982249989%_)))
             (_%$%E249983250007%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249982249989%_)
                    (let ((_%$%e249985249997%_
                           (##fast-call gx#syntax-e _%$%e249982249989%_)))
                      (let ((_%$%hd249986250000%_ (##car _%$%e249985249997%_))
                            (_%$%tl249987250002%_ (##cdr _%$%e249985249997%_)))
                        (let ((_%body250005%_ _%$%tl249987250002%_))
                          (cons '%#provide _%body250005%_))))
                    (_%$%E249984249993%_)))))
        (_%$%E249983250007%_))))
  (define gx#core-compile-top-extern%
    (lambda (_%stx249951%_)
      (let* ((_%$%e249952249959%_ _%stx249951%_)
             (_%$%E249954249963%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249952249959%_)))
             (_%$%E249953249977%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249952249959%_)
                    (let ((_%$%e249955249967%_
                           (##fast-call gx#syntax-e _%$%e249952249959%_)))
                      (let ((_%$%hd249956249970%_ (##car _%$%e249955249967%_))
                            (_%$%tl249957249972%_ (##cdr _%$%e249955249967%_)))
                        (let ((_%body249975%_ _%$%tl249957249972%_))
                          (cons '%#extern _%body249975%_))))
                    (_%$%E249954249963%_)))))
        (_%$%E249953249977%_))))
  (define gx#core-compile-top-define-values%
    (lambda (_%stx249897%_)
      (let* ((_%$%e249898249911%_ _%stx249897%_)
             (_%$%E249900249915%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249898249911%_)))
             (_%$%E249899249947%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249898249911%_)
                    (let ((_%$%e249901249919%_
                           (##fast-call gx#syntax-e _%$%e249898249911%_)))
                      (let ((_%$%hd249902249922%_ (##car _%$%e249901249919%_))
                            (_%$%tl249903249924%_ (##cdr _%$%e249901249919%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl249903249924%_)
                            (let ((_%$%e249904249927%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl249903249924%_)))
                              (let ((_%$%hd249905249930%_
                                     (##car _%$%e249904249927%_))
                                    (_%$%tl249906249932%_
                                     (##cdr _%$%e249904249927%_)))
                                (let ((_%hd249935%_ _%$%hd249905249930%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl249906249932%_)
                                      (let ((_%$%e249907249937%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl249906249932%_)))
                                        (let ((_%$%hd249908249940%_
                                               (##car _%$%e249907249937%_))
                                              (_%$%tl249909249942%_
                                               (##cdr _%$%e249907249937%_)))
                                          (let ((_%expr249945%_
                                                 _%$%hd249908249940%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl249909249942%_)
                                                (cons '%#define-values
                                                      (cons (##fast-call
                                                             gx#stx-map1
                                                             gx#core-compile-top-runtime-bind
                                                             _%hd249935%_)
                                                            (cons (gx#core-compile-top-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%expr249945%_)
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E249900249915%_)))))
                                      (_%$%E249900249915%_)))))
                            (_%$%E249900249915%_))))
                    (_%$%E249900249915%_)))))
        (_%$%E249899249947%_))))
  (define gx#core-compile-top-define-syntax%
    (lambda (_%stx249842%_)
      (let* ((_%$%e249843249856%_ _%stx249842%_)
             (_%$%E249845249860%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249843249856%_)))
             (_%$%E249844249893%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249843249856%_)
                    (let ((_%$%e249846249864%_
                           (##fast-call gx#syntax-e _%$%e249843249856%_)))
                      (let ((_%$%hd249847249867%_ (##car _%$%e249846249864%_))
                            (_%$%tl249848249869%_ (##cdr _%$%e249846249864%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl249848249869%_)
                            (let ((_%$%e249849249872%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl249848249869%_)))
                              (let ((_%$%hd249850249875%_
                                     (##car _%$%e249849249872%_))
                                    (_%$%tl249851249877%_
                                     (##cdr _%$%e249849249872%_)))
                                (let ((_%hd249880%_ _%$%hd249850249875%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl249851249877%_)
                                      (let ((_%$%e249852249882%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl249851249877%_)))
                                        (let ((_%$%hd249853249885%_
                                               (##car _%$%e249852249882%_))
                                              (_%$%tl249854249887%_
                                               (##cdr _%$%e249852249882%_)))
                                          (let ((_%expr249890%_
                                                 _%$%hd249853249885%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl249854249887%_)
                                                (cons '%#define-syntax
                                                      (cons _%hd249880%_
                                                            (cons (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           call-with-parameters__1
                           (lambda ()
                             (gx#core-compile-top-syntax _%expr249890%_))
                           gx#current-expander-phi
                           (fx+ (gx#current-expander-phi) '1))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E249845249860%_)))))
                                      (_%$%E249845249860%_)))))
                            (_%$%E249845249860%_))))
                    (_%$%E249845249860%_)))))
        (_%$%E249844249893%_))))
  (define gx#core-compile-top-define-alias%
    (lambda (_%stx249812%_)
      (let* ((_%$%e249813249820%_ _%stx249812%_)
             (_%$%E249815249824%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249813249820%_)))
             (_%$%E249814249838%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249813249820%_)
                    (let ((_%$%e249816249828%_
                           (##fast-call gx#syntax-e _%$%e249813249820%_)))
                      (let ((_%$%hd249817249831%_ (##car _%$%e249816249828%_))
                            (_%$%tl249818249833%_ (##cdr _%$%e249816249828%_)))
                        (let ((_%body249836%_ _%$%tl249818249833%_))
                          (cons '%#define-alias _%body249836%_))))
                    (_%$%E249815249824%_)))))
        (_%$%E249814249838%_))))
  (define gx#core-compile-top-define-runtime%
    (lambda (_%stx249782%_)
      (let* ((_%$%e249783249790%_ _%stx249782%_)
             (_%$%E249785249794%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249783249790%_)))
             (_%$%E249784249808%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249783249790%_)
                    (let ((_%$%e249786249798%_
                           (##fast-call gx#syntax-e _%$%e249783249790%_)))
                      (let ((_%$%hd249787249801%_ (##car _%$%e249786249798%_))
                            (_%$%tl249788249803%_ (##cdr _%$%e249786249798%_)))
                        (let ((_%body249806%_ _%$%tl249788249803%_))
                          (cons '%#define-runtime _%body249806%_))))
                    (_%$%E249785249794%_)))))
        (_%$%E249784249808%_))))
  (define gx#core-compile-top-declare%
    (lambda (_%stx249752%_)
      (let* ((_%$%e249753249760%_ _%stx249752%_)
             (_%$%E249755249764%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249753249760%_)))
             (_%$%E249754249778%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249753249760%_)
                    (let ((_%$%e249756249768%_
                           (##fast-call gx#syntax-e _%$%e249753249760%_)))
                      (let ((_%$%hd249757249771%_ (##car _%$%e249756249768%_))
                            (_%$%tl249758249773%_ (##cdr _%$%e249756249768%_)))
                        (let ((_%decls249776%_ _%$%tl249758249773%_))
                          (cons '%#declare _%decls249776%_))))
                    (_%$%E249755249764%_)))))
        (_%$%E249754249778%_))))
  (define gx#core-compile-top-lambda%
    (lambda (_%stx249722%_)
      (let* ((_%$%e249723249730%_ _%stx249722%_)
             (_%$%E249725249734%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249723249730%_)))
             (_%$%E249724249748%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249723249730%_)
                    (let ((_%$%e249726249738%_
                           (##fast-call gx#syntax-e _%$%e249723249730%_)))
                      (let ((_%$%hd249727249741%_ (##car _%$%e249726249738%_))
                            (_%$%tl249728249743%_ (##cdr _%$%e249726249738%_)))
                        (let ((_%clause249746%_ _%$%tl249728249743%_))
                          (cons '%#lambda
                                (gx#core-compile-top-lambda-clause
                                 _%clause249746%_)))))
                    (_%$%E249725249734%_)))))
        (_%$%E249724249748%_))))
  (define gx#core-compile-top-lambda-clause
    (lambda (_%stx249679%_)
      (let* ((_%$%e249680249690%_ _%stx249679%_)
             (_%$%E249682249694%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249680249690%_)))
             (_%$%E249681249718%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249680249690%_)
                    (let ((_%$%e249683249698%_
                           (##fast-call gx#syntax-e _%$%e249680249690%_)))
                      (let ((_%$%hd249684249701%_ (##car _%$%e249683249698%_))
                            (_%$%tl249685249703%_ (##cdr _%$%e249683249698%_)))
                        (let ((_%hd249706%_ _%$%hd249684249701%_))
                          (if (##fast-call gx#stx-pair? _%$%tl249685249703%_)
                              (let ((_%$%e249686249708%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl249685249703%_)))
                                (let ((_%$%hd249687249711%_
                                       (##car _%$%e249686249708%_))
                                      (_%$%tl249688249713%_
                                       (##cdr _%$%e249686249708%_)))
                                  (let ((_%body249716%_ _%$%hd249687249711%_))
                                    (if (##fast-call
                                         gx#stx-null?
                                         _%$%tl249688249713%_)
                                        (cons (##fast-call
                                               gx#stx-map1
                                               gx#core-compile-top-runtime-bind
                                               _%hd249706%_)
                                              (cons (gx#core-compile-top-syntax
                                                     _%body249716%_)
                                                    '()))
                                        (_%$%E249682249694%_)))))
                              (_%$%E249682249694%_)))))
                    (_%$%E249682249694%_)))))
        (_%$%E249681249718%_))))
  (define gx#core-compile-top-case-lambda%
    (lambda (_%stx249649%_)
      (let* ((_%$%e249650249657%_ _%stx249649%_)
             (_%$%E249652249661%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249650249657%_)))
             (_%$%E249651249675%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249650249657%_)
                    (let ((_%$%e249653249665%_
                           (##fast-call gx#syntax-e _%$%e249650249657%_)))
                      (let ((_%$%hd249654249668%_ (##car _%$%e249653249665%_))
                            (_%$%tl249655249670%_ (##cdr _%$%e249653249665%_)))
                        (let ((_%clauses249673%_ _%$%tl249655249670%_))
                          (cons '%#case-lambda
                                (##fast-call
                                 gx#stx-map1
                                 gx#core-compile-top-lambda-clause
                                 _%clauses249673%_)))))
                    (_%$%E249652249661%_)))))
        (_%$%E249651249675%_))))
  (define gx#core-compile-top-let-values%__%
    (lambda (_%stx249584%_ _%form249585%_)
      (let* ((_%$%e249586249599%_ _%stx249584%_)
             (_%$%E249588249603%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249586249599%_)))
             (_%$%E249587249635%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249586249599%_)
                    (let ((_%$%e249589249607%_
                           (##fast-call gx#syntax-e _%$%e249586249599%_)))
                      (let ((_%$%hd249590249610%_ (##car _%$%e249589249607%_))
                            (_%$%tl249591249612%_ (##cdr _%$%e249589249607%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl249591249612%_)
                            (let ((_%$%e249592249615%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl249591249612%_)))
                              (let ((_%$%hd249593249618%_
                                     (##car _%$%e249592249615%_))
                                    (_%$%tl249594249620%_
                                     (##cdr _%$%e249592249615%_)))
                                (let ((_%hd249623%_ _%$%hd249593249618%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl249594249620%_)
                                      (let ((_%$%e249595249625%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl249594249620%_)))
                                        (let ((_%$%hd249596249628%_
                                               (##car _%$%e249595249625%_))
                                              (_%$%tl249597249630%_
                                               (##cdr _%$%e249595249625%_)))
                                          (let ((_%body249633%_
                                                 _%$%hd249596249628%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl249597249630%_)
                                                (cons _%form249585%_
                                                      (cons (##fast-call
                                                             gx#stx-map1
                                                             gx#core-compile-top-lambda-clause
                                                             _%hd249623%_)
                                                            (cons (gx#core-compile-top-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%body249633%_)
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E249588249603%_)))))
                                      (_%$%E249588249603%_)))))
                            (_%$%E249588249603%_))))
                    (_%$%E249588249603%_)))))
        (_%$%E249587249635%_))))
  (define gx#core-compile-top-let-values%__0
    (lambda (_%stx249642%_)
      (let ((_%form249644%_ '%#let-values))
        (gx#core-compile-top-let-values%__% _%stx249642%_ _%form249644%_))))
  (define gx#core-compile-top-let-values%
    (lambda (_g250599_ #!optional (_g250600_ '#!missing-argument))
      (cond ((##eq? _g250600_ '#!missing-argument)
             (gx#core-compile-top-let-values%__0 _g250599_))
            (else (gx#core-compile-top-let-values%__% _g250599_ _g250600_)))))
  (define gx#core-compile-top-letrec-values%
    (lambda (_%stx249581%_)
      (gx#core-compile-top-let-values%__% _%stx249581%_ '%#letrec-values)))
  (define gx#core-compile-top-letrec*-values%
    (lambda (_%stx249579%_)
      (gx#core-compile-top-let-values%__% _%stx249579%_ '%#letrec*-values)))
  (define gx#core-compile-top-quote%
    (lambda (_%stx249538%_)
      (let* ((_%$%e249539249549%_ _%stx249538%_)
             (_%$%E249541249553%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249539249549%_)))
             (_%$%E249540249575%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249539249549%_)
                    (let ((_%$%e249542249557%_
                           (##fast-call gx#syntax-e _%$%e249539249549%_)))
                      (let ((_%$%hd249543249560%_ (##car _%$%e249542249557%_))
                            (_%$%tl249544249562%_ (##cdr _%$%e249542249557%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl249544249562%_)
                            (let ((_%$%e249545249565%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl249544249562%_)))
                              (let ((_%$%hd249546249568%_
                                     (##car _%$%e249545249565%_))
                                    (_%$%tl249547249570%_
                                     (##cdr _%$%e249545249565%_)))
                                (let ((_%e249573%_ _%$%hd249546249568%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl249547249570%_)
                                      (cons '%#quote
                                            (cons (##fast-call
                                                   gx#syntax->datum
                                                   _%e249573%_)
                                                  '()))
                                      (_%$%E249541249553%_)))))
                            (_%$%E249541249553%_))))
                    (_%$%E249541249553%_)))))
        (_%$%E249540249575%_))))
  (define gx#core-compile-top-quote-syntax%
    (lambda (_%stx249497%_)
      (let* ((_%$%e249498249508%_ _%stx249497%_)
             (_%$%E249500249512%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249498249508%_)))
             (_%$%E249499249534%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249498249508%_)
                    (let ((_%$%e249501249516%_
                           (##fast-call gx#syntax-e _%$%e249498249508%_)))
                      (let ((_%$%hd249502249519%_ (##car _%$%e249501249516%_))
                            (_%$%tl249503249521%_ (##cdr _%$%e249501249516%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl249503249521%_)
                            (let ((_%$%e249504249524%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl249503249521%_)))
                              (let ((_%$%hd249505249527%_
                                     (##car _%$%e249504249524%_))
                                    (_%$%tl249506249529%_
                                     (##cdr _%$%e249504249524%_)))
                                (let ((_%e249532%_ _%$%hd249505249527%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl249506249529%_)
                                      (cons '%#quote-syntax
                                            (cons (##fast-call
                                                   gx#core-quote-syntax__0
                                                   _%e249532%_)
                                                  '()))
                                      (_%$%E249500249512%_)))))
                            (_%$%E249500249512%_))))
                    (_%$%E249500249512%_)))))
        (_%$%E249499249534%_))))
  (define gx#core-compile-top-call%
    (lambda (_%stx249454%_)
      (let* ((_%$%e249455249465%_ _%stx249454%_)
             (_%$%E249457249469%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249455249465%_)))
             (_%$%E249456249493%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249455249465%_)
                    (let ((_%$%e249458249473%_
                           (##fast-call gx#syntax-e _%$%e249455249465%_)))
                      (let ((_%$%hd249459249476%_ (##car _%$%e249458249473%_))
                            (_%$%tl249460249478%_ (##cdr _%$%e249458249473%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl249460249478%_)
                            (let ((_%$%e249461249481%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl249460249478%_)))
                              (let ((_%$%hd249462249484%_
                                     (##car _%$%e249461249481%_))
                                    (_%$%tl249463249486%_
                                     (##cdr _%$%e249461249481%_)))
                                (let* ((_%rator249489%_ _%$%hd249462249484%_)
                                       (_%args249491%_ _%$%tl249463249486%_))
                                  (cons '%#call
                                        (cons (gx#core-compile-top-syntax
                                               _%rator249489%_)
                                              (##fast-call
                                               gx#stx-map1
                                               gx#core-compile-top-syntax
                                               _%args249491%_))))))
                            (_%$%E249457249469%_))))
                    (_%$%E249457249469%_)))))
        (_%$%E249456249493%_))))
  (define gx#core-compile-top-if%
    (lambda (_%stx249387%_)
      (let* ((_%$%e249388249404%_ _%stx249387%_)
             (_%$%E249390249408%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249388249404%_)))
             (_%$%E249389249450%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249388249404%_)
                    (let ((_%$%e249391249412%_
                           (##fast-call gx#syntax-e _%$%e249388249404%_)))
                      (let ((_%$%hd249392249415%_ (##car _%$%e249391249412%_))
                            (_%$%tl249393249417%_ (##cdr _%$%e249391249412%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl249393249417%_)
                            (let ((_%$%e249394249420%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl249393249417%_)))
                              (let ((_%$%hd249395249423%_
                                     (##car _%$%e249394249420%_))
                                    (_%$%tl249396249425%_
                                     (##cdr _%$%e249394249420%_)))
                                (let ((_%test249428%_ _%$%hd249395249423%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl249396249425%_)
                                      (let ((_%$%e249397249430%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl249396249425%_)))
                                        (let ((_%$%hd249398249433%_
                                               (##car _%$%e249397249430%_))
                                              (_%$%tl249399249435%_
                                               (##cdr _%$%e249397249430%_)))
                                          (let ((_%K249438%_
                                                 _%$%hd249398249433%_))
                                            (if (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl249399249435%_)
                                                (let ((_%$%e249400249440%_
                                                       (##fast-call
                                                        gx#syntax-e
                                                        _%$%tl249399249435%_)))
                                                  (let ((_%$%hd249401249443%_
                                                         (##car _%$%e249400249440%_))
                                                        (_%$%tl249402249445%_
                                                         (##cdr _%$%e249400249440%_)))
                                                    (let ((_%E249448%_
                                                           _%$%hd249401249443%_))
                                                      (if (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl249402249445%_)
                                                          (cons '%#if
                                                                (cons (gx#core-compile-top-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%test249428%_)
                              (cons (gx#core-compile-top-syntax _%K249438%_)
                                    (cons (gx#core-compile-top-syntax
                                           _%E249448%_)
                                          '()))))
                  (_%$%E249390249408%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%E249390249408%_)))))
                                      (_%$%E249390249408%_)))))
                            (_%$%E249390249408%_))))
                    (_%$%E249390249408%_)))))
        (_%$%E249389249450%_))))
  (define gx#core-compile-top-ref%
    (lambda (_%stx249346%_)
      (let* ((_%$%e249347249357%_ _%stx249346%_)
             (_%$%E249349249361%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249347249357%_)))
             (_%$%E249348249383%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249347249357%_)
                    (let ((_%$%e249350249365%_
                           (##fast-call gx#syntax-e _%$%e249347249357%_)))
                      (let ((_%$%hd249351249368%_ (##car _%$%e249350249365%_))
                            (_%$%tl249352249370%_ (##cdr _%$%e249350249365%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl249352249370%_)
                            (let ((_%$%e249353249373%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl249352249370%_)))
                              (let ((_%$%hd249354249376%_
                                     (##car _%$%e249353249373%_))
                                    (_%$%tl249355249378%_
                                     (##cdr _%$%e249353249373%_)))
                                (let ((_%id249381%_ _%$%hd249354249376%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl249355249378%_)
                                      (if (##fast-call
                                           gx#identifier?
                                           _%id249381%_)
                                          (cons '%#ref
                                                (cons (gx#core-compile-top-runtime-ref
                                                       _%id249381%_)
                                                      '()))
                                          (_%$%E249349249361%_))
                                      (_%$%E249349249361%_)))))
                            (_%$%E249349249361%_))))
                    (_%$%E249349249361%_)))))
        (_%$%E249348249383%_))))
  (define gx#core-compile-top-setq%
    (lambda (_%stx249292%_)
      (let* ((_%$%e249293249306%_ _%stx249292%_)
             (_%$%E249295249310%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e249293249306%_)))
             (_%$%E249294249342%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e249293249306%_)
                    (let ((_%$%e249296249314%_
                           (##fast-call gx#syntax-e _%$%e249293249306%_)))
                      (let ((_%$%hd249297249317%_ (##car _%$%e249296249314%_))
                            (_%$%tl249298249319%_ (##cdr _%$%e249296249314%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl249298249319%_)
                            (let ((_%$%e249299249322%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl249298249319%_)))
                              (let ((_%$%hd249300249325%_
                                     (##car _%$%e249299249322%_))
                                    (_%$%tl249301249327%_
                                     (##cdr _%$%e249299249322%_)))
                                (let ((_%id249330%_ _%$%hd249300249325%_))
                                  (if (##fast-call
                                       gx#stx-pair?
                                       _%$%tl249301249327%_)
                                      (let ((_%$%e249302249332%_
                                             (##fast-call
                                              gx#syntax-e
                                              _%$%tl249301249327%_)))
                                        (let ((_%$%hd249303249335%_
                                               (##car _%$%e249302249332%_))
                                              (_%$%tl249304249337%_
                                               (##cdr _%$%e249302249332%_)))
                                          (let ((_%expr249340%_
                                                 _%$%hd249303249335%_))
                                            (if (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl249304249337%_)
                                                (if (##fast-call
                                                     gx#identifier?
                                                     _%id249330%_)
                                                    (cons '%#set!
                                                          (cons (gx#core-compile-top-runtime-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%id249330%_)
                        (cons (gx#core-compile-top-syntax _%expr249340%_)
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$%E249295249310%_))
                                                (_%$%E249295249310%_)))))
                                      (_%$%E249295249310%_)))))
                            (_%$%E249295249310%_))))
                    (_%$%E249295249310%_)))))
        (_%$%E249294249342%_))))
  (define gx#core-compile-top-runtime-ref
    (lambda (_%id249286%_)
      (let ((_%$e249288%_ (##fast-call gx#resolve-identifier__0 _%id249286%_)))
        (if _%$e249288%_
            (##unchecked-structure-ref _%$e249288%_ '1 '#f '#f)
            _%id249286%_))))
  (define gx#core-compile-top-runtime-bind
    (lambda (_%hd249284%_)
      (if (##fast-call gx#identifier? _%hd249284%_)
          (gx#core-compile-top-runtime-ref _%hd249284%_)
          '#f))))
