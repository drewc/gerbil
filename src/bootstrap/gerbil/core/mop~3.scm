(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/mop~MOP-4[1]#_g31041_|
    (##structure
     gx#syntax-quote::t
     '@method
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/mop~MOP-4[1]#typedef-body?|
      (lambda (_%stx28079%_)
        (letrec ((_%body-opt?28082%_
                  (lambda (_%key28085%_)
                    (memq (gx#stx-e _%key28085%_)
                          '(id:
                            struct:
                            name:
                            constructor:
                            transparent:
                            final:
                            print:
                            equal:
                            metaclass:
                            acyclic:)))))
          (gx#stx-plist? _%stx28079%_ _%body-opt?28082%_))))
    (define |gerbil/core/mop~MOP-4[1]#generate-defclass|
      (lambda (_%stx25855%_
               _%id25857%_
               _%super-ref25858%_
               _%slots25859%_
               _%body25860%_)
        (letrec ((_%wrap25862%_
                  (lambda (_%e-stx28076%_)
                    (gx#stx-wrap-source
                     _%e-stx28076%_
                     (gx#stx-source _%stx25855%_))))
                 (_%make-id25864%_
                  (lambda _%args28073%_
                    (apply gx#stx-identifier _%id25857%_ _%args28073%_)))
                 (_%get-mixin-slots25865%_
                  (lambda (_%super28043%_ _%slots28045%_)
                    (letrec* ((_%tab28047%_ (make-hash-table-eq))
                              (_%dedup28049%_
                               (lambda (_%mixins28060%_)
                                 (let _%lp28063%_ ((_%rest28066%_
                                                    _%mixins28060%_)
                                                   (_%r28068%_ '()))
                                   (if (pair? _%rest28066%_)
                                       (let ((_%slot28070%_
                                              (##car _%rest28066%_)))
                                         (if (hash-get
                                              _%tab28047%_
                                              _%slot28070%_)
                                             (let ((__tmp30968
                                                    (##cdr _%rest28066%_)))
                                               (declare (not safe))
                                               (_%lp28063%_
                                                __tmp30968
                                                _%r28068%_))
                                             (begin
                                               (hash-put!
                                                _%tab28047%_
                                                _%slot28070%_
                                                '#t)
                                               (let ((__tmp30970
                                                      (##cdr _%rest28066%_))
                                                     (__tmp30969
                                                      (cons _%slot28070%_
                                                            _%r28068%_)))
                                                 (declare (not safe))
                                                 (_%lp28063%_
                                                  __tmp30970
                                                  __tmp30969)))))
                                       (reverse _%r28068%_))))))
                      (gx#stx-for-each
                       (lambda (_%slot28051%_)
                         (hash-put! _%tab28047%_ (gx#stx-e _%slot28051%_) '#t))
                       _%slots28045%_)
                      (if _%super28043%_
                          (if (gx#identifier? _%super28043%_)
                              (let ((__tmp30971
                                     (let ()
                                       (declare (not safe))
                                       (_%get-mixin-slots-r25866%_
                                        _%super28043%_))))
                                (declare (not safe))
                                (_%dedup28049%_ __tmp30971))
                              (let ((__tmp30972
                                     (concatenate
                                      (map _%get-mixin-slots-r25866%_
                                           _%super28043%_))))
                                (declare (not safe))
                                (_%dedup28049%_ __tmp30972)))
                          '()))))
                 (_%get-mixin-slots-r25866%_
                  (lambda (_%type-id28037%_)
                    (let ((_%info28040%_
                           (gx#syntax-local-value _%type-id28037%_)))
                      (append (let ((__obj30697 _%info28040%_))
                                (if (##structure-direct-instance-of?
                                     __obj30697
                                     'gerbil/core#class-type-info::t)
                                    (##unchecked-structure-ref
                                     __obj30697
                                     '7
                                     '#f
                                     '#f)
                                    (class-slot-ref
                                     gerbil/core/mop~MOP-2#class-type-info::t
                                     __obj30697
                                     'slots)))
                              (concatenate
                               (map _%get-mixin-slots-r25866%_
                                    (let ((__obj30698 _%info28040%_))
                                      (if (##structure-direct-instance-of?
                                           __obj30698
                                           'gerbil/core#class-type-info::t)
                                          (##unchecked-structure-ref
                                           __obj30698
                                           '6
                                           '#f
                                           '#f)
                                          (class-slot-ref
                                           gerbil/core/mop~MOP-2#class-type-info::t
                                           __obj30698
                                           'super))))))))))
          (gx#check-duplicate-identifiers _%slots25859%_ _%stx25855%_)
          (let* ((_%name25868%_ (symbol->string (gx#stx-e _%id25857%_)))
                 (_%super25871%_
                  (map gx#syntax-local-value _%super-ref25858%_))
                 (_%struct?25874%_ (gx#stx-getq 'struct: _%body25860%_))
                 (_%$%g2587725885%_
                  (lambda (_%$%g2587825881%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2587825881%_)))
                 (_%$%g2587628033%_
                  (lambda (_%$%g2587825889%_)
                    (let* ((_%$%g2590825916%_
                            (lambda (_%$%g2590925912%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2590925912%_)))
                           (_%$%g2590728029%_
                            (lambda (_%$%g2590925920%_)
                              (let* ((_%$%g2593625944%_
                                      (lambda (_%$%g2593725940%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2593725940%_)))
                                     (_%$%g2593528025%_
                                      (lambda (_%$%g2593725948%_)
                                        (let* ((_%$%g2596425972%_
                                                (lambda (_%$%g2596525968%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2596525968%_)))
                                               (_%$%g2596328021%_
                                                (lambda (_%$%g2596525976%_)
                                                  (let* ((_%$%g2599226000%_
                                                          (lambda (_%$%g2599325996%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2599325996%_)))
                                                         (_%$%g2599128017%_
                                                          (lambda (_%$%g2599326004%_)
                                                            (let* ((_%$%g2602026037%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2602126033%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2602126033%_)))
                           (_%$%g2601928013%_
                            (lambda (_%$%g2602126041%_)
                              (if (gx#stx-pair/null? _%$%g2602126041%_)
                                  (let ((_g30973_
                                         (gx#syntax-split-splice
                                          _%$%g2602126041%_
                                          '0)))
                                    (begin
                                      (let ((_g30974_
                                             (if (##values? _g30973_)
                                                 (##values-length _g30973_)
                                                 1)))
                                        (if (not (##fx= _g30974_ 2))
                                            (error "Context expects 2 values"
                                                   _g30974_)))
                                      (let ((_%$%target2602326044%_
                                             (##values-ref _g30973_ 0))
                                            (_%$%tl2602526047%_
                                             (##values-ref _g30973_ 1)))
                                        (if (gx#stx-null? _%$%tl2602526047%_)
                                            (letrec ((_%$%loop2602626050%_
                                                      (lambda (_%$%hd2602426054%_
                                                               _%$%slot2603026057%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2602426054%_)
                                                            (let ((_%$%e2602726059%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2602426054%_)))
                      (let ((_%$%lp-hd2602826063%_ (##car _%$%e2602726059%_))
                            (_%$%lp-tl2602926066%_ (##cdr _%$%e2602726059%_)))
                        (let ((__tmp30975
                               (cons _%$%lp-hd2602826063%_
                                     _%$%slot2603026057%_)))
                          (declare (not safe))
                          (_%$%loop2602626050%_
                           _%$%lp-tl2602926066%_
                           __tmp30975))))
                    (let* ((_%$%slot2603126069%_
                            (reverse _%$%slot2603026057%_))
                           (_%$%g2608926106%_
                            (lambda (_%$%g2609026102%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2609026102%_)))
                           (_%$%g2608828004%_
                            (lambda (_%$%g2609026110%_)
                              (if (gx#stx-pair/null? _%$%g2609026110%_)
                                  (let ((_g30976_
                                         (gx#syntax-split-splice
                                          _%$%g2609026110%_
                                          '0)))
                                    (begin
                                      (let ((_g30977_
                                             (if (##values? _g30976_)
                                                 (##values-length _g30976_)
                                                 1)))
                                        (if (not (##fx= _g30977_ 2))
                                            (error "Context expects 2 values"
                                                   _g30977_)))
                                      (let ((_%$%target2609226113%_
                                             (##values-ref _g30976_ 0))
                                            (_%$%tl2609426116%_
                                             (##values-ref _g30976_ 1)))
                                        (if (gx#stx-null? _%$%tl2609426116%_)
                                            (letrec ((_%$%loop2609526119%_
                                                      (lambda (_%$%hd2609326123%_
                                                               _%$%getf2609926126%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2609326123%_)
                                                            (let ((_%$%e2609626128%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2609326123%_)))
                      (let ((_%$%lp-hd2609726132%_ (##car _%$%e2609626128%_))
                            (_%$%lp-tl2609826135%_ (##cdr _%$%e2609626128%_)))
                        (let ((__tmp30978
                               (cons _%$%lp-hd2609726132%_
                                     _%$%getf2609926126%_)))
                          (declare (not safe))
                          (_%$%loop2609526119%_
                           _%$%lp-tl2609826135%_
                           __tmp30978))))
                    (let* ((_%$%getf2610026138%_
                            (reverse _%$%getf2609926126%_))
                           (_%$%g2615826175%_
                            (lambda (_%$%g2615926171%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2615926171%_)))
                           (_%$%g2615727995%_
                            (lambda (_%$%g2615926179%_)
                              (if (gx#stx-pair/null? _%$%g2615926179%_)
                                  (let ((_g30979_
                                         (gx#syntax-split-splice
                                          _%$%g2615926179%_
                                          '0)))
                                    (begin
                                      (let ((_g30980_
                                             (if (##values? _g30979_)
                                                 (##values-length _g30979_)
                                                 1)))
                                        (if (not (##fx= _g30980_ 2))
                                            (error "Context expects 2 values"
                                                   _g30980_)))
                                      (let ((_%$%target2616126182%_
                                             (##values-ref _g30979_ 0))
                                            (_%$%tl2616326185%_
                                             (##values-ref _g30979_ 1)))
                                        (if (gx#stx-null? _%$%tl2616326185%_)
                                            (letrec ((_%$%loop2616426188%_
                                                      (lambda (_%$%hd2616226192%_
                                                               _%$%setf2616826195%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2616226192%_)
                                                            (let ((_%$%e2616526197%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2616226192%_)))
                      (let ((_%$%lp-hd2616626201%_ (##car _%$%e2616526197%_))
                            (_%$%lp-tl2616726204%_ (##cdr _%$%e2616526197%_)))
                        (let ((__tmp30981
                               (cons _%$%lp-hd2616626201%_
                                     _%$%setf2616826195%_)))
                          (declare (not safe))
                          (_%$%loop2616426188%_
                           _%$%lp-tl2616726204%_
                           __tmp30981))))
                    (let* ((_%$%setf2616926207%_
                            (reverse _%$%setf2616826195%_))
                           (_%mixin-slots26227%_
                            (let ()
                              (declare (not safe))
                              (_%get-mixin-slots25865%_
                               _%super-ref25858%_
                               _%slots25859%_)))
                           (_%$%g2623026247%_
                            (lambda (_%$%g2623126243%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2623126243%_)))
                           (_%$%g2622927991%_
                            (lambda (_%$%g2623126251%_)
                              (if (gx#stx-pair/null? _%$%g2623126251%_)
                                  (let ((_g30982_
                                         (gx#syntax-split-splice
                                          _%$%g2623126251%_
                                          '0)))
                                    (begin
                                      (let ((_g30983_
                                             (if (##values? _g30982_)
                                                 (##values-length _g30982_)
                                                 1)))
                                        (if (not (##fx= _g30983_ 2))
                                            (error "Context expects 2 values"
                                                   _g30983_)))
                                      (let ((_%$%target2623326254%_
                                             (##values-ref _g30982_ 0))
                                            (_%$%tl2623526257%_
                                             (##values-ref _g30982_ 1)))
                                        (if (gx#stx-null? _%$%tl2623526257%_)
                                            (letrec ((_%$%loop2623626260%_
                                                      (lambda (_%$%hd2623426264%_
                                                               _%$%mixin-slot2624026267%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2623426264%_)
                                                            (let ((_%$%e2623726269%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2623426264%_)))
                      (let ((_%$%lp-hd2623826273%_ (##car _%$%e2623726269%_))
                            (_%$%lp-tl2623926276%_ (##cdr _%$%e2623726269%_)))
                        (let ((__tmp30984
                               (cons _%$%lp-hd2623826273%_
                                     _%$%mixin-slot2624026267%_)))
                          (declare (not safe))
                          (_%$%loop2623626260%_
                           _%$%lp-tl2623926276%_
                           __tmp30984))))
                    (let* ((_%$%mixin-slot2624126279%_
                            (reverse _%$%mixin-slot2624026267%_))
                           (_%$%g2630026317%_
                            (lambda (_%$%g2630126313%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2630126313%_)))
                           (_%$%g2629927982%_
                            (lambda (_%$%g2630126321%_)
                              (if (gx#stx-pair/null? _%$%g2630126321%_)
                                  (let ((_g30985_
                                         (gx#syntax-split-splice
                                          _%$%g2630126321%_
                                          '0)))
                                    (begin
                                      (let ((_g30986_
                                             (if (##values? _g30985_)
                                                 (##values-length _g30985_)
                                                 1)))
                                        (if (not (##fx= _g30986_ 2))
                                            (error "Context expects 2 values"
                                                   _g30986_)))
                                      (let ((_%$%target2630326324%_
                                             (##values-ref _g30985_ 0))
                                            (_%$%tl2630526327%_
                                             (##values-ref _g30985_ 1)))
                                        (if (gx#stx-null? _%$%tl2630526327%_)
                                            (letrec ((_%$%loop2630626330%_
                                                      (lambda (_%$%hd2630426334%_
                                                               _%$%mixin-getf2631026337%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2630426334%_)
                                                            (let ((_%$%e2630726339%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2630426334%_)))
                      (let ((_%$%lp-hd2630826343%_ (##car _%$%e2630726339%_))
                            (_%$%lp-tl2630926346%_ (##cdr _%$%e2630726339%_)))
                        (let ((__tmp30987
                               (cons _%$%lp-hd2630826343%_
                                     _%$%mixin-getf2631026337%_)))
                          (declare (not safe))
                          (_%$%loop2630626330%_
                           _%$%lp-tl2630926346%_
                           __tmp30987))))
                    (let* ((_%$%mixin-getf2631126349%_
                            (reverse _%$%mixin-getf2631026337%_))
                           (_%$%g2636926386%_
                            (lambda (_%$%g2637026382%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2637026382%_)))
                           (_%$%g2636827973%_
                            (lambda (_%$%g2637026390%_)
                              (if (gx#stx-pair/null? _%$%g2637026390%_)
                                  (let ((_g30988_
                                         (gx#syntax-split-splice
                                          _%$%g2637026390%_
                                          '0)))
                                    (begin
                                      (let ((_g30989_
                                             (if (##values? _g30988_)
                                                 (##values-length _g30988_)
                                                 1)))
                                        (if (not (##fx= _g30989_ 2))
                                            (error "Context expects 2 values"
                                                   _g30989_)))
                                      (let ((_%$%target2637226393%_
                                             (##values-ref _g30988_ 0))
                                            (_%$%tl2637426396%_
                                             (##values-ref _g30988_ 1)))
                                        (if (gx#stx-null? _%$%tl2637426396%_)
                                            (letrec ((_%$%loop2637526399%_
                                                      (lambda (_%$%hd2637326403%_
                                                               _%$%mixin-setf2637926406%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2637326403%_)
                                                            (let ((_%$%e2637626408%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2637326403%_)))
                      (let ((_%$%lp-hd2637726412%_ (##car _%$%e2637626408%_))
                            (_%$%lp-tl2637826415%_ (##cdr _%$%e2637626408%_)))
                        (let ((__tmp30990
                               (cons _%$%lp-hd2637726412%_
                                     _%$%mixin-setf2637926406%_)))
                          (declare (not safe))
                          (_%$%loop2637526399%_
                           _%$%lp-tl2637826415%_
                           __tmp30990))))
                    (let* ((_%$%mixin-setf2638026418%_
                            (reverse _%$%mixin-setf2637926406%_))
                           (_%$%g2643826455%_
                            (lambda (_%$%g2643926451%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2643926451%_)))
                           (_%$%g2643727956%_
                            (lambda (_%$%g2643926459%_)
                              (if (gx#stx-pair/null? _%$%g2643926459%_)
                                  (let ((_g30991_
                                         (gx#syntax-split-splice
                                          _%$%g2643926459%_
                                          '0)))
                                    (begin
                                      (let ((_g30992_
                                             (if (##values? _g30991_)
                                                 (##values-length _g30991_)
                                                 1)))
                                        (if (not (##fx= _g30992_ 2))
                                            (error "Context expects 2 values"
                                                   _g30992_)))
                                      (let ((_%$%target2644126462%_
                                             (##values-ref _g30991_ 0))
                                            (_%$%tl2644326465%_
                                             (##values-ref _g30991_ 1)))
                                        (if (gx#stx-null? _%$%tl2644326465%_)
                                            (letrec ((_%$%loop2644426468%_
                                                      (lambda (_%$%hd2644226472%_
                                                               _%$%ugetf2644826475%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2644226472%_)
                                                            (let ((_%$%e2644526477%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2644226472%_)))
                      (let ((_%$%lp-hd2644626481%_ (##car _%$%e2644526477%_))
                            (_%$%lp-tl2644726484%_ (##cdr _%$%e2644526477%_)))
                        (let ((__tmp30993
                               (cons _%$%lp-hd2644626481%_
                                     _%$%ugetf2644826475%_)))
                          (declare (not safe))
                          (_%$%loop2644426468%_
                           _%$%lp-tl2644726484%_
                           __tmp30993))))
                    (let* ((_%$%ugetf2644926487%_
                            (reverse _%$%ugetf2644826475%_))
                           (_%$%g2650726524%_
                            (lambda (_%$%g2650826520%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2650826520%_)))
                           (_%$%g2650627939%_
                            (lambda (_%$%g2650826528%_)
                              (if (gx#stx-pair/null? _%$%g2650826528%_)
                                  (let ((_g30994_
                                         (gx#syntax-split-splice
                                          _%$%g2650826528%_
                                          '0)))
                                    (begin
                                      (let ((_g30995_
                                             (if (##values? _g30994_)
                                                 (##values-length _g30994_)
                                                 1)))
                                        (if (not (##fx= _g30995_ 2))
                                            (error "Context expects 2 values"
                                                   _g30995_)))
                                      (let ((_%$%target2651026531%_
                                             (##values-ref _g30994_ 0))
                                            (_%$%tl2651226534%_
                                             (##values-ref _g30994_ 1)))
                                        (if (gx#stx-null? _%$%tl2651226534%_)
                                            (letrec ((_%$%loop2651326537%_
                                                      (lambda (_%$%hd2651126541%_
                                                               _%$%usetf2651726544%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2651126541%_)
                                                            (let ((_%$%e2651426546%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2651126541%_)))
                      (let ((_%$%lp-hd2651526550%_ (##car _%$%e2651426546%_))
                            (_%$%lp-tl2651626553%_ (##cdr _%$%e2651426546%_)))
                        (let ((__tmp30996
                               (cons _%$%lp-hd2651526550%_
                                     _%$%usetf2651726544%_)))
                          (declare (not safe))
                          (_%$%loop2651326537%_
                           _%$%lp-tl2651626553%_
                           __tmp30996))))
                    (let* ((_%$%usetf2651826556%_
                            (reverse _%$%usetf2651726544%_))
                           (_%$%g2657626593%_
                            (lambda (_%$%g2657726589%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2657726589%_)))
                           (_%$%g2657527922%_
                            (lambda (_%$%g2657726597%_)
                              (if (gx#stx-pair/null? _%$%g2657726597%_)
                                  (let ((_g30997_
                                         (gx#syntax-split-splice
                                          _%$%g2657726597%_
                                          '0)))
                                    (begin
                                      (let ((_g30998_
                                             (if (##values? _g30997_)
                                                 (##values-length _g30997_)
                                                 1)))
                                        (if (not (##fx= _g30998_ 2))
                                            (error "Context expects 2 values"
                                                   _g30998_)))
                                      (let ((_%$%target2657926600%_
                                             (##values-ref _g30997_ 0))
                                            (_%$%tl2658126603%_
                                             (##values-ref _g30997_ 1)))
                                        (if (gx#stx-null? _%$%tl2658126603%_)
                                            (letrec ((_%$%loop2658226606%_
                                                      (lambda (_%$%hd2658026610%_
                                                               _%$%mixin-ugetf2658626613%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2658026610%_)
                                                            (let ((_%$%e2658326615%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2658026610%_)))
                      (let ((_%$%lp-hd2658426619%_ (##car _%$%e2658326615%_))
                            (_%$%lp-tl2658526622%_ (##cdr _%$%e2658326615%_)))
                        (let ((__tmp30999
                               (cons _%$%lp-hd2658426619%_
                                     _%$%mixin-ugetf2658626613%_)))
                          (declare (not safe))
                          (_%$%loop2658226606%_
                           _%$%lp-tl2658526622%_
                           __tmp30999))))
                    (let* ((_%$%mixin-ugetf2658726625%_
                            (reverse _%$%mixin-ugetf2658626613%_))
                           (_%$%g2664526662%_
                            (lambda (_%$%g2664626658%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2664626658%_)))
                           (_%$%g2664427905%_
                            (lambda (_%$%g2664626666%_)
                              (if (gx#stx-pair/null? _%$%g2664626666%_)
                                  (let ((_g31000_
                                         (gx#syntax-split-splice
                                          _%$%g2664626666%_
                                          '0)))
                                    (begin
                                      (let ((_g31001_
                                             (if (##values? _g31000_)
                                                 (##values-length _g31000_)
                                                 1)))
                                        (if (not (##fx= _g31001_ 2))
                                            (error "Context expects 2 values"
                                                   _g31001_)))
                                      (let ((_%$%target2664826669%_
                                             (##values-ref _g31000_ 0))
                                            (_%$%tl2665026672%_
                                             (##values-ref _g31000_ 1)))
                                        (if (gx#stx-null? _%$%tl2665026672%_)
                                            (letrec ((_%$%loop2665126675%_
                                                      (lambda (_%$%hd2664926679%_
                                                               _%$%mixin-usetf2665526682%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2664926679%_)
                                                            (let ((_%$%e2665226684%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2664926679%_)))
                      (let ((_%$%lp-hd2665326688%_ (##car _%$%e2665226684%_))
                            (_%$%lp-tl2665426691%_ (##cdr _%$%e2665226684%_)))
                        (let ((__tmp31002
                               (cons _%$%lp-hd2665326688%_
                                     _%$%mixin-usetf2665526682%_)))
                          (declare (not safe))
                          (_%$%loop2665126675%_
                           _%$%lp-tl2665426691%_
                           __tmp31002))))
                    (let* ((_%$%mixin-usetf2665626694%_
                            (reverse _%$%mixin-usetf2665526682%_))
                           (_%type-slots26732%_
                            (if (gx#stx-null? _%slots25859%_)
                                '()
                                (cons 'slots:
                                      (cons (begin
                                              (gx#syntax-check-splice-targets
                                               _%$%setf2616926207%_
                                               _%$%getf2610026138%_
                                               _%$%slot2603126069%_)
                                              (foldr (lambda (_%$%g2671726722%_
                                                              _%$%g2671826725%_
                                                              _%$%g2671926727%_
                                                              _%$%g2672026729%_)
                                                       (cons (cons _%$%g2671926727%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%g2671826725%_
                                 (cons _%$%g2671726722%_ '())))
                     _%$%g2672026729%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()
                                                     _%$%setf2616926207%_
                                                     _%$%getf2610026138%_
                                                     _%$%slot2603126069%_))
                                            '()))))
                           (_%type-mixin-slots26753%_
                            (if (gx#stx-null? _%mixin-slots26227%_)
                                '()
                                (cons 'mixin:
                                      (cons (begin
                                              (gx#syntax-check-splice-targets
                                               _%$%mixin-setf2638026418%_
                                               _%$%mixin-getf2631126349%_
                                               _%$%mixin-slot2624126279%_)
                                              (foldr (lambda (_%$%g2673826743%_
                                                              _%$%g2673926746%_
                                                              _%$%g2674026748%_
                                                              _%$%g2674126750%_)
                                                       (cons (cons _%$%g2674026748%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%g2673926746%_
                                 (cons _%$%g2673826743%_ '())))
                     _%$%g2674126750%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()
                                                     _%$%mixin-setf2638026418%_
                                                     _%$%mixin-getf2631126349%_
                                                     _%$%mixin-slot2624126279%_))
                                            '()))))
                           (_%type-name26760%_
                            (cons 'name:
                                  (cons (let ((_%$e26756%_
                                               (gx#stx-getq
                                                'name:
                                                _%body25860%_)))
                                          (if _%$e26756%_
                                              _%$e26756%_
                                              _%id25857%_))
                                        '())))
                           (_%type-id26767%_
                            (cons 'id:
                                  (cons (let ((_%$e26763%_
                                               (gx#stx-getq
                                                'id:
                                                _%body25860%_)))
                                          (if _%$e26763%_
                                              _%$e26763%_
                                              (let ()
                                                (declare (not safe))
                                                (|gerbil/core/mop~MOP-1[1]#make-class-type-id|
                                                 _%$%g2587825889%_))))
                                        '())))
                           (_%type-constructor26781%_
                            (let ((_%$e26777%_
                                   (let ((_%$%e2676926771%_
                                          (gx#stx-getq
                                           'constructor:
                                           _%body25860%_)))
                                     (if _%$%e2676926771%_
                                         (let ((_%e26774%_ _%$%e2676926771%_))
                                           (cons 'constructor:
                                                 (cons _%e26774%_ '())))
                                         '#f))))
                              (if _%$e26777%_ _%$e26777%_ '())))
                           (_%properties26834%_
                            (let* ((_%properties26793%_
                                    (let ((_%$e26784%_
                                           (gx#stx-plist-assq
                                            'transparent:
                                            _%body25860%_)))
                                      (if _%$e26784%_
                                          (cons _%$e26784%_ '())
                                          '())))
                                   (_%properties26805%_
                                    (let ((_%$e26796%_
                                           (gx#stx-plist-assq
                                            'print:
                                            _%body25860%_)))
                                      (if _%$e26796%_
                                          (cons _%$e26796%_
                                                _%properties26793%_)
                                          _%properties26793%_)))
                                   (_%properties26817%_
                                    (let ((_%$e26808%_
                                           (gx#stx-plist-assq
                                            'equal:
                                            _%body25860%_)))
                                      (if _%$e26808%_
                                          (cons _%$e26808%_
                                                _%properties26805%_)
                                          _%properties26805%_)))
                                   (_%properties26829%_
                                    (let ((_%$e26820%_
                                           (gx#stx-plist-assq
                                            'acyclic:
                                            _%body25860%_)))
                                      (if _%$e26820%_
                                          (cons _%$e26820%_
                                                _%properties26817%_)
                                          _%properties26817%_))))
                              _%properties26829%_))
                           (_%type-properties26875%_
                            (if (null? _%properties26834%_)
                                '()
                                (let* ((_%$%g2683726845%_
                                        (lambda (_%$%g2683826841%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g2683826841%_)))
                                       (_%$%g2683626871%_
                                        (lambda (_%$%g2683826849%_)
                                          (cons 'properties:
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%g2683826849%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (declare (not safe))
                                  (_%$%g2683626871%_ _%properties26834%_))))
                           (_%metaclass26887%_
                            (let ((_%$e26878%_
                                   (gx#stx-getq 'metaclass: _%body25860%_)))
                              (if _%$e26878%_
                                  (if (gx#identifier? _%$e26878%_)
                                      _%$e26878%_
                                      '#f)
                                  '#f)))
                           (_%type-metaclass26890%_
                            (if _%metaclass26887%_
                                (cons 'metaclass:
                                      (cons _%metaclass26887%_ '()))
                                '()))
                           (_%final?26893%_
                            (gx#stx-e (gx#stx-getq 'final: _%body25860%_)))
                           (_%type-struct26896%_
                            (cons 'struct: (cons _%struct?25874%_ '())))
                           (_%type-final26899%_
                            (cons 'final: (cons _%final?26893%_ '())))
                           (_%$%g2690226919%_
                            (lambda (_%$%g2690326915%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2690326915%_)))
                           (_%$%g2690127901%_
                            (lambda (_%$%g2690326923%_)
                              (if (gx#stx-pair/null? _%$%g2690326923%_)
                                  (let ((_g31003_
                                         (gx#syntax-split-splice
                                          _%$%g2690326923%_
                                          '0)))
                                    (begin
                                      (let ((_g31004_
                                             (if (##values? _g31003_)
                                                 (##values-length _g31003_)
                                                 1)))
                                        (if (not (##fx= _g31004_ 2))
                                            (error "Context expects 2 values"
                                                   _g31004_)))
                                      (let ((_%$%target2690526926%_
                                             (##values-ref _g31003_ 0))
                                            (_%$%tl2690726929%_
                                             (##values-ref _g31003_ 1)))
                                        (if (gx#stx-null? _%$%tl2690726929%_)
                                            (letrec ((_%$%loop2690826932%_
                                                      (lambda (_%$%hd2690626936%_
                                                               _%$%type-body2691226939%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd2690626936%_)
                                                            (let ((_%$%e2690926941%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd2690626936%_)))
                      (let ((_%$%lp-hd2691026945%_ (##car _%$%e2690926941%_))
                            (_%$%lp-tl2691126948%_ (##cdr _%$%e2690926941%_)))
                        (let ((__tmp31005
                               (cons _%$%lp-hd2691026945%_
                                     _%$%type-body2691226939%_)))
                          (declare (not safe))
                          (_%$%loop2690826932%_
                           _%$%lp-tl2691126948%_
                           __tmp31005))))
                    (let* ((_%$%type-body2691326951%_
                            (reverse _%$%type-body2691226939%_))
                           (_%$%g2697526983%_
                            (lambda (_%$%g2697626979%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2697626979%_)))
                           (_%$%g2697427889%_
                            (lambda (_%$%g2697626987%_)
                              (let* ((_%$%g2700327011%_
                                      (lambda (_%$%g2700427007%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2700427007%_)))
                                     (_%$%g2700227818%_
                                      (lambda (_%$%g2700427015%_)
                                        (let* ((_%$%g2703127039%_
                                                (lambda (_%$%g2703227035%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2703227035%_)))
                                               (_%$%g2703027783%_
                                                (lambda (_%$%g2703227043%_)
                                                  (let* ((_%$%g2705927067%_
                                                          (lambda (_%$%g2706027063%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2706027063%_)))
                                                         (_%$%g2705827699%_
                                                          (lambda (_%$%g2706027071%_)
                                                            (let* ((_%$%g2708727095%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2708827091%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2708827091%_)))
                           (_%$%g2708627687%_
                            (lambda (_%$%g2708827099%_)
                              (let* ((_%$%g2711527123%_
                                      (lambda (_%$%g2711627119%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2711627119%_)))
                                     (_%$%g2711427683%_
                                      (lambda (_%$%g2711627127%_)
                                        (let* ((_%$%g2714327151%_
                                                (lambda (_%$%g2714427147%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2714427147%_)))
                                               (_%$%g2714227679%_
                                                (lambda (_%$%g2714427155%_)
                                                  (let* ((_%$%g2717127179%_
                                                          (lambda (_%$%g2717227175%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2717227175%_)))
                                                         (_%$%g2717027644%_
                                                          (lambda (_%$%g2717227183%_)
                                                            (let* ((_%$%g2719927207%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2720027203%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2720027203%_)))
                           (_%$%g2719827573%_
                            (lambda (_%$%g2720027211%_)
                              (let* ((_%$%g2722727235%_
                                      (lambda (_%$%g2722827231%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2722827231%_)))
                                     (_%$%g2722627569%_
                                      (lambda (_%$%g2722827239%_)
                                        (let* ((_%$%g2725527263%_
                                                (lambda (_%$%g2725627259%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2725627259%_)))
                                               (_%$%g2725427565%_
                                                (lambda (_%$%g2725627267%_)
                                                  (let* ((_%$%g2728327291%_
                                                          (lambda (_%$%g2728427287%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2728427287%_)))
                                                         (_%$%g2728227561%_
                                                          (lambda (_%$%g2728427295%_)
                                                            (let* ((_%$%g2731127319%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2731227315%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2731227315%_)))
                           (_%$%g2731027535%_
                            (lambda (_%$%g2731227323%_)
                              (let* ((_%$%g2733927347%_
                                      (lambda (_%$%g2734027343%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g2734027343%_)))
                                     (_%$%g2733827509%_
                                      (lambda (_%$%g2734027351%_)
                                        (let* ((_%$%g2736727375%_
                                                (lambda (_%$%g2736827371%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g2736827371%_)))
                                               (_%$%g2736627483%_
                                                (lambda (_%$%g2736827379%_)
                                                  (let* ((_%$%g2739527403%_
                                                          (lambda (_%$%g2739627399%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g2739627399%_)))
                                                         (_%$%g2739427457%_
                                                          (lambda (_%$%g2739627407%_)
                                                            (let* ((_%$%g2742327431%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g2742427427%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2742427427%_)))
                           (_%$%g2742227453%_
                            (lambda (_%$%g2742427435%_)
                              (let ((__tmp31006
                                     (cons (gx#datum->syntax '#f 'begin)
                                           (cons _%$%g2697626987%_
                                                 (cons _%$%g2742427435%_
                                                       '())))))
                                (declare (not safe))
                                (_%wrap25862%_ __tmp31006))))
                           (__tmp31007
                            (let ((__tmp31008
                                   (cons (gx#datum->syntax '#f 'defsyntax)
                                         (cons _%$%g2587825889%_
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'make-class-type-info)
                                                           (cons 'id:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g2700427015%_
                               (cons 'name:
                                     (cons _%$%g2703227043%_
                                           (cons 'type-identifier:
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'quote-syntax)
                                                             (cons _%$%g2587825889%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (cons 'slots:
                     (cons _%$%g2708827099%_
                           (cons 'super:
                                 (cons _%$%g2706027071%_
                                       (cons 'struct?:
                                             (cons _%$%g2711627127%_
                                                   (cons 'final?:
                                                         (cons _%$%g2714427155%_
                                                               (cons 'metaclass:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%$%g2717227183%_
                                   (cons 'constructor-method:
                                         (cons _%$%g2720027211%_
                                               (cons 'type-descriptor:
                                                     (cons _%$%g2722827239%_
                                                           (cons 'constructor:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g2725627267%_
                               (cons 'predicate:
                                     (cons _%$%g2728427295%_
                                           (cons 'accessors:
                                                 (cons _%$%g2731227323%_
                                                       (cons 'mutators:
                                                             (cons _%$%g2734027351%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons 'unchecked-accessors:
                                 (cons _%$%g2736827379%_
                                       (cons 'unchecked-mutators:
                                             (cons _%$%g2739627407%_
                                                   '())))))))))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))))
                              (declare (not safe))
                              (_%wrap25862%_ __tmp31008))))
                      (declare (not safe))
                      (_%$%g2742227453%_ __tmp31007))))
                 (__tmp31009
                  (cons (gx#datum->syntax '#f '@list)
                        (begin
                          (gx#syntax-check-splice-targets
                           _%$%usetf2651826556%_
                           _%$%slot2603126069%_)
                          (foldr (lambda (_%$%g2746027467%_
                                          _%$%g2746127470%_
                                          _%$%g2746227472%_)
                                   (cons (cons (gx#datum->syntax '#f '@list)
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'quote)
                                                           (cons _%$%g2746127470%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons '::
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'quote-syntax)
                               (cons _%$%g2746027467%_ '()))
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%$%g2746227472%_))
                                 (begin
                                   (gx#syntax-check-splice-targets
                                    _%$%mixin-usetf2665626694%_
                                    _%$%mixin-slot2624126279%_)
                                   (foldr (lambda (_%$%g2746327475%_
                                                   _%$%g2746427478%_
                                                   _%$%g2746527480%_)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '@list)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'quote)
                            (cons _%$%g2746427478%_ '()))
                      (cons '::
                            (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                        (cons _%$%g2746327475%_ '()))
                                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%$%g2746527480%_))
                                          '()
                                          _%$%mixin-usetf2665626694%_
                                          _%$%mixin-slot2624126279%_))
                                 _%$%usetf2651826556%_
                                 _%$%slot2603126069%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2739427457%_
                                                     __tmp31009))))
                                               (__tmp31010
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       '@list)
                                                      (begin
                                                        (gx#syntax-check-splice-targets
                                                         _%$%ugetf2644926487%_
                                                         _%$%slot2603126069%_)
                                                        (foldr (lambda (_%$%g2748627493%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g2748727496%_
                                _%$%g2748827498%_)
                         (cons (cons (gx#datum->syntax '#f '@list)
                                     (cons (cons (gx#datum->syntax '#f 'quote)
                                                 (cons _%$%g2748727496%_ '()))
                                           (cons '::
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'quote-syntax)
                                                             (cons _%$%g2748627493%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               _%$%g2748827498%_))
                       (begin
                         (gx#syntax-check-splice-targets
                          _%$%mixin-ugetf2658726625%_
                          _%$%mixin-slot2624126279%_)
                         (foldr (lambda (_%$%g2748927501%_
                                         _%$%g2749027504%_
                                         _%$%g2749127506%_)
                                  (cons (cons (gx#datum->syntax '#f '@list)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%g2749027504%_
                                                                '()))
                                                    (cons '::
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote-syntax)
                              (cons _%$%g2748927501%_ '()))
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        _%$%g2749127506%_))
                                '()
                                _%$%mixin-ugetf2658726625%_
                                _%$%mixin-slot2624126279%_))
                       _%$%ugetf2644926487%_
                       _%$%slot2603126069%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (declare (not safe))
                                          (_%$%g2736627483%_ __tmp31010))))
                                     (__tmp31011
                                      (cons (gx#datum->syntax '#f '@list)
                                            (begin
                                              (gx#syntax-check-splice-targets
                                               _%$%setf2616926207%_
                                               _%$%slot2603126069%_)
                                              (foldr (lambda (_%$%g2751227519%_
                                                              _%$%g2751327522%_
                                                              _%$%g2751427524%_)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '@list)
                           (cons (cons (gx#datum->syntax '#f 'quote)
                                       (cons _%$%g2751327522%_ '()))
                                 (cons '::
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'quote-syntax)
                                                   (cons _%$%g2751227519%_
                                                         '()))
                                             '()))))
                     _%$%g2751427524%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (begin
                                                       (gx#syntax-check-splice-targets
                                                        _%$%mixin-setf2638026418%_
                                                        _%$%mixin-slot2624126279%_)
                                                       (foldr (lambda (_%$%g2751527527%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g2751627530%_
                               _%$%g2751727532%_)
                        (cons (cons (gx#datum->syntax '#f '@list)
                                    (cons (cons (gx#datum->syntax '#f 'quote)
                                                (cons _%$%g2751627530%_ '()))
                                          (cons '::
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote-syntax)
                                                            (cons _%$%g2751527527%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              _%$%g2751727532%_))
                      '()
                      _%$%mixin-setf2638026418%_
                      _%$%mixin-slot2624126279%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%$%setf2616926207%_
                                                     _%$%slot2603126069%_)))))
                                (declare (not safe))
                                (_%$%g2733827509%_ __tmp31011))))
                           (__tmp31012
                            (cons (gx#datum->syntax '#f '@list)
                                  (begin
                                    (gx#syntax-check-splice-targets
                                     _%$%getf2610026138%_
                                     _%$%slot2603126069%_)
                                    (foldr (lambda (_%$%g2753827545%_
                                                    _%$%g2753927548%_
                                                    _%$%g2754027550%_)
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          '@list)
                                                         (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'quote)
                             (cons _%$%g2753927548%_ '()))
                       (cons '::
                             (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                         (cons _%$%g2753827545%_ '()))
                                   '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%$%g2754027550%_))
                                           (begin
                                             (gx#syntax-check-splice-targets
                                              _%$%mixin-getf2631126349%_
                                              _%$%mixin-slot2624126279%_)
                                             (foldr (lambda (_%$%g2754127553%_
                                                             _%$%g2754227556%_
                                                             _%$%g2754327558%_)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '@list)
                          (cons (cons (gx#datum->syntax '#f 'quote)
                                      (cons _%$%g2754227556%_ '()))
                                (cons '::
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'quote-syntax)
                                                  (cons _%$%g2754127553%_ '()))
                                            '()))))
                    _%$%g2754327558%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()
                                                    _%$%mixin-getf2631126349%_
                                                    _%$%mixin-slot2624126279%_))
                                           _%$%getf2610026138%_
                                           _%$%slot2603126069%_)))))
                      (declare (not safe))
                      (_%$%g2731027535%_ __tmp31012))))
                 (__tmp31013
                  (cons (gx#datum->syntax '#f 'quote-syntax)
                        (cons _%$%g2596525976%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2728227561%_
                                                     __tmp31013))))
                                               (__tmp31014
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'quote-syntax)
                                                      (cons _%$%g2593725948%_
                                                            '()))))
                                          (declare (not safe))
                                          (_%$%g2725427565%_ __tmp31014))))
                                     (__tmp31015
                                      (cons (gx#datum->syntax
                                             '#f
                                             'quote-syntax)
                                            (cons _%$%g2590925920%_ '()))))
                                (declare (not safe))
                                (_%$%g2722627569%_ __tmp31015))))
                           (__tmp31016
                            (if (null? _%type-constructor26781%_)
                                '#f
                                (let* ((_%$%g2757727592%_
                                        (lambda (_%$%g2757827588%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g2757827588%_)))
                                       (_%$%g2757627640%_
                                        (lambda (_%$%g2757827596%_)
                                          (if (gx#stx-pair? _%$%g2757827596%_)
                                              (let ((_%$%e2758027599%_
                                                     (gx#syntax-e
                                                      _%$%g2757827596%_)))
                                                (let ((_%$%hd2758127603%_
                                                       (##car _%$%e2758027599%_))
                                                      (_%$%tl2758227606%_
                                                       (##cdr _%$%e2758027599%_)))
                                                  (if (gx#stx-datum?
                                                       _%$%hd2758127603%_)
                                                      (let ((_%$%e2758327609%_
                                                             (gx#stx-e
                                                              _%$%hd2758127603%_)))
                                                        (if (equal? _%$%e2758327609%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            'constructor:)
                    (if (gx#stx-pair? _%$%tl2758227606%_)
                        (let ((_%$%e2758427613%_
                               (gx#syntax-e _%$%tl2758227606%_)))
                          (let ((_%$%hd2758527617%_ (##car _%$%e2758427613%_))
                                (_%$%tl2758627620%_ (##cdr _%$%e2758427613%_)))
                            (if (gx#stx-null? _%$%tl2758627620%_)
                                (cons (gx#datum->syntax '#f 'quote)
                                      (cons _%$%hd2758527617%_ '()))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2757727592%_ _%$%g2757827596%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2757727592%_ _%$%g2757827596%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%g2757727592%_ _%$%g2757827596%_))))
              (let ()
                (declare (not safe))
                (_%$%g2757727592%_ _%$%g2757827596%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g2757727592%_
                                                 _%$%g2757827596%_))))))
                                  (declare (not safe))
                                  (_%$%g2757627640%_
                                   _%type-constructor26781%_)))))
                      (declare (not safe))
                      (_%$%g2719827573%_ __tmp31016))))
                 (__tmp31017
                  (if _%metaclass26887%_
                      (let* ((_%$%g2764827656%_
                              (lambda (_%$%g2764927652%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g2764927652%_)))
                             (_%$%g2764727675%_
                              (lambda (_%$%g2764927660%_)
                                (cons (gx#datum->syntax '#f 'quote-syntax)
                                      (cons _%$%g2764927660%_ '())))))
                        (declare (not safe))
                        (_%$%g2764727675%_ _%metaclass26887%_))
                      '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2717027644%_
                                                     __tmp31017)))))
                                          (declare (not safe))
                                          (_%$%g2714227679%_
                                           _%final?26893%_)))))
                                (declare (not safe))
                                (_%$%g2711427683%_ _%struct?25874%_))))
                           (__tmp31018
                            (cons (gx#datum->syntax '#f 'quote)
                                  (cons (foldr (lambda (_%$%g2769027693%_
                                                        _%$%g2769127696%_)
                                                 (cons _%$%g2769027693%_
                                                       _%$%g2769127696%_))
                                               '()
                                               _%$%slot2603126069%_)
                                        '()))))
                      (declare (not safe))
                      (_%$%g2708627687%_ __tmp31018))))
                 (__tmp31019
                  (let* ((_%$%g2770327720%_
                          (lambda (_%$%g2770427716%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g2770427716%_)))
                         (_%$%g2770227779%_
                          (lambda (_%$%g2770427724%_)
                            (if (gx#stx-pair/null? _%$%g2770427724%_)
                                (let ((_g31020_
                                       (gx#syntax-split-splice
                                        _%$%g2770427724%_
                                        '0)))
                                  (begin
                                    (let ((_g31021_
                                           (if (##values? _g31020_)
                                               (##values-length _g31020_)
                                               1)))
                                      (if (not (##fx= _g31021_ 2))
                                          (error "Context expects 2 values"
                                                 _g31021_)))
                                    (let ((_%$%target2770627727%_
                                           (##values-ref _g31020_ 0))
                                          (_%$%tl2770827730%_
                                           (##values-ref _g31020_ 1)))
                                      (if (gx#stx-null? _%$%tl2770827730%_)
                                          (letrec ((_%$%loop2770927733%_
                                                    (lambda (_%$%hd2770727737%_
                                                             _%$%super-id2771327740%_)
                                                      (if (gx#stx-pair?
                                                           _%$%hd2770727737%_)
                                                          (let ((_%$%e2771027742%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%hd2770727737%_)))
                    (let ((_%$%lp-hd2771127746%_ (##car _%$%e2771027742%_))
                          (_%$%lp-tl2771227749%_ (##cdr _%$%e2771027742%_)))
                      (let ((__tmp31022
                             (cons _%$%lp-hd2771127746%_
                                   _%$%super-id2771327740%_)))
                        (declare (not safe))
                        (_%$%loop2770927733%_
                         _%$%lp-tl2771227749%_
                         __tmp31022))))
                  (let ((_%$%super-id2771427752%_
                         (reverse _%$%super-id2771327740%_)))
                    (cons (gx#datum->syntax '#f '@list)
                          (foldr (lambda (_%$%g2777027773%_ _%$%g2777127776%_)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'quote-syntax)
                                               (cons _%$%g2777027773%_ '()))
                                         _%$%g2777127776%_))
                                 '()
                                 _%$%super-id2771427752%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop2770927733%_
                                               _%$%target2770627727%_
                                               '())))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g2770327720%_
                                             _%$%g2770427724%_))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2770327720%_ _%$%g2770427724%_))))))
                    (declare (not safe))
                    (_%$%g2770227779%_ _%super-ref25858%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2705827699%_
                                                     __tmp31019))))
                                               (__tmp31023
                                                (let* ((_%$%g2778727795%_
                                                        (lambda (_%$%g2778827791%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g2778827791%_)))
                                                       (_%$%g2778627814%_
                                                        (lambda (_%$%g2778827799%_)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'quote)
                        (cons _%$%g2778827799%_ '()))))
               (__tmp31024 (cadr _%type-name26760%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g2778627814%_
                                                   __tmp31024))))
                                          (declare (not safe))
                                          (_%$%g2703027783%_ __tmp31023))))
                                     (__tmp31025
                                      (let* ((_%$%g2782227837%_
                                              (lambda (_%$%g2782327833%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g2782327833%_)))
                                             (_%$%g2782127885%_
                                              (lambda (_%$%g2782327841%_)
                                                (if (gx#stx-pair?
                                                     _%$%g2782327841%_)
                                                    (let ((_%$%e2782527844%_
                                                           (gx#syntax-e
                                                            _%$%g2782327841%_)))
                                                      (let ((_%$%hd2782627848%_
                                                             (##car _%$%e2782527844%_))
                                                            (_%$%tl2782727851%_
                                                             (##cdr _%$%e2782527844%_)))
                                                        (if (gx#stx-datum?
                                                             _%$%hd2782627848%_)
                                                            (let ((_%$%e2782827854%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#stx-e _%$%hd2782627848%_)))
                      (if (equal? _%$%e2782827854%_ 'id:)
                          (if (gx#stx-pair? _%$%tl2782727851%_)
                              (let ((_%$%e2782927858%_
                                     (gx#syntax-e _%$%tl2782727851%_)))
                                (let ((_%$%hd2783027862%_
                                       (##car _%$%e2782927858%_))
                                      (_%$%tl2783127865%_
                                       (##cdr _%$%e2782927858%_)))
                                  (if (gx#stx-null? _%$%tl2783127865%_)
                                      (cons (gx#datum->syntax '#f 'quote)
                                            (cons _%$%hd2783027862%_ '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2782227837%_
                                         _%$%g2782327841%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2782227837%_ _%$%g2782327841%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g2782227837%_ _%$%g2782327841%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g2782227837%_ _%$%g2782327841%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g2782227837%_
                                                       _%$%g2782327841%_))))))
                                        (declare (not safe))
                                        (_%$%g2782127885%_ _%type-id26767%_))))
                                (declare (not safe))
                                (_%$%g2700227818%_ __tmp31025))))
                           (__tmp31026
                            (let ((__tmp31027
                                   (cons (gx#datum->syntax '#f 'defclass-type)
                                         (cons _%$%g2590925920%_
                                               (cons _%$%g2599326004%_
                                                     (cons _%$%g2593725948%_
                                                           (cons _%$%g2596525976%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (foldr (lambda (_%$%g2789227895%_ _%$%g2789327898%_)
                                  (cons _%$%g2789227895%_ _%$%g2789327898%_))
                                '()
                                _%$%type-body2691326951%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (declare (not safe))
                              (_%wrap25862%_ __tmp31027))))
                      (declare (not safe))
                      (_%$%g2697427889%_ __tmp31026))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2690826932%_
                                                 _%$%target2690526926%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2690226919%_
                                               _%$%g2690326923%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2690226919%_ _%$%g2690326923%_)))))
                           (__tmp31028
                            (append _%type-id26767%_
                                    (append _%type-name26760%_
                                            (append _%type-constructor26781%_
                                                    (append _%type-struct26896%_
                                                            (append _%type-final26899%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (append _%type-metaclass26890%_
                                    (append _%type-properties26875%_
                                            (append _%type-slots26732%_
                                                    _%type-mixin-slots26753%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                      (declare (not safe))
                      (_%$%g2690127901%_ __tmp31028))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2665126675%_
                                                 _%$%target2664826669%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2664526662%_
                                               _%$%g2664626666%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2664526662%_ _%$%g2664626666%_)))))
                           (__tmp31029
                            (gx#stx-map
                             (lambda (_%$%g2790827910%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25864%_ '"&" _%$%g2790827910%_)))
                             (foldr (lambda (_%$%g2791327916%_
                                             _%$%g2791427919%_)
                                      (cons _%$%g2791327916%_
                                            _%$%g2791427919%_))
                                    '()
                                    _%$%mixin-setf2638026418%_))))
                      (declare (not safe))
                      (_%$%g2664427905%_ __tmp31029))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2658226606%_
                                                 _%$%target2657926600%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2657626593%_
                                               _%$%g2657726597%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2657626593%_ _%$%g2657726597%_)))))
                           (__tmp31030
                            (gx#stx-map
                             (lambda (_%$%g2792527927%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25864%_ '"&" _%$%g2792527927%_)))
                             (foldr (lambda (_%$%g2793027933%_
                                             _%$%g2793127936%_)
                                      (cons _%$%g2793027933%_
                                            _%$%g2793127936%_))
                                    '()
                                    _%$%mixin-getf2631126349%_))))
                      (declare (not safe))
                      (_%$%g2657527922%_ __tmp31030))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2651326537%_
                                                 _%$%target2651026531%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2650726524%_
                                               _%$%g2650826528%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2650726524%_ _%$%g2650826528%_)))))
                           (__tmp31031
                            (gx#stx-map
                             (lambda (_%$%g2794227944%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25864%_ '"&" _%$%g2794227944%_)))
                             (foldr (lambda (_%$%g2794727950%_
                                             _%$%g2794827953%_)
                                      (cons _%$%g2794727950%_
                                            _%$%g2794827953%_))
                                    '()
                                    _%$%setf2616926207%_))))
                      (declare (not safe))
                      (_%$%g2650627939%_ __tmp31031))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2644426468%_
                                                 _%$%target2644126462%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2643826455%_
                                               _%$%g2643926459%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2643826455%_ _%$%g2643926459%_)))))
                           (__tmp31032
                            (gx#stx-map
                             (lambda (_%$%g2795927961%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25864%_ '"&" _%$%g2795927961%_)))
                             (foldr (lambda (_%$%g2796427967%_
                                             _%$%g2796527970%_)
                                      (cons _%$%g2796427967%_
                                            _%$%g2796527970%_))
                                    '()
                                    _%$%getf2610026138%_))))
                      (declare (not safe))
                      (_%$%g2643727956%_ __tmp31032))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2637526399%_
                                                 _%$%target2637226393%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2636926386%_
                                               _%$%g2637026390%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2636926386%_ _%$%g2637026390%_)))))
                           (__tmp31033
                            (gx#stx-map
                             (lambda (_%$%g2797627978%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25864%_
                                  _%name25868%_
                                  '"-"
                                  _%$%g2797627978%_
                                  '"-set!")))
                             _%mixin-slots26227%_)))
                      (declare (not safe))
                      (_%$%g2636827973%_ __tmp31033))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2630626330%_
                                                 _%$%target2630326324%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2630026317%_
                                               _%$%g2630126321%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2630026317%_ _%$%g2630126321%_)))))
                           (__tmp31034
                            (gx#stx-map
                             (lambda (_%$%g2798527987%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25864%_
                                  _%name25868%_
                                  '"-"
                                  _%$%g2798527987%_)))
                             _%mixin-slots26227%_)))
                      (declare (not safe))
                      (_%$%g2629927982%_ __tmp31034))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2623626260%_
                                                 _%$%target2623326254%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2623026247%_
                                               _%$%g2623126251%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2623026247%_ _%$%g2623126251%_))))))
                      (declare (not safe))
                      (_%$%g2622927991%_ _%mixin-slots26227%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2616426188%_
                                                 _%$%target2616126182%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2615826175%_
                                               _%$%g2615926179%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2615826175%_ _%$%g2615926179%_)))))
                           (__tmp31035
                            (gx#stx-map
                             (lambda (_%$%g2799828000%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25864%_
                                  _%name25868%_
                                  '"-"
                                  _%$%g2799828000%_
                                  '"-set!")))
                             _%slots25859%_)))
                      (declare (not safe))
                      (_%$%g2615727995%_ __tmp31035))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2609526119%_
                                                 _%$%target2609226113%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2608926106%_
                                               _%$%g2609026110%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2608926106%_ _%$%g2609026110%_)))))
                           (__tmp31036
                            (gx#stx-map
                             (lambda (_%$%g2800728009%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-id25864%_
                                  _%name25868%_
                                  '"-"
                                  _%$%g2800728009%_)))
                             _%slots25859%_)))
                      (declare (not safe))
                      (_%$%g2608828004%_ __tmp31036))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop2602626050%_
                                                 _%$%target2602326044%_
                                                 '())))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2602026037%_
                                               _%$%g2602126041%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2602026037%_ _%$%g2602126041%_))))))
                      (declare (not safe))
                      (_%$%g2601928013%_ _%slots25859%_))))
                 (__tmp31037
                  (map gerbil/core/mop~MOP-2#!class-type-descriptor
                       _%super25871%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g2599128017%_
                                                     __tmp31037))))
                                               (__tmp31038
                                                (let ()
                                                  (declare (not safe))
                                                  (_%make-id25864%_
                                                   _%name25868%_
                                                   '"?"))))
                                          (declare (not safe))
                                          (_%$%g2596328021%_ __tmp31038))))
                                     (__tmp31039
                                      (let ()
                                        (declare (not safe))
                                        (_%make-id25864%_
                                         '"make-"
                                         _%name25868%_))))
                                (declare (not safe))
                                (_%$%g2593528025%_ __tmp31039))))
                           (__tmp31040
                            (let ()
                              (declare (not safe))
                              (_%make-id25864%_ _%name25868%_ '"::t"))))
                      (declare (not safe))
                      (_%$%g2590728029%_ __tmp31040)))))
            (declare (not safe))
            (_%$%g2587628033%_ _%id25857%_)))))
    (define |gerbil/core/mop~MOP-4[:0:]#defstruct|
      (lambda (_%$stx28100%_)
        (let* ((_%$%g2810428123%_
                (lambda (_%$%g2810528119%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g2810528119%_)))
               (_%$%g2810328180%_
                (lambda (_%$%g2810528127%_)
                  (if (gx#stx-pair? _%$%g2810528127%_)
                      (let ((_%$%e2810928130%_
                             (gx#syntax-e _%$%g2810528127%_)))
                        (let ((_%$%hd2811028134%_ (##car _%$%e2810928130%_))
                              (_%$%tl2811128137%_ (##cdr _%$%e2810928130%_)))
                          (if (gx#stx-pair? _%$%tl2811128137%_)
                              (let ((_%$%e2811228140%_
                                     (gx#syntax-e _%$%tl2811128137%_)))
                                (let ((_%$%hd2811328144%_
                                       (##car _%$%e2811228140%_))
                                      (_%$%tl2811428147%_
                                       (##cdr _%$%e2811228140%_)))
                                  (if (gx#stx-pair? _%$%tl2811428147%_)
                                      (let ((_%$%e2811528150%_
                                             (gx#syntax-e _%$%tl2811428147%_)))
                                        (let ((_%$%hd2811628154%_
                                               (##car _%$%e2811528150%_))
                                              (_%$%tl2811728157%_
                                               (##cdr _%$%e2811528150%_)))
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'defclass)
                                                (cons _%$%hd2811328144%_
                                                      (cons _%$%hd2811628154%_
                                                            (cons 'struct:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons '#t _%$%tl2811728157%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2810428123%_
                                         _%$%g2810528127%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2810428123%_ _%$%g2810528127%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g2810428123%_ _%$%g2810528127%_))))))
          (declare (not safe))
          (_%$%g2810328180%_ _%$stx28100%_))))
    (define |gerbil/core/mop~MOP-4[:0:]#defclass|
      (lambda (_%stx28184%_)
        (letrec ((_%generate28187%_
                  (lambda (_%hd28271%_ _%slots28273%_ _%body28274%_)
                    (let* ((_%__stx3041030412%_ _%hd28271%_)
                           (_%$%g2827728289%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx3041030412%_))))
                      (let ((_%__kont3041330414%_
                             (lambda (_%$%g2827928317%_ _%$%g2828028319%_)
                               (|gerbil/core/mop~MOP-4[1]#generate-defclass|
                                _%stx28184%_
                                _%$%g2828028319%_
                                (gx#syntax->list _%$%g2827928317%_)
                                _%slots28273%_
                                _%body28274%_)))
                            (_%__kont3041530416%_
                             (lambda ()
                               (if (gx#identifier? _%hd28271%_)
                                   (|gerbil/core/mop~MOP-4[1]#generate-defclass|
                                    _%stx28184%_
                                    _%hd28271%_
                                    '()
                                    _%slots28273%_
                                    _%body28274%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"bad syntax; head should be class name or list of class names"
                                    _%stx28184%_
                                    _%hd28271%_)))))
                        (let ((_%__match3042330424%_
                               (lambda (_%$%e2828128307%_
                                        _%$%hd2828228311%_
                                        _%$%tl2828328314%_)
                                 (let ((_%$%g2827928317%_ _%$%tl2828328314%_)
                                       (_%$%g2828028319%_ _%$%hd2828228311%_))
                                   (if (and (gx#stx-list? _%$%g2827928317%_)
                                            (gx#stx-andmap
                                             gerbil/core/mop~MOP-2#syntax-local-class-type-info?
                                             _%$%g2827928317%_))
                                       (_%__kont3041330414%_
                                        _%$%g2827928317%_
                                        _%$%g2828028319%_)
                                       (_%__kont3041530416%_))))))
                          (if (gx#stx-pair? _%__stx3041030412%_)
                              (let ((_%$%e2828128307%_
                                     (gx#syntax-e _%__stx3041030412%_)))
                                (let ((_%$%tl2828328314%_
                                       (##cdr _%$%e2828128307%_))
                                      (_%$%hd2828228311%_
                                       (##car _%$%e2828128307%_)))
                                  (_%__match3042330424%_
                                   _%$%e2828128307%_
                                   _%$%hd2828228311%_
                                   _%$%tl2828328314%_)))
                              (_%__kont3041530416%_))))))))
          (let* ((_%$%g2819028209%_
                  (lambda (_%$%g2819128205%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2819128205%_)))
                 (_%$%g2818928267%_
                  (lambda (_%$%g2819128213%_)
                    (if (gx#stx-pair? _%$%g2819128213%_)
                        (let ((_%$%e2819528216%_
                               (gx#syntax-e _%$%g2819128213%_)))
                          (let ((_%$%hd2819628220%_ (##car _%$%e2819528216%_))
                                (_%$%tl2819728223%_ (##cdr _%$%e2819528216%_)))
                            (if (gx#stx-pair? _%$%tl2819728223%_)
                                (let ((_%$%e2819828226%_
                                       (gx#syntax-e _%$%tl2819728223%_)))
                                  (let ((_%$%hd2819928230%_
                                         (##car _%$%e2819828226%_))
                                        (_%$%tl2820028233%_
                                         (##cdr _%$%e2819828226%_)))
                                    (if (gx#stx-pair? _%$%tl2820028233%_)
                                        (let ((_%$%e2820128236%_
                                               (gx#syntax-e
                                                _%$%tl2820028233%_)))
                                          (let ((_%$%hd2820228240%_
                                                 (##car _%$%e2820128236%_))
                                                (_%$%tl2820328243%_
                                                 (##cdr _%$%e2820128236%_)))
                                            (if (and (gx#identifier-list?
                                                      _%$%hd2820228240%_)
                                                     (|gerbil/core/mop~MOP-4[1]#typedef-body?|
                                                      _%$%tl2820328243%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%generate28187%_
                                                   _%$%hd2819928230%_
                                                   _%$%hd2820228240%_
                                                   _%$%tl2820328243%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2819028209%_
                                                   _%$%g2819128213%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2819028209%_
                                           _%$%g2819128213%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2819028209%_ _%$%g2819128213%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2819028209%_ _%$%g2819128213%_))))))
            (declare (not safe))
            (_%$%g2818928267%_ _%stx28184%_)))))
    (define |gerbil/core/mop~MOP-4[:0:]#defmethod|
      (lambda (_%stx28336%_)
        (letrec ((_%wrap28339%_
                  (lambda (_%e-stx28685%_)
                    (gx#stx-wrap-source
                     _%e-stx28685%_
                     (gx#stx-source _%stx28336%_))))
                 (_%method-opt?28341%_
                  (lambda (_%x28682%_)
                    (memq (gx#stx-e _%x28682%_) '(rebind:)))))
          (let* ((_%$%g2834328372%_
                  (lambda (_%$%g2834428368%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2834428368%_)))
                 (_%$%g2834228678%_
                  (lambda (_%$%g2834428376%_)
                    (if (gx#stx-pair? _%$%g2834428376%_)
                        (let ((_%$%e2834928379%_
                               (gx#syntax-e _%$%g2834428376%_)))
                          (let ((_%$%hd2835028383%_ (##car _%$%e2834928379%_))
                                (_%$%tl2835128386%_ (##cdr _%$%e2834928379%_)))
                            (if (gx#stx-pair? _%$%tl2835128386%_)
                                (let ((_%$%e2835228389%_
                                       (gx#syntax-e _%$%tl2835128386%_)))
                                  (let ((_%$%hd2835328393%_
                                         (##car _%$%e2835228389%_))
                                        (_%$%tl2835428396%_
                                         (##cdr _%$%e2835228389%_)))
                                    (if (gx#stx-pair? _%$%hd2835328393%_)
                                        (let ((_%$%e2835528399%_
                                               (gx#syntax-e
                                                _%$%hd2835328393%_)))
                                          (let ((_%$%hd2835628403%_
                                                 (##car _%$%e2835528399%_))
                                                (_%$%tl2835728406%_
                                                 (##cdr _%$%e2835528399%_)))
                                            (if (gx#identifier?
                                                 _%$%hd2835628403%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/mop~MOP-4[1]#_g31041_|
                                                     _%$%hd2835628403%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl2835728406%_)
                                                        (let ((_%$%e2835828409%_
                                                               (gx#syntax-e
                                                                _%$%tl2835728406%_)))
                                                          (let ((_%$%hd2835928413%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2835828409%_))
                        (_%$%tl2836028416%_ (##cdr _%$%e2835828409%_)))
                    (if (gx#stx-pair? _%$%tl2836028416%_)
                        (let ((_%$%e2836128419%_
                               (gx#syntax-e _%$%tl2836028416%_)))
                          (let ((_%$%hd2836228423%_ (##car _%$%e2836128419%_))
                                (_%$%tl2836328426%_ (##cdr _%$%e2836128419%_)))
                            (if (gx#stx-null? _%$%tl2836328426%_)
                                (if (gx#stx-pair? _%$%tl2835428396%_)
                                    (let ((_%$%e2836428429%_
                                           (gx#syntax-e _%$%tl2835428396%_)))
                                      (let ((_%$%hd2836528433%_
                                             (##car _%$%e2836428429%_))
                                            (_%$%tl2836628436%_
                                             (##cdr _%$%e2836428429%_)))
                                        (if (and (gx#identifier?
                                                  _%$%hd2835928413%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
                                                    _%$%hd2836228423%_))
                                                 (gx#stx-plist?
                                                  _%$%tl2836628436%_
                                                  _%method-opt?28341%_))
                                            (let* ((_%klass28470%_
                                                    (gx#syntax-local-value
                                                     _%$%hd2836228423%_))
                                                   (_%rebind?28473%_
                                                    (gx#stx-e
                                                     (gx#stx-getq
                                                      'rebind:
                                                      _%$%tl2836628436%_)))
                                                   (_%$%g2847628484%_
                                                    (lambda (_%$%g2847728480%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2847728480%_)))
                                                   (_%$%g2847528668%_
                                                    (lambda (_%$%g2847728488%_)
                                                      (let* ((_%$%g2850628514%_
                                                              (lambda (_%$%g2850728510%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2850728510%_)))
                     (_%$%g2850528664%_
                      (lambda (_%$%g2850728518%_)
                        (let* ((_%$%g2853428542%_
                                (lambda (_%$%g2853528538%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2853528538%_)))
                               (_%$%g2853328660%_
                                (lambda (_%$%g2853528546%_)
                                  (let* ((_%$%g2856228570%_
                                          (lambda (_%$%g2856328566%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2856328566%_)))
                                         (_%$%g2856128656%_
                                          (lambda (_%$%g2856328574%_)
                                            (let* ((_%$%g2859028598%_
                                                    (lambda (_%$%g2859128594%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2859128594%_)))
                                                   (_%$%g2858928652%_
                                                    (lambda (_%$%g2859128602%_)
                                                      (let* ((_%$%g2861828626%_
                                                              (lambda (_%$%g2861928622%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2861928622%_)))
                     (_%$%g2861728648%_
                      (lambda (_%$%g2861928630%_)
                        (let ((__tmp31042
                               (cons (gx#datum->syntax '#f 'begin)
                                     (cons _%$%g2856328574%_
                                           (cons _%$%g2861928630%_ '())))))
                          (declare (not safe))
                          (_%wrap28339%_ __tmp31042))))
                     (__tmp31043
                      (let ((__tmp31044
                             (cons (gx#datum->syntax '#f 'bind-method!)
                                   (cons _%$%g2847728488%_
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'quote)
                                                     (cons _%$%hd2835928413%_
                                                           '()))
                                               (cons _%$%g2850728518%_
                                                     (cons _%$%g2859128602%_
                                                           '())))))))
                        (declare (not safe))
                        (_%wrap28339%_ __tmp31044))))
                (declare (not safe))
                (_%$%g2861728648%_ __tmp31043)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g2858928652%_
                                               _%rebind?28473%_))))
                                         (__tmp31045
                                          (let ((__tmp31046
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'def)
                                                       (cons _%$%g2850728518%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'let-syntax)
                                 (cons (cons (cons _%$%g2853528546%_
                                                   (cons (cons (gx#datum->syntax
                                                                '#f
                                                                'syntax-rules)
                                                               (cons '()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (cons (gx#datum->syntax '#f '_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'obj)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'arg)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          '...)
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'call-next-method)
                                                     (cons _%$%g2847728488%_
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'obj)
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%hd2835928413%_ '()))
                               (cons (gx#datum->syntax '#f 'arg)
                                     (cons (gx#datum->syntax '#f '...)
                                           '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '()))
                                   '())))
                 '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())
                                       (cons _%$%hd2836528433%_ '())))
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%wrap28339%_ __tmp31046))))
                                    (declare (not safe))
                                    (_%$%g2856128656%_ __tmp31045))))
                               (__tmp31047
                                (gx#stx-identifier
                                 _%$%hd2836228423%_
                                 '@next-method)))
                          (declare (not safe))
                          (_%$%g2853328660%_ __tmp31047))))
                     (__tmp31048
                      (gx#stx-identifier
                       _%$%hd2836228423%_
                       _%$%hd2836228423%_
                       '"::"
                       _%$%hd2835928413%_)))
                (declare (not safe))
                (_%$%g2850528664%_ __tmp31048))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp31049
                                                    (let ((__obj30699
                                                           _%klass28470%_))
                                                      (if (##structure-direct-instance-of?
                                                           __obj30699
                                                           'gerbil/core#runtime-type-info::t)
                                                          (##unchecked-structure-ref
                                                           __obj30699
                                                           '3
                                                           '#f
                                                           '#f)
                                                          (class-slot-ref
                                                           gerbil/core/mop~MOP-2#runtime-type-info::t
                                                           __obj30699
                                                           'type-descriptor)))))
                                              (declare (not safe))
                                              (_%$%g2847528668%_ __tmp31049))
                                            (if (gx#identifier?
                                                 _%$%hd2835928413%_)
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
                                                       _%$%hd2836228423%_))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"bad syntax; illegal method options"
                                                     _%stx28336%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"bad syntax; invalid class type"
                                                     _%stx28336%_
                                                     _%$%hd2836228423%_))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"bad syntax; expected method identifier"
                                                 _%stx28336%_
                                                 _%$%hd2835928413%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2834328372%_ _%$%g2834428376%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2834328372%_ _%$%g2834428376%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2834328372%_ _%$%g2834428376%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g2834328372%_ _%$%g2834428376%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g2834328372%_
                                                       _%$%g2834428376%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2834328372%_
                                                   _%$%g2834428376%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2834328372%_
                                           _%$%g2834428376%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2834328372%_ _%$%g2834428376%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2834328372%_ _%$%g2834428376%_))))))
            (declare (not safe))
            (_%$%g2834228678%_ _%stx28336%_)))))
    (define |gerbil/core/mop~MOP-4[:0:]#@method|
      (lambda (_%stx28688%_)
        (letrec ((_%dotted-identifier?28691%_
                  (lambda (_%id29316%_)
                    (if (gx#identifier? _%id29316%_)
                        (let ((_%id-str29319%_
                               (symbol->string (gx#stx-e _%id29316%_))))
                          (if (string-index _%id-str29319%_ '#\.)
                              (let ((_%split29322%_
                                     (string-split _%id-str29319%_ '#\.)))
                                (##fx= (length _%split29322%_) '2))
                              '#f))
                        '#f)))
                 (_%split-dotted28693%_
                  (lambda (_%id29305%_)
                    (let* ((_%id-str29308%_
                            (symbol->string (gx#stx-e _%id29305%_)))
                           (_%split29311%_
                            (string-split _%id-str29308%_ '#\.)))
                      (cons (gx#stx-identifier
                             _%id29305%_
                             (car _%split29311%_))
                            (cons (gx#stx-identifier
                                   _%id29305%_
                                   (cadr _%split29311%_))
                                  '()))))))
          (let* ((_%__stx3042630428%_ _%stx28688%_)
                 (_%$%g2869828785%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx3042630428%_))))
            (let ((_%__kont3042930430%_
                   (lambda (_%$%g2870029198%_
                            _%$%g2870129200%_
                            _%$%g2870229201%_)
                     (let* ((_%$%g2922929244%_
                             (lambda (_%$%g2923029240%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g2923029240%_)))
                            (_%$%g2922829297%_
                             (lambda (_%$%g2923029248%_)
                               (if (gx#stx-pair? _%$%g2923029248%_)
                                   (let ((_%$%e2923329251%_
                                          (gx#syntax-e _%$%g2923029248%_)))
                                     (let ((_%$%hd2923429255%_
                                            (##car _%$%e2923329251%_))
                                           (_%$%tl2923529258%_
                                            (##cdr _%$%e2923329251%_)))
                                       (if (gx#stx-pair? _%$%tl2923529258%_)
                                           (let ((_%$%e2923629261%_
                                                  (gx#syntax-e
                                                   _%$%tl2923529258%_)))
                                             (let ((_%$%hd2923729265%_
                                                    (##car _%$%e2923629261%_))
                                                   (_%$%tl2923829268%_
                                                    (##cdr _%$%e2923629261%_)))
                                               (if (gx#stx-null?
                                                    _%$%tl2923829268%_)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'apply)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'call-method)
                                                               (cons _%$%hd2923429255%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (gx#datum->syntax '#f 'quote)
                                         (cons _%$%hd2923729265%_ '()))
                                   (cons (cons (gx#datum->syntax '#f '@list)
                                               (foldr (lambda (_%$%g2928829291%_
                                                               _%$%g2928929294%_)
                                                        (cons _%$%g2928829291%_
                                                              _%$%g2928929294%_))
                                                      '()
                                                      _%$%g2870129200%_))
                                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g2922929244%_
                                                      _%$%g2923029248%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g2922929244%_
                                              _%$%g2923029248%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g2922929244%_ _%$%g2923029248%_)))))
                            (__tmp31050
                             (let ()
                               (declare (not safe))
                               (_%split-dotted28693%_ _%$%g2870229201%_))))
                       (declare (not safe))
                       (_%$%g2922829297%_ __tmp31050))))
                  (_%__kont3043330434%_
                   (lambda (_%$%g2872129042%_ _%$%g2872229044%_)
                     (let* ((_%$%g2906129076%_
                             (lambda (_%$%g2906229072%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g2906229072%_)))
                            (_%$%g2906029129%_
                             (lambda (_%$%g2906229080%_)
                               (if (gx#stx-pair? _%$%g2906229080%_)
                                   (let ((_%$%e2906529083%_
                                          (gx#syntax-e _%$%g2906229080%_)))
                                     (let ((_%$%hd2906629087%_
                                            (##car _%$%e2906529083%_))
                                           (_%$%tl2906729090%_
                                            (##cdr _%$%e2906529083%_)))
                                       (if (gx#stx-pair? _%$%tl2906729090%_)
                                           (let ((_%$%e2906829093%_
                                                  (gx#syntax-e
                                                   _%$%tl2906729090%_)))
                                             (let ((_%$%hd2906929097%_
                                                    (##car _%$%e2906829093%_))
                                                   (_%$%tl2907029100%_
                                                    (##cdr _%$%e2906829093%_)))
                                               (if (gx#stx-null?
                                                    _%$%tl2907029100%_)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'call-method)
                                                         (cons _%$%hd2906629087%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'quote)
                                   (cons _%$%hd2906929097%_ '()))
                             (foldr (lambda (_%$%g2912029123%_
                                             _%$%g2912129126%_)
                                      (cons _%$%g2912029123%_
                                            _%$%g2912129126%_))
                                    '()
                                    _%$%g2872129042%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g2906129076%_
                                                      _%$%g2906229080%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g2906129076%_
                                              _%$%g2906229080%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g2906129076%_ _%$%g2906229080%_)))))
                            (__tmp31051
                             (let ()
                               (declare (not safe))
                               (_%split-dotted28693%_ _%$%g2872229044%_))))
                       (declare (not safe))
                       (_%$%g2906029129%_ __tmp31051))))
                  (_%__kont3043730438%_
                   (lambda (_%$%g2873828948%_
                            _%$%g2873928950%_
                            _%$%g2874028951%_)
                     (cons (gx#datum->syntax '#f 'apply)
                           (cons (gx#datum->syntax '#f 'call-method)
                                 (cons _%$%g2873928950%_
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'quote)
                                                   (cons _%$%g2874028951%_
                                                         '()))
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          '@list)
                                                         (foldr (lambda (_%$%g2897828981%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g2897928984%_)
                          (cons _%$%g2897828981%_ _%$%g2897928984%_))
                        '()
                        _%$%g2873828948%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '())))))))
                  (_%__kont3044130442%_
                   (lambda (_%$%g2875928850%_
                            _%$%g2876028852%_
                            _%$%g2876128853%_)
                     (cons (gx#datum->syntax '#f 'call-method)
                           (cons _%$%g2876028852%_
                                 (cons (cons (gx#datum->syntax '#f 'quote)
                                             (cons _%$%g2876128853%_ '()))
                                       (foldr (lambda (_%$%g2887428877%_
                                                       _%$%g2887528880%_)
                                                (cons _%$%g2887428877%_
                                                      _%$%g2887528880%_))
                                              '()
                                              _%$%g2875928850%_)))))))
              (let* ((_%__match3054530546%_
                      (lambda (_%$%e2876228792%_
                               _%$%hd2876328796%_
                               _%$%tl2876428799%_
                               _%$%e2876528802%_
                               _%$%hd2876628806%_
                               _%$%tl2876728809%_
                               _%$%e2876828812%_
                               _%$%hd2876928816%_
                               _%$%tl2877028819%_
                               _%__splice3044330444%_
                               _%$%target2877128822%_
                               _%$%tl2877328825%_)
                        (letrec ((_%$%loop2877428828%_
                                  (lambda (_%$%hd2877228832%_
                                           _%$%arg2877828835%_)
                                    (if (gx#stx-pair? _%$%hd2877228832%_)
                                        (let ((_%$%e2877528837%_
                                               (gx#syntax-e
                                                _%$%hd2877228832%_)))
                                          (let ((_%$%lp-tl2877728844%_
                                                 (##cdr _%$%e2877528837%_))
                                                (_%$%lp-hd2877628841%_
                                                 (##car _%$%e2877528837%_)))
                                            (let ((__tmp31052
                                                   (cons _%$%lp-hd2877628841%_
                                                         _%$%arg2877828835%_)))
                                              (declare (not safe))
                                              (_%$%loop2877428828%_
                                               _%$%lp-tl2877728844%_
                                               __tmp31052))))
                                        (let ((_%$%arg2877928847%_
                                               (reverse _%$%arg2877828835%_)))
                                          (let ((_%$%g2875928850%_
                                                 _%$%arg2877928847%_)
                                                (_%$%g2876028852%_
                                                 _%$%hd2876928816%_)
                                                (_%$%g2876128853%_
                                                 _%$%hd2876628806%_))
                                            (if (gx#identifier?
                                                 _%$%g2876128853%_)
                                                (_%__kont3044130442%_
                                                 _%$%g2875928850%_
                                                 _%$%g2876028852%_
                                                 _%$%g2876128853%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2869828785%_)))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2877428828%_
                             _%$%target2877128822%_
                             '())))))
                     (_%__match3051930520%_
                      (lambda (_%$%e2874128890%_
                               _%$%hd2874228894%_
                               _%$%tl2874328897%_
                               _%$%e2874428900%_
                               _%$%hd2874528904%_
                               _%$%tl2874628907%_
                               _%$%e2874728910%_
                               _%$%hd2874828914%_
                               _%$%tl2874928917%_
                               _%__splice3043930440%_
                               _%$%target2875028920%_
                               _%$%tl2875228923%_)
                        (letrec ((_%$%loop2875328926%_
                                  (lambda (_%$%hd2875128930%_
                                           _%$%arg2875728933%_)
                                    (if (gx#stx-pair? _%$%hd2875128930%_)
                                        (let ((_%$%e2875428935%_
                                               (gx#syntax-e
                                                _%$%hd2875128930%_)))
                                          (let ((_%$%lp-tl2875628942%_
                                                 (##cdr _%$%e2875428935%_))
                                                (_%$%lp-hd2875528939%_
                                                 (##car _%$%e2875428935%_)))
                                            (let ((__tmp31053
                                                   (cons _%$%lp-hd2875528939%_
                                                         _%$%arg2875728933%_)))
                                              (declare (not safe))
                                              (_%$%loop2875328926%_
                                               _%$%lp-tl2875628942%_
                                               __tmp31053))))
                                        (let ((_%$%arg2875828945%_
                                               (reverse _%$%arg2875728933%_)))
                                          (let ((_%$%g2873828948%_
                                                 _%$%arg2875828945%_)
                                                (_%$%g2873928950%_
                                                 _%$%hd2874828914%_)
                                                (_%$%g2874028951%_
                                                 _%$%hd2874528904%_))
                                            (if (and (gx#identifier?
                                                      _%$%g2874028951%_)
                                                     (gx#stx-ormap
                                                      gx#ellipsis?
                                                      (foldr (lambda (_%$%g2897028973%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g2897128976%_)
                       (cons _%$%g2897028973%_ _%$%g2897128976%_))
                     '()
                     _%$%g2873828948%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont3043730438%_
                                                 _%$%g2873828948%_
                                                 _%$%g2873928950%_
                                                 _%$%g2874028951%_)
                                                (_%__match3054530546%_
                                                 _%$%e2874128890%_
                                                 _%$%hd2874228894%_
                                                 _%$%tl2874328897%_
                                                 _%$%e2874428900%_
                                                 _%$%hd2874528904%_
                                                 _%$%tl2874628907%_
                                                 _%$%e2874728910%_
                                                 _%$%hd2874828914%_
                                                 _%$%tl2874928917%_
                                                 _%__splice3043930440%_
                                                 _%$%target2875028920%_
                                                 _%$%tl2875228923%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2875328926%_
                             _%$%target2875028920%_
                             '())))))
                     (_%__match3050530506%_
                      (lambda (_%$%e2874128890%_
                               _%$%hd2874228894%_
                               _%$%tl2874328897%_
                               _%$%e2874428900%_
                               _%$%hd2874528904%_
                               _%$%tl2874628907%_)
                        (if (gx#stx-pair? _%$%tl2874628907%_)
                            (let ((_%$%e2874728910%_
                                   (gx#syntax-e _%$%tl2874628907%_)))
                              (let ((_%$%tl2874928917%_
                                     (##cdr _%$%e2874728910%_))
                                    (_%$%hd2874828914%_
                                     (##car _%$%e2874728910%_)))
                                (if (gx#stx-pair/null? _%$%tl2874928917%_)
                                    (let ((_%__splice3043930440%_
                                           (gx#syntax-split-splice->vector
                                            _%$%tl2874928917%_
                                            '0)))
                                      (let ((_%$%tl2875228923%_
                                             (##vector-ref
                                              _%__splice3043930440%_
                                              '1))
                                            (_%$%target2875028920%_
                                             (##vector-ref
                                              _%__splice3043930440%_
                                              '0)))
                                        (if (gx#stx-null? _%$%tl2875228923%_)
                                            (_%__match3051930520%_
                                             _%$%e2874128890%_
                                             _%$%hd2874228894%_
                                             _%$%tl2874328897%_
                                             _%$%e2874428900%_
                                             _%$%hd2874528904%_
                                             _%$%tl2874628907%_
                                             _%$%e2874728910%_
                                             _%$%hd2874828914%_
                                             _%$%tl2874928917%_
                                             _%__splice3043930440%_
                                             _%$%target2875028920%_
                                             _%$%tl2875228923%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2869828785%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2869828785%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2869828785%_)))))
                     (_%__match3049330494%_
                      (lambda (_%$%e2872328994%_
                               _%$%hd2872428998%_
                               _%$%tl2872529001%_
                               _%$%e2872629004%_
                               _%$%hd2872729008%_
                               _%$%tl2872829011%_
                               _%__splice3043530436%_
                               _%$%target2872929014%_
                               _%$%tl2873129017%_)
                        (letrec ((_%$%loop2873229020%_
                                  (lambda (_%$%hd2873029024%_
                                           _%$%arg2873629027%_)
                                    (if (gx#stx-pair? _%$%hd2873029024%_)
                                        (let ((_%$%e2873329029%_
                                               (gx#syntax-e
                                                _%$%hd2873029024%_)))
                                          (let ((_%$%lp-tl2873529036%_
                                                 (##cdr _%$%e2873329029%_))
                                                (_%$%lp-hd2873429033%_
                                                 (##car _%$%e2873329029%_)))
                                            (let ((__tmp31054
                                                   (cons _%$%lp-hd2873429033%_
                                                         _%$%arg2873629027%_)))
                                              (declare (not safe))
                                              (_%$%loop2873229020%_
                                               _%$%lp-tl2873529036%_
                                               __tmp31054))))
                                        (let ((_%$%arg2873729039%_
                                               (reverse _%$%arg2873629027%_)))
                                          (let ((_%$%g2872129042%_
                                                 _%$%arg2873729039%_)
                                                (_%$%g2872229044%_
                                                 _%$%hd2872729008%_))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (_%dotted-identifier?28691%_
                                                   _%$%g2872229044%_))
                                                (_%__kont3043330434%_
                                                 _%$%g2872129042%_
                                                 _%$%g2872229044%_)
                                                (_%__match3050530506%_
                                                 _%$%e2872328994%_
                                                 _%$%hd2872428998%_
                                                 _%$%tl2872529001%_
                                                 _%$%e2872629004%_
                                                 _%$%hd2872729008%_
                                                 _%$%tl2872829011%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2873229020%_
                             _%$%target2872929014%_
                             '())))))
                     (_%__match3049130492%_
                      (lambda (_%$%e2872328994%_
                               _%$%hd2872428998%_
                               _%$%tl2872529001%_
                               _%$%e2872629004%_
                               _%$%hd2872729008%_
                               _%$%tl2872829011%_
                               _%__splice3043530436%_
                               _%$%target2872929014%_
                               _%$%tl2873129017%_)
                        (if (gx#stx-null? _%$%tl2873129017%_)
                            (_%__match3049330494%_
                             _%$%e2872328994%_
                             _%$%hd2872428998%_
                             _%$%tl2872529001%_
                             _%$%e2872629004%_
                             _%$%hd2872729008%_
                             _%$%tl2872829011%_
                             _%__splice3043530436%_
                             _%$%target2872929014%_
                             _%$%tl2873129017%_)
                            (_%__match3050530506%_
                             _%$%e2872328994%_
                             _%$%hd2872428998%_
                             _%$%tl2872529001%_
                             _%$%e2872629004%_
                             _%$%hd2872729008%_
                             _%$%tl2872829011%_))))
                     (_%__match3047330474%_
                      (lambda (_%$%e2870329140%_
                               _%$%hd2870429144%_
                               _%$%tl2870529147%_
                               _%$%e2870629150%_
                               _%$%hd2870729154%_
                               _%$%tl2870829157%_
                               _%__splice3043130432%_
                               _%$%target2870929160%_
                               _%$%tl2871129163%_
                               _%$%e2871829166%_
                               _%$%hd2871929170%_
                               _%$%tl2872029173%_)
                        (letrec ((_%$%loop2871229176%_
                                  (lambda (_%$%hd2871029180%_
                                           _%$%arg2871629183%_)
                                    (if (gx#stx-pair? _%$%hd2871029180%_)
                                        (let ((_%$%e2871329185%_
                                               (gx#syntax-e
                                                _%$%hd2871029180%_)))
                                          (let ((_%$%lp-tl2871529192%_
                                                 (##cdr _%$%e2871329185%_))
                                                (_%$%lp-hd2871429189%_
                                                 (##car _%$%e2871329185%_)))
                                            (let ((__tmp31055
                                                   (cons _%$%lp-hd2871429189%_
                                                         _%$%arg2871629183%_)))
                                              (declare (not safe))
                                              (_%$%loop2871229176%_
                                               _%$%lp-tl2871529192%_
                                               __tmp31055))))
                                        (let ((_%$%arg2871729195%_
                                               (reverse _%$%arg2871629183%_)))
                                          (let ((_%$%g2870029198%_
                                                 _%$%hd2871929170%_)
                                                (_%$%g2870129200%_
                                                 _%$%arg2871729195%_)
                                                (_%$%g2870229201%_
                                                 _%$%hd2870729154%_))
                                            (if (and (let ()
                                                       (declare (not safe))
                                                       (_%dotted-identifier?28691%_
                                                        _%$%g2870229201%_))
                                                     (gx#stx-ormap
                                                      gx#ellipsis?
                                                      (foldr (lambda (_%$%g2922029223%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g2922129226%_)
                       (cons _%$%g2922029223%_ _%$%g2922129226%_))
                     '()
                     _%$%g2870129200%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont3042930430%_
                                                 _%$%g2870029198%_
                                                 _%$%g2870129200%_
                                                 _%$%g2870229201%_)
                                                (let ((_%__splice3043530436%_
                                                       (gx#syntax-split-splice->vector
                                                        _%$%tl2870829157%_
                                                        '0)))
                                                  (let ((_%$%tl2873129017%_
                                                         (##vector-ref
                                                          _%__splice3043530436%_
                                                          '1))
                                                        (_%$%target2872929014%_
                                                         (##vector-ref
                                                          _%__splice3043530436%_
                                                          '0)))
                                                    (_%__match3049130492%_
                                                     _%$%e2870329140%_
                                                     _%$%hd2870429144%_
                                                     _%$%tl2870529147%_
                                                     _%$%e2870629150%_
                                                     _%$%hd2870729154%_
                                                     _%$%tl2870829157%_
                                                     _%__splice3043530436%_
                                                     _%$%target2872929014%_
                                                     _%$%tl2873129017%_))))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop2871229176%_
                             _%$%target2870929160%_
                             '()))))))
                (if (gx#stx-pair? _%__stx3042630428%_)
                    (let ((_%$%e2870329140%_
                           (gx#syntax-e _%__stx3042630428%_)))
                      (let ((_%$%tl2870529147%_ (##cdr _%$%e2870329140%_))
                            (_%$%hd2870429144%_ (##car _%$%e2870329140%_)))
                        (if (gx#stx-pair? _%$%tl2870529147%_)
                            (let ((_%$%e2870629150%_
                                   (gx#syntax-e _%$%tl2870529147%_)))
                              (let ((_%$%tl2870829157%_
                                     (##cdr _%$%e2870629150%_))
                                    (_%$%hd2870729154%_
                                     (##car _%$%e2870629150%_)))
                                (if (gx#stx-pair/null? _%$%tl2870829157%_)
                                    (if (fx>= (gx#stx-length
                                               _%$%tl2870829157%_)
                                              '1)
                                        (let ((_%__splice3043130432%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl2870829157%_
                                                '1)))
                                          (let ((_%$%tl2871129163%_
                                                 (##vector-ref
                                                  _%__splice3043130432%_
                                                  '1))
                                                (_%$%target2870929160%_
                                                 (##vector-ref
                                                  _%__splice3043130432%_
                                                  '0)))
                                            (if (gx#stx-pair?
                                                 _%$%tl2871129163%_)
                                                (let ((_%$%e2871829166%_
                                                       (gx#syntax-e
                                                        _%$%tl2871129163%_)))
                                                  (let ((_%$%tl2872029173%_
                                                         (##cdr _%$%e2871829166%_))
                                                        (_%$%hd2871929170%_
                                                         (##car _%$%e2871829166%_)))
                                                    (if (gx#stx-null?
                                                         _%$%tl2872029173%_)
                                                        (_%__match3047330474%_
                                                         _%$%e2870329140%_
                                                         _%$%hd2870429144%_
                                                         _%$%tl2870529147%_
                                                         _%$%e2870629150%_
                                                         _%$%hd2870729154%_
                                                         _%$%tl2870829157%_
                                                         _%__splice3043130432%_
                                                         _%$%target2870929160%_
                                                         _%$%tl2871129163%_
                                                         _%$%e2871829166%_
                                                         _%$%hd2871929170%_
                                                         _%$%tl2872029173%_)
                                                        (let ((_%__splice3043530436%_
                                                               (gx#syntax-split-splice->vector
                                                                _%$%tl2870829157%_
                                                                '0)))
                                                          (let ((_%$%tl2873129017%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##vector-ref _%__splice3043530436%_ '1))
                        (_%$%target2872929014%_
                         (##vector-ref _%__splice3043530436%_ '0)))
                    (_%__match3049130492%_
                     _%$%e2870329140%_
                     _%$%hd2870429144%_
                     _%$%tl2870529147%_
                     _%$%e2870629150%_
                     _%$%hd2870729154%_
                     _%$%tl2870829157%_
                     _%__splice3043530436%_
                     _%$%target2872929014%_
                     _%$%tl2873129017%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%__splice3043530436%_
                                                       (gx#syntax-split-splice->vector
                                                        _%$%tl2870829157%_
                                                        '0)))
                                                  (let ((_%$%tl2873129017%_
                                                         (##vector-ref
                                                          _%__splice3043530436%_
                                                          '1))
                                                        (_%$%target2872929014%_
                                                         (##vector-ref
                                                          _%__splice3043530436%_
                                                          '0)))
                                                    (_%__match3049130492%_
                                                     _%$%e2870329140%_
                                                     _%$%hd2870429144%_
                                                     _%$%tl2870529147%_
                                                     _%$%e2870629150%_
                                                     _%$%hd2870729154%_
                                                     _%$%tl2870829157%_
                                                     _%__splice3043530436%_
                                                     _%$%target2872929014%_
                                                     _%$%tl2873129017%_))))))
                                        (let ((_%__splice3043530436%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl2870829157%_
                                                '0)))
                                          (let ((_%$%tl2873129017%_
                                                 (##vector-ref
                                                  _%__splice3043530436%_
                                                  '1))
                                                (_%$%target2872929014%_
                                                 (##vector-ref
                                                  _%__splice3043530436%_
                                                  '0)))
                                            (_%__match3049130492%_
                                             _%$%e2870329140%_
                                             _%$%hd2870429144%_
                                             _%$%tl2870529147%_
                                             _%$%e2870629150%_
                                             _%$%hd2870729154%_
                                             _%$%tl2870829157%_
                                             _%__splice3043530436%_
                                             _%$%target2872929014%_
                                             _%$%tl2873129017%_))))
                                    (_%__match3050530506%_
                                     _%$%e2870329140%_
                                     _%$%hd2870429144%_
                                     _%$%tl2870529147%_
                                     _%$%e2870629150%_
                                     _%$%hd2870729154%_
                                     _%$%tl2870829157%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2869828785%_)))))
                    (let () (declare (not safe)) (_%$%g2869828785%_)))))))))
    (define |gerbil/core/mop~MOP-4[:0:]#@|
      (lambda (_%$stx29329%_)
        (let* ((_%__stx3054830550%_ _%$stx29329%_)
               (_%$%g2933429374%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx3054830550%_))))
          (let ((_%__kont3055130552%_
                 (lambda (_%$%g2933629510%_ _%$%g2933729512%_)
                   (cons (gx#datum->syntax '#f 'slot-ref)
                         (cons _%$%g2933729512%_
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g2933629510%_ '()))
                                     '())))))
                (_%__kont3055330554%_
                 (lambda (_%$%g2934729439%_
                          _%$%g2934829441%_
                          _%$%g2934929442%_
                          _%$%g2935029443%_)
                   (cons _%$%g2935029443%_
                         (cons (cons _%$%g2935029443%_
                                     (cons _%$%g2934929442%_
                                           (cons _%$%g2934829441%_ '())))
                               (foldr (lambda (_%$%g2946429467%_
                                               _%$%g2946529470%_)
                                        (cons _%$%g2946429467%_
                                              _%$%g2946529470%_))
                                      '()
                                      _%$%g2934729439%_))))))
            (let* ((_%__match3060330604%_
                    (lambda (_%$%e2935129381%_
                             _%$%hd2935229385%_
                             _%$%tl2935329388%_
                             _%$%e2935429391%_
                             _%$%hd2935529395%_
                             _%$%tl2935629398%_
                             _%$%e2935729401%_
                             _%$%hd2935829405%_
                             _%$%tl2935929408%_
                             _%__splice3055530556%_
                             _%$%target2936029411%_
                             _%$%tl2936229414%_)
                      (letrec ((_%$%loop2936329417%_
                                (lambda (_%$%hd2936129421%_
                                         _%$%rest2936729424%_)
                                  (if (gx#stx-pair? _%$%hd2936129421%_)
                                      (let ((_%$%e2936429426%_
                                             (gx#syntax-e _%$%hd2936129421%_)))
                                        (let ((_%$%lp-tl2936629433%_
                                               (##cdr _%$%e2936429426%_))
                                              (_%$%lp-hd2936529430%_
                                               (##car _%$%e2936429426%_)))
                                          (let ((__tmp31056
                                                 (cons _%$%lp-hd2936529430%_
                                                       _%$%rest2936729424%_)))
                                            (declare (not safe))
                                            (_%$%loop2936329417%_
                                             _%$%lp-tl2936629433%_
                                             __tmp31056))))
                                      (let ((_%$%rest2936829436%_
                                             (reverse _%$%rest2936729424%_)))
                                        (_%__kont3055330554%_
                                         _%$%rest2936829436%_
                                         _%$%hd2935829405%_
                                         _%$%hd2935529395%_
                                         _%$%hd2935229385%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop2936329417%_ _%$%target2936029411%_ '())))))
                   (_%__match3059530596%_
                    (lambda (_%$%e2935129381%_
                             _%$%hd2935229385%_
                             _%$%tl2935329388%_
                             _%$%e2935429391%_
                             _%$%hd2935529395%_
                             _%$%tl2935629398%_
                             _%$%e2935729401%_
                             _%$%hd2935829405%_
                             _%$%tl2935929408%_)
                      (if (gx#stx-pair/null? _%$%tl2935929408%_)
                          (let ((_%__splice3055530556%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl2935929408%_
                                  '0)))
                            (let ((_%$%tl2936229414%_
                                   (##vector-ref _%__splice3055530556%_ '1))
                                  (_%$%target2936029411%_
                                   (##vector-ref _%__splice3055530556%_ '0)))
                              (if (gx#stx-null? _%$%tl2936229414%_)
                                  (_%__match3060330604%_
                                   _%$%e2935129381%_
                                   _%$%hd2935229385%_
                                   _%$%tl2935329388%_
                                   _%$%e2935429391%_
                                   _%$%hd2935529395%_
                                   _%$%tl2935629398%_
                                   _%$%e2935729401%_
                                   _%$%hd2935829405%_
                                   _%$%tl2935929408%_
                                   _%__splice3055530556%_
                                   _%$%target2936029411%_
                                   _%$%tl2936229414%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2933429374%_)))))
                          (let () (declare (not safe)) (_%$%g2933429374%_)))))
                   (_%__match3057730578%_
                    (lambda (_%$%e2933829480%_
                             _%$%hd2933929484%_
                             _%$%tl2934029487%_
                             _%$%e2934129490%_
                             _%$%hd2934229494%_
                             _%$%tl2934329497%_
                             _%$%e2934429500%_
                             _%$%hd2934529504%_
                             _%$%tl2934629507%_)
                      (let ((_%$%g2933629510%_ _%$%hd2934529504%_)
                            (_%$%g2933729512%_ _%$%hd2934229494%_))
                        (if (gx#identifier? _%$%g2933629510%_)
                            (_%__kont3055130552%_
                             _%$%g2933629510%_
                             _%$%g2933729512%_)
                            (_%__match3059530596%_
                             _%$%e2933829480%_
                             _%$%hd2933929484%_
                             _%$%tl2934029487%_
                             _%$%e2934129490%_
                             _%$%hd2934229494%_
                             _%$%tl2934329497%_
                             _%$%e2934429500%_
                             _%$%hd2934529504%_
                             _%$%tl2934629507%_))))))
              (if (gx#stx-pair? _%__stx3054830550%_)
                  (let ((_%$%e2933829480%_ (gx#syntax-e _%__stx3054830550%_)))
                    (let ((_%$%tl2934029487%_ (##cdr _%$%e2933829480%_))
                          (_%$%hd2933929484%_ (##car _%$%e2933829480%_)))
                      (if (gx#stx-pair? _%$%tl2934029487%_)
                          (let ((_%$%e2934129490%_
                                 (gx#syntax-e _%$%tl2934029487%_)))
                            (let ((_%$%tl2934329497%_
                                   (##cdr _%$%e2934129490%_))
                                  (_%$%hd2934229494%_
                                   (##car _%$%e2934129490%_)))
                              (if (gx#stx-pair? _%$%tl2934329497%_)
                                  (let ((_%$%e2934429500%_
                                         (gx#syntax-e _%$%tl2934329497%_)))
                                    (let ((_%$%tl2934629507%_
                                           (##cdr _%$%e2934429500%_))
                                          (_%$%hd2934529504%_
                                           (##car _%$%e2934429500%_)))
                                      (if (gx#stx-null? _%$%tl2934629507%_)
                                          (_%__match3057730578%_
                                           _%$%e2933829480%_
                                           _%$%hd2933929484%_
                                           _%$%tl2934029487%_
                                           _%$%e2934129490%_
                                           _%$%hd2934229494%_
                                           _%$%tl2934329497%_
                                           _%$%e2934429500%_
                                           _%$%hd2934529504%_
                                           _%$%tl2934629507%_)
                                          (_%__match3059530596%_
                                           _%$%e2933829480%_
                                           _%$%hd2933929484%_
                                           _%$%tl2934029487%_
                                           _%$%e2934129490%_
                                           _%$%hd2934229494%_
                                           _%$%tl2934329497%_
                                           _%$%e2934429500%_
                                           _%$%hd2934529504%_
                                           _%$%tl2934629507%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2933429374%_)))))
                          (let () (declare (not safe)) (_%$%g2933429374%_)))))
                  (let () (declare (not safe)) (_%$%g2933429374%_))))))))
    (define |gerbil/core/mop~MOP-4[:0:]#@-set!|
      (lambda (_%$stx29532%_)
        (let* ((_%__stx3060630608%_ _%$stx29532%_)
               (_%$%g2953729589%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx3060630608%_))))
          (let ((_%__kont3060930610%_
                 (lambda (_%$%g2953929763%_
                          _%$%g2954029765%_
                          _%$%g2954129766%_)
                   (cons (gx#datum->syntax '#f 'slot-set!)
                         (cons _%$%g2954129766%_
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g2954029765%_ '()))
                                     (cons _%$%g2953929763%_ '()))))))
                (_%__kont3061130612%_
                 (lambda (_%$%g2955429674%_
                          _%$%g2955529676%_
                          _%$%g2955629677%_
                          _%$%g2955729678%_
                          _%$%g2955829679%_
                          _%$%g2955929680%_)
                   (cons _%$%g2955929680%_
                         (cons (cons (gx#datum->syntax '#f '@)
                                     (cons _%$%g2955829679%_
                                           (cons _%$%g2955729678%_
                                                 (foldr (lambda (_%$%g2970729710%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g2970829713%_)
                  (cons _%$%g2970729710%_ _%$%g2970829713%_))
                '()
                _%$%g2955629677%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (cons _%$%g2955529676%_
                                     (cons _%$%g2955429674%_ '())))))))
            (let* ((_%__match3068130682%_
                    (lambda (_%$%e2956029596%_
                             _%$%hd2956129600%_
                             _%$%tl2956229603%_
                             _%$%e2956329606%_
                             _%$%hd2956429610%_
                             _%$%tl2956529613%_
                             _%$%e2956629616%_
                             _%$%hd2956729620%_
                             _%$%tl2956829623%_
                             _%__splice3061330614%_
                             _%$%target2956929626%_
                             _%$%tl2957129629%_
                             _%$%e2957829632%_
                             _%$%hd2957929636%_
                             _%$%tl2958029639%_
                             _%$%e2958129642%_
                             _%$%hd2958229646%_
                             _%$%tl2958329649%_)
                      (letrec ((_%$%loop2957229652%_
                                (lambda (_%$%hd2957029656%_
                                         _%$%path2957629659%_)
                                  (if (gx#stx-pair? _%$%hd2957029656%_)
                                      (let ((_%$%e2957329661%_
                                             (gx#syntax-e _%$%hd2957029656%_)))
                                        (let ((_%$%lp-tl2957529668%_
                                               (##cdr _%$%e2957329661%_))
                                              (_%$%lp-hd2957429665%_
                                               (##car _%$%e2957329661%_)))
                                          (let ((__tmp31057
                                                 (cons _%$%lp-hd2957429665%_
                                                       _%$%path2957629659%_)))
                                            (declare (not safe))
                                            (_%$%loop2957229652%_
                                             _%$%lp-tl2957529668%_
                                             __tmp31057))))
                                      (let ((_%$%path2957729671%_
                                             (reverse _%$%path2957629659%_)))
                                        (_%__kont3061130612%_
                                         _%$%hd2958229646%_
                                         _%$%hd2957929636%_
                                         _%$%path2957729671%_
                                         _%$%hd2956729620%_
                                         _%$%hd2956429610%_
                                         _%$%hd2956129600%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop2957229652%_ _%$%target2956929626%_ '())))))
                   (_%__match3065930660%_
                    (lambda (_%$%e2956029596%_
                             _%$%hd2956129600%_
                             _%$%tl2956229603%_
                             _%$%e2956329606%_
                             _%$%hd2956429610%_
                             _%$%tl2956529613%_
                             _%$%e2956629616%_
                             _%$%hd2956729620%_
                             _%$%tl2956829623%_)
                      (if (gx#stx-pair/null? _%$%tl2956829623%_)
                          (if (fx>= (gx#stx-length _%$%tl2956829623%_) '2)
                              (let ((_%__splice3061330614%_
                                     (gx#syntax-split-splice->vector
                                      _%$%tl2956829623%_
                                      '2)))
                                (let ((_%$%tl2957129629%_
                                       (##vector-ref
                                        _%__splice3061330614%_
                                        '1))
                                      (_%$%target2956929626%_
                                       (##vector-ref
                                        _%__splice3061330614%_
                                        '0)))
                                  (if (gx#stx-pair? _%$%tl2957129629%_)
                                      (let ((_%$%e2957829632%_
                                             (gx#syntax-e _%$%tl2957129629%_)))
                                        (let ((_%$%tl2958029639%_
                                               (##cdr _%$%e2957829632%_))
                                              (_%$%hd2957929636%_
                                               (##car _%$%e2957829632%_)))
                                          (if (gx#stx-pair? _%$%tl2958029639%_)
                                              (let ((_%$%e2958129642%_
                                                     (gx#syntax-e
                                                      _%$%tl2958029639%_)))
                                                (let ((_%$%tl2958329649%_
                                                       (##cdr _%$%e2958129642%_))
                                                      (_%$%hd2958229646%_
                                                       (##car _%$%e2958129642%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl2958329649%_)
                                                      (_%__match3068130682%_
                                                       _%$%e2956029596%_
                                                       _%$%hd2956129600%_
                                                       _%$%tl2956229603%_
                                                       _%$%e2956329606%_
                                                       _%$%hd2956429610%_
                                                       _%$%tl2956529613%_
                                                       _%$%e2956629616%_
                                                       _%$%hd2956729620%_
                                                       _%$%tl2956829623%_
                                                       _%__splice3061330614%_
                                                       _%$%target2956929626%_
                                                       _%$%tl2957129629%_
                                                       _%$%e2957829632%_
                                                       _%$%hd2957929636%_
                                                       _%$%tl2958029639%_
                                                       _%$%e2958129642%_
                                                       _%$%hd2958229646%_
                                                       _%$%tl2958329649%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g2953729589%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g2953729589%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2953729589%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2953729589%_)))
                          (let () (declare (not safe)) (_%$%g2953729589%_)))))
                   (_%__match3064130642%_
                    (lambda (_%$%e2954229723%_
                             _%$%hd2954329727%_
                             _%$%tl2954429730%_
                             _%$%e2954529733%_
                             _%$%hd2954629737%_
                             _%$%tl2954729740%_
                             _%$%e2954829743%_
                             _%$%hd2954929747%_
                             _%$%tl2955029750%_
                             _%$%e2955129753%_
                             _%$%hd2955229757%_
                             _%$%tl2955329760%_)
                      (let ((_%$%g2953929763%_ _%$%hd2955229757%_)
                            (_%$%g2954029765%_ _%$%hd2954929747%_)
                            (_%$%g2954129766%_ _%$%hd2954629737%_))
                        (if (gx#identifier? _%$%g2954029765%_)
                            (_%__kont3060930610%_
                             _%$%g2953929763%_
                             _%$%g2954029765%_
                             _%$%g2954129766%_)
                            (_%__match3065930660%_
                             _%$%e2954229723%_
                             _%$%hd2954329727%_
                             _%$%tl2954429730%_
                             _%$%e2954529733%_
                             _%$%hd2954629737%_
                             _%$%tl2954729740%_
                             _%$%e2954829743%_
                             _%$%hd2954929747%_
                             _%$%tl2955029750%_))))))
              (if (gx#stx-pair? _%__stx3060630608%_)
                  (let ((_%$%e2954229723%_ (gx#syntax-e _%__stx3060630608%_)))
                    (let ((_%$%tl2954429730%_ (##cdr _%$%e2954229723%_))
                          (_%$%hd2954329727%_ (##car _%$%e2954229723%_)))
                      (if (gx#stx-pair? _%$%tl2954429730%_)
                          (let ((_%$%e2954529733%_
                                 (gx#syntax-e _%$%tl2954429730%_)))
                            (let ((_%$%tl2954729740%_
                                   (##cdr _%$%e2954529733%_))
                                  (_%$%hd2954629737%_
                                   (##car _%$%e2954529733%_)))
                              (if (gx#stx-pair? _%$%tl2954729740%_)
                                  (let ((_%$%e2954829743%_
                                         (gx#syntax-e _%$%tl2954729740%_)))
                                    (let ((_%$%tl2955029750%_
                                           (##cdr _%$%e2954829743%_))
                                          (_%$%hd2954929747%_
                                           (##car _%$%e2954829743%_)))
                                      (if (gx#stx-pair? _%$%tl2955029750%_)
                                          (let ((_%$%e2955129753%_
                                                 (gx#syntax-e
                                                  _%$%tl2955029750%_)))
                                            (let ((_%$%tl2955329760%_
                                                   (##cdr _%$%e2955129753%_))
                                                  (_%$%hd2955229757%_
                                                   (##car _%$%e2955129753%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl2955329760%_)
                                                  (_%__match3064130642%_
                                                   _%$%e2954229723%_
                                                   _%$%hd2954329727%_
                                                   _%$%tl2954429730%_
                                                   _%$%e2954529733%_
                                                   _%$%hd2954629737%_
                                                   _%$%tl2954729740%_
                                                   _%$%e2954829743%_
                                                   _%$%hd2954929747%_
                                                   _%$%tl2955029750%_
                                                   _%$%e2955129753%_
                                                   _%$%hd2955229757%_
                                                   _%$%tl2955329760%_)
                                                  (_%__match3065930660%_
                                                   _%$%e2954229723%_
                                                   _%$%hd2954329727%_
                                                   _%$%tl2954429730%_
                                                   _%$%e2954529733%_
                                                   _%$%hd2954629737%_
                                                   _%$%tl2954729740%_
                                                   _%$%e2954829743%_
                                                   _%$%hd2954929747%_
                                                   _%$%tl2955029750%_))))
                                          (_%__match3065930660%_
                                           _%$%e2954229723%_
                                           _%$%hd2954329727%_
                                           _%$%tl2954429730%_
                                           _%$%e2954529733%_
                                           _%$%hd2954629737%_
                                           _%$%tl2954729740%_
                                           _%$%e2954829743%_
                                           _%$%hd2954929747%_
                                           _%$%tl2955029750%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2953729589%_)))))
                          (let () (declare (not safe)) (_%$%g2953729589%_)))))
                  (let () (declare (not safe)) (_%$%g2953729589%_))))))))))
