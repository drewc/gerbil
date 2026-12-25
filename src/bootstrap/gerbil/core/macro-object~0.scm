(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/macro-object#macro-object::t
    (make-class-type
     'gerbil/core#macro-object::t
     'macro-object
     (list)
     '(macro)
     '()
     '#f))
  (define gerbil/core/macro-object#macro-object?
    (make-class-predicate gerbil/core/macro-object#macro-object::t))
  (define gerbil/core/macro-object#make-macro-object
    (lambda _%$args31499%_
      (apply make-instance
             gerbil/core/macro-object#macro-object::t
             _%$args31499%_)))
  (define gerbil/core/macro-object#macro-object-macro
    (make-class-slot-accessor gerbil/core/macro-object#macro-object::t 'macro))
  (define gerbil/core/macro-object#macro-object-macro-set!
    (make-class-slot-mutator gerbil/core/macro-object#macro-object::t 'macro))
  (define gerbil/core/macro-object#&macro-object-macro
    (make-class-slot-unchecked-accessor
     gerbil/core/macro-object#macro-object::t
     'macro))
  (define gerbil/core/macro-object#&macro-object-macro-set!
    (make-class-slot-unchecked-mutator
     gerbil/core/macro-object#macro-object::t
     'macro))
  (define gerbil/core/macro-object#macro-object::apply-macro-expander
    (lambda (_%self31496%_ _%stx31497%_)
      (gx#core-apply-expander
       (let ((__obj31506 _%self31496%_))
         (if (##structure-direct-instance-of?
              __obj31506
              'gerbil/core#macro-object::t)
             (##unchecked-structure-ref __obj31506 '1 '#f '#f)
             (class-slot-ref
              gerbil/core/macro-object#macro-object::t
              __obj31506
              'macro)))
       _%stx31497%_)))
  (define gerbil/core/macro-object#macro-object::apply-macro-expander::specialize
    (lambda (__klass31501 __method-table31502)
      (if (subclass? __klass31501 gerbil/core/macro-object#macro-object::t)
          (let ((__macro31503
                 (let ((__slot31504 (class-slot-offset __klass31501 'macro)))
                   (if __slot31504
                       __slot31504
                       (error '"Unknown slot" 'macro)))))
            (lambda (_%self31496%_ _%stx31497%_)
              (gx#core-apply-expander
               (##unchecked-structure-ref _%self31496%_ __macro31503 '#f '#f)
               _%stx31497%_)))
          gerbil/core/macro-object#macro-object::apply-macro-expander)))
  (bind-specializer!
   gerbil/core/macro-object#macro-object::apply-macro-expander
   gerbil/core/macro-object#macro-object::apply-macro-expander::specialize)
  (bind-method!
   gerbil/core/macro-object#macro-object::t
   'apply-macro-expander
   gerbil/core/macro-object#macro-object::apply-macro-expander
   '#f))
