(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#__module-registry
    (##fast-call
     make-hash-table__%
     '#f
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value))
  (define gx#__module-pkg-cache
    (##fast-call
     make-hash-table__%
     '#f
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value
     absent-value))
  (define gx#module-import::t
    (##fast-call
     make-class-type
     'gx#module-import::t
     'module-import
     (list)
     '(source name phi weak?)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print: name))))
     '#f))
  (define gx#module-import?
    (##fast-call __make-class-predicate gx#module-import::t))
  (define gx#make-module-import
    (lambda _%$args249051%_
      (##apply make-instance gx#module-import::t _%$args249051%_)))
  (define gx#module-import-source
    (##fast-call __make-class-slot-accessor gx#module-import::t 'source))
  (define gx#module-import-name
    (##fast-call __make-class-slot-accessor gx#module-import::t 'name))
  (define gx#module-import-phi
    (##fast-call __make-class-slot-accessor gx#module-import::t 'phi))
  (define gx#module-import-weak?
    (##fast-call __make-class-slot-accessor gx#module-import::t 'weak?))
  (define gx#module-import-source-set!
    (##fast-call __make-class-slot-mutator gx#module-import::t 'source))
  (define gx#module-import-name-set!
    (##fast-call __make-class-slot-mutator gx#module-import::t 'name))
  (define gx#module-import-phi-set!
    (##fast-call __make-class-slot-mutator gx#module-import::t 'phi))
  (define gx#module-import-weak?-set!
    (##fast-call __make-class-slot-mutator gx#module-import::t 'weak?))
  (define gx#&module-import-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-import::t
     'source))
  (define gx#&module-import-name
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-import::t
     'name))
  (define gx#&module-import-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-import::t
     'phi))
  (define gx#&module-import-weak?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-import::t
     'weak?))
  (define gx#&module-import-source-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-import::t
     'source))
  (define gx#&module-import-name-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-import::t
     'name))
  (define gx#&module-import-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-import::t 'phi))
  (define gx#&module-import-weak?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-import::t
     'weak?))
  (define gx#module-export::t
    (##fast-call
     make-class-type
     'gx#module-export::t
     'module-export
     (list)
     '(context key phi name weak?)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print: name))))
     '#f))
  (define gx#module-export?
    (##fast-call __make-class-predicate gx#module-export::t))
  (define gx#make-module-export
    (lambda _%$args249048%_
      (##apply make-instance gx#module-export::t _%$args249048%_)))
  (define gx#module-export-context
    (##fast-call __make-class-slot-accessor gx#module-export::t 'context))
  (define gx#module-export-key
    (##fast-call __make-class-slot-accessor gx#module-export::t 'key))
  (define gx#module-export-phi
    (##fast-call __make-class-slot-accessor gx#module-export::t 'phi))
  (define gx#module-export-name
    (##fast-call __make-class-slot-accessor gx#module-export::t 'name))
  (define gx#module-export-weak?
    (##fast-call __make-class-slot-accessor gx#module-export::t 'weak?))
  (define gx#module-export-context-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'context))
  (define gx#module-export-key-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'key))
  (define gx#module-export-phi-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'phi))
  (define gx#module-export-name-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'name))
  (define gx#module-export-weak?-set!
    (##fast-call __make-class-slot-mutator gx#module-export::t 'weak?))
  (define gx#&module-export-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'context))
  (define gx#&module-export-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'key))
  (define gx#&module-export-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'phi))
  (define gx#&module-export-name
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'name))
  (define gx#&module-export-weak?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-export::t
     'weak?))
  (define gx#&module-export-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-export::t
     'context))
  (define gx#&module-export-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-export::t 'key))
  (define gx#&module-export-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-export::t 'phi))
  (define gx#&module-export-name-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-export::t
     'name))
  (define gx#&module-export-weak?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-export::t
     'weak?))
  (define gx#import-set::t
    (##fast-call
     make-class-type
     'gx#import-set::t
     'import-set
     (list)
     '(source phi imports)
     (cons (cons 'struct: '#t)
           (cons (cons 'final: '#t) '((print: source phi))))
     '#f))
  (define gx#import-set? (##fast-call __make-class-predicate gx#import-set::t))
  (define gx#make-import-set
    (lambda _%$args249045%_
      (##apply make-instance gx#import-set::t _%$args249045%_)))
  (define gx#import-set-source
    (##fast-call __make-class-slot-accessor gx#import-set::t 'source))
  (define gx#import-set-phi
    (##fast-call __make-class-slot-accessor gx#import-set::t 'phi))
  (define gx#import-set-imports
    (##fast-call __make-class-slot-accessor gx#import-set::t 'imports))
  (define gx#import-set-source-set!
    (##fast-call __make-class-slot-mutator gx#import-set::t 'source))
  (define gx#import-set-phi-set!
    (##fast-call __make-class-slot-mutator gx#import-set::t 'phi))
  (define gx#import-set-imports-set!
    (##fast-call __make-class-slot-mutator gx#import-set::t 'imports))
  (define gx#&import-set-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-set::t
     'source))
  (define gx#&import-set-phi
    (##fast-call __make-class-slot-unchecked-accessor gx#import-set::t 'phi))
  (define gx#&import-set-imports
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-set::t
     'imports))
  (define gx#&import-set-source-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-set::t 'source))
  (define gx#&import-set-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-set::t 'phi))
  (define gx#&import-set-imports-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-set::t
     'imports))
  (define gx#export-set::t
    (##fast-call
     make-class-type
     'gx#export-set::t
     'export-set
     (list)
     '(source phi exports)
     (cons (cons 'struct: '#t)
           (cons (cons 'final: '#t) '((print: source phi))))
     '#f))
  (define gx#export-set? (##fast-call __make-class-predicate gx#export-set::t))
  (define gx#make-export-set
    (lambda _%$args249042%_
      (##apply make-instance gx#export-set::t _%$args249042%_)))
  (define gx#export-set-source
    (##fast-call __make-class-slot-accessor gx#export-set::t 'source))
  (define gx#export-set-phi
    (##fast-call __make-class-slot-accessor gx#export-set::t 'phi))
  (define gx#export-set-exports
    (##fast-call __make-class-slot-accessor gx#export-set::t 'exports))
  (define gx#export-set-source-set!
    (##fast-call __make-class-slot-mutator gx#export-set::t 'source))
  (define gx#export-set-phi-set!
    (##fast-call __make-class-slot-mutator gx#export-set::t 'phi))
  (define gx#export-set-exports-set!
    (##fast-call __make-class-slot-mutator gx#export-set::t 'exports))
  (define gx#&export-set-source
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-set::t
     'source))
  (define gx#&export-set-phi
    (##fast-call __make-class-slot-unchecked-accessor gx#export-set::t 'phi))
  (define gx#&export-set-exports
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-set::t
     'exports))
  (define gx#&export-set-source-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#export-set::t 'source))
  (define gx#&export-set-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#export-set::t 'phi))
  (define gx#&export-set-exports-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#export-set::t
     'exports))
  (define gx#import-expander::t
    (##fast-call
     make-class-type
     'gx#import-expander::t
     'import-expander
     (list gx#user-expander::t)
     '()
     '()
     ':init!))
  (define gx#import-expander?
    (##fast-call __make-class-predicate gx#import-expander::t))
  (define gx#make-import-expander
    (lambda _%$args249039%_
      (##apply make-instance gx#import-expander::t _%$args249039%_)))
  (define gx#import-expander-e
    (##fast-call __make-class-slot-accessor gx#import-expander::t 'e))
  (define gx#import-expander-context
    (##fast-call __make-class-slot-accessor gx#import-expander::t 'context))
  (define gx#import-expander-phi
    (##fast-call __make-class-slot-accessor gx#import-expander::t 'phi))
  (define gx#import-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#import-expander::t 'e))
  (define gx#import-expander-context-set!
    (##fast-call __make-class-slot-mutator gx#import-expander::t 'context))
  (define gx#import-expander-phi-set!
    (##fast-call __make-class-slot-mutator gx#import-expander::t 'phi))
  (define gx#&import-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-expander::t
     'e))
  (define gx#&import-expander-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-expander::t
     'context))
  (define gx#&import-expander-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-expander::t
     'phi))
  (define gx#&import-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-expander::t 'e))
  (define gx#&import-expander-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-expander::t
     'context))
  (define gx#&import-expander-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-expander::t
     'phi))
  (define gx#export-expander::t
    (##fast-call
     make-class-type
     'gx#export-expander::t
     'export-expander
     (list gx#user-expander::t)
     '()
     '()
     ':init!))
  (define gx#export-expander?
    (##fast-call __make-class-predicate gx#export-expander::t))
  (define gx#make-export-expander
    (lambda _%$args249036%_
      (##apply make-instance gx#export-expander::t _%$args249036%_)))
  (define gx#export-expander-e
    (##fast-call __make-class-slot-accessor gx#export-expander::t 'e))
  (define gx#export-expander-context
    (##fast-call __make-class-slot-accessor gx#export-expander::t 'context))
  (define gx#export-expander-phi
    (##fast-call __make-class-slot-accessor gx#export-expander::t 'phi))
  (define gx#export-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#export-expander::t 'e))
  (define gx#export-expander-context-set!
    (##fast-call __make-class-slot-mutator gx#export-expander::t 'context))
  (define gx#export-expander-phi-set!
    (##fast-call __make-class-slot-mutator gx#export-expander::t 'phi))
  (define gx#&export-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-expander::t
     'e))
  (define gx#&export-expander-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-expander::t
     'context))
  (define gx#&export-expander-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#export-expander::t
     'phi))
  (define gx#&export-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#export-expander::t 'e))
  (define gx#&export-expander-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#export-expander::t
     'context))
  (define gx#&export-expander-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#export-expander::t
     'phi))
  (define gx#import-export-expander::t
    (##fast-call
     make-class-type
     'gx#import-export-expander::t
     'import-export-expander
     (list gx#import-expander::t gx#export-expander::t)
     '()
     '()
     ':init!))
  (define gx#import-export-expander?
    (##fast-call __make-class-predicate gx#import-export-expander::t))
  (define gx#make-import-export-expander
    (lambda _%$args249033%_
      (##apply make-instance gx#import-export-expander::t _%$args249033%_)))
  (define gx#import-export-expander-e
    (##fast-call __make-class-slot-accessor gx#import-export-expander::t 'e))
  (define gx#import-export-expander-context
    (##fast-call
     __make-class-slot-accessor
     gx#import-export-expander::t
     'context))
  (define gx#import-export-expander-phi
    (##fast-call __make-class-slot-accessor gx#import-export-expander::t 'phi))
  (define gx#import-export-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#import-export-expander::t 'e))
  (define gx#import-export-expander-context-set!
    (##fast-call
     __make-class-slot-mutator
     gx#import-export-expander::t
     'context))
  (define gx#import-export-expander-phi-set!
    (##fast-call __make-class-slot-mutator gx#import-export-expander::t 'phi))
  (define gx#&import-export-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-export-expander::t
     'e))
  (define gx#&import-export-expander-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-export-expander::t
     'context))
  (define gx#&import-export-expander-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-export-expander::t
     'phi))
  (define gx#&import-export-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-export-expander::t
     'e))
  (define gx#&import-export-expander-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-export-expander::t
     'context))
  (define gx#&import-export-expander-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-export-expander::t
     'phi))
  (define gx#current-import-expander-phi (make-parameter '#f))
  (define gx#current-export-expander-phi (make-parameter '#f))
  (define gx#current-module-reader-path (make-parameter '#f))
  (define gx#current-module-reader-args (make-parameter '#f))
  (define gx#source-file-settings '(char-encoding: UTF-8 eol-encoding: lf))
  (define gx#call-with-input-source-file
    (lambda (_%path249030%_ _%fun249031%_)
      (call-with-input-file
       (cons 'path: (cons _%path249030%_ gx#source-file-settings))
       _%fun249031%_)))
  (define gx#module-context:::init!
    (lambda (_%self249003%_
             _%id249004%_
             _%super249005%_
             _%ns249006%_
             _%path249007%_)
      (let ((_%self249017%_ _%self249003%_))
        (##unchecked-structure-set! _%self249017%_ _%id249004%_ '1 '#f '#f)
        (##unchecked-structure-set!
         _%self249017%_
         (##fast-call make-symbolic-table__% '#f '0)
         '2
         '#f
         '#f)
        (##unchecked-structure-set! _%self249017%_ _%super249005%_ '3 '#f '#f)
        (##unchecked-structure-set! _%self249017%_ '#f '4 '#f '#f)
        (##unchecked-structure-set! _%self249017%_ '#f '5 '#f '#f)
        (##unchecked-structure-set! _%self249017%_ _%ns249006%_ '6 '#f '#f)
        (##unchecked-structure-set! _%self249017%_ _%path249007%_ '7 '#f '#f)
        (##unchecked-structure-set! _%self249017%_ '() '8 '#f '#f)
        (##unchecked-structure-set! _%self249017%_ '() '9 '#f '#f)
        (##unchecked-structure-set! _%self249017%_ '#f '10 '#f '#f)
        (##unchecked-structure-set! _%self249017%_ '#f '11 '#f '#f)
        (##unchecked-structure-set! _%self249017%_ '() '12 '#f '#f))))
  (##fast-call
   bind-method!__%
   gx#module-context::t
   ':init!
   gx#module-context:::init!
   '#f)
  (define gx#prelude-context:::init!__%
    (lambda (_%self248827%_ _%ctx248828%_ _%root248829%_)
      (let* ((_%self248839%_ _%self248827%_)
             (_%super248857%_
              (let ((_%$e248851%_ _%root248829%_))
                (if _%$e248851%_
                    _%$e248851%_
                    (let ((_%$e248854%_ (##fast-call gx#core-context-root__0)))
                      (if _%$e248854%_
                          _%$e248854%_
                          (let ((__obj249099
                                 (##structure gx#root-context::t '#f '#f)))
                            (let ((__constructor249100
                                   (let ((__initializer249101
                                          (##unchecked-structure-ref
                                           gx#root-context::t
                                           '14
                                           '#f
                                           '#f)))
                                     (if __initializer249101
                                         __initializer249101
                                         (##fast-call
                                          __resolve-class-initializer
                                          gx#root-context::t
                                          __obj249099)))))
                              (if __constructor249100
                                  (__constructor249100 __obj249099)
                                  (error '"missing constructor method implementation"
                                         'class:
                                         gx#root-context::t
                                         'method:
                                         ':init!)))
                            __obj249099)))))))
        (##unchecked-structure-set! _%self248839%_ _%super248857%_ '3 '#f '#f)
        (##unchecked-structure-set! _%self248839%_ '#f '4 '#f '#f)
        (##unchecked-structure-set! _%self248839%_ '#f '5 '#f '#f)
        (if _%ctx248828%_
            (let ((_%id248860%_
                   (##structure-ref
                    _%ctx248828%_
                    '1
                    gx#expander-context::t
                    '#f))
                  (_%path248861%_
                   (##structure-ref _%ctx248828%_ '7 gx#module-context::t '#f))
                  (_%in248862%_
                   (map gx#core-module-export->import
                        (##structure-ref
                         _%ctx248828%_
                         '9
                         gx#module-context::t
                         '#f)))
                  (_%e248863%_
                   (##fast-call
                    make-atomic-promise
                    (lambda () (gx#eval-module _%ctx248828%_)))))
              (##unchecked-structure-set!
               _%self248839%_
               _%id248860%_
               '1
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self248839%_
               (##fast-call make-symbolic-table__% (##length _%in248862%_) '0)
               '2
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self248839%_
               _%path248861%_
               '6
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self248839%_
               _%in248862%_
               '7
               '#f
               '#f)
              (##unchecked-structure-set!
               _%self248839%_
               _%e248863%_
               '8
               '#f
               '#f)
              (for-each
               (lambda (_%$%g248864248866%_)
                 (gx#core-bind-weak-import!__%
                  _%$%g248864248866%_
                  _%self248839%_))
               _%in248862%_))
            (begin
              (##unchecked-structure-set! _%self248839%_ '#f '1 '#f '#f)
              (##unchecked-structure-set!
               _%self248839%_
               (##fast-call make-symbolic-table__% '#f '0)
               '2
               '#f
               '#f)
              (##unchecked-structure-set! _%self248839%_ '#f '6 '#f '#f)
              (##unchecked-structure-set! _%self248839%_ '() '7 '#f '#f)
              (##unchecked-structure-set! _%self248839%_ '#f '8 '#f '#f))))))
  (define gx#prelude-context:::init!__0
    (lambda (_%self248872%_ _%ctx248873%_)
      (let ((_%root248875%_ '#f))
        (gx#prelude-context:::init!__%
         _%self248872%_
         _%ctx248873%_
         _%root248875%_))))
  (define gx#prelude-context:::init!
    (lambda (_g249107_ _g249108_ #!optional (_g249109_ '#!missing-argument))
      (cond ((##eq? _g249109_ '#!missing-argument)
             (gx#prelude-context:::init!__0 _g249107_ _g249108_))
            (else
             (gx#prelude-context:::init!__% _g249107_ _g249108_ _g249109_)))))
  (##fast-call
   bind-method!__%
   gx#prelude-context::t
   ':init!
   gx#prelude-context:::init!
   '#f)
  (define gx#__import-export-expander-init!
    (lambda (_%self248682%_ _%e248683%_)
      (let ((_%self248692%_ _%self248682%_))
        (##unchecked-structure-set! _%self248692%_ _%e248683%_ '1 '#f '#f)
        (##unchecked-structure-set!
         _%self248692%_
         (gx#current-expander-context)
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         _%self248692%_
         (fx- (gx#current-expander-phi) '1)
         '3
         '#f
         '#f))))
  (define gx#import-export-expander-init!
    (lambda (_%self248660%_ _%e248661%_)
      (let ((_%self248670%_ _%self248660%_))
        (gx#__import-export-expander-init! _%self248670%_ _%e248661%_))))
  (define gx#import-expander:::init! gx#import-export-expander-init!)
  (##fast-call
   bind-method!__%
   gx#import-expander::t
   ':init!
   gx#import-expander:::init!
   '#f)
  (define gx#export-expander:::init! gx#import-export-expander-init!)
  (##fast-call
   bind-method!__%
   gx#export-expander::t
   ':init!
   gx#export-expander:::init!
   '#f)
  (define gx#import-export-expander:::init! gx#import-export-expander-init!)
  (##fast-call
   bind-method!__%
   gx#import-export-expander::t
   ':init!
   gx#import-export-expander:::init!
   '#f)
  (define gx#import-expander::apply-import-expander
    (lambda (_%$%g248286248289%_ _%$%g248287248291%_)
      (##fast-call
       gx#core-apply-user-expander__%
       _%$%g248286248289%_
       _%$%g248287248291%_
       'apply-import-expander)))
  (##fast-call
   bind-method!__%
   gx#import-expander::t
   'apply-import-expander
   gx#import-expander::apply-import-expander
   '#f)
  (define gx#export-expander::apply-export-expander
    (lambda (_%$%g248157248160%_ _%$%g248158248162%_)
      (##fast-call
       gx#core-apply-user-expander__%
       _%$%g248157248160%_
       _%$%g248158248162%_
       'apply-export-expander)))
  (##fast-call
   bind-method!__%
   gx#export-expander::t
   'apply-export-expander
   gx#export-expander::apply-export-expander
   '#f)
  (define gx#module-source-path
    (lambda (_%ctx248028%_)
      (let* ((_%path248030%_
              (##structure-ref _%ctx248028%_ '7 gx#module-context::t '#f))
             (_%path248032%_
              (if (pair? _%path248030%_)
                  (##last _%path248030%_)
                  _%path248030%_)))
        (if (string? _%path248032%_) _%path248032%_ '#f))))
  (define gx#import-module__%
    (lambda (_%path248004%_ _%reload?248005%_ _%eval?248006%_)
      (let ((_%ctx248008%_
             ((gx#current-expander-module-import)
              _%path248004%_
              _%reload?248005%_)))
        (if (and _%ctx248008%_ _%eval?248006%_)
            (gx#eval-module _%ctx248008%_)
            '#!void)
        _%ctx248008%_)))
  (define gx#import-module__0
    (lambda (_%path248013%_)
      (let* ((_%reload?248015%_ '#f) (_%eval?248017%_ '#f))
        (gx#import-module__%
         _%path248013%_
         _%reload?248015%_
         _%eval?248017%_))))
  (define gx#import-module__1
    (lambda (_%path248019%_ _%reload?248020%_)
      (let ((_%eval?248022%_ '#f))
        (gx#import-module__%
         _%path248019%_
         _%reload?248020%_
         _%eval?248022%_))))
  (define gx#import-module
    (lambda (_g249110_
             #!optional
             (_g249111_ '#!missing-argument)
             (_g249112_ '#!missing-argument))
      (cond ((##eq? _g249111_ '#!missing-argument)
             (gx#import-module__0 _g249110_))
            ((##eq? _g249112_ '#!missing-argument)
             (gx#import-module__1 _g249110_ _g249111_))
            (else (gx#import-module__% _g249110_ _g249111_ _g249112_)))))
  (define gx#eval-module
    (lambda (_%mod248001%_) ((gx#current-expander-module-eval) _%mod248001%_)))
  (define gx#core-eval-module
    (lambda (_%obj247980%_)
      (letrec ((_%force-e247982%_
                (lambda (_%getf247996%_ _%e247997%_)
                  (##fast-call
                   call-with-parameters__1
                   (lambda ()
                     (##fast-call
                      call-with-parameters__1
                      (lambda () (force (_%getf247996%_ _%e247997%_)))
                      gx#current-expander-phi
                      '0))
                   gx#current-expander-context
                   _%e247997%_))))
        (let _%recur247984%_ ((_%e247986%_ _%obj247980%_))
          (if (##structure-instance-of? _%e247986%_ 'gx#module-context::t)
              (let ()
                (let ((_%$e247989%_ (gx#core-context-prelude__% _%e247986%_)))
                  (if _%$e247989%_ (_%recur247984%_ _%$e247989%_) '#!void))
                (_%force-e247982%_ gx#module-context-e _%e247986%_))
              (if (##structure-instance-of? _%e247986%_ 'gx#prelude-context::t)
                  (_%force-e247982%_ gx#prelude-context-e _%e247986%_)
                  (if (##fast-call gx#stx-string? _%e247986%_)
                      (_%recur247984%_
                       (gx#import-module__0
                        (gx#core-resolve-module-path__0 _%e247986%_)))
                      (if (gx#core-library-module-path? _%e247986%_)
                          (_%recur247984%_
                           (gx#import-module__0
                            (gx#core-resolve-library-module-path__0
                             _%e247986%_)))
                          (error '"cannot eval module" _%obj247980%_)))))))))
  (define gx#core-context-prelude__%
    (lambda (_%ctx247960%_)
      (let _%lp247962%_ ((_%e247964%_ _%ctx247960%_))
        (if (or (##structure-instance-of? _%e247964%_ 'gx#module-context::t)
                (##structure-instance-of? _%e247964%_ 'gx#local-context::t))
            (_%lp247962%_ (##unchecked-structure-ref _%e247964%_ '3 '#f '#f))
            (if (##structure-instance-of? _%e247964%_ 'gx#prelude-context::t)
                _%e247964%_
                '#f)))))
  (define gx#core-context-prelude__0
    (lambda ()
      (let ((_%ctx247976%_ (gx#current-expander-context)))
        (gx#core-context-prelude__% _%ctx247976%_))))
  (define gx#core-context-prelude
    (lambda (#!optional (_g249113_ '#!missing-argument))
      (cond ((##eq? _g249113_ '#!missing-argument)
             (gx#core-context-prelude__0))
            (else (gx#core-context-prelude__% _g249113_)))))
  (define gx#fold-runtime-imports
    (lambda (_%proc247839%_ _%init247840%_ _%ctx247841%_)
      (letrec ((_%import-set-template247843%_
                (lambda (_%in247904%_ _%phi247905%_)
                  (let ((_%iphi247907%_
                         (fx+ _%phi247905%_
                              (##direct-structure-ref
                               _%in247904%_
                               '2
                               gx#import-set::t
                               '#f)))
                        (_%imports247908%_
                         (##structure-ref
                          (##direct-structure-ref
                           _%in247904%_
                           '1
                           gx#import-set::t
                           '#f)
                          '8
                          gx#module-context::t
                          '#f)))
                    (let _%lp247910%_ ((_%rest247912%_ _%imports247908%_)
                                       (_%r247913%_ '()))
                      (let* ((_%$%rest247914247922%_ _%rest247912%_)
                             (_%$%else247916247930%_ (lambda () _%r247913%_))
                             (_%$%K247918247947%_
                              (lambda (_%rest247933%_ _%in247934%_)
                                (if (##structure-instance-of?
                                     _%in247934%_
                                     'gx#module-context::t)
                                    (if (##fxzero? _%iphi247907%_)
                                        (_%lp247910%_
                                         _%rest247933%_
                                         (cons _%in247934%_ _%r247913%_))
                                        (_%lp247910%_
                                         _%rest247933%_
                                         _%r247913%_))
                                    (if (##structure-direct-instance-of?
                                         _%in247934%_
                                         'gx#module-import::t)
                                        (let ((_%iphi247938%_
                                               (fx+ _%phi247905%_
                                                    (##unchecked-structure-ref
                                                     _%in247934%_
                                                     '3
                                                     '#f
                                                     '#f))))
                                          (if (##fxzero? _%iphi247938%_)
                                              (_%lp247910%_
                                               _%rest247933%_
                                               (cons (##direct-structure-ref
                                                      (##unchecked-structure-ref
                                                       _%in247934%_
                                                       '1
                                                       '#f
                                                       '#f)
                                                      '1
                                                      gx#module-export::t
                                                      '#f)
                                                     _%r247913%_))
                                              (_%lp247910%_
                                               _%rest247933%_
                                               _%r247913%_)))
                                        (if (##structure-direct-instance-of?
                                             _%in247934%_
                                             'gx#import-set::t)
                                            (let ((_%xphi247941%_
                                                   (fx+ _%iphi247907%_
                                                        (##unchecked-structure-ref
                                                         _%in247934%_
                                                         '2
                                                         '#f
                                                         '#f))))
                                              (if (##fxzero? _%xphi247941%_)
                                                  (_%lp247910%_
                                                   _%rest247933%_
                                                   (cons (##unchecked-structure-ref
                                                          _%in247934%_
                                                          '1
                                                          '#f
                                                          '#f)
                                                         _%r247913%_))
                                                  (if (##fxpositive?
                                                       _%xphi247941%_)
                                                      (_%lp247910%_
                                                       _%rest247933%_
                                                       (##fast-call
                                                        foldl__0
                                                        cons
                                                        _%r247913%_
                                                        (_%import-set-template247843%_
                                                         _%in247934%_
                                                         _%iphi247907%_)))
                                                      (_%lp247910%_
                                                       _%rest247933%_
                                                       _%r247913%_))))
                                            (_%lp247910%_
                                             _%rest247933%_
                                             _%r247913%_)))))))
                        (if (pair? _%$%rest247914247922%_)
                            (let ((_%$%hd247919247950%_
                                   (##car _%$%rest247914247922%_))
                                  (_%$%tl247920247952%_
                                   (##cdr _%$%rest247914247922%_)))
                              (let* ((_%in247955%_ _%$%hd247919247950%_)
                                     (_%rest247957%_ _%$%tl247920247952%_))
                                (_%$%K247918247947%_
                                 _%rest247957%_
                                 _%in247955%_)))
                            (_%$%else247916247930%_))))))))
        (let _%loop247845%_ ((_%rest247847%_
                              (if (##structure-instance-of?
                                   _%ctx247841%_
                                   'gx#prelude-context::t)
                                  (##unchecked-structure-ref
                                   _%ctx247841%_
                                   '7
                                   '#f
                                   '#f)
                                  (let* ((_%imports247894%_
                                          (##structure-ref
                                           _%ctx247841%_
                                           '8
                                           gx#module-context::t
                                           '#f))
                                         (_%$e247896%_
                                          (gx#core-context-prelude__%
                                           _%ctx247841%_)))
                                    (if _%$e247896%_
                                        (cons _%$e247896%_ _%imports247894%_)
                                        _%imports247894%_))))
                             (_%r247848%_ _%init247840%_))
          (let* ((_%$%rest247849247857%_ _%rest247847%_)
                 (_%$%else247851247865%_ (lambda () _%r247848%_))
                 (_%$%K247853247882%_
                  (lambda (_%rest247868%_ _%hd247869%_)
                    (if (or (##structure-instance-of?
                             _%hd247869%_
                             'gx#module-context::t)
                            (##structure-instance-of?
                             _%hd247869%_
                             'gx#prelude-context::t))
                        (_%loop247845%_
                         _%rest247868%_
                         (_%proc247839%_ _%hd247869%_ _%r247848%_))
                        (if (##structure-direct-instance-of?
                             _%hd247869%_
                             'gx#module-import::t)
                            (if (fxzero? (##unchecked-structure-ref
                                          _%hd247869%_
                                          '3
                                          '#f
                                          '#f))
                                (_%loop247845%_
                                 (cons (##unchecked-structure-ref
                                        _%hd247869%_
                                        '1
                                        '#f
                                        '#f)
                                       _%rest247868%_)
                                 _%r247848%_)
                                (_%loop247845%_ _%rest247868%_ _%r247848%_))
                            (if (##structure-direct-instance-of?
                                 _%hd247869%_
                                 'gx#module-export::t)
                                (_%loop247845%_
                                 (cons (##unchecked-structure-ref
                                        _%hd247869%_
                                        '1
                                        '#f
                                        '#f)
                                       _%rest247868%_)
                                 _%r247848%_)
                                (if (##structure-direct-instance-of?
                                     _%hd247869%_
                                     'gx#import-set::t)
                                    (if (fxzero? (##unchecked-structure-ref
                                                  _%hd247869%_
                                                  '2
                                                  '#f
                                                  '#f))
                                        (_%loop247845%_
                                         (cons (##unchecked-structure-ref
                                                _%hd247869%_
                                                '1
                                                '#f
                                                '#f)
                                               _%rest247868%_)
                                         _%r247848%_)
                                        (if (fxpositive?
                                             (##unchecked-structure-ref
                                              _%hd247869%_
                                              '2
                                              '#f
                                              '#f))
                                            (_%loop247845%_
                                             (##fast-call
                                              foldl__0
                                              cons
                                              _%rest247868%_
                                              (_%import-set-template247843%_
                                               _%hd247869%_
                                               '0))
                                             _%r247848%_)
                                            (_%loop247845%_
                                             _%rest247868%_
                                             _%r247848%_)))
                                    (error '"Unexpected module import"
                                           _%hd247869%_))))))))
            (if (pair? _%$%rest247849247857%_)
                (let ((_%$%hd247854247885%_ (##car _%$%rest247849247857%_))
                      (_%$%tl247855247887%_ (##cdr _%$%rest247849247857%_)))
                  (let* ((_%hd247890%_ _%$%hd247854247885%_)
                         (_%rest247892%_ _%$%tl247855247887%_))
                    (_%$%K247853247882%_ _%rest247892%_ _%hd247890%_)))
                (_%$%else247851247865%_)))))))
  (define gx#core-runtime-module-deps
    (lambda (_%ctx247825%_)
      (letrec* ((_%seen247827%_ (make-hash-table-eq))
                (_%visit247830%_
                 (lambda (_%dep247832%_ _%deps247833%_)
                   (let ((_%id247835%_
                          (##structure-ref
                           _%dep247832%_
                           '1
                           gx#expander-context::t
                           '#f)))
                     (if (##fast-call hash-get _%seen247827%_ _%id247835%_)
                         _%deps247833%_
                         (let ((_%deps247837%_
                                (gx#fold-runtime-imports
                                 _%visit247830%_
                                 _%deps247833%_
                                 _%dep247832%_)))
                           (if (and (##structure-instance-of?
                                     _%dep247832%_
                                     'gx#prelude-context::t)
                                    (##fast-call
                                     hash-get
                                     _%seen247827%_
                                     _%id247835%_))
                               _%deps247837%_
                               (begin
                                 (##fast-call
                                  hash-put!
                                  _%seen247827%_
                                  _%id247835%_
                                  _%dep247832%_)
                                 (cons _%dep247832%_ _%deps247837%_)))))))))
        (reverse (filter gx#expander-context-id
                         (gx#fold-runtime-imports
                          _%visit247830%_
                          '()
                          _%ctx247825%_))))))
  (define gx#runtime-dependency-index
    (lambda (_%ctx247799%_)
      (letrec* ((_%distances247801%_ (make-hash-table-eq))
                (_%roots247804%_
                 (lambda (_%ctx247821%_)
                   (##fast-call hash-put! _%distances247801%_ _%ctx247821%_ '0)
                   (let ((_%parent247823%_
                          (##structure-ref
                           _%ctx247821%_
                           '3
                           gx#phi-context::t
                           '#f)))
                     (if (##structure-instance-of?
                          _%parent247823%_
                          'gx#module-context::t)
                         (cons _%ctx247821%_
                               (_%roots247804%_ _%parent247823%_))
                         (cons _%ctx247821%_ '()))))))
        (let _%loop247806%_ ((_%level247808%_ (_%roots247804%_ _%ctx247799%_))
                             (_%depth247809%_ '1))
          (letrec ((_%enqueue247811%_
                    (lambda (_%dep247818%_ _%next247819%_)
                      (if (##fast-call
                           hash-get
                           _%distances247801%_
                           _%dep247818%_)
                          _%next247819%_
                          (begin
                            (##fast-call
                             hash-put!
                             _%distances247801%_
                             _%dep247818%_
                             _%depth247809%_)
                            (cons _%dep247818%_ _%next247819%_))))))
            (let ((_%next247816%_
                   (##fast-call
                    foldl__0
                    (lambda (_%ctx247813%_ _%next247814%_)
                      (gx#fold-runtime-imports
                       _%enqueue247811%_
                       _%next247814%_
                       _%ctx247813%_))
                    '()
                    _%level247808%_)))
              (if (null? _%next247816%_)
                  _%distances247801%_
                  (_%loop247806%_
                   _%next247816%_
                   (fx+ _%depth247809%_ '1)))))))))
  (define gx#last-runtime-deps (make-parameter '#f))
  (define gx#core-runtime-module-distance
    (lambda (_%ctx247787%_ _%provider247788%_)
      (let* ((_%imports247790%_
              (##structure-ref _%ctx247787%_ '8 gx#module-context::t '#f))
             (_%last247792%_ (gx#last-runtime-deps))
             (_%deps247796%_
              (if (and _%last247792%_
                       (eq? _%ctx247787%_ (car _%last247792%_))
                       (eq? _%imports247790%_ (cadr _%last247792%_)))
                  (cddr _%last247792%_)
                  (let ((_%ht247794%_
                         (if (gx#core-context-prelude__% _%ctx247787%_)
                             (gx#runtime-dependency-index _%ctx247787%_)
                             '#f)))
                    (gx#last-runtime-deps
                     (cons _%ctx247787%_
                           (cons _%imports247790%_ _%ht247794%_)))
                    _%ht247794%_))))
        (if _%deps247796%_
            (##fast-call hash-get _%deps247796%_ _%provider247788%_)
            '1))))
  (define gx#core-runtime-module-dependency?
    (lambda (_%ctx247784%_ _%provider247785%_)
      (if (gx#core-runtime-module-distance _%ctx247784%_ _%provider247785%_)
          '#t
          '#f)))
  (define gx#core-module->prelude-context
    (lambda (_%ctx247772%_)
      (let ((_%$e247774%_
             (##fast-call hash-get gx#__module-registry _%ctx247772%_)))
        (if _%$e247774%_
            _%$e247774%_
            (let ((_%pre247778%_
                   (let ((__obj249102
                          (##structure
                           gx#prelude-context::t
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f
                           '#f)))
                     (gx#prelude-context:::init!__0 __obj249102 _%ctx247772%_)
                     __obj249102)))
              (##fast-call
               hash-put!
               gx#__module-registry
               _%ctx247772%_
               _%pre247778%_)
              _%pre247778%_)))))
  (define gx#core-import-module__%
    (lambda (_%rpath247613%_ _%reload?247614%_)
      (letrec ((_%import-source247616%_
                (lambda (_%path247704%_)
                  (if (member _%path247704%_ (gx#current-expander-path))
                      (gx#raise-syntax-error
                       '#f
                       '"Cyclic expansion"
                       (append (member _%path247704%_
                                       (reverse (gx#current-expander-path)))
                               (cons _%path247704%_ '())))
                      '#!void)
                  (##fast-call
                   call-with-parameters__1
                   (lambda ()
                     (##fast-call
                      call-with-parameters__1
                      (lambda ()
                        (##fast-call
                         call-with-parameters__1
                         (lambda ()
                           (##fast-call
                            call-with-parameters__1
                            (lambda ()
                              (##fast-call
                               call-with-parameters__1
                               (lambda ()
                                 (##fast-call
                                  call-with-parameters__1
                                  (lambda ()
                                    (let ((_g249114_
                                           (gx#core-read-module
                                            _%path247704%_)))
                                      (begin
                                        (let ((_g249115_
                                               (if (##values? _g249114_)
                                                   (##values-length _g249114_)
                                                   1)))
                                          (if (not (##fx= _g249115_ 4))
                                              (error "Context expects 4 values"
                                                     _g249115_)))
                                        (let ((_%pre247712%_
                                               (##values-ref _g249114_ 0))
                                              (_%id247713%_
                                               (##values-ref _g249114_ 1))
                                              (_%ns247714%_
                                               (##values-ref _g249114_ 2))
                                              (_%body247715%_
                                               (##values-ref _g249114_ 3)))
                                          (let* ((_%prelude247725%_
                                                  (if (##structure-instance-of?
                                                       _%pre247712%_
                                                       'gx#prelude-context::t)
                                                      _%pre247712%_
                                                      (if (##structure-instance-of?
                                                           _%pre247712%_
                                                           'gx#module-context::t)
                                                          (gx#core-module->prelude-context
                                                           _%pre247712%_)
                                                          (if (string? _%pre247712%_)
                                                              (gx#core-module->prelude-context
                                                               (gx#core-import-module__0
                                                                _%pre247712%_))
                                                              (if _%pre247712%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (error '"cannot import module; unknown prelude"
                                 _%rpath247613%_
                                 _%pre247712%_)
                          (let ((_%$e247721%_
                                 (gx#current-expander-module-prelude)))
                            (if _%$e247721%_
                                _%$e247721%_
                                (let ((__obj249103
                                       (##structure
                                        gx#prelude-context::t
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f
                                        '#f)))
                                  (gx#prelude-context:::init!__0
                                   __obj249103
                                   '#f)
                                  __obj249103))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%body247739%_
                                                  (if (and (string? _%pre247712%_)
                                                           (not (equal? (path-extension
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%path247704%_)
                                '".ssi")))
              (let ((_%$e247727%_
                     (gx#core-prelude-readtable _%prelude247725%_)))
                (if _%$e247727%_
                    (let ((_%rt247730%_ _%$e247727%_))
                      (##fast-call
                       call-with-parameters__1
                       (lambda ()
                         (let ((_g249116_
                                (gx#core-read-module/sexp _%path247704%_)))
                           (begin
                             #!void
                             (let ((_%pre247733%_ (##values-ref _g249116_ 0))
                                   (_%id247734%_ (##values-ref _g249116_ 1))
                                   (_%ns247735%_ (##values-ref _g249116_ 2))
                                   (_%forms247736%_
                                    (##values-ref _g249116_ 3)))
                               _%forms247736%_))))
                       current-readtable
                       _%rt247730%_))
                    _%body247715%_))
              _%body247715%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%ctx247741%_
                                                  (let ((__obj249104
                                                         (##structure
                                                          gx#module-context::t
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
                                                    (gx#module-context:::init!
                                                     __obj249104
                                                     _%id247713%_
                                                     _%prelude247725%_
                                                     _%ns247714%_
                                                     _%path247704%_)
                                                    __obj249104))
                                                 (_%body247756%_
                                                  (gx#core-expand-module-begin
                                                   _%body247739%_
                                                   _%ctx247741%_))
                                                 (_%body247758%_
                                                  (##fast-call
                                                   gx#core-quote-syntax__%
                                                   (##fast-call
                                                    gx#core-cons
                                                    '%#begin
                                                    _%body247756%_)
                                                   _%path247704%_
                                                   _%ctx247741%_
                                                   '())))
                                            (##unchecked-structure-set!
                                             _%ctx247741%_
                                             (##fast-call
                                              make-atomic-promise
                                              (lambda ()
                                                (##fast-call
                                                 gx#eval-syntax*
                                                 _%body247758%_)))
                                             '10
                                             '#f
                                             '#f)
                                            (##unchecked-structure-set!
                                             _%ctx247741%_
                                             _%body247758%_
                                             '11
                                             '#f
                                             '#f)
                                            (##fast-call
                                             hash-put!
                                             gx#__module-registry
                                             _%path247704%_
                                             _%ctx247741%_)
                                            (##fast-call
                                             hash-put!
                                             gx#__module-registry
                                             _%id247713%_
                                             _%ctx247741%_)
                                            _%ctx247741%_)))))
                                  gx#current-export-expander-phi
                                  '#f))
                               gx#current-import-expander-phi
                               '#f))
                            gx#current-expander-path
                            (cons _%path247704%_ (gx#current-expander-path))))
                         gx#current-expander-phi
                         '0))
                      gx#current-expander-marks
                      '()))
                   gx#current-expander-context
                   (##fast-call gx#core-context-root__0))))
               (_%import-submodule247617%_
                (lambda (_%rpath247633%_)
                  (let* ((_%$%rpath247634247641%_ _%rpath247633%_)
                         (_%$%E247636247644%_
                          (lambda ()
                            (error '"No clause matching"
                                   _%$%rpath247634247641%_
                                   '([origin . refs]))
                            '#!void))
                         (_%$%K247637247692%_
                          (lambda (_%refs247647%_ _%origin247648%_)
                            (let ((_%ctx247650%_
                                   (if _%origin247648%_
                                       (gx#core-import-module__%
                                        _%origin247648%_
                                        _%reload?247614%_)
                                       (gx#current-expander-context))))
                              (let _%lp247652%_ ((_%rest247654%_
                                                  _%refs247647%_)
                                                 (_%ctx247655%_ _%ctx247650%_))
                                (let* ((_%$%rest247656247664%_ _%rest247654%_)
                                       (_%$%else247658247672%_
                                        (lambda () _%ctx247655%_))
                                       (_%$%K247660247680%_
                                        (lambda (_%rest247675%_ _%id247676%_)
                                          (let ((_%bind247678%_
                                                 (##fast-call
                                                  gx#resolve-identifier__%
                                                  _%id247676%_
                                                  '0
                                                  _%ctx247655%_)))
                                            (if (and (##structure-direct-instance-of?
                                                      _%bind247678%_
                                                      'gx#syntax-binding::t)
                                                     (##structure-instance-of?
                                                      (##unchecked-structure-ref
                                                       _%bind247678%_
                                                       '5
                                                       '#f
                                                       '#f)
                                                      'gx#module-context::t))
                                                (_%lp247652%_
                                                 _%rest247675%_
                                                 (##unchecked-structure-ref
                                                  _%bind247678%_
                                                  '5
                                                  '#f
                                                  '#f))
                                                (error '"cannot import submodule; not bound as a module"
                                                       _%rpath247633%_
                                                       _%id247676%_
                                                       _%bind247678%_))))))
                                  (if (pair? _%$%rest247656247664%_)
                                      (let ((_%$%hd247661247683%_
                                             (##car _%$%rest247656247664%_))
                                            (_%$%tl247662247685%_
                                             (##cdr _%$%rest247656247664%_)))
                                        (let* ((_%id247688%_
                                                _%$%hd247661247683%_)
                                               (_%rest247690%_
                                                _%$%tl247662247685%_))
                                          (_%$%K247660247680%_
                                           _%rest247690%_
                                           _%id247688%_)))
                                      (_%$%else247658247672%_))))))))
                    (if (pair? _%$%rpath247634247641%_)
                        (let ((_%$%hd247638247695%_
                               (##car _%$%rpath247634247641%_))
                              (_%$%tl247639247697%_
                               (##cdr _%$%rpath247634247641%_)))
                          (let* ((_%origin247700%_ _%$%hd247638247695%_)
                                 (_%refs247702%_ _%$%tl247639247697%_))
                            (_%$%K247637247692%_
                             _%refs247702%_
                             _%origin247700%_)))
                        (_%$%E247636247644%_))))))
        (let ((_%$e247619%_
               (if _%reload?247614%_
                   '#f
                   (##fast-call
                    hash-get
                    gx#__module-registry
                    _%rpath247613%_))))
          (if _%$e247619%_
              _%$e247619%_
              (if (list? _%rpath247613%_)
                  (_%import-submodule247617%_ _%rpath247613%_)
                  (if (gx#core-library-module-path? _%rpath247613%_)
                      (let ((_%ctx247624%_
                             (gx#core-import-module__%
                              (gx#core-resolve-library-module-path__0
                               _%rpath247613%_)
                              _%reload?247614%_)))
                        (##fast-call
                         hash-put!
                         gx#__module-registry
                         _%rpath247613%_
                         _%ctx247624%_)
                        _%ctx247624%_)
                      (let* ((_%npath247627%_ (path-normalize _%rpath247613%_))
                             (_%$e247629%_
                              (if _%reload?247614%_
                                  '#f
                                  (##fast-call
                                   hash-get
                                   gx#__module-registry
                                   _%npath247627%_))))
                        (if _%$e247629%_
                            _%$e247629%_
                            (_%import-source247616%_ _%npath247627%_))))))))))
  (define gx#core-import-module__0
    (lambda (_%rpath247765%_)
      (let ((_%reload?247767%_ '#f))
        (gx#core-import-module__% _%rpath247765%_ _%reload?247767%_))))
  (define gx#core-import-module
    (lambda (_g249117_ #!optional (_g249118_ '#!missing-argument))
      (cond ((##eq? _g249118_ '#!missing-argument)
             (gx#core-import-module__0 _g249117_))
            (else (gx#core-import-module__% _g249117_ _g249118_)))))
  (define gx#core-prelude-readtable
    (lambda (_%prelude247603%_)
      (let ((_%$%binding247604247606%_
             (##fast-call
              gx#resolve-identifier__%
              'lang-readtable
              '1
              _%prelude247603%_)))
        (if _%$%binding247604247606%_
            (let* ((_%binding247608%_ _%$%binding247604247606%_)
                   (_%make-rt247610%_
                    (##fast-call
                     gx#eval-syntax__0
                     (##structure-ref
                      _%binding247608%_
                      '1
                      gx#binding::t
                      '#f))))
              (if (procedure? _%make-rt247610%_)
                  '#!void
                  (error '"expected procedure" _%make-rt247610%_))
              (_%make-rt247610%_))
            '#f))))
  (define gx#core-read-module
    (lambda (_%path247586%_)
      (##fast-call
       with-catch
       (lambda (_%exn247588%_)
         (if (##fast-call datum-parsing-exception? _%exn247588%_)
             (let ((_%pos247590%_
                    (##fast-call
                     datum-parsing-exception-filepos
                     _%exn247588%_)))
               (if (= _%pos247590%_ '0)
                   (gx#core-read-module/lang _%path247586%_)
                   (gx#raise-syntax-error
                    'read-module
                    '"error reading module"
                    _%path247586%_
                    (##fast-call
                     call-with-parameters__1
                     (lambda ()
                       (call-with-output-string
                        '""
                        (lambda (_%$%g247592247594%_)
                          (##fast-call
                           display-exception__%
                           _%exn247588%_
                           _%$%g247592247594%_))))
                     dump-stack-trace?
                     '#f)
                    (cons 'line:
                          (cons (##filepos-line _%pos247590%_)
                                (cons 'col:
                                      (cons (##filepos-col _%pos247590%_)
                                            '())))))))
             (gx#raise-syntax-error
              'read-module
              '"error reading module"
              _%path247586%_
              (##fast-call
               call-with-parameters__1
               (lambda ()
                 (call-with-output-string
                  '""
                  (lambda (_%$%g247597247599%_)
                    (##fast-call
                     display-exception__%
                     _%exn247588%_
                     _%$%g247597247599%_))))
               dump-stack-trace?
               '#f))))
       (lambda () (gx#core-read-module/sexp _%path247586%_)))))
  (define gx#core-read-module/sexp
    (lambda (_%path247438%_)
      (let _%lp247440%_ ((_%body247442%_
                          (##fast-call read-syntax-from-file _%path247438%_))
                         (_%pre247443%_ '#f)
                         (_%ns247444%_ '#f)
                         (_%pkg247445%_ '#f))
        (let* ((_%$%e247446247470%_ _%body247442%_)
               (_%$%E247462247496%_
                (lambda ()
                  (let ((_g249119_
                         (if _%pkg247445%_
                             (values _%pre247443%_ _%ns247444%_ _%pkg247445%_)
                             (gx#core-read-module-package
                              _%path247438%_
                              _%pre247443%_
                              _%ns247444%_))))
                    (begin
                      #!void
                      (let ((_%pre247474%_ (##values-ref _g249119_ 0))
                            (_%ns247475%_ (##values-ref _g249119_ 1))
                            (_%pkg247476%_ (##values-ref _g249119_ 2)))
                        (let* ((_%prelude247482%_
                                (if (gx#core-bound-module-prelude?
                                     _%pre247474%_)
                                    (##fast-call
                                     gx#syntax-local-e__0
                                     _%pre247474%_)
                                    (if (gx#core-library-module-path?
                                         _%pre247474%_)
                                        (gx#core-resolve-library-module-path__0
                                         _%pre247474%_)
                                        (if (##fast-call
                                             gx#stx-string?
                                             _%pre247474%_)
                                            (gx#core-resolve-module-path__%
                                             _%pre247474%_
                                             _%path247438%_)
                                            (##fast-call
                                             gx#stx-e
                                             _%pre247474%_)))))
                               (_%path-id247484%_
                                (gx#core-module-path->namespace
                                 _%path247438%_))
                               (_%pkg-id247486%_
                                (if _%pkg247476%_
                                    (string-append
                                     _%pkg247476%_
                                     '"/"
                                     _%path-id247484%_)
                                    _%path-id247484%_))
                               (_%module-id247488%_
                                (##string->symbol _%pkg-id247486%_))
                               (_%module-ns247493%_
                                (if (eq? _%ns247475%_ '#!void)
                                    '#f
                                    (let ((_%$e247490%_ _%ns247475%_))
                                      (if _%$e247490%_
                                          _%$e247490%_
                                          _%pkg-id247486%_)))))
                          (values _%prelude247482%_
                                  _%module-id247488%_
                                  _%module-ns247493%_
                                  _%body247442%_)))))))
               (_%$%E247455247528%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e247446247470%_)
                      (let ((_%$%e247463247500%_
                             (##fast-call gx#syntax-e _%$%e247446247470%_)))
                        (let ((_%$%hd247464247503%_
                               (##car _%$%e247463247500%_))
                              (_%$%tl247465247505%_
                               (##cdr _%$%e247463247500%_)))
                          (if (eq? (##fast-call gx#stx-e _%$%hd247464247503%_)
                                   'package:)
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl247465247505%_)
                                  (let ((_%$%e247466247508%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl247465247505%_)))
                                    (let ((_%$%hd247467247511%_
                                           (##car _%$%e247466247508%_))
                                          (_%$%tl247468247513%_
                                           (##cdr _%$%e247466247508%_)))
                                      (let* ((_%pkg247516%_
                                              _%$%hd247467247511%_)
                                             (_%rest247518%_
                                              _%$%tl247468247513%_)
                                             (_%pkg247526%_
                                              (if (##fast-call
                                                   gx#identifier?
                                                   _%pkg247516%_)
                                                  (symbol->string
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%pkg247516%_))
                                                  (if (or (##fast-call
                                                           gx#stx-string?
                                                           _%pkg247516%_)
                                                          (##fast-call
                                                           gx#stx-false?
                                                           _%pkg247516%_))
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%pkg247516%_)
                                                      (gx#raise-syntax-error
                                                       'import
                                                       '"Bad syntax; Illegal package name"
                                                       _%pkg247516%_)))))
                                        (_%lp247440%_
                                         _%rest247518%_
                                         _%pre247443%_
                                         _%ns247444%_
                                         _%pkg247526%_))))
                                  (_%$%E247462247496%_))
                              (_%$%E247462247496%_))))
                      (_%$%E247462247496%_))))
               (_%$%E247448247558%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e247446247470%_)
                      (let ((_%$%e247456247532%_
                             (##fast-call gx#syntax-e _%$%e247446247470%_)))
                        (let ((_%$%hd247457247535%_
                               (##car _%$%e247456247532%_))
                              (_%$%tl247458247537%_
                               (##cdr _%$%e247456247532%_)))
                          (if (eq? (##fast-call gx#stx-e _%$%hd247457247535%_)
                                   'namespace:)
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl247458247537%_)
                                  (let ((_%$%e247459247540%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl247458247537%_)))
                                    (let ((_%$%hd247460247543%_
                                           (##car _%$%e247459247540%_))
                                          (_%$%tl247461247545%_
                                           (##cdr _%$%e247459247540%_)))
                                      (let* ((_%ns247548%_
                                              _%$%hd247460247543%_)
                                             (_%rest247550%_
                                              _%$%tl247461247545%_)
                                             (_%ns247556%_
                                              (if (##fast-call
                                                   gx#identifier?
                                                   _%ns247548%_)
                                                  (symbol->string
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%ns247548%_))
                                                  (if (##fast-call
                                                       gx#stx-string?
                                                       _%ns247548%_)
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%ns247548%_)
                                                      (if (##fast-call
                                                           gx#stx-false?
                                                           _%ns247548%_)
                                                          '#!void
                                                          (gx#raise-syntax-error
                                                           'import
                                                           '"Bad syntax; illegal namespace"
                                                           _%ns247548%_))))))
                                        (_%lp247440%_
                                         _%rest247550%_
                                         _%pre247443%_
                                         _%ns247556%_
                                         _%pkg247445%_))))
                                  (_%$%E247455247528%_))
                              (_%$%E247455247528%_))))
                      (_%$%E247455247528%_))))
               (_%$%E247447247582%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e247446247470%_)
                      (let ((_%$%e247449247562%_
                             (##fast-call gx#syntax-e _%$%e247446247470%_)))
                        (let ((_%$%hd247450247565%_
                               (##car _%$%e247449247562%_))
                              (_%$%tl247451247567%_
                               (##cdr _%$%e247449247562%_)))
                          (if (eq? (##fast-call gx#stx-e _%$%hd247450247565%_)
                                   'prelude:)
                              (if (##fast-call
                                   gx#stx-pair?
                                   _%$%tl247451247567%_)
                                  (let ((_%$%e247452247570%_
                                         (##fast-call
                                          gx#syntax-e
                                          _%$%tl247451247567%_)))
                                    (let ((_%$%hd247453247573%_
                                           (##car _%$%e247452247570%_))
                                          (_%$%tl247454247575%_
                                           (##cdr _%$%e247452247570%_)))
                                      (let* ((_%prelude247578%_
                                              _%$%hd247453247573%_)
                                             (_%rest247580%_
                                              _%$%tl247454247575%_))
                                        (_%lp247440%_
                                         _%rest247580%_
                                         _%prelude247578%_
                                         _%ns247444%_
                                         _%pkg247445%_))))
                                  (_%$%E247448247558%_))
                              (_%$%E247448247558%_))))
                      (_%$%E247448247558%_)))))
          (_%$%E247447247582%_)))))
  (define gx#core-read-module/lang
    (lambda (_%path247259%_)
      (letrec ((_%default-read-module-body247261%_
                (lambda (_%inp247430%_)
                  (let _%lp247432%_ ((_%body247434%_ '()))
                    (let ((_%next247436%_
                           (##fast-call read-syntax__% _%inp247430%_)))
                      (if (eof-object? _%next247436%_)
                          (reverse _%body247434%_)
                          (_%lp247432%_
                           (cons _%next247436%_ _%body247434%_)))))))
               (_%read-body247262%_
                (lambda (_%inp247347%_
                         _%pre247348%_
                         _%ns247349%_
                         _%pkg247350%_
                         _%args247351%_)
                  (let ((_g249120_
                         (if _%pkg247350%_
                             (values _%pre247348%_ _%ns247349%_ _%pkg247350%_)
                             (gx#core-read-module-package
                              _%path247259%_
                              _%pre247348%_
                              _%ns247349%_))))
                    (begin
                      #!void
                      (let ((_%pre247353%_ (##values-ref _g249120_ 0))
                            (_%ns247354%_ (##values-ref _g249120_ 1))
                            (_%pkg247355%_ (##values-ref _g249120_ 2)))
                        (let* ((_%prelude247357%_
                                (gx#import-module__0 _%pre247353%_))
                               (_%read-module-body247412%_
                                (let ((_%$e247403%_
                                       (##fast-call
                                        find
                                        (lambda (_%$%e247358247360%_)
                                          (let* ((_%$%$%e247358247362247372%_
                                                  _%$%e247358247360%_)
                                                 (_%$%else247364247380%_
                                                  (lambda () '#f))
                                                 (_%$%K247366247384%_
                                                  (lambda () '#t)))
                                            (if (##structure-direct-instance-of?
                                                 _%$%$%e247358247362247372%_
                                                 'gx#module-export::t)
                                                (let* ((_%$%e247367247387%_
                                                        (##unchecked-structure-ref
                                                         _%$%$%e247358247362247372%_
                                                         '1
                                                         '#f
                                                         '#f))
                                                       (_%$%e247368247390%_
                                                        (##unchecked-structure-ref
                                                         _%$%$%e247358247362247372%_
                                                         '2
                                                         '#f
                                                         '#f))
                                                       (_%$%e247369247393%_
                                                        (##unchecked-structure-ref
                                                         _%$%$%e247358247362247372%_
                                                         '3
                                                         '#f
                                                         '#f)))
                                                  (if (##eq? _%$%e247369247393%_
                                                             '1)
                                                      (let ((_%$%e247370247396%_
                                                             (##unchecked-structure-ref
                                                              _%$%$%e247358247362247372%_
                                                              '4
                                                              '#f
                                                              '#f)))
                                                        (if (eq? _%$%e247370247396%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         'read-module-body)
                    (_%$%K247366247384%_)
                    (_%$%else247364247380%_)))
              (_%$%else247364247380%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%$%else247364247380%_))))
                                        (##unchecked-structure-ref
                                         _%prelude247357%_
                                         '9
                                         '#f
                                         '#f))))
                                  (if _%$e247403%_
                                      (let* ((_%xport247406%_ _%$e247403%_)
                                             (_%proc247409%_
                                              (##fast-call
                                               with-catch
                                               void
                                               (lambda ()
                                                 (##fast-call
                                                  gx#eval-syntax__0
                                                  (##structure-ref
                                                   (gx#core-resolve-module-export
                                                    _%xport247406%_)
                                                   '1
                                                   gx#binding::t
                                                   '#f))))))
                                        (if (procedure? _%proc247409%_)
                                            _%proc247409%_
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Illegal #lang prelude; read-module-body is not a procedure"
                                             _%path247259%_
                                             _%pre247353%_
                                             _%proc247409%_)))
                                      _%default-read-module-body247261%_)))
                               (_%path-id247414%_
                                (gx#core-module-path->namespace
                                 _%path247259%_))
                               (_%pkg-id247416%_
                                (if _%pkg247355%_
                                    (string-append
                                     _%pkg247355%_
                                     '"/"
                                     _%path-id247414%_)
                                    _%path-id247414%_))
                               (_%module-id247418%_
                                (##string->symbol _%pkg-id247416%_))
                               (_%module-ns247423%_
                                (let ((_%$e247420%_ _%ns247354%_))
                                  (if _%$e247420%_
                                      _%$e247420%_
                                      _%pkg-id247416%_)))
                               (_%body247427%_
                                (##fast-call
                                 call-with-parameters__1
                                 (lambda ()
                                   (##fast-call
                                    call-with-parameters__1
                                    (lambda ()
                                      (_%read-module-body247412%_
                                       _%inp247347%_))
                                    gx#current-module-reader-args
                                    _%args247351%_))
                                 gx#current-module-reader-path
                                 _%path247259%_)))
                          (values _%prelude247357%_
                                  _%module-id247418%_
                                  _%module-ns247423%_
                                  _%body247427%_)))))))
               (_%string-e247263%_
                (lambda (_%obj247341%_ _%what247342%_)
                  (if (string? _%obj247341%_)
                      _%obj247341%_
                      (if (symbol? _%obj247341%_)
                          (##symbol->string _%obj247341%_)
                          (gx#raise-syntax-error
                           '#f
                           (string-append '"Illegal module " _%what247342%_)
                           _%path247259%_
                           _%obj247341%_)))))
               (_%read-lang-args247264%_
                (lambda (_%inp247296%_ _%args247297%_)
                  (let* ((_%$%args247298247306%_ _%args247297%_)
                         (_%$%else247300247314%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Illegal #lang arguments; missing prelude"
                             _%path247259%_)))
                         (_%$%K247302247329%_
                          (lambda (_%args247317%_ _%prelude247318%_)
                            (let* ((_%pkg247320%_
                                    (##fast-call
                                     pgetq__0
                                     'package:
                                     _%args247317%_))
                                   (_%pkg247322%_
                                    (if _%pkg247320%_
                                        (_%string-e247263%_
                                         _%pkg247320%_
                                         '"package")
                                        '#f))
                                   (_%ns247324%_
                                    (##fast-call
                                     pgetq__0
                                     'namespace:
                                     _%args247317%_))
                                   (_%ns247326%_
                                    (if _%ns247324%_
                                        (_%string-e247263%_
                                         _%ns247324%_
                                         '"namespace")
                                        '#f)))
                              (_%read-body247262%_
                               _%inp247296%_
                               _%prelude247318%_
                               _%ns247326%_
                               _%pkg247322%_
                               _%args247317%_)))))
                    (if (pair? _%$%args247298247306%_)
                        (let ((_%$%hd247303247332%_
                               (##car _%$%args247298247306%_))
                              (_%$%tl247304247334%_
                               (##cdr _%$%args247298247306%_)))
                          (let* ((_%prelude247337%_ _%$%hd247303247332%_)
                                 (_%args247339%_ _%$%tl247304247334%_))
                            (_%$%K247302247329%_
                             _%args247339%_
                             _%prelude247337%_)))
                        (_%$%else247300247314%_)))))
               (_%read-lang247265%_
                (lambda (_%inp247270%_)
                  (let* ((_%head247272%_ (read-line _%inp247270%_))
                         (_%$e247274%_
                          (##fast-call
                           string-index__0
                           _%head247272%_
                           '#\space)))
                    (if _%$e247274%_
                        (let* ((_%ix247277%_ _%$e247274%_)
                               (_%lang247279%_
                                (substring _%head247272%_ '0 _%ix247277%_)))
                          (if (equal? _%lang247279%_ '"#lang")
                              (let* ((_%rest247281%_
                                      (substring
                                       _%head247272%_
                                       (fx+ _%ix247277%_ '1)
                                       (string-length _%head247272%_)))
                                     (_%args247292%_
                                      (##fast-call
                                       with-catch
                                       (lambda (_%$%g247282247284%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Illegal #lang arguments"
                                          _%path247259%_
                                          _%$%g247282247284%_))
                                       (lambda ()
                                         (call-with-input-string
                                          _%rest247281%_
                                          (lambda (_%$%g247287247289%_)
                                            (read-all
                                             _%$%g247287247289%_
                                             read)))))))
                                (_%read-lang-args247264%_
                                 _%inp247270%_
                                 _%args247292%_))
                              (gx#raise-syntax-error
                               '#f
                               '"Illegal module syntax"
                               _%path247259%_)))
                        (gx#raise-syntax-error
                         '#f
                         '"Illegal module syntax"
                         _%path247259%_)))))
               (_%read-e247266%_
                (lambda (_%inp247268%_)
                  (if (eq? (peek-char _%inp247268%_) '#\#)
                      (_%read-lang247265%_ _%inp247268%_)
                      (gx#raise-syntax-error
                       '#f
                       '"Illegal module syntax"
                       _%path247259%_)))))
        (gx#call-with-input-source-file _%path247259%_ _%read-e247266%_))))
  (define gx#core-read-module-package
    (lambda (_%path247207%_ _%pre247208%_ _%ns247209%_)
      (letrec ((_%string-e247211%_
                (lambda (_%e247254%_)
                  (if (symbol? _%e247254%_)
                      (##symbol->string _%e247254%_)
                      (if (string? _%e247254%_)
                          _%e247254%_
                          (gx#raise-syntax-error
                           '#f
                           '"Malformed package info; unexpected datum"
                           _%e247254%_))))))
        (let _%lp247213%_ ((_%dir247215%_ (path-directory _%path247207%_))
                           (_%pkg-path247216%_ '()))
          (let ((_%gerbil.pkg247218%_
                 (path-expand '"gerbil.pkg" _%dir247215%_)))
            (if (##file-exists? _%gerbil.pkg247218%_)
                (let ((_%plist247220%_
                       (gx#core-library-package-plist__% _%dir247215%_ '#t)))
                  (if (null? _%plist247220%_)
                      (let ((_%pkg247223%_
                             (if (null? _%pkg-path247216%_)
                                 '#f
                                 (##fast-call
                                  __string-join
                                  _%pkg-path247216%_
                                  '"/"))))
                        (values _%pre247208%_ _%ns247209%_ _%pkg247223%_))
                      (if (list? _%plist247220%_)
                          (let* ((_%root247226%_
                                  (##fast-call
                                   pgetq__0
                                   'package:
                                   _%plist247220%_))
                                 (_%pkg247230%_
                                  (let ((_%pkg-path247228%_
                                         (if _%root247226%_
                                             (cons (_%string-e247211%_
                                                    _%root247226%_)
                                                   _%pkg-path247216%_)
                                             _%pkg-path247216%_)))
                                    (if (null? _%pkg-path247228%_)
                                        '#f
                                        (##fast-call
                                         __string-join
                                         _%pkg-path247228%_
                                         '"/"))))
                                 (_%ns247237%_
                                  (let ((_%ns247235%_
                                         (let ((_%$e247232%_ _%ns247209%_))
                                           (if _%$e247232%_
                                               _%$e247232%_
                                               (##fast-call
                                                pgetq__0
                                                'namespace:
                                                _%plist247220%_)))))
                                    (if _%ns247235%_
                                        (_%string-e247211%_ _%ns247235%_)
                                        '#f)))
                                 (_%pre247242%_
                                  (let ((_%$e247239%_ _%pre247208%_))
                                    (if _%$e247239%_
                                        _%$e247239%_
                                        (##fast-call
                                         pgetq__0
                                         'prelude:
                                         _%plist247220%_)))))
                            (values _%pre247242%_ _%ns247237%_ _%pkg247230%_))
                          (gx#raise-syntax-error
                           '#f
                           '"Malformed package info; unexpected datum"
                           _%plist247220%_))))
                (let ((_%dir*247246%_
                       (path-strip-trailing-directory-separator
                        _%dir247215%_)))
                  (if (or (##fast-call __string-empty? _%dir*247246%_)
                          (equal? _%dir247215%_ _%dir*247246%_))
                      (values _%pre247208%_ _%ns247209%_ '#f)
                      (let ((_%xpath247251%_
                             (path-strip-directory _%dir*247246%_))
                            (_%xdir247252%_ (path-directory _%dir*247246%_)))
                        (_%lp247213%_
                         _%xdir247252%_
                         (cons _%xpath247251%_ _%pkg-path247216%_)))))))))))
  (define gx#core-module-path->namespace
    (lambda (_%path247205%_)
      (path-strip-extension (path-strip-directory _%path247205%_))))
  (define gx#core-module-path->id
    (lambda (_%path247203%_)
      (##string->symbol (gx#core-module-path->namespace _%path247203%_))))
  (define gx#core-resolve-module-path__%
    (lambda (_%stx-path247141%_ _%rel247142%_)
      (let ((_%path247147%_ (##fast-call gx#stx-e _%stx-path247141%_))
            (_%rel247148%_
             (let ((_%$e247144%_
                    (##fast-call gx#stx-source _%stx-path247141%_)))
               (if _%$e247144%_ _%$e247144%_ _%rel247142%_))))
        (if (##fast-call __string-empty? (path-extension _%path247147%_))
            (let _%lp247150%_ ((_%exts247152%_ '(".ss" ".sld" ".scm"))
                               (_%default247153%_ '#f))
              (let* ((_%$%exts247154247162%_ _%exts247152%_)
                     (_%$%else247156247170%_ (lambda () _%default247153%_))
                     (_%$%K247158247181%_
                      (lambda (_%rest247173%_ _%ext247174%_)
                        (let ((_%resolved247176%_
                               (##fast-call
                                gx#core-resolve-path__%
                                (string-append _%path247147%_ _%ext247174%_)
                                _%rel247148%_)))
                          (if (##file-exists? _%resolved247176%_)
                              _%resolved247176%_
                              (_%lp247150%_
                               _%rest247173%_
                               (let ((_%$e247178%_ _%default247153%_))
                                 (if _%$e247178%_
                                     _%$e247178%_
                                     _%resolved247176%_))))))))
                (if (pair? _%$%exts247154247162%_)
                    (let ((_%$%hd247159247184%_ (##car _%$%exts247154247162%_))
                          (_%$%tl247160247186%_
                           (##cdr _%$%exts247154247162%_)))
                      (let* ((_%ext247189%_ _%$%hd247159247184%_)
                             (_%rest247191%_ _%$%tl247160247186%_))
                        (_%$%K247158247181%_ _%rest247191%_ _%ext247189%_)))
                    (_%$%else247156247170%_))))
            (##fast-call
             gx#core-resolve-path__%
             _%path247147%_
             _%rel247148%_)))))
  (define gx#core-resolve-module-path__0
    (lambda (_%stx-path247196%_)
      (let ((_%rel247198%_ '#f))
        (gx#core-resolve-module-path__% _%stx-path247196%_ _%rel247198%_))))
  (define gx#core-resolve-module-path
    (lambda (_g249121_ #!optional (_g249122_ '#!missing-argument))
      (cond ((##eq? _g249122_ '#!missing-argument)
             (gx#core-resolve-module-path__0 _g249121_))
            (else (gx#core-resolve-module-path__% _g249121_ _g249122_)))))
  (define gx#core-resolve-library-module-path__%
    (lambda (_%libpath247015%_ _%fetch?247016%_)
      (let* ((_%spath247018%_
              (symbol->string (##fast-call gx#stx-e _%libpath247015%_)))
             (_%spath247020%_
              (substring _%spath247018%_ '1 (##string-length _%spath247018%_)))
             (_%ext247022%_ (path-extension _%spath247020%_))
             (_%ssi247024%_
              (if (##fast-call __string-empty? _%ext247022%_)
                  (##string-append _%spath247020%_ '".ssi")
                  (##string-append
                   (path-strip-extension _%spath247020%_)
                   '".ssi")))
             (_%srcs247028%_
              (if (##fast-call __string-empty? _%ext247022%_)
                  (map (lambda (_%ext247026%_)
                         (string-append _%spath247020%_ _%ext247026%_))
                       '(".ss" ".sld" ".scm"))
                  (cons _%spath247020%_ '()))))
        (let _%lp247031%_ ((_%rest247033%_ (##fast-call load-path)))
          (let* ((_%$%rest247034247043%_ _%rest247033%_)
                 (_%$%E247037247047%_
                  (lambda ()
                    (error '"No clause matching"
                           _%$%rest247034247043%_
                           '([dir . rest])
                           '([]))
                    '#!void)))
            (let ((_%$%K247039247118%_
                   (lambda (_%rest247058%_ _%dir247059%_)
                     (letrec ((_%resolve247061%_
                               (lambda (_%ssi247074%_ _%srcs247075%_)
                                 (let ((_%compiled-path247077%_
                                        (path-expand
                                         _%ssi247074%_
                                         _%dir247059%_)))
                                   (if (##file-exists? _%compiled-path247077%_)
                                       (path-normalize _%compiled-path247077%_)
                                       (let _%lpr247079%_ ((_%rest-src247081%_
                                                            _%srcs247075%_))
                                         (let* ((_%$%rest-src247082247090%_
                                                 _%rest-src247081%_)
                                                (_%$%else247084247098%_
                                                 (lambda ()
                                                   (_%lp247031%_
                                                    _%rest247058%_)))
                                                (_%$%K247086247106%_
                                                 (lambda (_%rest-src247101%_
                                                          _%src247102%_)
                                                   (let ((_%src-path247104%_
                                                          (path-expand
                                                           _%src247102%_
                                                           _%dir247059%_)))
                                                     (if (##file-exists?
                                                          _%src-path247104%_)
                                                         (path-normalize
                                                          _%src-path247104%_)
                                                         (_%lpr247079%_
                                                          _%rest-src247101%_))))))
                                           (if (pair? _%$%rest-src247082247090%_)
                                               (let ((_%$%hd247087247109%_
                                                      (##car _%$%rest-src247082247090%_))
                                                     (_%$%tl247088247111%_
                                                      (##cdr _%$%rest-src247082247090%_)))
                                                 (let* ((_%src247114%_
                                                         _%$%hd247087247109%_)
                                                        (_%rest-src247116%_
                                                         _%$%tl247088247111%_))
                                                   (_%$%K247086247106%_
                                                    _%rest-src247116%_
                                                    _%src247114%_)))
                                               (_%$%else247084247098%_)))))))))
                       (let ((_%$e247063%_
                              (gx#core-library-package-path-prefix
                               _%dir247059%_)))
                         (if _%$e247063%_
                             (let ((_%prefix247066%_ _%$e247063%_))
                               (if (##string-prefix?
                                    _%prefix247066%_
                                    _%spath247020%_)
                                   (let ((_%ssi247070%_
                                          (substring
                                           _%ssi247024%_
                                           (##string-length _%prefix247066%_)
                                           (##string-length _%ssi247024%_)))
                                         (_%srcs247071%_
                                          (map (lambda (_%src247068%_)
                                                 (substring
                                                  _%src247068%_
                                                  (##string-length
                                                   _%prefix247066%_)
                                                  (string-length
                                                   _%src247068%_)))
                                               _%srcs247028%_)))
                                     (_%resolve247061%_
                                      _%ssi247070%_
                                      _%srcs247071%_))
                                   (_%lp247031%_ _%rest247058%_)))
                             (_%resolve247061%_
                              _%ssi247024%_
                              _%srcs247028%_))))))
                  (_%$%K247038247052%_
                   (lambda ()
                     (if (and _%fetch?247016%_
                              (##fast-call
                               fetch-library-module
                               (path-strip-extension _%ssi247024%_)
                               '#t))
                         (gx#core-resolve-library-module-path__%
                          _%libpath247015%_
                          '#f)
                         (gx#raise-syntax-error
                          '#f
                          '"cannot find library module"
                          _%libpath247015%_)))))
              (let ((_%$%try-match247036247055%_
                     (lambda ()
                       (if (null? _%$%rest247034247043%_)
                           (_%$%K247038247052%_)
                           (_%$%E247037247047%_)))))
                (if (pair? _%$%rest247034247043%_)
                    (let ((_%$%tl247041247123%_ (##cdr _%$%rest247034247043%_))
                          (_%$%hd247040247121%_
                           (##car _%$%rest247034247043%_)))
                      (let ((_%dir247126%_ _%$%hd247040247121%_)
                            (_%rest247128%_ _%$%tl247041247123%_))
                        (_%$%K247039247118%_ _%rest247128%_ _%dir247126%_)))
                    (_%$%try-match247036247055%_)))))))))
  (define gx#core-resolve-library-module-path__0
    (lambda (_%libpath247133%_)
      (let ((_%fetch?247135%_ '#t))
        (gx#core-resolve-library-module-path__%
         _%libpath247133%_
         _%fetch?247135%_))))
  (define gx#core-resolve-library-module-path
    (lambda (_g249123_ #!optional (_g249124_ '#!missing-argument))
      (cond ((##eq? _g249124_ '#!missing-argument)
             (gx#core-resolve-library-module-path__0 _g249123_))
            (else
             (gx#core-resolve-library-module-path__% _g249123_ _g249124_)))))
  (define gx#core-resolve-library-relative-module-path
    (lambda (_%modpath246982%_)
      (letrec ((_%resolve246984%_
                (lambda (_%path247005%_ _%base247006%_)
                  (let ((_%$e247008%_
                         (##fast-call string-rindex__0 _%base247006%_ '#\/)))
                    (if _%$e247008%_
                        (let ((_%idx247011%_ _%$e247008%_))
                          (gx#core-resolve-library-module-path__0
                           (##string->symbol
                            (string-append
                             '":"
                             (substring _%base247006%_ '0 _%idx247011%_)
                             '"/"
                             _%path247005%_))))
                        (gx#core-resolve-library-module-path__0
                         (##string->symbol
                          (string-append '":" _%path247005%_))))))))
        (let ((_%spath246986%_
               (symbol->string (##fast-call gx#stx-e _%modpath246982%_)))
              (_%mod246987%_
               (##fast-call
                gx#core-context-top__%
                (gx#current-expander-context)
                gx#module-context?)))
          (if _%mod246987%_
              '#!void
              (gx#raise-syntax-error
               '#f
               '"cannot resolve relative module path; not in module context"
               _%modpath246982%_))
          (let ((_%mpath246989%_
                 (symbol->string
                  (##structure-ref
                   _%mod246987%_
                   '1
                   gx#expander-context::t
                   '#f))))
            (let _%lp246991%_ ((_%spath246993%_ _%spath246986%_)
                               (_%mpath246994%_ _%mpath246989%_))
              (if (string-prefix? '"../" _%spath246993%_)
                  (let ((_%$e246997%_
                         (##fast-call string-rindex__0 _%mpath246994%_ '#\/)))
                    (if _%$e246997%_
                        (let ((_%idx247000%_ _%$e246997%_))
                          (_%lp246991%_
                           (substring
                            _%spath246993%_
                            '3
                            (string-length _%spath246993%_))
                           (substring _%mpath246994%_ '0 _%idx247000%_)))
                        (gx#raise-syntax-error
                         '#f
                         '"cannot resolve relative module path; illegal traversal"
                         _%modpath246982%_)))
                  (if (string-prefix? '"./" _%spath246993%_)
                      (_%lp246991%_
                       (substring
                        _%spath246993%_
                        '2
                        (string-length _%spath246993%_))
                       _%mpath246994%_)
                      (_%resolve246984%_
                       _%spath246993%_
                       _%mpath246994%_)))))))))
  (define gx#core-library-package-path-prefix
    (lambda (_%dir246974%_)
      (let ((_%$e246976%_
             (##fast-call
              pgetq__0
              'package:
              (gx#core-library-package-plist__0 _%dir246974%_))))
        (if _%$e246976%_
            (let ((_%pkg246979%_ _%$e246976%_))
              (##string-append (symbol->string _%pkg246979%_) '"/"))
            '#f))))
  (define gx#core-library-package-plist__%
    (lambda (_%dir246944%_ _%exists?246945%_)
      (let ((_%$e246947%_
             (##fast-call hash-get gx#__module-pkg-cache _%dir246944%_)))
        (if _%$e246947%_
            _%$e246947%_
            (let* ((_%gerbil.pkg246951%_
                    (path-expand '"gerbil.pkg" _%dir246944%_))
                   (_%plist246961%_
                    (if (or _%exists?246945%_
                            (##file-exists? _%gerbil.pkg246951%_))
                        (let ((_%e246956%_
                               (gx#call-with-input-source-file
                                _%gerbil.pkg246951%_
                                read)))
                          (if (eof-object? _%e246956%_)
                              '()
                              (if (list? _%e246956%_)
                                  _%e246956%_
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Malformed package info; unexpected datum"
                                   _%gerbil.pkg246951%_
                                   _%e246956%_))))
                        '())))
              (##fast-call
               hash-put!
               gx#__module-pkg-cache
               _%dir246944%_
               _%plist246961%_)
              _%plist246961%_)))))
  (define gx#core-library-package-plist__0
    (lambda (_%dir246967%_)
      (let ((_%exists?246969%_ '#f))
        (gx#core-library-package-plist__% _%dir246967%_ _%exists?246969%_))))
  (define gx#core-library-package-plist
    (lambda (_g249125_ #!optional (_g249126_ '#!missing-argument))
      (cond ((##eq? _g249126_ '#!missing-argument)
             (gx#core-library-package-plist__0 _g249125_))
            (else (gx#core-library-package-plist__% _g249125_ _g249126_)))))
  (define gx#core-library-module-path?
    (lambda (_%stx246941%_) (gx#core-special-module-path? _%stx246941%_ '#\:)))
  (define gx#core-library-relative-module-path?
    (lambda (_%stx246939%_) (gx#core-special-module-path? _%stx246939%_ '#\.)))
  (define gx#core-special-module-path?
    (lambda (_%stx246934%_ _%char246935%_)
      (if (##fast-call gx#identifier? _%stx246934%_)
          (if (##fast-call
               interned-symbol?
               (##fast-call gx#stx-e _%stx246934%_))
              (let ((_%str246937%_
                     (symbol->string (##fast-call gx#stx-e _%stx246934%_))))
                (if (##fx> (##string-length _%str246937%_) '1)
                    (eq? (if (##fx< '0 (##string-length _%str246937%_))
                             (##string-ref _%str246937%_ '0)
                             (string-ref _%str246937%_ '0))
                         _%char246935%_)
                    '#f))
              '#f)
          '#f)))
  (define gx#core-bound-prelude?
    (lambda (_%stx246928%_)
      (##fast-call
       gx#core-bound-identifier?__%
       _%stx246928%_
       (lambda (_%$%g246929246931%_)
         (##fast-call
          gx#expander-binding?__%
          _%$%g246929246931%_
          gx#prelude-context?)))))
  (define gx#core-bound-module?
    (lambda (_%stx246922%_)
      (##fast-call
       gx#core-bound-identifier?__%
       _%stx246922%_
       (lambda (_%$%g246923246925%_)
         (##fast-call
          gx#expander-binding?__%
          _%$%g246923246925%_
          gx#module-context?)))))
  (define gx#core-bound-module-prelude?
    (lambda (_%stx246909%_)
      (letrec ((_%module-prelude?246911%_
                (lambda (_%e246917%_)
                  (let ((_%$e246919%_
                         (##structure-instance-of?
                          _%e246917%_
                          'gx#module-context::t)))
                    (if _%$e246919%_
                        _%$e246919%_
                        (##structure-instance-of?
                         _%e246917%_
                         'gx#prelude-context::t))))))
        (##fast-call
         gx#core-bound-identifier?__%
         _%stx246909%_
         (lambda (_%$%g246912246914%_)
           (##fast-call
            gx#expander-binding?__%
            _%$%g246912246914%_
            _%module-prelude?246911%_))))))
  (define gx#core-bind-import!__%
    (lambda (_%in246840%_ _%ctx246841%_ _%force-weak?246842%_)
      (let* ((_%$%in246843246852%_ _%in246840%_)
             (_%$%E246845246855%_
              (lambda ()
                (error '"No clause matching"
                       _%$%in246843246852%_
                       '((module-import source key phi weak?)))
                '#!void))
             (_%$%K246846246868%_
              (lambda (_%weak?246858%_
                       _%phi246859%_
                       _%key246860%_
                       _%source246861%_)
                (##fast-call
                 gx#core-bind!__%
                 _%key246860%_
                 (let* ((_%e246863%_
                         (gx#core-resolve-module-export _%source246861%_))
                        (__obj249105
                         (##structure
                          gx#import-binding::t
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f)))
                   (##fast-call
                    gx#import-binding:::init!
                    __obj249105
                    (##unchecked-structure-ref _%e246863%_ '1 '#f '#f)
                    _%key246860%_
                    _%phi246859%_
                    _%e246863%_
                    (##unchecked-structure-ref _%source246861%_ '1 '#f '#f)
                    (let ((_%$e246865%_ _%force-weak?246842%_))
                      (if _%$e246865%_ _%$e246865%_ _%weak?246858%_)))
                   __obj249105)
                 gx#core-context-rebind?
                 _%phi246859%_
                 _%ctx246841%_))))
        (if (##structure-direct-instance-of?
             _%$%in246843246852%_
             'gx#module-import::t)
            (let* ((_%$%e246847246871%_
                    (##unchecked-structure-ref
                     _%$%in246843246852%_
                     '1
                     '#f
                     '#f))
                   (_%source246874%_ _%$%e246847246871%_)
                   (_%$%e246848246876%_
                    (##unchecked-structure-ref
                     _%$%in246843246852%_
                     '2
                     '#f
                     '#f))
                   (_%key246879%_ _%$%e246848246876%_)
                   (_%$%e246849246881%_
                    (##unchecked-structure-ref
                     _%$%in246843246852%_
                     '3
                     '#f
                     '#f))
                   (_%phi246884%_ _%$%e246849246881%_)
                   (_%$%e246850246886%_
                    (##unchecked-structure-ref
                     _%$%in246843246852%_
                     '4
                     '#f
                     '#f))
                   (_%weak?246889%_ _%$%e246850246886%_))
              (_%$%K246846246868%_
               _%weak?246889%_
               _%phi246884%_
               _%key246879%_
               _%source246874%_))
            (_%$%E246845246855%_)))))
  (define gx#core-bind-import!__0
    (lambda (_%in246894%_)
      (let* ((_%ctx246896%_ (gx#current-expander-context))
             (_%force-weak?246898%_ '#f))
        (gx#core-bind-import!__%
         _%in246894%_
         _%ctx246896%_
         _%force-weak?246898%_))))
  (define gx#core-bind-import!__1
    (lambda (_%in246900%_ _%ctx246901%_)
      (let ((_%force-weak?246903%_ '#f))
        (gx#core-bind-import!__%
         _%in246900%_
         _%ctx246901%_
         _%force-weak?246903%_))))
  (define gx#core-bind-import!
    (lambda (_g249127_
             #!optional
             (_g249128_ '#!missing-argument)
             (_g249129_ '#!missing-argument))
      (cond ((##eq? _g249128_ '#!missing-argument)
             (gx#core-bind-import!__0 _g249127_))
            ((##eq? _g249129_ '#!missing-argument)
             (gx#core-bind-import!__1 _g249127_ _g249128_))
            (else (gx#core-bind-import!__% _g249127_ _g249128_ _g249129_)))))
  (define gx#core-bind-weak-import!__%
    (lambda (_%in246826%_ _%ctx246827%_)
      (gx#core-bind-import!__% _%in246826%_ _%ctx246827%_ '#t)))
  (define gx#core-bind-weak-import!__0
    (lambda (_%in246832%_)
      (let ((_%ctx246834%_ (gx#current-expander-context)))
        (gx#core-bind-weak-import!__% _%in246832%_ _%ctx246834%_))))
  (define gx#core-bind-weak-import!
    (lambda (_g249130_ #!optional (_g249131_ '#!missing-argument))
      (cond ((##eq? _g249131_ '#!missing-argument)
             (gx#core-bind-weak-import!__0 _g249130_))
            (else (gx#core-bind-weak-import!__% _g249130_ _g249131_)))))
  (define gx#core-resolve-module-export
    (lambda (_%out246719%_)
      (letrec ((_%subst246721%_
                (lambda (_%key246766%_)
                  (let* ((_%$%key246767246775%_ _%key246766%_)
                         (_%$%else246769246783%_ (lambda () _%key246766%_))
                         (_%$%K246771246813%_
                          (lambda (_%mark246786%_ _%id246787%_)
                            (let* ((_%$%mark246788246794%_ _%mark246786%_)
                                   (_%$%E246790246797%_
                                    (lambda ()
                                      (error '"No clause matching"
                                             _%$%mark246788246794%_
                                             '((expander-mark subst)))
                                      '#!void))
                                   (_%$%K246791246805%_
                                    (lambda (_%subst246800%_)
                                      (let ((_%$e246802%_
                                             (if _%subst246800%_
                                                 (##fast-call
                                                  hash-get
                                                  _%subst246800%_
                                                  _%id246787%_)
                                                 '#f)))
                                        (if _%$e246802%_
                                            _%$e246802%_
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Illegal key; missing substitution"
                                             _%key246766%_))))))
                              (if (##structure-instance-of?
                                   _%$%mark246788246794%_
                                   'gx#expander-mark::t)
                                  (let* ((_%$%e246792246808%_
                                          (##unchecked-structure-ref
                                           _%$%mark246788246794%_
                                           '1
                                           '#f
                                           '#f))
                                         (_%subst246811%_ _%$%e246792246808%_))
                                    (_%$%K246791246805%_ _%subst246811%_))
                                  (_%$%E246790246797%_))))))
                    (if (pair? _%$%key246767246775%_)
                        (let ((_%$%hd246772246816%_
                               (##car _%$%key246767246775%_))
                              (_%$%tl246773246818%_
                               (##cdr _%$%key246767246775%_)))
                          (let* ((_%id246821%_ _%$%hd246772246816%_)
                                 (_%mark246823%_ _%$%tl246773246818%_))
                            (_%$%K246771246813%_ _%mark246823%_ _%id246821%_)))
                        (_%$%else246769246783%_))))))
        (let* ((_%$%out246722246732%_ _%out246719%_)
               (_%$%E246724246735%_
                (lambda ()
                  (error '"No clause matching"
                         _%$%out246722246732%_
                         '((module-export ctx key phi _ _)))
                  '#!void))
               (_%$%K246725246742%_
                (lambda (_%phi246738%_ _%key246739%_ _%ctx246740%_)
                  (##fast-call
                   gx#core-context-resolve
                   (##fast-call
                    gx#core-context-shift
                    _%ctx246740%_
                    _%phi246738%_)
                   (_%subst246721%_ _%key246739%_)))))
          (if (##structure-direct-instance-of?
               _%$%out246722246732%_
               'gx#module-export::t)
              (let* ((_%$%e246726246745%_
                      (##unchecked-structure-ref
                       _%$%out246722246732%_
                       '1
                       '#f
                       '#f))
                     (_%ctx246748%_ _%$%e246726246745%_)
                     (_%$%e246727246750%_
                      (##unchecked-structure-ref
                       _%$%out246722246732%_
                       '2
                       '#f
                       '#f))
                     (_%key246753%_ _%$%e246727246750%_)
                     (_%$%e246728246755%_
                      (##unchecked-structure-ref
                       _%$%out246722246732%_
                       '3
                       '#f
                       '#f))
                     (_%phi246758%_ _%$%e246728246755%_)
                     (_%$%e246729246760%_
                      (##unchecked-structure-ref
                       _%$%out246722246732%_
                       '4
                       '#f
                       '#f))
                     (_%$%e246730246763%_
                      (##unchecked-structure-ref
                       _%$%out246722246732%_
                       '5
                       '#f
                       '#f)))
                (_%$%K246725246742%_
                 _%phi246758%_
                 _%key246753%_
                 _%ctx246748%_))
              (_%$%E246724246735%_))))))
  (define gx#core-module-export->import__%
    (lambda (_%out246645%_ _%rename246646%_ _%dphi246647%_)
      (let* ((_%$%out246648246658%_ _%out246645%_)
             (_%$%E246650246661%_
              (lambda ()
                (error '"No clause matching"
                       _%$%out246648246658%_
                       '((module-export ctx key phi name weak?)))
                '#!void))
             (_%$%K246651246673%_
              (lambda (_%weak?246664%_
                       _%name246665%_
                       _%phi246666%_
                       _%key246667%_
                       _%ctx246668%_)
                (##structure
                 gx#module-import::t
                 _%out246645%_
                 (let ((_%$e246670%_ _%rename246646%_))
                   (if _%$e246670%_ _%$e246670%_ _%name246665%_))
                 (fx+ _%phi246666%_ _%dphi246647%_)
                 _%weak?246664%_))))
        (if (##structure-direct-instance-of?
             _%$%out246648246658%_
             'gx#module-export::t)
            (let* ((_%$%e246652246676%_
                    (##unchecked-structure-ref
                     _%$%out246648246658%_
                     '1
                     '#f
                     '#f))
                   (_%ctx246679%_ _%$%e246652246676%_)
                   (_%$%e246653246681%_
                    (##unchecked-structure-ref
                     _%$%out246648246658%_
                     '2
                     '#f
                     '#f))
                   (_%key246684%_ _%$%e246653246681%_)
                   (_%$%e246654246686%_
                    (##unchecked-structure-ref
                     _%$%out246648246658%_
                     '3
                     '#f
                     '#f))
                   (_%phi246689%_ _%$%e246654246686%_)
                   (_%$%e246655246691%_
                    (##unchecked-structure-ref
                     _%$%out246648246658%_
                     '4
                     '#f
                     '#f))
                   (_%name246694%_ _%$%e246655246691%_)
                   (_%$%e246656246696%_
                    (##unchecked-structure-ref
                     _%$%out246648246658%_
                     '5
                     '#f
                     '#f))
                   (_%weak?246699%_ _%$%e246656246696%_))
              (_%$%K246651246673%_
               _%weak?246699%_
               _%name246694%_
               _%phi246689%_
               _%key246684%_
               _%ctx246679%_))
            (_%$%E246650246661%_)))))
  (define gx#core-module-export->import__0
    (lambda (_%out246704%_)
      (let* ((_%rename246706%_ '#f) (_%dphi246708%_ '0))
        (gx#core-module-export->import__%
         _%out246704%_
         _%rename246706%_
         _%dphi246708%_))))
  (define gx#core-module-export->import__1
    (lambda (_%out246710%_ _%rename246711%_)
      (let ((_%dphi246713%_ '0))
        (gx#core-module-export->import__%
         _%out246710%_
         _%rename246711%_
         _%dphi246713%_))))
  (define gx#core-module-export->import
    (lambda (_g249132_
             #!optional
             (_g249133_ '#!missing-argument)
             (_g249134_ '#!missing-argument))
      (cond ((##eq? _g249133_ '#!missing-argument)
             (gx#core-module-export->import__0 _g249132_))
            ((##eq? _g249134_ '#!missing-argument)
             (gx#core-module-export->import__1 _g249132_ _g249133_))
            (else
             (gx#core-module-export->import__%
              _g249132_
              _g249133_
              _g249134_)))))
  (define gx#core-expand-module%
    (lambda (_%stx246542%_)
      (letrec ((_%make-context246544%_
                (lambda (_%id246623%_)
                  (let* ((_%super246625%_ (gx#current-expander-context))
                         (_%bind-id246627%_
                          (##fast-call gx#stx-e _%id246623%_))
                         (_%mod-id246629%_
                          (if (##structure-instance-of?
                               _%super246625%_
                               'gx#module-context::t)
                              (make-symbol__1
                               (##unchecked-structure-ref
                                _%super246625%_
                                '1
                                '#f
                                '#f)
                               '"~"
                               _%bind-id246627%_)
                              _%bind-id246627%_))
                         (_%ns246631%_ (symbol->string _%mod-id246629%_))
                         (_%path246641%_
                          (if (##structure-instance-of?
                               _%super246625%_
                               'gx#module-context::t)
                              (let ((_%path246633%_
                                     (##unchecked-structure-ref
                                      _%super246625%_
                                      '7
                                      '#f
                                      '#f)))
                                (if (or (pair? _%path246633%_)
                                        (null? _%path246633%_))
                                    (cons _%bind-id246627%_ _%path246633%_)
                                    (if _%path246633%_
                                        (cons _%bind-id246627%_
                                              (cons _%path246633%_ '()))
                                        _%bind-id246627%_)))
                              _%bind-id246627%_))
                         (__obj249106
                          (##structure
                           gx#module-context::t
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
                    (gx#module-context:::init!
                     __obj249106
                     _%mod-id246629%_
                     _%super246625%_
                     _%ns246631%_
                     _%path246641%_)
                    __obj249106)))
               (_%valid-module-id?246545%_
                (lambda (_%id246598%_)
                  (let* ((_%str246600%_ (symbol->string _%id246598%_))
                         (_%len246602%_ (##string-length _%str246600%_)))
                    (if (##fx>= _%len246602%_ '1)
                        (let _%loop246605%_ ((_%index246607%_
                                              (let ((_g249063_
                                                     (##string-length
                                                      _%str246600%_))
                                                    (_g249064_ '1))
                                                (let ((_g249065_
                                                       (##fx-? _g249063_
                                                               _g249064_)))
                                                  (if _g249065_
                                                      _g249065_
                                                      (fx- _g249063_
                                                           _g249064_))))))
                          (if (fx>= _%index246607%_ '0)
                              (let ((_%c246609%_
                                     (string-ref
                                      _%str246600%_
                                      _%index246607%_)))
                                (if (or (and (##char>=? _%c246609%_ '#\a)
                                             (##char<=? _%c246609%_ '#\z))
                                        (and (##char>=? _%c246609%_ '#\A)
                                             (##char<=? _%c246609%_ '#\Z))
                                        (and (##char>=? _%c246609%_ '#\0)
                                             (##char<=? _%c246609%_ '#\9))
                                        (##char=? _%c246609%_ '#\_)
                                        (##char=? _%c246609%_ '#\-))
                                    (_%loop246605%_ (fx- _%index246607%_ '1))
                                    '#f))
                              '#t))
                        '#f)))))
        (let* ((_%$%e246546246556%_ _%stx246542%_)
               (_%$%E246548246560%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e246546246556%_)))
               (_%$%E246547246594%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e246546246556%_)
                      (let ((_%$%e246549246564%_
                             (##fast-call gx#syntax-e _%$%e246546246556%_)))
                        (let ((_%$%hd246550246567%_
                               (##car _%$%e246549246564%_))
                              (_%$%tl246551246569%_
                               (##cdr _%$%e246549246564%_)))
                          (if (##fast-call gx#stx-pair? _%$%tl246551246569%_)
                              (let ((_%$%e246552246572%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%tl246551246569%_)))
                                (let ((_%$%hd246553246575%_
                                       (##car _%$%e246552246572%_))
                                      (_%$%tl246554246577%_
                                       (##cdr _%$%e246552246572%_)))
                                  (let* ((_%id246580%_ _%$%hd246553246575%_)
                                         (_%body246582%_ _%$%tl246554246577%_))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%id246580%_)
                                             (##fast-call
                                              gx#stx-list?
                                              _%body246582%_))
                                        (if (_%valid-module-id?246545%_
                                             (##fast-call
                                              gx#stx-e
                                              (##fast-call
                                               gx#datum->syntax__0
                                               '#f
                                               'id)))
                                            (let* ((_%ctx246584%_
                                                    (_%make-context246544%_
                                                     _%id246580%_))
                                                   (_%body246586%_
                                                    (gx#core-expand-module-begin
                                                     _%body246582%_
                                                     _%ctx246584%_))
                                                   (_%body246588%_
                                                    (##fast-call
                                                     gx#core-quote-syntax__1
                                                     (##fast-call
                                                      gx#core-cons
                                                      '%#begin
                                                      _%body246586%_)
                                                     (##fast-call
                                                      gx#stx-source
                                                      _%stx246542%_))))
                                              (##unchecked-structure-set!
                                               _%ctx246584%_
                                               (##fast-call
                                                make-atomic-promise
                                                (lambda ()
                                                  (##fast-call
                                                   gx#eval-syntax*
                                                   _%body246588%_)))
                                               '10
                                               '#f
                                               '#f)
                                              (##unchecked-structure-set!
                                               _%ctx246584%_
                                               _%body246588%_
                                               '11
                                               '#f
                                               '#f)
                                              (##fast-call
                                               gx#core-bind-syntax!__0
                                               _%id246580%_
                                               _%ctx246584%_)
                                              (let ((_%super246592%_
                                                     (##unchecked-structure-ref
                                                      _%ctx246584%_
                                                      '3
                                                      '#f
                                                      '#f)))
                                                (if (##structure-instance-of?
                                                     _%super246592%_
                                                     'gx#module-context::t)
                                                    (##unchecked-structure-set!
                                                     _%super246592%_
                                                     (cons _%ctx246584%_
                                                           (##unchecked-structure-ref
                                                            _%super246592%_
                                                            '12
                                                            '#f
                                                            '#f))
                                                     '12
                                                     '#f
                                                     '#f)
                                                    '#!void))
                                              (##fast-call
                                               gx#core-quote-syntax__1
                                               (gx#core-list
                                                '%#module
                                                (##fast-call
                                                 gx#core-quote-syntax__0
                                                 _%id246580%_)
                                                _%body246588%_)
                                               (##fast-call
                                                gx#stx-source
                                                _%stx246542%_)))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"invalid module id; allowed characters are A-Z,a-z,0-9,_,-"
                                             _%stx246542%_
                                             (##fast-call
                                              gx#datum->syntax__0
                                              '#f
                                              'id)))
                                        (_%$%E246548246560%_)))))
                              (_%$%E246548246560%_))))
                      (_%$%E246548246560%_)))))
          (_%$%E246547246594%_)))))
  (define gx#core-expand-module-begin
    (lambda (_%body246506%_ _%ctx246507%_)
      (##fast-call
       call-with-parameters__1
       (lambda ()
         (##fast-call
          call-with-parameters__1
          (lambda ()
            (##fast-call
             call-with-parameters__1
             (lambda ()
               (gx#core-bind-feature!__1 'gerbil-module '#t)
               (let* ((_%stx246512%_
                       (##fast-call
                        gx#core-expand-head
                        (cons '%%begin-module _%body246506%_)))
                      (_%$%e246513246520%_ _%stx246512%_)
                      (_%$%E246515246524%_
                       (lambda ()
                         (gx#raise-syntax-error
                          '#f
                          '"Illegal module body expansion"
                          _%stx246512%_)))
                      (_%$%E246514246538%_
                       (lambda ()
                         (if (##fast-call gx#stx-pair? _%$%e246513246520%_)
                             (let ((_%$%e246516246528%_
                                    (##fast-call
                                     gx#syntax-e
                                     _%$%e246513246520%_)))
                               (let ((_%$%hd246517246531%_
                                      (##car _%$%e246516246528%_))
                                     (_%$%tl246518246533%_
                                      (##cdr _%$%e246516246528%_)))
                                 (if (and (##fast-call
                                           gx#identifier?
                                           _%$%hd246517246531%_)
                                          (##fast-call
                                           gx#core-identifier=?
                                           _%$%hd246517246531%_
                                           '%#begin-module))
                                     (let ((_%body246536%_
                                            _%$%tl246518246533%_))
                                       (if (##fast-call
                                            gx#sealed-syntax?
                                            _%stx246512%_)
                                           _%body246536%_
                                           (gx#core-expand-module-body
                                            _%body246536%_)))
                                     (_%$%E246515246524%_))))
                             (_%$%E246515246524%_)))))
                 (_%$%E246514246538%_)))
             gx#current-expander-phi
             '0))
          gx#current-expander-context
          _%ctx246507%_))
       gx#current-local-index
       (##fast-call gx#make-local-index))))
  (define gx#core-expand-module-body
    (lambda (_%body246152%_)
      (letrec* ((_%pending-types246154%_ '())
                (_%expand-special246157%_
                 (lambda (_%hd246288%_ _%K246289%_ _%rest246290%_ _%r246291%_)
                   (let* ((_%$%e246292246342%_ _%hd246288%_)
                          (_%$%E246337246346%_
                           (lambda ()
                             (_%K246289%_
                              _%rest246290%_
                              (cons (##fast-call
                                     gx#core-expand-top
                                     _%hd246288%_)
                                    _%r246291%_))))
                          (_%$%E246327246358%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e246292246342%_)
                                 (let ((_%$%e246338246350%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e246292246342%_)))
                                   (let ((_%$%hd246339246353%_
                                          (##car _%$%e246338246350%_))
                                         (_%$%tl246340246355%_
                                          (##cdr _%$%e246338246350%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd246339246353%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd246339246353%_
                                               '%#export))
                                         (_%K246289%_
                                          _%rest246290%_
                                          (cons _%hd246288%_ _%r246291%_))
                                         (_%$%E246337246346%_))))
                                 (_%$%E246337246346%_))))
                          (_%$%E246314246394%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e246292246342%_)
                                 (let ((_%$%e246328246362%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e246292246342%_)))
                                   (let ((_%$%hd246329246365%_
                                          (##car _%$%e246328246362%_))
                                         (_%$%tl246330246367%_
                                          (##cdr _%$%e246328246362%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd246329246365%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd246329246365%_
                                               '%#define-runtime))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl246330246367%_)
                                             (let ((_%$%e246331246370%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl246330246367%_)))
                                               (let ((_%$%hd246332246373%_
                                                      (##car _%$%e246331246370%_))
                                                     (_%$%tl246333246375%_
                                                      (##cdr _%$%e246331246370%_)))
                                                 (let ((_%id246378%_
                                                        _%$%hd246332246373%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl246333246375%_)
                                                       (let ((_%$%e246334246380%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl246333246375%_)))
                                                         (let ((_%$%hd246335246383%_
                                                                (##car _%$%e246334246380%_))
                                                               (_%$%tl246336246385%_
                                                                (##cdr _%$%e246334246380%_)))
                                                           (let* ((_%eid246388%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd246335246383%_)
                          (_%props246390%_ _%$%tl246336246385%_))
                     (if (and (##fast-call gx#identifier? _%id246378%_)
                              (##fast-call gx#identifier? _%eid246388%_)
                              (##fast-call gx#stx-list? _%props246390%_)
                              (not (##fast-call gx#stx-null? _%props246390%_)))
                         (let ((_%head246392%_
                                (##fast-call
                                 gx#core-expand-top
                                 (##fast-call
                                  gx#core-cons
                                  '%#define-runtime
                                  (cons _%id246378%_
                                        (cons _%eid246388%_ '()))))))
                           (set! _%pending-types246154%_
                                 (##fast-call
                                  gx#core-bind-head-properties!__%
                                  (##fast-call
                                   gx#resolve-identifier__0
                                   _%id246378%_)
                                  _%props246390%_
                                  _%pending-types246154%_
                                  '#t))
                           (_%K246289%_
                            _%rest246290%_
                            (cons _%head246392%_ _%r246291%_)))
                         (_%$%E246327246358%_)))))
               (_%$%E246327246358%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E246327246358%_))
                                         (_%$%E246327246358%_))))
                                 (_%$%E246327246358%_))))
                          (_%$%E246304246436%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e246292246342%_)
                                 (let ((_%$%e246315246398%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e246292246342%_)))
                                   (let ((_%$%hd246316246401%_
                                          (##car _%$%e246315246398%_))
                                         (_%$%tl246317246403%_
                                          (##cdr _%$%e246315246398%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd246316246401%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd246316246401%_
                                               '%#bind-runtime-properties!))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl246317246403%_)
                                             (let ((_%$%e246318246406%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl246317246403%_)))
                                               (let ((_%$%hd246319246409%_
                                                      (##car _%$%e246318246406%_))
                                                     (_%$%tl246320246411%_
                                                      (##cdr _%$%e246318246406%_)))
                                                 (if (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd246319246409%_)
                                                     (let ((_%$%e246324246414%_
                                                            (##fast-call
                                                             gx#syntax-e
                                                             _%$%hd246319246409%_)))
                                                       (let ((_%$%hd246325246417%_
                                                              (##car _%$%e246324246414%_))
                                                             (_%$%tl246326246419%_
                                                              (##cdr _%$%e246324246414%_)))
                                                         (let ((_%id246422%_
                                                                _%$%hd246325246417%_))
                                                           (if (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl246326246419%_)
                                                               (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            gx#stx-pair?
                            _%$%tl246320246411%_)
                           (let ((_%$%e246321246424%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl246320246411%_)))
                             (let ((_%$%hd246322246427%_
                                    (##car _%$%e246321246424%_))
                                   (_%$%tl246323246429%_
                                    (##cdr _%$%e246321246424%_)))
                               (let ((_%props246432%_ _%$%hd246322246427%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl246323246429%_)
                                     (let ((_%bind246434%_
                                            (##fast-call
                                             gx#resolve-identifier__0
                                             _%id246422%_)))
                                       (set! _%pending-types246154%_
                                             (##fast-call
                                              gx#core-bind-head-properties!__0
                                              _%bind246434%_
                                              _%props246432%_
                                              _%pending-types246154%_))
                                       (_%K246289%_
                                        _%rest246290%_
                                        _%r246291%_))
                                     (_%$%E246314246394%_)))))
                           (_%$%E246314246394%_))
                       (_%$%E246314246394%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E246314246394%_))))
                                             (_%$%E246314246394%_))
                                         (_%$%E246314246394%_))))
                                 (_%$%E246314246394%_))))
                          (_%$%E246294246468%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e246292246342%_)
                                 (let ((_%$%e246305246440%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e246292246342%_)))
                                   (let ((_%$%hd246306246443%_
                                          (##car _%$%e246305246440%_))
                                         (_%$%tl246307246445%_
                                          (##cdr _%$%e246305246440%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd246306246443%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd246306246443%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl246307246445%_)
                                             (let ((_%$%e246308246448%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl246307246445%_)))
                                               (let ((_%$%hd246309246451%_
                                                      (##car _%$%e246308246448%_))
                                                     (_%$%tl246310246453%_
                                                      (##cdr _%$%e246308246448%_)))
                                                 (let ((_%hd-bind246456%_
                                                        _%$%hd246309246451%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl246310246453%_)
                                                       (let ((_%$%e246311246458%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl246310246453%_)))
                                                         (let ((_%$%hd246312246461%_
                                                                (##car _%$%e246311246458%_))
                                                               (_%$%tl246313246463%_
                                                                (##cdr _%$%e246311246458%_)))
                                                           (let ((_%expr246466%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd246312246461%_))
                     (if (##fast-call gx#stx-null? _%$%tl246313246463%_)
                         (if (##fast-call
                              gx#core-bind-values?
                              _%hd-bind246456%_)
                             (begin
                               (##fast-call
                                gx#core-bind-values!__0
                                _%hd-bind246456%_)
                               (_%K246289%_
                                _%rest246290%_
                                (cons _%hd246288%_ _%r246291%_)))
                             (_%$%E246304246436%_))
                         (_%$%E246304246436%_)))))
               (_%$%E246304246436%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E246304246436%_))
                                         (_%$%E246304246436%_))))
                                 (_%$%E246304246436%_))))
                          (_%$%E246293246502%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e246292246342%_)
                                 (let ((_%$%e246295246472%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e246292246342%_)))
                                   (let ((_%$%hd246296246475%_
                                          (##car _%$%e246295246472%_))
                                         (_%$%tl246297246477%_
                                          (##cdr _%$%e246295246472%_)))
                                     (if (and (##fast-call
                                               gx#identifier?
                                               _%$%hd246296246475%_)
                                              (##fast-call
                                               gx#core-identifier=?
                                               _%$%hd246296246475%_
                                               '%#define-values))
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl246297246477%_)
                                             (let ((_%$%e246298246480%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl246297246477%_)))
                                               (let ((_%$%hd246299246483%_
                                                      (##car _%$%e246298246480%_))
                                                     (_%$%tl246300246485%_
                                                      (##cdr _%$%e246298246480%_)))
                                                 (let ((_%hd-bind246488%_
                                                        _%$%hd246299246483%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl246300246485%_)
                                                       (let ((_%$%e246301246490%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl246300246485%_)))
                                                         (let ((_%$%hd246302246493%_
                                                                (##car _%$%e246301246490%_))
                                                               (_%$%tl246303246495%_
                                                                (##cdr _%$%e246301246490%_)))
                                                           (let* ((_%expr246498%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd246302246493%_)
                          (_%props246500%_ _%$%tl246303246495%_))
                     (if (and (##fast-call
                               gx#core-bind-values?
                               _%hd-bind246488%_)
                              (##fast-call gx#stx-list? _%props246500%_)
                              (not (##fast-call gx#stx-null? _%props246500%_)))
                         (begin
                           (##fast-call
                            gx#core-bind-values!__0
                            _%hd-bind246488%_)
                           (_%K246289%_
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#bind-runtime-properties!
                                   (cons _%hd-bind246488%_
                                         (cons _%props246500%_ '())))
                                  _%rest246290%_)
                            (cons (##fast-call
                                   gx#core-cons
                                   '%#define-values
                                   (cons _%hd-bind246488%_
                                         (cons _%expr246498%_ '())))
                                  _%r246291%_)))
                         (_%$%E246294246468%_)))))
               (_%$%E246294246468%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E246294246468%_))
                                         (_%$%E246294246468%_))))
                                 (_%$%E246294246468%_)))))
                     (_%$%E246293246502%_))))
                (_%expand-body246158%_
                 (lambda (_%rbody246162%_)
                   (let _%lp246164%_ ((_%rest246166%_ _%rbody246162%_)
                                      (_%body246167%_ '()))
                     (let* ((_%$%rest246168246176%_ _%rest246166%_)
                            (_%$%else246170246184%_ (lambda () _%body246167%_))
                            (_%$%K246172246276%_
                             (lambda (_%rest246187%_ _%hd246188%_)
                               (let* ((_%$%e246189246210%_ _%hd246188%_)
                                      (_%$%E246205246214%_
                                       (lambda ()
                                         (_%lp246164%_
                                          _%rest246187%_
                                          (cons (##fast-call
                                                 gx#core-expand-expression
                                                 _%hd246188%_)
                                                _%body246167%_))))
                                      (_%$%E246201246228%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e246189246210%_)
                                             (let ((_%$%e246206246218%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e246189246210%_)))
                                               (let ((_%$%hd246207246221%_
                                                      (##car _%$%e246206246218%_))
                                                     (_%$%tl246208246223%_
                                                      (##cdr _%$%e246206246218%_)))
                                                 (let ((_%form246226%_
                                                        _%$%hd246207246221%_))
                                                   (if (##fast-call
                                                        gx#core-bound-identifier?__%
                                                        _%form246226%_
                                                        gx#special-form-binding?)
                                                       (_%lp246164%_
                                                        _%rest246187%_
                                                        (cons _%hd246188%_
                                                              _%body246167%_))
                                                       (_%$%E246205246214%_)))))
                                             (_%$%E246205246214%_))))
                                      (_%$%E246191246240%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e246189246210%_)
                                             (let ((_%$%e246202246232%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e246189246210%_)))
                                               (let ((_%$%hd246203246235%_
                                                      (##car _%$%e246202246232%_))
                                                     (_%$%tl246204246237%_
                                                      (##cdr _%$%e246202246232%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd246203246235%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd246203246235%_
                                                           '%#export))
                                                     (_%lp246164%_
                                                      _%rest246187%_
                                                      (cons (gx#core-expand-export%__0
                                                             _%hd246188%_)
                                                            _%body246167%_))
                                                     (_%$%E246201246228%_))))
                                             (_%$%E246201246228%_))))
                                      (_%$%E246190246272%_
                                       (lambda ()
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%e246189246210%_)
                                             (let ((_%$%e246192246244%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%e246189246210%_)))
                                               (let ((_%$%hd246193246247%_
                                                      (##car _%$%e246192246244%_))
                                                     (_%$%tl246194246249%_
                                                      (##cdr _%$%e246192246244%_)))
                                                 (if (and (##fast-call
                                                           gx#identifier?
                                                           _%$%hd246193246247%_)
                                                          (##fast-call
                                                           gx#core-identifier=?
                                                           _%$%hd246193246247%_
                                                           '%#define-values))
                                                     (if (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl246194246249%_)
                                                         (let ((_%$%e246195246252%_
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#syntax-e
                         _%$%tl246194246249%_)))
                   (let ((_%$%hd246196246255%_ (##car _%$%e246195246252%_))
                         (_%$%tl246197246257%_ (##cdr _%$%e246195246252%_)))
                     (let ((_%hd-bind246260%_ _%$%hd246196246255%_))
                       (if (##fast-call gx#stx-pair? _%$%tl246197246257%_)
                           (let ((_%$%e246198246262%_
                                  (##fast-call
                                   gx#syntax-e
                                   _%$%tl246197246257%_)))
                             (let ((_%$%hd246199246265%_
                                    (##car _%$%e246198246262%_))
                                   (_%$%tl246200246267%_
                                    (##cdr _%$%e246198246262%_)))
                               (let ((_%expr246270%_ _%$%hd246199246265%_))
                                 (if (##fast-call
                                      gx#stx-null?
                                      _%$%tl246200246267%_)
                                     (_%lp246164%_
                                      _%rest246187%_
                                      (cons (##fast-call
                                             gx#core-quote-syntax__1
                                             (gx#core-list
                                              '%#define-values
                                              (##fast-call
                                               gx#core-quote-bind-values
                                               _%hd-bind246260%_)
                                              (##fast-call
                                               gx#core-expand-expression
                                               _%expr246270%_))
                                             (##fast-call
                                              gx#stx-source
                                              _%hd246188%_))
                                            _%body246167%_))
                                     (_%$%E246191246240%_)))))
                           (_%$%E246191246240%_)))))
                 (_%$%E246191246240%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E246191246240%_))))
                                             (_%$%E246191246240%_)))))
                                 (_%$%E246190246272%_)))))
                       (if (pair? _%$%rest246168246176%_)
                           (let ((_%$%hd246173246279%_
                                  (##car _%$%rest246168246176%_))
                                 (_%$%tl246174246281%_
                                  (##cdr _%$%rest246168246176%_)))
                             (let* ((_%hd246284%_ _%$%hd246173246279%_)
                                    (_%rest246286%_ _%$%tl246174246281%_))
                               (_%$%K246172246276%_
                                _%rest246286%_
                                _%hd246284%_)))
                           (_%$%else246170246184%_)))))))
        (let ((_%heads246160%_
               (##fast-call
                gx#core-expand-block__%
                (cons '%#begin-module _%body246152%_)
                _%expand-special246157%_
                '#f
                values)))
          (##fast-call gx#core-bind-pending-types! _%pending-types246154%_)
          (_%expand-body246158%_ _%heads246160%_)))))
  (define gx#core-expand-import/export
    (lambda (_%stx245993%_
             _%expanded?245994%_
             _%method245995%_
             _%current-phi245996%_
             _%expand1245997%_)
      (letrec ((_%K245999%_
                (lambda (_%rest246119%_ _%r246120%_)
                  (let* ((_%$%e246121246128%_ _%rest246119%_)
                         (_%$%E246123246132%_ (lambda () _%r246120%_))
                         (_%$%E246122246148%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e246121246128%_)
                                (let ((_%$%e246124246136%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e246121246128%_)))
                                  (let ((_%$%hd246125246139%_
                                         (##car _%$%e246124246136%_))
                                        (_%$%tl246126246141%_
                                         (##cdr _%$%e246124246136%_)))
                                    (let* ((_%hd246144%_ _%$%hd246125246139%_)
                                           (_%rest246146%_
                                            _%$%tl246126246141%_))
                                      (_%step246000%_
                                       _%hd246144%_
                                       _%rest246146%_
                                       _%r246120%_))))
                                (_%$%E246123246132%_)))))
                    (_%$%E246122246148%_))))
               (_%step246000%_
                (lambda (_%hd246033%_ _%rest246034%_ _%r246035%_)
                  (let* ((_%$%e246036246054%_ _%hd246033%_)
                         (_%$%E246049246058%_
                          (lambda ()
                            (if (_%expanded?245994%_
                                 (##fast-call gx#stx-e _%hd246033%_))
                                (_%K245999%_
                                 _%rest246034%_
                                 (cons (##fast-call gx#stx-e _%hd246033%_)
                                       _%r246035%_))
                                (_%expand1245997%_
                                 _%hd246033%_
                                 _%K245999%_
                                 _%rest246034%_
                                 _%r246035%_))))
                         (_%$%E246045246074%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e246036246054%_)
                                (let ((_%$%e246050246062%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e246036246054%_)))
                                  (let ((_%$%hd246051246065%_
                                         (##car _%$%e246050246062%_))
                                        (_%$%tl246052246067%_
                                         (##cdr _%$%e246050246062%_)))
                                    (let* ((_%macro246070%_
                                            _%$%hd246051246065%_)
                                           (_%body246072%_
                                            _%$%tl246052246067%_))
                                      (if (##fast-call
                                           gx#core-bound-identifier?__%
                                           _%macro246070%_
                                           gx#syntax-binding?)
                                          (_%K245999%_
                                           (cons (##fast-call
                                                  gx#core-apply-expander__%
                                                  (##fast-call
                                                   gx#syntax-local-e__0
                                                   _%macro246070%_)
                                                  _%hd246033%_
                                                  _%method245995%_)
                                                 _%rest246034%_)
                                           _%r246035%_)
                                          (_%$%E246049246058%_)))))
                                (_%$%E246049246058%_))))
                         (_%$%E246038246088%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e246036246054%_)
                                (let ((_%$%e246046246078%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e246036246054%_)))
                                  (let ((_%$%hd246047246081%_
                                         (##car _%$%e246046246078%_))
                                        (_%$%tl246048246083%_
                                         (##cdr _%$%e246046246078%_)))
                                    (if (eq? (##fast-call
                                              gx#stx-e
                                              _%$%hd246047246081%_)
                                             'begin:)
                                        (let ((_%body246086%_
                                               _%$%tl246048246083%_))
                                          (_%K245999%_
                                           (##fast-call
                                            gx#stx-foldr
                                            cons
                                            _%rest246034%_
                                            _%body246086%_)
                                           _%r246035%_))
                                        (_%$%E246045246074%_))))
                                (_%$%E246045246074%_))))
                         (_%$%E246037246115%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e246036246054%_)
                                (let ((_%$%e246039246092%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e246036246054%_)))
                                  (let ((_%$%hd246040246095%_
                                         (##car _%$%e246039246092%_))
                                        (_%$%tl246041246097%_
                                         (##cdr _%$%e246039246092%_)))
                                    (if (eq? (##fast-call
                                              gx#stx-e
                                              _%$%hd246040246095%_)
                                             'phi:)
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl246041246097%_)
                                            (let ((_%$%e246042246100%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl246041246097%_)))
                                              (let ((_%$%hd246043246103%_
                                                     (##car _%$%e246042246100%_))
                                                    (_%$%tl246044246105%_
                                                     (##cdr _%$%e246042246100%_)))
                                                (let* ((_%dphi246108%_
                                                        _%$%hd246043246103%_)
                                                       (_%body246110%_
                                                        _%$%tl246044246105%_))
                                                  (if (##fast-call
                                                       gx#stx-fixnum?
                                                       _%dphi246108%_)
                                                      (let ((_%rbody246113%_
                                                             (##fast-call
                                                              call-with-parameters__1
                                                              (lambda ()
                                                                (_%K245999%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%body246110%_
                         '()))
                      _%current-phi245996%_
                      (fx+ (##fast-call gx#stx-e _%dphi246108%_)
                           (_%current-phi245996%_)))))
                (_%K245999%_
                 _%rest246034%_
                 (append _%rbody246113%_ _%r246035%_)))
              (_%$%E246038246088%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%$%E246038246088%_))
                                        (_%$%E246038246088%_))))
                                (_%$%E246038246088%_)))))
                    (_%$%E246037246115%_)))))
        (let* ((_%$%e246001246008%_ _%stx245993%_)
               (_%$%E246003246012%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e246001246008%_)))
               (_%$%E246002246029%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e246001246008%_)
                      (let ((_%$%e246004246016%_
                             (##fast-call gx#syntax-e _%$%e246001246008%_)))
                        (let ((_%$%hd246005246019%_
                               (##car _%$%e246004246016%_))
                              (_%$%tl246006246021%_
                               (##cdr _%$%e246004246016%_)))
                          (let ((_%body246024%_ _%$%tl246006246021%_))
                            (if (_%current-phi245996%_)
                                (_%K245999%_ _%body246024%_ '())
                                (##fast-call
                                 call-with-parameters__1
                                 (lambda () (_%K245999%_ _%body246024%_ '()))
                                 _%current-phi245996%_
                                 (gx#current-expander-phi))))))
                      (_%$%E246003246012%_)))))
          (_%$%E246002246029%_)))))
  (define gx#core-expand-import%__%
    (lambda (_%stx245643%_ _%internal-expand?245644%_)
      (letrec ((_%expand1245646%_
                (lambda (_%hd245965%_ _%K245966%_ _%rest245967%_ _%r245968%_)
                  (if (gx#core-bound-module? _%hd245965%_)
                      (_%import1245647%_
                       (##fast-call gx#syntax-local-e__0 _%hd245965%_)
                       _%K245966%_
                       _%rest245967%_
                       _%r245968%_)
                      (if (gx#core-library-module-path? _%hd245965%_)
                          (_%import1245647%_
                           (gx#import-module__0
                            (gx#core-resolve-library-module-path__0
                             _%hd245965%_))
                           _%K245966%_
                           _%rest245967%_
                           _%r245968%_)
                          (if (gx#core-library-relative-module-path?
                               _%hd245965%_)
                              (_%import1245647%_
                               (gx#import-module__0
                                (gx#core-resolve-library-relative-module-path
                                 _%hd245965%_))
                               _%K245966%_
                               _%rest245967%_
                               _%r245968%_)
                              (let ((_%e245974%_
                                     (##fast-call gx#stx-e _%hd245965%_)))
                                (if (pair? _%e245974%_)
                                    (let ((_%$e245977%_
                                           (##fast-call
                                            gx#stx-e
                                            (##car _%e245974%_))))
                                      (if (eq? 'spec: _%$e245977%_)
                                          (_%import-spec245650%_
                                           _%hd245965%_
                                           _%K245966%_
                                           _%rest245967%_
                                           _%r245968%_)
                                          (if (eq? 'in: _%$e245977%_)
                                              (_%import-submodule245648%_
                                               _%hd245965%_
                                               _%K245966%_
                                               _%rest245967%_
                                               _%r245968%_)
                                              (if (eq? 'runtime: _%$e245977%_)
                                                  (_%import-runtime245649%_
                                                   _%hd245965%_
                                                   _%K245966%_
                                                   _%rest245967%_
                                                   _%r245968%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; illegal import"
                                                   _%stx245643%_
                                                   _%hd245965%_)))))
                                    (if (string? _%e245974%_)
                                        (_%import1245647%_
                                         (gx#import-module__0
                                          (gx#core-resolve-module-path__%
                                           _%hd245965%_
                                           (##fast-call
                                            gx#stx-source
                                            _%stx245643%_)))
                                         _%K245966%_
                                         _%rest245967%_
                                         _%r245968%_)
                                        (if (##structure-instance-of?
                                             _%e245974%_
                                             'gx#module-context::t)
                                            (_%K245966%_
                                             _%rest245967%_
                                             (cons _%e245974%_ _%r245968%_))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; illegal import"
                                             _%stx245643%_
                                             _%hd245965%_))))))))))
               (_%import1245647%_
                (lambda (_%ctx245954%_ _%K245955%_ _%rest245956%_ _%r245957%_)
                  (let ((_%dphi245959%_
                         (fx- (gx#current-import-expander-phi)
                              (gx#current-expander-phi))))
                    (_%K245955%_
                     _%rest245956%_
                     (cons (##structure
                            gx#import-set::t
                            _%ctx245954%_
                            _%dphi245959%_
                            (map (lambda (_%$%g245960245962%_)
                                   (gx#core-module-export->import__%
                                    _%$%g245960245962%_
                                    '#f
                                    _%dphi245959%_))
                                 (##unchecked-structure-ref
                                  _%ctx245954%_
                                  '9
                                  '#f
                                  '#f)))
                           _%r245957%_)))))
               (_%import-submodule245648%_
                (lambda (_%hd245921%_ _%K245922%_ _%rest245923%_ _%r245924%_)
                  (let* ((_%$%e245925245932%_ _%hd245921%_)
                         (_%$%E245927245936%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e245925245932%_)))
                         (_%$%E245926245950%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e245925245932%_)
                                (let ((_%$%e245928245940%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e245925245932%_)))
                                  (let ((_%$%hd245929245943%_
                                         (##car _%$%e245928245940%_))
                                        (_%$%tl245930245945%_
                                         (##cdr _%$%e245928245940%_)))
                                    (let ((_%spath245948%_
                                           _%$%tl245930245945%_))
                                      (_%import1245647%_
                                       (_%import-spec-source245651%_
                                        _%spath245948%_)
                                       _%K245922%_
                                       _%rest245923%_
                                       _%r245924%_))))
                                (_%$%E245927245936%_)))))
                    (_%$%E245926245950%_))))
               (_%import-runtime245649%_
                (lambda (_%hd245888%_ _%K245889%_ _%rest245890%_ _%r245891%_)
                  (let* ((_%$%e245892245899%_ _%hd245888%_)
                         (_%$%E245894245903%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e245892245899%_)))
                         (_%$%E245893245917%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e245892245899%_)
                                (let ((_%$%e245895245907%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e245892245899%_)))
                                  (let ((_%$%hd245896245910%_
                                         (##car _%$%e245895245907%_))
                                        (_%$%tl245897245912%_
                                         (##cdr _%$%e245895245907%_)))
                                    (let ((_%spath245915%_
                                           _%$%tl245897245912%_))
                                      (_%K245889%_
                                       _%rest245890%_
                                       (cons (_%import-spec-source245651%_
                                              _%spath245915%_)
                                             _%r245891%_)))))
                                (_%$%E245894245903%_)))))
                    (_%$%E245893245917%_))))
               (_%import-spec245650%_
                (lambda (_%hd245726%_ _%K245727%_ _%rest245728%_ _%r245729%_)
                  (let* ((_%$%e245730245747%_ _%hd245726%_)
                         (_%$%E245739245751%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e245730245747%_)))
                         (_%$%E245732245862%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e245730245747%_)
                                (let ((_%$%e245740245755%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e245730245747%_)))
                                  (let ((_%$%hd245741245758%_
                                         (##car _%$%e245740245755%_))
                                        (_%$%tl245742245760%_
                                         (##cdr _%$%e245740245755%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%tl245742245760%_)
                                        (let ((_%$%e245743245763%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%tl245742245760%_)))
                                          (let ((_%$%hd245744245766%_
                                                 (##car _%$%e245743245763%_))
                                                (_%$%tl245745245768%_
                                                 (##cdr _%$%e245743245763%_)))
                                            (let* ((_%path245771%_
                                                    _%$%hd245744245766%_)
                                                   (_%specs245773%_
                                                    _%$%tl245745245768%_))
                                              (let ((_%src-ctx245775%_
                                                     (_%import-spec-source245651%_
                                                      _%path245771%_))
                                                    (_%exports245776%_
                                                     (##fast-call
                                                      make-hash-table__%
                                                      '#f
                                                      absent-value
                                                      absent-value
                                                      absent-value
                                                      absent-value
                                                      absent-value
                                                      absent-value
                                                      absent-value))
                                                    (_%specs245777%_
                                                     (##fast-call
                                                      gx#syntax->list
                                                      _%specs245773%_)))
                                                (for-each
                                                 (lambda (_%out245779%_)
                                                   (##fast-call
                                                    hash-put!
                                                    _%exports245776%_
                                                    (cons (##unchecked-structure-ref
                                                           _%out245779%_
                                                           '3
                                                           '#f
                                                           '#f)
                                                          (##unchecked-structure-ref
                                                           _%out245779%_
                                                           '4
                                                           '#f
                                                           '#f))
                                                    _%out245779%_))
                                                 (##unchecked-structure-ref
                                                  _%src-ctx245775%_
                                                  '9
                                                  '#f
                                                  '#f))
                                                (_%K245727%_
                                                 _%rest245728%_
                                                 (##fast-call
                                                  foldl__0
                                                  (lambda (_%spec245781%_
                                                           _%r245782%_)
                                                    (let* ((_%$%e245783245799%_
                                                            _%spec245781%_)
                                                           (_%$%E245785245803%_
                                                            (lambda ()
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid syntax-case clause"
                                                               _%$%e245783245799%_)))
                                                           (_%$%E245784245858%_
                                                            (lambda ()
                                                              (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#stx-pair?
                           _%$%e245783245799%_)
                          (let ((_%$%e245786245807%_
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%e245783245799%_)))
                            (let ((_%$%hd245787245810%_
                                   (##car _%$%e245786245807%_))
                                  (_%$%tl245788245812%_
                                   (##cdr _%$%e245786245807%_)))
                              (let ((_%phi245815%_ _%$%hd245787245810%_))
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%tl245788245812%_)
                                    (let ((_%$%e245789245817%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%tl245788245812%_)))
                                      (let ((_%$%hd245790245820%_
                                             (##car _%$%e245789245817%_))
                                            (_%$%tl245791245822%_
                                             (##cdr _%$%e245789245817%_)))
                                        (let ((_%name245825%_
                                               _%$%hd245790245820%_))
                                          (if (##fast-call
                                               gx#stx-pair?
                                               _%$%tl245791245822%_)
                                              (let ((_%$%e245792245827%_
                                                     (##fast-call
                                                      gx#syntax-e
                                                      _%$%tl245791245822%_)))
                                                (let ((_%$%hd245793245830%_
                                                       (##car _%$%e245792245827%_))
                                                      (_%$%tl245794245832%_
                                                       (##cdr _%$%e245792245827%_)))
                                                  (let ((_%src-phi245835%_
                                                         _%$%hd245793245830%_))
                                                    (if (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl245794245832%_)
                                                        (let ((_%$%e245795245837%_
                                                               (##fast-call
                                                                gx#syntax-e
                                                                _%$%tl245794245832%_)))
                                                          (let ((_%$%hd245796245840%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e245795245837%_))
                        (_%$%tl245797245842%_ (##cdr _%$%e245795245837%_)))
                    (let ((_%src-name245845%_ _%$%hd245796245840%_))
                      (if (##fast-call gx#stx-null? _%$%tl245797245842%_)
                          (if (and (##fast-call
                                    gx#stx-fixnum?
                                    _%src-phi245835%_)
                                   (##fast-call
                                    gx#identifier?
                                    _%src-name245845%_)
                                   (##fast-call gx#stx-fixnum? _%phi245815%_)
                                   (##fast-call gx#identifier? _%name245825%_))
                              (let ((_%src-phi245847%_
                                     (##fast-call gx#stx-e _%src-phi245835%_))
                                    (_%src-name245848%_
                                     (##fast-call
                                      gx#core-identifier-key
                                      _%src-name245845%_))
                                    (_%phi245849%_
                                     (##fast-call gx#stx-e _%phi245815%_))
                                    (_%name245850%_
                                     (##fast-call
                                      gx#core-identifier-key
                                      _%name245825%_)))
                                (let ((_%$e245852%_
                                       (##fast-call
                                        hash-get
                                        _%exports245776%_
                                        (cons _%src-phi245847%_
                                              _%src-name245848%_))))
                                  (if _%$e245852%_
                                      (let ((_%out245855%_ _%$e245852%_))
                                        (cons (gx#core-module-export->import__%
                                               _%out245855%_
                                               _%name245850%_
                                               (fx- _%phi245849%_
                                                    _%src-phi245847%_))
                                              _%r245782%_))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; no matching export"
                                       _%stx245643%_
                                       _%hd245726%_))))
                              (_%$%E245785245803%_))
                          (_%$%E245785245803%_)))))
                (_%$%E245785245803%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%E245785245803%_)))))
                                    (_%$%E245785245803%_)))))
                          (_%$%E245785245803%_)))))
              (_%$%E245784245858%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%r245729%_
                                                  _%specs245777%_))))))
                                        (_%$%E245739245751%_))))
                                (_%$%E245739245751%_))))
                         (_%$%E245731245884%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e245730245747%_)
                                (let ((_%$%e245733245866%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e245730245747%_)))
                                  (let ((_%$%hd245734245869%_
                                         (##car _%$%e245733245866%_))
                                        (_%$%tl245735245871%_
                                         (##cdr _%$%e245733245866%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%tl245735245871%_)
                                        (let ((_%$%e245736245874%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%tl245735245871%_)))
                                          (let ((_%$%hd245737245877%_
                                                 (##car _%$%e245736245874%_))
                                                (_%$%tl245738245879%_
                                                 (##cdr _%$%e245736245874%_)))
                                            (let ((_%path245882%_
                                                   _%$%hd245737245877%_))
                                              (if (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl245738245879%_)
                                                  (_%K245727%_
                                                   _%rest245728%_
                                                   (cons (_%import-spec-source245651%_
                                                          _%path245882%_)
                                                         _%r245729%_))
                                                  (_%$%E245732245862%_)))))
                                        (_%$%E245732245862%_))))
                                (_%$%E245732245862%_)))))
                    (_%$%E245731245884%_))))
               (_%import-spec-source245651%_
                (lambda (_%spath245724%_)
                  (gx#core-import-nested-module
                   _%spath245724%_
                   _%stx245643%_)))
               (_%import!245652%_
                (lambda (_%rbody245665%_)
                  (letrec* ((_%current-ctx245667%_
                             (gx#current-expander-context))
                            (_%deps245672%_ (make-hash-table-eq))
                            (_%bind!245673%_
                             (lambda (_%hd245722%_)
                               (gx#core-bind-import!__1
                                _%hd245722%_
                                _%current-ctx245667%_))))
                    (let _%lp245675%_ ((_%rest245677%_ _%rbody245665%_)
                                       (_%body245678%_ '()))
                      (let* ((_%$%rest245679245687%_ _%rest245677%_)
                             (_%$%else245681245698%_
                              (lambda ()
                                (if (##structure-instance-of?
                                     _%current-ctx245667%_
                                     'gx#module-context::t)
                                    (##unchecked-structure-set!
                                     _%current-ctx245667%_
                                     (##fast-call
                                      foldl__0
                                      cons
                                      (##unchecked-structure-ref
                                       _%current-ctx245667%_
                                       '8
                                       '#f
                                       '#f)
                                      _%body245678%_)
                                     '8
                                     '#f
                                     '#f)
                                    '#!void)
                                (##fast-call
                                 hash-for-each
                                 (lambda (_%ctx245695%_ _%_245696%_)
                                   (gx#eval-module _%ctx245695%_))
                                 _%deps245672%_)
                                _%body245678%_))
                             (_%$%K245683245710%_
                              (lambda (_%rest245701%_ _%hd245702%_)
                                (if (##structure-direct-instance-of?
                                     _%hd245702%_
                                     'gx#module-import::t)
                                    (let ()
                                      (_%bind!245673%_ _%hd245702%_)
                                      (if (and (fxpositive?
                                                (##unchecked-structure-ref
                                                 _%hd245702%_
                                                 '3
                                                 '#f
                                                 '#f))
                                               (fxzero? (##unchecked-structure-ref
                                                         (##unchecked-structure-ref
                                                          _%hd245702%_
                                                          '1
                                                          '#f
                                                          '#f)
                                                         '3
                                                         '#f
                                                         '#f)))
                                          (##fast-call
                                           hash-put!
                                           _%deps245672%_
                                           (##unchecked-structure-ref
                                            (##unchecked-structure-ref
                                             _%hd245702%_
                                             '1
                                             '#f
                                             '#f)
                                            '1
                                            '#f
                                            '#f)
                                           '#t)
                                          '#!void))
                                    (if (##structure-direct-instance-of?
                                         _%hd245702%_
                                         'gx#import-set::t)
                                        (let ()
                                          (for-each
                                           _%bind!245673%_
                                           (##unchecked-structure-ref
                                            _%hd245702%_
                                            '3
                                            '#f
                                            '#f))
                                          (if (fxpositive?
                                               (##unchecked-structure-ref
                                                _%hd245702%_
                                                '2
                                                '#f
                                                '#f))
                                              (##fast-call
                                               hash-put!
                                               _%deps245672%_
                                               (##unchecked-structure-ref
                                                _%hd245702%_
                                                '1
                                                '#f
                                                '#f)
                                               '#t)
                                              '#!void))
                                        (let ((_%$e245706%_
                                               (##structure-instance-of?
                                                _%hd245702%_
                                                'gx#module-context::t)))
                                          (if _%$e245706%_
                                              _%$e245706%_
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Unexpected import"
                                               _%stx245643%_
                                               _%hd245702%_)))))
                                (_%lp245675%_
                                 _%rest245701%_
                                 (cons _%hd245702%_ _%body245678%_)))))
                        (if (pair? _%$%rest245679245687%_)
                            (let ((_%$%hd245684245713%_
                                   (##car _%$%rest245679245687%_))
                                  (_%$%tl245685245715%_
                                   (##cdr _%$%rest245679245687%_)))
                              (let* ((_%hd245718%_ _%$%hd245684245713%_)
                                     (_%rest245720%_ _%$%tl245685245715%_))
                                (_%$%K245683245710%_
                                 _%rest245720%_
                                 _%hd245718%_)))
                            (_%$%else245681245698%_)))))))
               (_%expanded-import?245653%_
                (lambda (_%e245657%_)
                  (let ((_%$e245659%_
                         (##structure-direct-instance-of?
                          _%e245657%_
                          'gx#import-set::t)))
                    (if _%$e245659%_
                        _%$e245659%_
                        (let ((_%$e245662%_
                               (##structure-direct-instance-of?
                                _%e245657%_
                                'gx#module-import::t)))
                          (if _%$e245662%_
                              _%$e245662%_
                              (##structure-instance-of?
                               _%e245657%_
                               'gx#module-context::t))))))))
        (let ((_%rbody245655%_
               (gx#core-expand-import/export
                _%stx245643%_
                _%expanded-import?245653%_
                'apply-import-expander
                gx#current-import-expander-phi
                _%expand1245646%_)))
          (if _%internal-expand?245644%_
              (reverse _%rbody245655%_)
              (##fast-call
               gx#core-quote-syntax__1
               (##fast-call
                gx#core-cons
                '%#import
                (_%import!245652%_ _%rbody245655%_))
               (##fast-call gx#stx-source _%stx245643%_)))))))
  (define gx#core-expand-import%__0
    (lambda (_%stx245986%_)
      (let ((_%internal-expand?245988%_ '#f))
        (gx#core-expand-import%__% _%stx245986%_ _%internal-expand?245988%_))))
  (define gx#core-expand-import%
    (lambda (_g249135_ #!optional (_g249136_ '#!missing-argument))
      (cond ((##eq? _g249136_ '#!missing-argument)
             (gx#core-expand-import%__0 _g249135_))
            (else (gx#core-expand-import%__% _g249135_ _g249136_)))))
  (define gx#core-import-nested-module
    (lambda (_%spath245570%_ _%where245571%_)
      (let* ((_%$%e245572245579%_ _%spath245570%_)
             (_%$%E245574245583%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245572245579%_)))
             (_%$%E245573245638%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245572245579%_)
                    (let ((_%$%e245575245587%_
                           (##fast-call gx#syntax-e _%$%e245572245579%_)))
                      (let ((_%$%hd245576245590%_ (##car _%$%e245575245587%_))
                            (_%$%tl245577245592%_ (##cdr _%$%e245575245587%_)))
                        (let* ((_%origin245595%_ _%$%hd245576245590%_)
                               (_%sub245597%_ _%$%tl245577245592%_)
                               (_%origin-ctx245599%_
                                (if (##fast-call
                                     gx#stx-false?
                                     _%origin245595%_)
                                    (gx#current-expander-context)
                                    (gx#import-module__0 _%origin245595%_))))
                          (let _%lp245601%_ ((_%rest245603%_ _%sub245597%_)
                                             (_%ctx245604%_
                                              _%origin-ctx245599%_))
                            (let* ((_%$%e245605245612%_ _%rest245603%_)
                                   (_%$%E245607245616%_
                                    (lambda () _%ctx245604%_))
                                   (_%$%E245606245634%_
                                    (lambda ()
                                      (if (##fast-call
                                           gx#stx-pair?
                                           _%$%e245605245612%_)
                                          (let ((_%$%e245608245620%_
                                                 (##fast-call
                                                  gx#syntax-e
                                                  _%$%e245605245612%_)))
                                            (let ((_%$%hd245609245623%_
                                                   (##car _%$%e245608245620%_))
                                                  (_%$%tl245610245625%_
                                                   (##cdr _%$%e245608245620%_)))
                                              (let* ((_%id245628%_
                                                      _%$%hd245609245623%_)
                                                     (_%rest245630%_
                                                      _%$%tl245610245625%_)
                                                     (_%bind245632%_
                                                      (##fast-call
                                                       gx#resolve-identifier__%
                                                       _%id245628%_
                                                       '0
                                                       _%ctx245604%_)))
                                                (if (and (##structure-direct-instance-of?
                                                          _%bind245632%_
                                                          'gx#syntax-binding::t)
                                                         (##structure-instance-of?
                                                          (##unchecked-structure-ref
                                                           _%bind245632%_
                                                           '5
                                                           '#f
                                                           '#f)
                                                          'gx#module-context::t))
                                                    '#!void
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; not bound as module"
                                                     _%where245571%_
                                                     _%spath245570%_
                                                     _%id245628%_))
                                                (_%lp245601%_
                                                 _%rest245630%_
                                                 (##unchecked-structure-ref
                                                  _%bind245632%_
                                                  '5
                                                  '#f
                                                  '#f)))))
                                          (_%$%E245607245616%_)))))
                              (_%$%E245606245634%_))))))
                    (_%$%E245574245583%_)))))
        (_%$%E245573245638%_))))
  (define gx#core-expand-import-source
    (lambda (_%hd245568%_)
      (gx#core-expand-import%__%
       (cons 'import-internal% (cons _%hd245568%_ '()))
       '#t)))
  (define gx#core-expand-export%__%
    (lambda (_%stx245057%_ _%internal-expand?245058%_)
      (letrec* ((_%make-export__249054249055%_
                 (lambda (_%bind245516%_
                          _%phi245517%_
                          _%ctx245518%_
                          _%name245519%_)
                   (let* ((_%key245521%_
                           (##unchecked-structure-ref
                            _%bind245516%_
                            '2
                            '#f
                            '#f))
                          (_%export-key245523%_
                           (if _%name245519%_
                               (##fast-call
                                gx#core-identifier-key
                                _%name245519%_)
                               _%key245521%_)))
                     (##structure
                      gx#module-export::t
                      _%ctx245518%_
                      _%key245521%_
                      _%phi245517%_
                      _%export-key245523%_
                      (let ((_%$e245526%_
                             (##structure-instance-of?
                              _%bind245516%_
                              'gx#extern-binding::t)))
                        (if _%$e245526%_
                            _%$e245526%_
                            (##structure-direct-instance-of?
                             _%bind245516%_
                             'gx#import-binding::t)))))))
                (_%make-export__0__249056249059%_
                 (lambda (_%bind245532%_)
                   (let* ((_%phi245534%_ (gx#current-export-expander-phi))
                          (_%ctx245536%_ (gx#current-expander-context))
                          (_%name245538%_ '#f))
                     (_%make-export__249054249055%_
                      _%bind245532%_
                      _%phi245534%_
                      _%ctx245536%_
                      _%name245538%_))))
                (_%make-export__1__249057249060%_
                 (lambda (_%bind245540%_ _%phi245541%_)
                   (let* ((_%ctx245543%_ (gx#current-expander-context))
                          (_%name245545%_ '#f))
                     (_%make-export__249054249055%_
                      _%bind245540%_
                      _%phi245541%_
                      _%ctx245543%_
                      _%name245545%_))))
                (_%make-export__2__249058249061%_
                 (lambda (_%bind245547%_ _%phi245548%_ _%ctx245549%_)
                   (let ((_%name245551%_ '#f))
                     (_%make-export__249054249055%_
                      _%bind245547%_
                      _%phi245548%_
                      _%ctx245549%_
                      _%name245551%_))))
                (_%make-export245060%_
                 (lambda (_g249137_
                          #!optional
                          (_g249138_ '#!missing-argument)
                          (_g249139_ '#!missing-argument)
                          (_g249140_ '#!missing-argument))
                   (cond ((##eq? _g249138_ '#!missing-argument)
                          ((lambda (_%bind245532%_)
                             (_%make-export__0__249056249059%_ _%bind245532%_))
                           _g249137_))
                         ((##eq? _g249139_ '#!missing-argument)
                          ((lambda (_%bind245540%_ _%phi245541%_)
                             (_%make-export__1__249057249060%_
                              _%bind245540%_
                              _%phi245541%_))
                           _g249137_
                           _g249138_))
                         ((##eq? _g249140_ '#!missing-argument)
                          ((lambda (_%bind245547%_ _%phi245548%_ _%ctx245549%_)
                             (_%make-export__2__249058249061%_
                              _%bind245547%_
                              _%phi245548%_
                              _%ctx245549%_))
                           _g249137_
                           _g249138_
                           _g249139_))
                         (else
                          ((lambda (_%bind245553%_
                                    _%phi245554%_
                                    _%ctx245555%_
                                    _%name245556%_)
                             (_%make-export__249054249055%_
                              _%bind245553%_
                              _%phi245554%_
                              _%ctx245555%_
                              _%name245556%_))
                           _g249137_
                           _g249138_
                           _g249139_
                           _g249140_)))))
                (_%expand1245063%_
                 (lambda (_%hd245221%_ _%K245222%_ _%rest245223%_ _%r245224%_)
                   (let* ((_%$%e245225245257%_ _%hd245221%_)
                          (_%$%E245252245261%_
                           (lambda ()
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; illegal export"
                              _%stx245057%_
                              _%hd245221%_)))
                          (_%$%E245242245345%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e245225245257%_)
                                 (let ((_%$%e245253245265%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e245225245257%_)))
                                   (let ((_%$%hd245254245268%_
                                          (##car _%$%e245253245265%_))
                                         (_%$%tl245255245270%_
                                          (##cdr _%$%e245253245265%_)))
                                     (if (eq? (##fast-call
                                               gx#stx-e
                                               _%$%hd245254245268%_)
                                              'import:)
                                         (let ((_%in245273%_
                                                _%$%tl245255245270%_))
                                           (if (##fast-call
                                                gx#stx-list?
                                                _%in245273%_)
                                               (let _%lp245275%_ ((_%in-rest245277%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%in245273%_)
                          (_%r245278%_ _%r245224%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let* ((_%$%e245279245286%_
                                                         _%in-rest245277%_)
                                                        (_%$%E245281245290%_
                                                         (lambda ()
                                                           (_%K245222%_
                                                            _%rest245223%_
                                                            _%r245278%_)))
                                                        (_%$%E245280245341%_
                                                         (lambda ()
                                                           (if (##fast-call
                                                                gx#stx-pair?
                                                                _%$%e245279245286%_)
                                                               (let ((_%$%e245282245294%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##fast-call gx#syntax-e _%$%e245279245286%_)))
                         (let ((_%$%hd245283245297%_
                                (##car _%$%e245282245294%_))
                               (_%$%tl245284245299%_
                                (##cdr _%$%e245282245294%_)))
                           (let* ((_%hd245302%_ _%$%hd245283245297%_)
                                  (_%in-rest245304%_ _%$%tl245284245299%_)
                                  (_%src245339%_
                                   (if (gx#core-bound-module? _%hd245302%_)
                                       (##fast-call
                                        gx#syntax-local-e__0
                                        _%hd245302%_)
                                       (if (gx#core-library-module-path?
                                            _%hd245302%_)
                                           (gx#import-module__0
                                            (gx#core-resolve-library-module-path__0
                                             _%hd245302%_))
                                           (if (gx#core-library-relative-module-path?
                                                _%hd245302%_)
                                               (gx#import-module__0
                                                (gx#core-resolve-library-relative-module-path
                                                 _%hd245302%_))
                                               (if (##fast-call
                                                    gx#stx-string?
                                                    _%hd245302%_)
                                                   (gx#import-module__0
                                                    (gx#core-resolve-module-path__%
                                                     _%hd245302%_
                                                     (##fast-call
                                                      gx#stx-source
                                                      _%stx245057%_)))
                                                   (let* ((_%$%e245310245317%_
                                                           _%hd245302%_)
                                                          (_%$%E245312245321%_
                                                           (lambda ()
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; illegal re-export"
                                                              _%stx245057%_
                                                              _%hd245302%_)))
                                                          (_%$%E245311245335%_
                                                           (lambda ()
                                                             (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          gx#stx-pair?
                          _%$%e245310245317%_)
                         (let ((_%$%e245313245325%_
                                (##fast-call gx#syntax-e _%$%e245310245317%_)))
                           (let ((_%$%hd245314245328%_
                                  (##car _%$%e245313245325%_))
                                 (_%$%tl245315245330%_
                                  (##cdr _%$%e245313245325%_)))
                             (if (eq? (##fast-call
                                       gx#stx-e
                                       _%$%hd245314245328%_)
                                      'in:)
                                 (let ((_%spath245333%_ _%$%tl245315245330%_))
                                   (gx#core-import-nested-module
                                    _%spath245333%_
                                    _%stx245057%_))
                                 (_%$%E245312245321%_))))
                         (_%$%E245312245321%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%E245311245335%_))))))))
                             (_%lp245275%_
                              _%in-rest245304%_
                              (_%export-imports245064%_
                               _%src245339%_
                               _%r245278%_)))))
                       (_%$%E245281245290%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%$%E245280245341%_)))
                                               (_%$%E245252245261%_)))
                                         (_%$%E245252245261%_))))
                                 (_%$%E245252245261%_))))
                          (_%$%E245229245385%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e245225245257%_)
                                 (let ((_%$%e245243245349%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e245225245257%_)))
                                   (let ((_%$%hd245244245352%_
                                          (##car _%$%e245243245349%_))
                                         (_%$%tl245245245354%_
                                          (##cdr _%$%e245243245349%_)))
                                     (if (eq? (##fast-call
                                               gx#stx-e
                                               _%$%hd245244245352%_)
                                              'rename:)
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl245245245354%_)
                                             (let ((_%$%e245246245357%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl245245245354%_)))
                                               (let ((_%$%hd245247245360%_
                                                      (##car _%$%e245246245357%_))
                                                     (_%$%tl245248245362%_
                                                      (##cdr _%$%e245246245357%_)))
                                                 (let ((_%id245365%_
                                                        _%$%hd245247245360%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl245248245362%_)
                                                       (let ((_%$%e245249245367%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl245248245362%_)))
                                                         (let ((_%$%hd245250245370%_
                                                                (##car _%$%e245249245367%_))
                                                               (_%$%tl245251245372%_
                                                                (##cdr _%$%e245249245367%_)))
                                                           (let ((_%name245375%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd245250245370%_))
                     (if (##fast-call gx#stx-null? _%$%tl245251245372%_)
                         (let* ((_%phi245377%_
                                 (gx#current-export-expander-phi))
                                (_%$e245379%_
                                 (##fast-call
                                  gx#core-resolve-identifier__1
                                  _%id245365%_
                                  _%phi245377%_)))
                           (if _%$e245379%_
                               (let ((_%bind245382%_ _%$e245379%_))
                                 (_%K245222%_
                                  _%rest245223%_
                                  (cons (_%make-export__249054249055%_
                                         _%bind245382%_
                                         _%phi245377%_
                                         (gx#current-expander-context)
                                         _%name245375%_)
                                        _%r245224%_)))
                               (gx#raise-syntax-error
                                '#f
                                '"Reference to unbound identifier"
                                _%stx245057%_
                                _%hd245221%_
                                _%id245365%_)))
                         (_%$%E245242245345%_)))))
               (_%$%E245242245345%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E245242245345%_))
                                         (_%$%E245242245345%_))))
                                 (_%$%E245242245345%_))))
                          (_%$%E245228245435%_
                           (lambda ()
                             (if (##fast-call gx#stx-pair? _%$%e245225245257%_)
                                 (let ((_%$%e245230245389%_
                                        (##fast-call
                                         gx#syntax-e
                                         _%$%e245225245257%_)))
                                   (let ((_%$%hd245231245392%_
                                          (##car _%$%e245230245389%_))
                                         (_%$%tl245232245394%_
                                          (##cdr _%$%e245230245389%_)))
                                     (if (eq? (##fast-call
                                               gx#stx-e
                                               _%$%hd245231245392%_)
                                              'spec:)
                                         (if (##fast-call
                                              gx#stx-pair?
                                              _%$%tl245232245394%_)
                                             (let ((_%$%e245233245397%_
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%tl245232245394%_)))
                                               (let ((_%$%hd245234245400%_
                                                      (##car _%$%e245233245397%_))
                                                     (_%$%tl245235245402%_
                                                      (##cdr _%$%e245233245397%_)))
                                                 (let ((_%phi245405%_
                                                        _%$%hd245234245400%_))
                                                   (if (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl245235245402%_)
                                                       (let ((_%$%e245236245407%_
                                                              (##fast-call
                                                               gx#syntax-e
                                                               _%$%tl245235245402%_)))
                                                         (let ((_%$%hd245237245410%_
                                                                (##car _%$%e245236245407%_))
                                                               (_%$%tl245238245412%_
                                                                (##cdr _%$%e245236245407%_)))
                                                           (let ((_%id245415%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd245237245410%_))
                     (if (##fast-call gx#stx-pair? _%$%tl245238245412%_)
                         (let ((_%$%e245239245417%_
                                (##fast-call
                                 gx#syntax-e
                                 _%$%tl245238245412%_)))
                           (let ((_%$%hd245240245420%_
                                  (##car _%$%e245239245417%_))
                                 (_%$%tl245241245422%_
                                  (##cdr _%$%e245239245417%_)))
                             (let ((_%name245425%_ _%$%hd245240245420%_))
                               (if (##fast-call
                                    gx#stx-null?
                                    _%$%tl245241245422%_)
                                   (if (and (##fast-call
                                             gx#stx-fixnum?
                                             _%phi245405%_)
                                            (##fast-call
                                             gx#identifier?
                                             _%id245415%_)
                                            (##fast-call
                                             gx#identifier?
                                             _%name245425%_))
                                       (let* ((_%phi245427%_
                                               (##fast-call
                                                gx#stx-e
                                                _%phi245405%_))
                                              (_%$e245429%_
                                               (##fast-call
                                                gx#core-resolve-identifier__1
                                                _%id245415%_
                                                _%phi245427%_)))
                                         (if _%$e245429%_
                                             (let ((_%bind245432%_
                                                    _%$e245429%_))
                                               (_%K245222%_
                                                _%rest245223%_
                                                (cons (_%make-export__249054249055%_
                                                       _%bind245432%_
                                                       _%phi245427%_
                                                       (gx#current-expander-context)
                                                       _%name245425%_)
                                                      _%r245224%_)))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Reference to unbound identifier"
                                              _%stx245057%_
                                              _%hd245221%_
                                              _%id245415%_)))
                                       (_%$%E245229245385%_))
                                   (_%$%E245229245385%_)))))
                         (_%$%E245229245385%_)))))
               (_%$%E245229245385%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (_%$%E245229245385%_))
                                         (_%$%E245229245385%_))))
                                 (_%$%E245229245385%_))))
                          (_%$%E245227245447%_
                           (lambda ()
                             (let ((_%id245439%_ _%$%e245225245257%_))
                               (if (##fast-call gx#identifier? _%id245439%_)
                                   (let ((_%$e245441%_
                                          (##fast-call
                                           gx#core-resolve-identifier__1
                                           _%id245439%_
                                           (gx#current-export-expander-phi))))
                                     (if _%$e245441%_
                                         (let ((_%bind245444%_ _%$e245441%_))
                                           (_%K245222%_
                                            _%rest245223%_
                                            (cons (_%make-export__0__249056249059%_
                                                   _%bind245444%_)
                                                  _%r245224%_)))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Reference to unbound identifier"
                                          _%stx245057%_
                                          _%hd245221%_)))
                                   (_%$%E245228245435%_)))))
                          (_%$%E245226245511%_
                           (lambda ()
                             (if (eq? (##fast-call
                                       gx#stx-e
                                       _%$%e245225245257%_)
                                      '#t)
                                 (let* ((_%current-ctx245451%_
                                         (gx#current-expander-context))
                                        (_%current-phi245453%_
                                         (gx#current-export-expander-phi))
                                        (_%phi-ctx245455%_
                                         (##fast-call
                                          gx#core-context-shift
                                          _%current-ctx245451%_
                                          _%current-phi245453%_))
                                        (_%phi-bind245457%_
                                         (##fast-call
                                          gx#context-table->list
                                          (##unchecked-structure-ref
                                           _%phi-ctx245455%_
                                           '2
                                           '#f
                                           '#f))))
                                   (let _%lp245460%_ ((_%bind-rest245462%_
                                                       _%phi-bind245457%_)
                                                      (_%set245463%_ '()))
                                     (let* ((_%$%bind-rest245464245474%_
                                             _%bind-rest245462%_)
                                            (_%$%else245466245482%_
                                             (lambda ()
                                               (_%K245222%_
                                                _%rest245223%_
                                                (cons (##structure
                                                       gx#export-set::t
                                                       '#f
                                                       _%current-phi245453%_
                                                       _%set245463%_)
                                                      _%r245224%_))))
                                            (_%$%K245468245492%_
                                             (lambda (_%bind-rest245485%_
                                                      _%bind245486%_
                                                      _%key245487%_)
                                               (if (or (##structure-direct-instance-of?
                                                        _%bind245486%_
                                                        'gx#import-binding::t)
                                                       (##fast-call
                                                        gx#private-feature-binding?
                                                        _%bind245486%_))
                                                   (_%lp245460%_
                                                    _%bind-rest245485%_
                                                    _%set245463%_)
                                                   (_%lp245460%_
                                                    _%bind-rest245485%_
                                                    (cons (_%make-export__2__249058249061%_
                                                           _%bind245486%_
                                                           _%current-phi245453%_
                                                           _%current-ctx245451%_)
                                                          _%set245463%_))))))
                                       (if (pair? _%$%bind-rest245464245474%_)
                                           (let ((_%$%hd245469245495%_
                                                  (##car _%$%bind-rest245464245474%_))
                                                 (_%$%tl245470245497%_
                                                  (##cdr _%$%bind-rest245464245474%_)))
                                             (if (pair? _%$%hd245469245495%_)
                                                 (let ((_%$%hd245471245500%_
                                                        (##car _%$%hd245469245495%_))
                                                       (_%$%tl245472245502%_
                                                        (##cdr _%$%hd245469245495%_)))
                                                   (let* ((_%key245505%_
                                                           _%$%hd245471245500%_)
                                                          (_%bind245507%_
                                                           _%$%tl245472245502%_)
                                                          (_%bind-rest245509%_
                                                           _%$%tl245470245497%_))
                                                     (_%$%K245468245492%_
                                                      _%bind-rest245509%_
                                                      _%bind245507%_
                                                      _%key245505%_)))
                                                 (_%$%else245466245482%_)))
                                           (_%$%else245466245482%_)))))
                                 (_%$%E245227245447%_)))))
                     (_%$%E245226245511%_))))
                (_%export-imports245064%_
                 (lambda (_%src245096%_ _%r245097%_)
                   (letrec* ((_%current-ctx245099%_
                              (gx#current-expander-context))
                             (_%current-phi245102%_
                              (gx#current-export-expander-phi))
                             (_%import->export245103%_
                              (lambda (_%in245184%_)
                                (let* ((_%$%in245185245193%_ _%in245184%_)
                                       (_%$%E245187245196%_
                                        (lambda ()
                                          (error '"No clause matching"
                                                 _%$%in245185245193%_
                                                 '((module-import
                                                    out
                                                    key
                                                    phi)))
                                          '#!void))
                                       (_%$%K245188245203%_
                                        (lambda (_%phi245199%_
                                                 _%key245200%_
                                                 _%out245201%_)
                                          (##structure
                                           gx#module-export::t
                                           _%current-ctx245099%_
                                           _%key245200%_
                                           _%phi245199%_
                                           _%key245200%_
                                           '#t))))
                                  (if (##structure-direct-instance-of?
                                       _%$%in245185245193%_
                                       'gx#module-import::t)
                                      (let* ((_%$%e245189245206%_
                                              (##unchecked-structure-ref
                                               _%$%in245185245193%_
                                               '1
                                               '#f
                                               '#f))
                                             (_%out245209%_
                                              _%$%e245189245206%_)
                                             (_%$%e245190245211%_
                                              (##unchecked-structure-ref
                                               _%$%in245185245193%_
                                               '2
                                               '#f
                                               '#f))
                                             (_%key245214%_
                                              _%$%e245190245211%_)
                                             (_%$%e245191245216%_
                                              (##unchecked-structure-ref
                                               _%$%in245185245193%_
                                               '3
                                               '#f
                                               '#f))
                                             (_%phi245219%_
                                              _%$%e245191245216%_))
                                        (_%$%K245188245203%_
                                         _%phi245219%_
                                         _%key245214%_
                                         _%out245209%_))
                                      (_%$%E245187245196%_)))))
                             (_%fold-e245104%_
                              (lambda (_%in245106%_ _%r245107%_)
                                (let* ((_%$%in245108245122%_ _%in245106%_)
                                       (_%$%else245111245130%_
                                        (lambda () _%r245107%_)))
                                  (let ((_%$%K245117245166%_
                                         (lambda (_%phi245162%_
                                                  _%key245163%_
                                                  _%out245164%_)
                                           (if (and (fx= _%phi245162%_
                                                         _%current-phi245102%_)
                                                    (eq? _%src245096%_
                                                         (##unchecked-structure-ref
                                                          _%out245164%_
                                                          '1
                                                          '#f
                                                          '#f)))
                                               (cons (_%import->export245103%_
                                                      _%in245106%_)
                                                     _%r245107%_)
                                               _%r245107%_)))
                                        (_%$%K245113245141%_
                                         (lambda (_%imports245134%_
                                                  _%phi245135%_
                                                  _%ctx245136%_)
                                           (if (and (fx= _%phi245135%_
                                                         _%current-phi245102%_)
                                                    (eq? _%src245096%_
                                                         _%ctx245136%_))
                                               (##fast-call
                                                foldl__0
                                                (lambda (_%in245138%_
                                                         _%r245139%_)
                                                  (cons (_%import->export245103%_
                                                         _%in245138%_)
                                                        _%r245139%_))
                                                _%r245107%_
                                                _%imports245134%_)
                                               _%r245107%_))))
                                    (let ((_%$%try-match245110245159%_
                                           (lambda ()
                                             (if (##structure-direct-instance-of?
                                                  _%$%in245108245122%_
                                                  'gx#import-set::t)
                                                 (let* ((_%$%e245114245144%_
                                                         (##unchecked-structure-ref
                                                          _%$%in245108245122%_
                                                          '1
                                                          '#f
                                                          '#f))
                                                        (_%$%e245115245149%_
                                                         (##unchecked-structure-ref
                                                          _%$%in245108245122%_
                                                          '2
                                                          '#f
                                                          '#f))
                                                        (_%$%e245116245154%_
                                                         (##unchecked-structure-ref
                                                          _%$%in245108245122%_
                                                          '3
                                                          '#f
                                                          '#f)))
                                                   (let ((_%ctx245147%_
                                                          _%$%e245114245144%_)
                                                         (_%phi245152%_
                                                          _%$%e245115245149%_)
                                                         (_%imports245157%_
                                                          _%$%e245116245154%_))
                                                     (_%$%K245113245141%_
                                                      _%imports245157%_
                                                      _%phi245152%_
                                                      _%ctx245147%_)))
                                                 (_%$%else245111245130%_)))))
                                      (if (##structure-direct-instance-of?
                                           _%$%in245108245122%_
                                           'gx#module-import::t)
                                          (let* ((_%$%e245118245169%_
                                                  (##unchecked-structure-ref
                                                   _%$%in245108245122%_
                                                   '1
                                                   '#f
                                                   '#f))
                                                 (_%$%e245119245174%_
                                                  (##unchecked-structure-ref
                                                   _%$%in245108245122%_
                                                   '2
                                                   '#f
                                                   '#f))
                                                 (_%$%e245120245179%_
                                                  (##unchecked-structure-ref
                                                   _%$%in245108245122%_
                                                   '3
                                                   '#f
                                                   '#f)))
                                            (let ((_%out245172%_
                                                   _%$%e245118245169%_)
                                                  (_%key245177%_
                                                   _%$%e245119245174%_)
                                                  (_%phi245182%_
                                                   _%$%e245120245179%_))
                                              (_%$%K245117245166%_
                                               _%phi245182%_
                                               _%key245177%_
                                               _%out245172%_)))
                                          (_%$%try-match245110245159%_))))))))
                     (cons (##structure
                            gx#export-set::t
                            _%src245096%_
                            _%current-phi245102%_
                            (##fast-call
                             foldl__0
                             _%fold-e245104%_
                             '()
                             (##unchecked-structure-ref
                              _%current-ctx245099%_
                              '8
                              '#f
                              '#f)))
                           _%r245097%_))))
                (_%export!245065%_
                 (lambda (_%rbody245081%_)
                   (letrec* ((_%current-ctx245083%_
                              (gx#current-expander-context))
                             (_%fold-e245086%_
                              (lambda (_%out245090%_ _%r245091%_)
                                (if (##structure-direct-instance-of?
                                     _%out245090%_
                                     'gx#module-export::t)
                                    (cons _%out245090%_ _%r245091%_)
                                    (if (##structure-direct-instance-of?
                                         _%out245090%_
                                         'gx#export-set::t)
                                        (##fast-call
                                         foldl__0
                                         cons
                                         _%r245091%_
                                         (##unchecked-structure-ref
                                          _%out245090%_
                                          '3
                                          '#f
                                          '#f))
                                        _%r245091%_)))))
                     (let ((_%body245088%_ (reverse _%rbody245081%_)))
                       (##unchecked-structure-set!
                        _%current-ctx245083%_
                        (##fast-call
                         foldl__0
                         _%fold-e245086%_
                         (##unchecked-structure-ref
                          _%current-ctx245083%_
                          '9
                          '#f
                          '#f)
                         _%body245088%_)
                        '9
                        '#f
                        '#f)
                       _%body245088%_))))
                (_%expanded-export?245066%_
                 (lambda (_%e245076%_)
                   (let ((_%$e245078%_
                          (##structure-direct-instance-of?
                           _%e245076%_
                           'gx#module-export::t)))
                     (if _%$e245078%_
                         _%$e245078%_
                         (##structure-direct-instance-of?
                          _%e245076%_
                          'gx#export-set::t))))))
        (if (or (##structure-instance-of?
                 (gx#current-expander-context)
                 'gx#module-context::t)
                _%internal-expand?245058%_)
            (let ((_%rbody245072%_
                   (gx#core-expand-import/export
                    _%stx245057%_
                    _%expanded-export?245066%_
                    'apply-export-expander
                    gx#current-export-expander-phi
                    _%expand1245063%_)))
              (if _%internal-expand?245058%_
                  (reverse _%rbody245072%_)
                  (##fast-call
                   gx#core-quote-syntax__1
                   (##fast-call
                    gx#core-cons
                    '%#export
                    (_%export!245065%_ _%rbody245072%_))
                   (##fast-call gx#stx-source _%stx245057%_))))
            (if (##structure-instance-of?
                 (gx#current-expander-context)
                 'gx#top-context::t)
                (##fast-call
                 gx#core-quote-syntax__1
                 (##fast-call gx#core-cons '%#begin '())
                 (##fast-call gx#stx-source _%stx245057%_))
                (gx#raise-syntax-error
                 '#f
                 '"Illegal context"
                 _%stx245057%_))))))
  (define gx#core-expand-export%__0
    (lambda (_%stx245561%_)
      (let ((_%internal-expand?245563%_ '#f))
        (gx#core-expand-export%__% _%stx245561%_ _%internal-expand?245563%_))))
  (define gx#core-expand-export%
    (lambda (_g249141_ #!optional (_g249142_ '#!missing-argument))
      (cond ((##eq? _g249142_ '#!missing-argument)
             (gx#core-expand-export%__0 _g249141_))
            (else (gx#core-expand-export%__% _g249141_ _g249142_)))))
  (define gx#core-expand-export-source
    (lambda (_%hd245054%_)
      (gx#core-expand-export%__%
       (cons 'export-macro% (cons _%hd245054%_ '()))
       '#t)))
  (define gx#core-expand-provide%
    (lambda (_%stx245024%_)
      (let* ((_%$%e245025245032%_ _%stx245024%_)
             (_%$%E245027245036%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e245025245032%_)))
             (_%$%E245026245050%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e245025245032%_)
                    (let ((_%$%e245028245040%_
                           (##fast-call gx#syntax-e _%$%e245025245032%_)))
                      (let ((_%$%hd245029245043%_ (##car _%$%e245028245040%_))
                            (_%$%tl245030245045%_ (##cdr _%$%e245028245040%_)))
                        (let ((_%body245048%_ _%$%tl245030245045%_))
                          (if (##fast-call gx#identifier-list? _%body245048%_)
                              (begin
                                (##fast-call
                                 gx#stx-for-each1
                                 gx#core-bind-feature!
                                 _%body245048%_)
                                (##fast-call
                                 gx#core-quote-syntax__1
                                 (##fast-call
                                  gx#core-cons
                                  '%#provide
                                  (##fast-call
                                   gx#stx-map1
                                   gx#core-quote-syntax
                                   _%body245048%_))
                                 (##fast-call gx#stx-source _%stx245024%_)))
                              (_%$%E245027245036%_)))))
                    (_%$%E245027245036%_)))))
        (_%$%E245026245050%_))))
  (define gx#core-bind-feature!__%
    (lambda (_%id244990%_ _%private?244991%_ _%phi244992%_ _%ctx244993%_)
      (##fast-call
       gx#core-bind-syntax!__%
       _%id244990%_
       ((if _%private?244991%_
            gx#make-private-feature-expander
            gx#make-feature-expander)
        (##fast-call gx#stx-e _%id244990%_))
       _%private?244991%_
       _%phi244992%_
       _%ctx244993%_)))
  (define gx#core-bind-feature!__0
    (lambda (_%id244998%_)
      (let* ((_%private?245000%_ '#f)
             (_%phi245002%_ (gx#current-expander-phi))
             (_%ctx245004%_ (gx#current-expander-context)))
        (gx#core-bind-feature!__%
         _%id244998%_
         _%private?245000%_
         _%phi245002%_
         _%ctx245004%_))))
  (define gx#core-bind-feature!__1
    (lambda (_%id245006%_ _%private?245007%_)
      (let* ((_%phi245009%_ (gx#current-expander-phi))
             (_%ctx245011%_ (gx#current-expander-context)))
        (gx#core-bind-feature!__%
         _%id245006%_
         _%private?245007%_
         _%phi245009%_
         _%ctx245011%_))))
  (define gx#core-bind-feature!__2
    (lambda (_%id245013%_ _%private?245014%_ _%phi245015%_)
      (let ((_%ctx245017%_ (gx#current-expander-context)))
        (gx#core-bind-feature!__%
         _%id245013%_
         _%private?245014%_
         _%phi245015%_
         _%ctx245017%_))))
  (define gx#core-bind-feature!
    (lambda (_g249143_
             #!optional
             (_g249144_ '#!missing-argument)
             (_g249145_ '#!missing-argument)
             (_g249146_ '#!missing-argument))
      (cond ((##eq? _g249144_ '#!missing-argument)
             (gx#core-bind-feature!__0 _g249143_))
            ((##eq? _g249145_ '#!missing-argument)
             (gx#core-bind-feature!__1 _g249143_ _g249144_))
            ((##eq? _g249146_ '#!missing-argument)
             (gx#core-bind-feature!__2 _g249143_ _g249144_ _g249145_))
            (else
             (gx#core-bind-feature!__%
              _g249143_
              _g249144_
              _g249145_
              _g249146_))))))
