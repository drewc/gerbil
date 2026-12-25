(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#*core-syntax-expanders*
    (list (list '%#begin
                'top:
                gx#core-expand-begin%
                gx#core-compile-top-begin%)
          (list '%#begin-syntax
                'top:
                gx#core-expand-begin-syntax%
                gx#core-compile-top-begin-syntax%)
          (list '%#begin-foreign
                'top:
                gx#core-expand-begin-foreign%
                gx#core-compile-top-begin-foreign%)
          (cons '%#begin-module
                (cons 'top: (cons gx#core-expand-begin-module% '(#f))))
          (list '%#extern
                'top:
                gx#core-expand-extern%
                gx#core-compile-top-extern%)
          (list '%#import
                'top:
                gx#core-expand-import%
                gx#core-compile-top-import%)
          (list '%#module
                'top:
                gx#core-expand-module%
                gx#core-compile-top-module%)
          (list '%#export
                'top:
                gx#core-expand-export%
                gx#core-compile-top-export%)
          (list '%#provide
                'module:
                gx#core-expand-provide%
                gx#core-compile-top-provide%)
          (list '%#declare
                'module:
                gx#core-expand-declare%
                gx#core-compile-top-declare%)
          (cons '%#cond-expand
                (cons 'special: (cons gx#core-expand-cond-expand% '(#f))))
          (cons '%#include
                (cons 'special: (cons gx#core-expand-include% '(#f))))
          (list '%#define-values
                'define:
                gx#core-expand-define-values%
                gx#core-compile-top-define-values%)
          (list '%#define-syntax
                'define:
                gx#core-expand-define-syntax%
                gx#core-compile-top-define-syntax%)
          (list '%#define-alias
                'define:
                gx#core-expand-define-alias%
                gx#core-compile-top-define-alias%)
          (list '%#define-runtime
                'define:
                gx#core-expand-define-runtime%
                gx#core-compile-top-define-runtime%)
          (list '%#begin-annotation
                'expr:
                gx#core-expand-begin-annotation%
                gx#core-compile-top-begin-annotation%)
          (list '%#lambda
                'expr:
                gx#core-expand-lambda%
                gx#core-compile-top-lambda%)
          (list '%#case-lambda
                'expr:
                gx#core-expand-case-lambda%
                gx#core-compile-top-case-lambda%)
          (list '%#let-values
                'expr:
                gx#core-expand-let-values%
                gx#core-compile-top-let-values%)
          (list '%#letrec-values
                'expr:
                gx#core-expand-letrec-values%
                gx#core-compile-top-letrec-values%)
          (list '%#letrec*-values
                'expr:
                gx#core-expand-letrec*-values%
                gx#core-compile-top-letrec*-values%)
          (cons '%#let-syntax
                (cons 'expr: (cons gx#core-expand-let-syntax% '(#f))))
          (cons '%#letrec-syntax
                (cons 'expr: (cons gx#core-expand-letrec-syntax% '(#f))))
          (list '%#quote
                'expr:
                gx#core-expand-quote%
                gx#core-compile-top-quote%)
          (list '%#quote-syntax
                'expr:
                gx#core-expand-quote-syntax%
                gx#core-compile-top-quote-syntax%)
          (list '%#call 'expr: gx#core-expand-call% gx#core-compile-top-call%)
          (list '%#if 'expr: gx#core-expand-if% gx#core-compile-top-if%)
          (list '%#ref 'expr: gx#core-expand-ref% gx#core-compile-top-ref%)
          (list '%#set! 'expr: gx#core-expand-setq% gx#core-compile-top-setq%)
          (cons '%#expression
                (cons 'expr: (cons gx#core-expand-expression% '(#f))))
          (cons '%#bind-runtime-properties!
                (cons 'special:
                      (cons gx#core-expand-bind-runtime-properties% '(#f))))))
  (define gx#*core-macro-expanders*
    (cons '(begin => %#begin)
          (cons '(begin-syntax => %#begin-syntax)
                (cons '(begin-foreign => %#begin-foreign)
                      (cons '(begin-annotation => %#begin-annotation)
                            (cons '(import => %#import)
                                  (cons '(module => %#module)
                                        (cons '(export => %#export)
                                              (cons '(provide => %#provide)
                                                    (cons '(declare
                                                             =>
                                                             %#declare)
                                                          (cons '(include =>
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  %#include)
                        (cons '(cond-expand => %#cond-expand)
                              (cons '(quote => %#quote)
                                    (cons '(quote-syntax => %#quote-syntax)
                                          (cons '(let-syntax => %#let-syntax)
                                                (cons '(letrec-syntax
                                                        =>
                                                        %#letrec-syntax)
                                                      (cons '(define-values =>
                                                               %#define-values)
                                                            (cons '(define-runtime
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            =>
                            %#define-runtime)
                          (cons '(define-syntax => %#define-syntax)
                                (cons '(define-alias => %#define-alias)
                                      (cons (list 'extern
                                                  gx#macro-expand-extern)
                                            (cons (list 'lambda%
                                                        gx#macro-expand-lambda%)
                                                  (cons (list 'case-lambda
                                                              gx#macro-expand-case-lambda)
                                                        (cons (list 'let-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#macro-expand-let-values)
                      (cons (list 'letrec-values gx#macro-expand-letrec-values)
                            (cons (list 'letrec*-values
                                        gx#macro-expand-letrec*-values)
                                  (cons (list 'if gx#macro-expand-if)
                                        '((%%app => %#call)
                                          (%%ref => %#ref)
                                          (%%begin-module => %#begin-module)
                                          (_)
                                          (...)
                                          (else)
                                          (=>)
                                          (unquote)
                                          (unquote-splicing)
                                          (unsyntax)
                                          (unsyntax-splicing)))))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gx#root-context:::init!__%
    (lambda (_%self251703%_ _%bind?251704%_)
      (let ((_%self251714%_ _%self251703%_))
        (##unchecked-structure-set! _%self251714%_ 'root '1 '#f '#f)
        (##unchecked-structure-set!
         _%self251714%_
         (##fast-call make-symbolic-table__% '#f '0)
         '2
         '#f
         '#f)
        (if _%bind?251704%_
            (begin
              (let ((__method251780
                     (##fast-call
                      method-ref
                      _%self251714%_
                      'bind-core-syntax-expanders!)))
                (if __method251780
                    (__method251780 _%self251714%_)
                    (begin
                      (error '"Missing method"
                             _%self251714%_
                             'bind-core-syntax-expanders!)
                      '#!void)))
              (let ((__method251781
                     (##fast-call
                      method-ref
                      _%self251714%_
                      'bind-core-macro-expanders!)))
                (if __method251781
                    (__method251781 _%self251714%_)
                    (begin
                      (error '"Missing method"
                             _%self251714%_
                             'bind-core-macro-expanders!)
                      '#!void)))
              (let ((__method251782
                     (##fast-call
                      method-ref
                      _%self251714%_
                      'bind-core-features!)))
                (if __method251782
                    (__method251782 _%self251714%_)
                    (begin
                      (error '"Missing method"
                             _%self251714%_
                             'bind-core-features!)
                      '#!void))))
            '#!void))))
  (define gx#root-context:::init!__0
    (lambda (_%self251730%_)
      (let ((_%bind?251732%_ '#t))
        (gx#root-context:::init!__% _%self251730%_ _%bind?251732%_))))
  (define gx#root-context:::init!
    (lambda (_g251786_ #!optional (_g251787_ '#!missing-argument))
      (cond ((##eq? _g251787_ '#!missing-argument)
             (gx#root-context:::init!__0 _g251786_))
            (else (gx#root-context:::init!__% _g251786_ _g251787_)))))
  (define gx#root-context:::init!::specialize
    (lambda (__klass251736 __method-table251737)
      (let ((__bind-core-syntax-expanders!251738
             (##fast-call
              make-promise
              (lambda ()
                (let ((__method251741
                       (##fast-call
                        symbolic-table-ref
                        __method-table251737
                        'bind-core-syntax-expanders!
                        '#f)))
                  (if __method251741
                      __method251741
                      (error '"Missing method"
                             'bind-core-syntax-expanders!))))))
            (__bind-core-macro-expanders!251739
             (##fast-call
              make-promise
              (lambda ()
                (let ((__method251742
                       (##fast-call
                        symbolic-table-ref
                        __method-table251737
                        'bind-core-macro-expanders!
                        '#f)))
                  (if __method251742
                      __method251742
                      (error '"Missing method"
                             'bind-core-macro-expanders!))))))
            (__bind-core-features!251740
             (##fast-call
              make-promise
              (lambda ()
                (let ((__method251743
                       (##fast-call
                        symbolic-table-ref
                        __method-table251737
                        'bind-core-features!
                        '#f)))
                  (if __method251743
                      __method251743
                      (error '"Missing method" 'bind-core-features!)))))))
        (let ((_%$%opt-lambda251701251727%_
               (lambda (_%self251703%_ _%bind?251704%_)
                 (let ((_%self251714%_ _%self251703%_))
                   (##unchecked-structure-set! _%self251714%_ 'root '1 '#f '#f)
                   (##unchecked-structure-set!
                    _%self251714%_
                    (##fast-call make-symbolic-table__% '#f '0)
                    '2
                    '#f
                    '#f)
                   (if _%bind?251704%_
                       (begin
                         ((force __bind-core-syntax-expanders!251738)
                          _%self251714%_)
                         ((force __bind-core-macro-expanders!251739)
                          _%self251714%_)
                         ((force __bind-core-features!251740) _%self251714%_))
                       '#!void)))))
          (lambda (_g251788_ #!optional (_g251789_ '#!missing-argument))
            (cond ((##eq? _g251789_ '#!missing-argument)
                   ((lambda (_%self251730%_)
                      (let ((_%bind?251732%_ '#t))
                        (_%$%opt-lambda251701251727%_
                         _%self251730%_
                         _%bind?251732%_)))
                    _g251788_))
                  (else
                   ((lambda (_%self251734%_ _%bind?251735%_)
                      (_%$%opt-lambda251701251727%_
                       _%self251734%_
                       _%bind?251735%_))
                    _g251788_
                    _g251789_))))))))
  (##fast-call
   bind-specializer!
   gx#root-context:::init!
   gx#root-context:::init!::specialize)
  (##fast-call
   bind-method!__%
   gx#root-context::t
   ':init!
   gx#root-context:::init!
   '#f)
  (define gx#top-context:::init!__%
    (lambda (_%self251539%_ _%super251540%_)
      (let* ((_%self251550%_ _%self251539%_)
             (_%super251568%_
              (let ((_%$e251562%_ _%super251540%_))
                (if _%$e251562%_
                    _%$e251562%_
                    (let ((_%$e251565%_ (##fast-call gx#core-context-root__0)))
                      (if _%$e251565%_
                          _%$e251565%_
                          (let ((__obj251783
                                 (##structure gx#root-context::t '#f '#f)))
                            (gx#root-context:::init!__0 __obj251783)
                            __obj251783)))))))
        (##unchecked-structure-set! _%self251550%_ 'top '1 '#f '#f)
        (##unchecked-structure-set!
         _%self251550%_
         (##fast-call make-symbolic-table__% '#f '0)
         '2
         '#f
         '#f)
        (##unchecked-structure-set! _%self251550%_ _%super251568%_ '3 '#f '#f)
        (##unchecked-structure-set! _%self251550%_ '#f '4 '#f '#f)
        (##unchecked-structure-set! _%self251550%_ '#f '5 '#f '#f))))
  (define gx#top-context:::init!__0
    (lambda (_%self251573%_)
      (let ((_%super251575%_ '#f))
        (gx#top-context:::init!__% _%self251573%_ _%super251575%_))))
  (define gx#top-context:::init!
    (lambda (_g251790_ #!optional (_g251791_ '#!missing-argument))
      (cond ((##eq? _g251791_ '#!missing-argument)
             (gx#top-context:::init!__0 _g251790_))
            (else (gx#top-context:::init!__% _g251790_ _g251791_)))))
  (##fast-call
   bind-method!__%
   gx#top-context::t
   ':init!
   gx#top-context:::init!
   '#f)
  (define gx#expander-context::bind-core-syntax-expanders!__%
    (lambda (_%self251251%_ _%bindings251252%_)
      (let ((_%self251262%_ _%self251251%_))
        (for-each
         (lambda (_%bind251274%_)
           (let* ((_%$%bind251275251282%_ _%bind251274%_)
                  (_%$%E251277251285%_
                   (lambda ()
                     (error '"No clause matching"
                            _%$%bind251275251282%_
                            '([id . rest]))
                     '#!void))
                  (_%$%K251278251394%_
                   (lambda (_%rest251288%_ _%id251289%_)
                     (##fast-call
                      gx#core-context-put!
                      _%self251262%_
                      _%id251289%_
                      (let ((__obj251784
                             (##structure
                              gx#syntax-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (##fast-call
                         gx#syntax-binding:::init!
                         __obj251784
                         _%id251289%_
                         _%id251289%_
                         '#f
                         (let* ((_%$%rest251290251301%_ _%rest251288%_)
                                (_%$%E251292251305%_
                                 (lambda ()
                                   (error '"No clause matching"
                                          _%$%rest251290251301%_
                                          '([key expander compiler]))
                                   '#!void))
                                (_%$%K251293251370%_
                                 (lambda (_%compiler251308%_
                                          _%expander251309%_
                                          _%key251310%_)
                                   ((let* ((_%$%key251311251324%_
                                            _%key251310%_)
                                           (_%$%E251317251328%_
                                            (lambda ()
                                              (error '"No clause matching"
                                                     _%$%key251311251324%_
                                                     '(top:)
                                                     '(module:)
                                                     '(define:)
                                                     '(special:)
                                                     '(expr:))
                                              '#!void)))
                                      (let ((_%$%K251322251364%_
                                             (lambda ()
                                               gx#make-top-special-form))
                                            (_%$%K251321251357%_
                                             (lambda ()
                                               gx#make-module-special-form))
                                            (_%$%K251320251349%_
                                             (lambda ()
                                               gx#make-definition-form))
                                            (_%$%K251319251341%_
                                             (lambda () gx#make-special-form))
                                            (_%$%K251318251333%_
                                             (lambda ()
                                               gx#make-expression-form)))
                                        (let* ((_%$%try-match251316251336%_
                                                (lambda ()
                                                  (if (##eq? _%$%key251311251324%_
                                                             'expr:)
                                                      (_%$%K251318251333%_)
                                                      (_%$%E251317251328%_))))
                                               (_%$%try-match251315251344%_
                                                (lambda ()
                                                  (if (##eq? _%$%key251311251324%_
                                                             'special:)
                                                      (_%$%K251319251341%_)
                                                      (_%$%try-match251316251336%_))))
                                               (_%$%try-match251314251352%_
                                                (lambda ()
                                                  (if (##eq? _%$%key251311251324%_
                                                             'define:)
                                                      (_%$%K251320251349%_)
                                                      (_%$%try-match251315251344%_))))
                                               (_%$%try-match251313251360%_
                                                (lambda ()
                                                  (if (##eq? _%$%key251311251324%_
                                                             'module:)
                                                      (_%$%K251321251357%_)
                                                      (_%$%try-match251314251352%_)))))
                                          (if (##eq? _%$%key251311251324%_
                                                     'top:)
                                              (_%$%K251322251364%_)
                                              (_%$%try-match251313251360%_)))))
                                    _%expander251309%_
                                    _%id251289%_
                                    (let ((_%$e251367%_ _%compiler251308%_))
                                      (if _%$e251367%_
                                          _%$e251367%_
                                          gx#core-compile-top-error))))))
                           (if (pair? _%$%rest251290251301%_)
                               (let ((_%$%hd251294251373%_
                                      (##car _%$%rest251290251301%_))
                                     (_%$%tl251295251375%_
                                      (##cdr _%$%rest251290251301%_)))
                                 (let ((_%key251378%_ _%$%hd251294251373%_))
                                   (if (pair? _%$%tl251295251375%_)
                                       (let ((_%$%hd251296251380%_
                                              (##car _%$%tl251295251375%_))
                                             (_%$%tl251297251382%_
                                              (##cdr _%$%tl251295251375%_)))
                                         (let ((_%expander251385%_
                                                _%$%hd251296251380%_))
                                           (if (pair? _%$%tl251297251382%_)
                                               (let ((_%$%hd251298251387%_
                                                      (##car _%$%tl251297251382%_))
                                                     (_%$%tl251299251389%_
                                                      (##cdr _%$%tl251297251382%_)))
                                                 (let ((_%compiler251392%_
                                                        _%$%hd251298251387%_))
                                                   (if (null? _%$%tl251299251389%_)
                                                       (_%$%K251293251370%_
                                                        _%compiler251392%_
                                                        _%expander251385%_
                                                        _%key251378%_)
                                                       (_%$%E251292251305%_))))
                                               (_%$%E251292251305%_))))
                                       (_%$%E251292251305%_))))
                               (_%$%E251292251305%_))))
                        __obj251784)))))
             (if (pair? _%$%bind251275251282%_)
                 (let ((_%$%hd251279251397%_ (##car _%$%bind251275251282%_))
                       (_%$%tl251280251399%_ (##cdr _%$%bind251275251282%_)))
                   (let* ((_%id251402%_ _%$%hd251279251397%_)
                          (_%rest251404%_ _%$%tl251280251399%_))
                     (_%$%K251278251394%_ _%rest251404%_ _%id251402%_)))
                 (_%$%E251277251285%_))))
         _%bindings251252%_))))
  (define gx#expander-context::bind-core-syntax-expanders!__0
    (lambda (_%self251409%_)
      (let ((_%bindings251411%_ gx#*core-syntax-expanders*))
        (gx#expander-context::bind-core-syntax-expanders!__%
         _%self251409%_
         _%bindings251411%_))))
  (define gx#expander-context::bind-core-syntax-expanders!
    (lambda (_g251792_ #!optional (_g251793_ '#!missing-argument))
      (cond ((##eq? _g251793_ '#!missing-argument)
             (gx#expander-context::bind-core-syntax-expanders!__0 _g251792_))
            (else
             (gx#expander-context::bind-core-syntax-expanders!__%
              _g251792_
              _g251793_)))))
  (##fast-call
   bind-method!__%
   gx#expander-context::t
   'bind-core-syntax-expanders!
   gx#expander-context::bind-core-syntax-expanders!
   '#f)
  (define gx#expander-context::bind-core-macro-expanders!__%
    (lambda (_%self251004%_ _%bindings251005%_)
      (let ((_%self251015%_ _%self251004%_))
        (for-each
         (lambda (_%bind251027%_)
           (let* ((_%$%bind251028251035%_ _%bind251027%_)
                  (_%$%E251030251038%_
                   (lambda ()
                     (error '"No clause matching"
                            _%$%bind251028251035%_
                            '([id . rest]))
                     '#!void))
                  (_%$%K251031251106%_
                   (lambda (_%rest251041%_ _%id251042%_)
                     (##fast-call
                      gx#core-context-put!
                      _%self251015%_
                      _%id251042%_
                      (let ((__obj251785
                             (##structure
                              gx#syntax-binding::t
                              '#f
                              '#f
                              '#f
                              '#f
                              '#f)))
                        (##fast-call
                         gx#syntax-binding:::init!
                         __obj251785
                         _%id251042%_
                         _%id251042%_
                         '#f
                         (let* ((_%$%rest251043251058%_ _%rest251041%_)
                                (_%$%E251047251062%_
                                 (lambda ()
                                   (error '"No clause matching"
                                          _%$%rest251043251058%_
                                          '(['=> core-id])
                                          '([proc])
                                          '([]))
                                   '#!void)))
                           (let ((_%$%K251052251091%_
                                  (lambda (_%core-id251089%_)
                                    (##structure
                                     gx#rename-macro-expander::t
                                     _%core-id251089%_)))
                                 (_%$%K251049251076%_
                                  (lambda (_%proc251074%_)
                                    (##structure
                                     gx#macro-expander::t
                                     _%proc251074%_)))
                                 (_%$%K251048251067%_
                                  (lambda ()
                                    (##structure
                                     gx#reserved-expander::t
                                     _%id251042%_))))
                             (let ((_%$%try-match251046251070%_
                                    (lambda ()
                                      (if (null? _%$%rest251043251058%_)
                                          (_%$%K251048251067%_)
                                          (_%$%E251047251062%_)))))
                               (if (pair? _%$%rest251043251058%_)
                                   (let ((_%$%tl251054251096%_
                                          (##cdr _%$%rest251043251058%_))
                                         (_%$%hd251053251094%_
                                          (##car _%$%rest251043251058%_)))
                                     (if (##eq? _%$%hd251053251094%_ '=>)
                                         (if (pair? _%$%tl251054251096%_)
                                             (let ((_%$%tl251056251101%_
                                                    (##cdr _%$%tl251054251096%_))
                                                   (_%$%hd251055251099%_
                                                    (##car _%$%tl251054251096%_)))
                                               (if (null? _%$%tl251056251101%_)
                                                   (let ((_%core-id251104%_
                                                          _%$%hd251055251099%_))
                                                     (##structure
                                                      gx#rename-macro-expander::t
                                                      _%core-id251104%_))
                                                   (_%$%E251047251062%_)))
                                             (if (null? _%$%tl251054251096%_)
                                                 (let ((_%proc251084%_
                                                        _%$%hd251053251094%_))
                                                   (##structure
                                                    gx#macro-expander::t
                                                    _%proc251084%_))
                                                 (_%$%E251047251062%_)))
                                         (if (null? _%$%tl251054251096%_)
                                             (let ((_%proc251084%_
                                                    _%$%hd251053251094%_))
                                               (##structure
                                                gx#macro-expander::t
                                                _%proc251084%_))
                                             (_%$%E251047251062%_))))
                                   (_%$%try-match251046251070%_))))))
                        __obj251785)))))
             (if (pair? _%$%bind251028251035%_)
                 (let ((_%$%hd251032251109%_ (##car _%$%bind251028251035%_))
                       (_%$%tl251033251111%_ (##cdr _%$%bind251028251035%_)))
                   (let* ((_%id251114%_ _%$%hd251032251109%_)
                          (_%rest251116%_ _%$%tl251033251111%_))
                     (_%$%K251031251106%_ _%rest251116%_ _%id251114%_)))
                 (_%$%E251030251038%_))))
         _%bindings251005%_))))
  (define gx#expander-context::bind-core-macro-expanders!__0
    (lambda (_%self251121%_)
      (let ((_%bindings251123%_ gx#*core-macro-expanders*))
        (gx#expander-context::bind-core-macro-expanders!__%
         _%self251121%_
         _%bindings251123%_))))
  (define gx#expander-context::bind-core-macro-expanders!
    (lambda (_g251794_ #!optional (_g251795_ '#!missing-argument))
      (cond ((##eq? _g251795_ '#!missing-argument)
             (gx#expander-context::bind-core-macro-expanders!__0 _g251794_))
            (else
             (gx#expander-context::bind-core-macro-expanders!__%
              _g251794_
              _g251795_)))))
  (##fast-call
   bind-method!__%
   gx#expander-context::t
   'bind-core-macro-expanders!
   gx#expander-context::bind-core-macro-expanders!
   '#f)
  (define gx#expander-context::bind-core-features!
    (lambda (_%self250726%_)
      (let ((_%self250736%_ _%self250726%_))
        (letrec ((_%linux-variant?250749%_
                  (lambda (_%sys-type250849%_)
                    (let* ((_%$%g250850250858%_
                            (##fast-call
                             __string-split
                             (symbol->string _%sys-type250849%_)
                             '#\-))
                           (_%$%else250852250866%_ (lambda () '#f))
                           (_%$%K250854250871%_
                            (lambda (_%rest250869%_)
                              (not (null? _%rest250869%_)))))
                      (if (pair? _%$%g250850250858%_)
                          (let ((_%$%hd250855250874%_
                                 (##car _%$%g250850250858%_))
                                (_%$%tl250856250876%_
                                 (##cdr _%$%g250850250858%_)))
                            (if (equal? _%$%hd250855250874%_ '"linux")
                                (let ((_%rest250879%_ _%$%tl250856250876%_))
                                  (_%$%K250854250871%_ _%rest250879%_))
                                (_%$%else250852250866%_)))
                          (_%$%else250852250866%_)))))
                 (_%bsd-variant250750%_
                  (lambda (_%sys-type250808%_)
                    (let ((_%sys-type-str250810%_
                           (symbol->string _%sys-type250808%_)))
                      (let _%lp250812%_ ((_%rest250814%_
                                          '("openbsd"
                                            "netbsd"
                                            "freebsd"
                                            "darwin")))
                        (let* ((_%$%rest250815250823%_ _%rest250814%_)
                               (_%$%else250817250831%_ (lambda () '#f))
                               (_%$%K250819250837%_
                                (lambda (_%rest250834%_ _%sys250835%_)
                                  (if (string-prefix?
                                       _%sys250835%_
                                       _%sys-type-str250810%_)
                                      _%sys250835%_
                                      (_%lp250812%_ _%rest250834%_)))))
                          (if (pair? _%$%rest250815250823%_)
                              (let ((_%$%hd250820250840%_
                                     (##car _%$%rest250815250823%_))
                                    (_%$%tl250821250842%_
                                     (##cdr _%$%rest250815250823%_)))
                                (let* ((_%sys250845%_ _%$%hd250820250840%_)
                                       (_%rest250847%_ _%$%tl250821250842%_))
                                  (_%$%K250819250837%_
                                   _%rest250847%_
                                   _%sys250845%_)))
                              (_%$%else250817250831%_))))))))
          (##fast-call gx#core-bind-feature!__% 'gerbil '#f '0 _%self250736%_)
          (##fast-call
           gx#core-bind-feature!__%
           (##fast-call gerbil-system)
           '#f
           '0
           _%self250736%_)
          (let* ((_%$%g250751250763%_ (system-type))
                 (_%$%else250753250771%_ (lambda () '#!void))
                 (_%$%K250755250784%_
                  (lambda (_%sys-type250774%_
                           _%sys-vendor250775%_
                           _%sys-cpu250776%_)
                    (##fast-call
                     gx#core-bind-feature!__%
                     _%sys-cpu250776%_
                     '#f
                     '0
                     _%self250736%_)
                    (##fast-call
                     gx#core-bind-feature!__%
                     _%sys-type250774%_
                     '#f
                     '0
                     _%self250736%_)
                    (if (_%linux-variant?250749%_ _%sys-type250774%_)
                        (##fast-call
                         gx#core-bind-feature!__%
                         (##string->symbol '"linux")
                         '#f
                         '0
                         _%self250736%_)
                        (let ((_%$e250779%_
                               (_%bsd-variant250750%_ _%sys-type250774%_)))
                          (if _%$e250779%_
                              (let ((_%sys-prefix250782%_ _%$e250779%_))
                                (##fast-call
                                 gx#core-bind-feature!__%
                                 (##string->symbol '"bsd")
                                 '#f
                                 '0
                                 _%self250736%_)
                                (##fast-call
                                 gx#core-bind-feature!__%
                                 (string->symbol _%sys-prefix250782%_)
                                 '#f
                                 '0
                                 _%self250736%_))
                              '#!void))))))
            (if (pair? _%$%g250751250763%_)
                (let ((_%$%hd250756250787%_ (##car _%$%g250751250763%_))
                      (_%$%tl250757250789%_ (##cdr _%$%g250751250763%_)))
                  (let ((_%sys-cpu250792%_ _%$%hd250756250787%_))
                    (if (pair? _%$%tl250757250789%_)
                        (let ((_%$%hd250758250794%_
                               (##car _%$%tl250757250789%_))
                              (_%$%tl250759250796%_
                               (##cdr _%$%tl250757250789%_)))
                          (let ((_%sys-vendor250799%_ _%$%hd250758250794%_))
                            (if (pair? _%$%tl250759250796%_)
                                (let ((_%$%hd250760250801%_
                                       (##car _%$%tl250759250796%_))
                                      (_%$%tl250761250803%_
                                       (##cdr _%$%tl250759250796%_)))
                                  (let ((_%sys-type250806%_
                                         _%$%hd250760250801%_))
                                    (if (null? _%$%tl250761250803%_)
                                        (_%$%K250755250784%_
                                         _%sys-type250806%_
                                         _%sys-vendor250799%_
                                         _%sys-cpu250792%_)
                                        '#!void)))
                                '#!void)))
                        '#!void)))
                '#!void))
          (if (##fast-call gerbil-runtime-smp?)
              (##fast-call
               gx#core-bind-feature!__%
               'gerbil-smp
               '#f
               '0
               _%self250736%_)
              '#!void)))))
  (##fast-call
   bind-method!__%
   gx#expander-context::t
   'bind-core-features!
   gx#expander-context::bind-core-features!
   '#f))
