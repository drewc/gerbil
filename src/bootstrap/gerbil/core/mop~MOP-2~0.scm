(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/mop~MOP-2#_g30797_
    (##structure
     gx#syntax-quote::t
     'declaration-type-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/core/mop~MOP-2#runtime-type-info::t
      (make-class-type
       'gerbil/core#runtime-type-info::t
       'runtime-type-info
       (list)
       '(id name type-descriptor type-identifier)
       '((print: name))
       '#f))
    (define gerbil/core/mop~MOP-2#runtime-type-info?
      (make-class-predicate gerbil/core/mop~MOP-2#runtime-type-info::t))
    (define gerbil/core/mop~MOP-2#make-runtime-type-info
      (lambda _%$args25842%_
        (apply make-instance
               gerbil/core/mop~MOP-2#runtime-type-info::t
               _%$args25842%_)))
    (define gerbil/core/mop~MOP-2#!runtime-type-id
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#!runtime-type-name
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#!runtime-type-descriptor
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#!runtime-type-identifier
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-identifier))
    (define gerbil/core/mop~MOP-2#!runtime-type-id-set!
      (make-class-slot-mutator gerbil/core/mop~MOP-2#runtime-type-info::t 'id))
    (define gerbil/core/mop~MOP-2#!runtime-type-name-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#!runtime-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#!runtime-type-identifier-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-identifier))
    (define gerbil/core/mop~MOP-2#&!runtime-type-id
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#&!runtime-type-name
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#&!runtime-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#&!runtime-type-identifier
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-identifier))
    (define gerbil/core/mop~MOP-2#&!runtime-type-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#&!runtime-type-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#&!runtime-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#&!runtime-type-identifier-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#runtime-type-info::t
       'type-identifier))
    (define gerbil/core/mop~MOP-2#meta-object::t
      (make-class-type
       'gerbil/core#meta-object::t
       'meta-object
       (list)
       '(methods)
       '()
       '#f))
    (define gerbil/core/mop~MOP-2#meta-object?
      (make-class-predicate gerbil/core/mop~MOP-2#meta-object::t))
    (define gerbil/core/mop~MOP-2#make-meta-object
      (lambda _%$args25839%_
        (apply make-instance
               gerbil/core/mop~MOP-2#meta-object::t
               _%$args25839%_)))
    (define gerbil/core/mop~MOP-2#meta-object-methods
      (make-class-slot-accessor gerbil/core/mop~MOP-2#meta-object::t 'methods))
    (define gerbil/core/mop~MOP-2#meta-object-methods-set!
      (make-class-slot-mutator gerbil/core/mop~MOP-2#meta-object::t 'methods))
    (define gerbil/core/mop~MOP-2#&meta-object-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#meta-object::t
       'methods))
    (define gerbil/core/mop~MOP-2#&meta-object-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#meta-object::t
       'methods))
    (define gerbil/core/mop~MOP-2#class-type-info::t
      (make-class-type
       'gerbil/core#class-type-info::t
       'class-type-info
       (list gerbil/core/mop~MOP-2#runtime-type-info::t
             gerbil/core/mop~MOP-2#meta-object::t)
       '(super slots
               precedence-list
               ordered-slots
               struct?
               final?
               system?
               metaclass
               constructor-method
               constructor
               predicate
               accessors
               mutators
               unchecked-accessors
               unchecked-mutators
               slot-types
               slot-defaults
               slot-contracts
               slot-offsets)
       '((print: name))
       '#f))
    (define gerbil/core/mop~MOP-2#class-type-info?
      (make-class-predicate gerbil/core/mop~MOP-2#class-type-info::t))
    (define gerbil/core/mop~MOP-2#make-class-type-info
      (lambda _%$args25836%_
        (apply make-instance
               gerbil/core/mop~MOP-2#class-type-info::t
               _%$args25836%_)))
    (define gerbil/core/mop~MOP-2#!class-type-super
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'super))
    (define gerbil/core/mop~MOP-2#!class-type-slots
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slots))
    (define gerbil/core/mop~MOP-2#!class-type-precedence-list
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'precedence-list))
    (define gerbil/core/mop~MOP-2#!class-type-ordered-slots
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'ordered-slots))
    (define gerbil/core/mop~MOP-2#!class-type-struct?
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'struct?))
    (define gerbil/core/mop~MOP-2#!class-type-final?
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'final?))
    (define gerbil/core/mop~MOP-2#!class-type-system?
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'system?))
    (define gerbil/core/mop~MOP-2#!class-type-metaclass
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'metaclass))
    (define gerbil/core/mop~MOP-2#!class-type-constructor-method
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor-method))
    (define gerbil/core/mop~MOP-2#!class-type-constructor
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor))
    (define gerbil/core/mop~MOP-2#!class-type-predicate
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'predicate))
    (define gerbil/core/mop~MOP-2#!class-type-accessors
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'accessors))
    (define gerbil/core/mop~MOP-2#!class-type-mutators
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'mutators))
    (define gerbil/core/mop~MOP-2#!class-type-unchecked-accessors
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-accessors))
    (define gerbil/core/mop~MOP-2#!class-type-unchecked-mutators
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-mutators))
    (define gerbil/core/mop~MOP-2#!class-type-slot-types
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-types))
    (define gerbil/core/mop~MOP-2#!class-type-slot-defaults
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-defaults))
    (define gerbil/core/mop~MOP-2#!class-type-slot-contracts
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-contracts))
    (define gerbil/core/mop~MOP-2#!class-type-slot-offsets
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-offsets))
    (define gerbil/core/mop~MOP-2#!class-type-id
      (make-class-slot-accessor gerbil/core/mop~MOP-2#class-type-info::t 'id))
    (define gerbil/core/mop~MOP-2#!class-type-name
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#!class-type-descriptor
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#!class-type-methods
      (make-class-slot-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'methods))
    (define gerbil/core/mop~MOP-2#!class-type-super-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'super))
    (define gerbil/core/mop~MOP-2#!class-type-slots-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slots))
    (define gerbil/core/mop~MOP-2#!class-type-precedence-list-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'precedence-list))
    (define gerbil/core/mop~MOP-2#!class-type-ordered-slots-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'ordered-slots))
    (define gerbil/core/mop~MOP-2#!class-type-struct?-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'struct?))
    (define gerbil/core/mop~MOP-2#!class-type-final?-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'final?))
    (define gerbil/core/mop~MOP-2#!class-type-system?-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'system?))
    (define gerbil/core/mop~MOP-2#!class-type-metaclass-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'metaclass))
    (define gerbil/core/mop~MOP-2#!class-type-constructor-method-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor-method))
    (define gerbil/core/mop~MOP-2#!class-type-constructor-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor))
    (define gerbil/core/mop~MOP-2#!class-type-predicate-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'predicate))
    (define gerbil/core/mop~MOP-2#!class-type-accessors-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'accessors))
    (define gerbil/core/mop~MOP-2#!class-type-mutators-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'mutators))
    (define gerbil/core/mop~MOP-2#!class-type-unchecked-accessors-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-accessors))
    (define gerbil/core/mop~MOP-2#!class-type-unchecked-mutators-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-mutators))
    (define gerbil/core/mop~MOP-2#!class-type-slot-types-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-types))
    (define gerbil/core/mop~MOP-2#!class-type-slot-defaults-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-defaults))
    (define gerbil/core/mop~MOP-2#!class-type-slot-contracts-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-contracts))
    (define gerbil/core/mop~MOP-2#!class-type-slot-offsets-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-offsets))
    (define gerbil/core/mop~MOP-2#!class-type-id-set!
      (make-class-slot-mutator gerbil/core/mop~MOP-2#class-type-info::t 'id))
    (define gerbil/core/mop~MOP-2#!class-type-name-set!
      (make-class-slot-mutator gerbil/core/mop~MOP-2#class-type-info::t 'name))
    (define gerbil/core/mop~MOP-2#!class-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#!class-type-methods-set!
      (make-class-slot-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'methods))
    (define gerbil/core/mop~MOP-2#&!class-type-super
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'super))
    (define gerbil/core/mop~MOP-2#&!class-type-slots
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slots))
    (define gerbil/core/mop~MOP-2#&!class-type-precedence-list
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'precedence-list))
    (define gerbil/core/mop~MOP-2#&!class-type-ordered-slots
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'ordered-slots))
    (define gerbil/core/mop~MOP-2#&!class-type-struct?
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'struct?))
    (define gerbil/core/mop~MOP-2#&!class-type-final?
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'final?))
    (define gerbil/core/mop~MOP-2#&!class-type-system?
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'system?))
    (define gerbil/core/mop~MOP-2#&!class-type-metaclass
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'metaclass))
    (define gerbil/core/mop~MOP-2#&!class-type-constructor-method
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor-method))
    (define gerbil/core/mop~MOP-2#&!class-type-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor))
    (define gerbil/core/mop~MOP-2#&!class-type-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'predicate))
    (define gerbil/core/mop~MOP-2#&!class-type-accessors
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'accessors))
    (define gerbil/core/mop~MOP-2#&!class-type-mutators
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'mutators))
    (define gerbil/core/mop~MOP-2#&!class-type-unchecked-accessors
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-accessors))
    (define gerbil/core/mop~MOP-2#&!class-type-unchecked-mutators
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-mutators))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-types
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-types))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-defaults
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-defaults))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-contracts
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-contracts))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-offsets
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-offsets))
    (define gerbil/core/mop~MOP-2#&!class-type-id
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#&!class-type-name
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#&!class-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#&!class-type-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/mop~MOP-2#class-type-info::t
       'methods))
    (define gerbil/core/mop~MOP-2#&!class-type-super-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'super))
    (define gerbil/core/mop~MOP-2#&!class-type-slots-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slots))
    (define gerbil/core/mop~MOP-2#&!class-type-precedence-list-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'precedence-list))
    (define gerbil/core/mop~MOP-2#&!class-type-ordered-slots-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'ordered-slots))
    (define gerbil/core/mop~MOP-2#&!class-type-struct?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'struct?))
    (define gerbil/core/mop~MOP-2#&!class-type-final?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'final?))
    (define gerbil/core/mop~MOP-2#&!class-type-system?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'system?))
    (define gerbil/core/mop~MOP-2#&!class-type-metaclass-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'metaclass))
    (define gerbil/core/mop~MOP-2#&!class-type-constructor-method-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor-method))
    (define gerbil/core/mop~MOP-2#&!class-type-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'constructor))
    (define gerbil/core/mop~MOP-2#&!class-type-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'predicate))
    (define gerbil/core/mop~MOP-2#&!class-type-accessors-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'accessors))
    (define gerbil/core/mop~MOP-2#&!class-type-mutators-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'mutators))
    (define gerbil/core/mop~MOP-2#&!class-type-unchecked-accessors-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-accessors))
    (define gerbil/core/mop~MOP-2#&!class-type-unchecked-mutators-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'unchecked-mutators))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-types-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-types))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-defaults-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-defaults))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-contracts-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-contracts))
    (define gerbil/core/mop~MOP-2#&!class-type-slot-offsets-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'slot-offsets))
    (define gerbil/core/mop~MOP-2#&!class-type-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'id))
    (define gerbil/core/mop~MOP-2#&!class-type-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'name))
    (define gerbil/core/mop~MOP-2#&!class-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'type-descriptor))
    (define gerbil/core/mop~MOP-2#&!class-type-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/mop~MOP-2#class-type-info::t
       'methods))
    (define gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander
      (lambda (_%self25749%_ _%stx25750%_)
        (let* ((_%$%g2575225771%_
                (lambda (_%$%g2575325768%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g2575325768%_)))
               (_%$%g2575125833%_
                (lambda (_%$%g2575325774%_)
                  (if (gx#stx-pair? _%$%g2575325774%_)
                      (let ((_%$%e2575525776%_
                             (gx#syntax-e _%$%g2575325774%_)))
                        (let ((_%$%hd2575625779%_ (##car _%$%e2575525776%_))
                              (_%$%tl2575725781%_ (##cdr _%$%e2575525776%_)))
                          (if (gx#stx-pair/null? _%$%tl2575725781%_)
                              (let ((_g30789_
                                     (gx#syntax-split-splice
                                      _%$%tl2575725781%_
                                      '0)))
                                (begin
                                  (let ((_g30790_
                                         (if (##values? _g30789_)
                                             (##values-length _g30789_)
                                             1)))
                                    (if (not (##fx= _g30790_ 2))
                                        (error "Context expects 2 values"
                                               _g30790_)))
                                  (let ((_%$%target2575825784%_
                                         (##values-ref _g30789_ 0))
                                        (_%$%tl2576025786%_
                                         (##values-ref _g30789_ 1)))
                                    (if (gx#stx-null? _%$%tl2576025786%_)
                                        (letrec ((_%$%loop2576125789%_
                                                  (lambda (_%$%hd2575925792%_
                                                           _%$%arg2576525794%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd2575925792%_)
                                                        (let ((_%$%e2576225796%_
                                                               (gx#syntax-e
                                                                _%$%hd2575925792%_)))
                                                          (let ((_%$%lp-hd2576325799%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2576225796%_))
                        (_%$%lp-tl2576425801%_ (##cdr _%$%e2576225796%_)))
                    (let ((__tmp30791
                           (cons _%$%lp-hd2576325799%_ _%$%arg2576525794%_)))
                      (declare (not safe))
                      (_%$%loop2576125789%_
                       _%$%lp-tl2576425801%_
                       __tmp30791))))
                (let* ((_%$%arg2576625804%_ (reverse _%$%arg2576525794%_))
                       (_%$e25820%_
                        (let ((__obj30683 _%self25749%_))
                          (if (##structure-direct-instance-of?
                               __obj30683
                               'gerbil/core#class-type-info::t)
                              (##unchecked-structure-ref
                               __obj30683
                               '15
                               '#f
                               '#f)
                              (class-slot-ref
                               gerbil/core/mop~MOP-2#class-type-info::t
                               __obj30683
                               'constructor)))))
                  (if _%$e25820%_
                      (cons _%$e25820%_
                            (foldr (lambda (_%$%g2582425827%_
                                            _%$%g2582525829%_)
                                     (cons _%$%g2582425827%_
                                           _%$%g2582525829%_))
                                   '()
                                   _%$%arg2576625804%_))
                      (gx#raise-syntax-error
                       '#f
                       '"no constructor defined for class"
                       _%stx25750%_
                       _%self25749%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop2576125789%_
                                             _%$%target2575825784%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2575225771%_
                                           _%$%g2575325774%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2575225771%_ _%$%g2575325774%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g2575225771%_ _%$%g2575325774%_))))))
          (declare (not safe))
          (_%$%g2575125833%_ _%stx25750%_))))
    (define gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander::specialize
      (lambda (__klass30377 __method-table30378)
        (if (subclass? __klass30377 gerbil/core/mop~MOP-2#class-type-info::t)
            (let ((__constructor30379
                   (let ((__slot30380
                          (class-slot-offset __klass30377 'constructor)))
                     (if __slot30380
                         __slot30380
                         (error '"Unknown slot" 'constructor)))))
              (lambda (_%self25749%_ _%stx25750%_)
                (let* ((_%$%g2575225771%_
                        (lambda (_%$%g2575325768%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g2575325768%_)))
                       (_%$%g2575125833%_
                        (lambda (_%$%g2575325774%_)
                          (if (gx#stx-pair? _%$%g2575325774%_)
                              (let ((_%$%e2575525776%_
                                     (gx#syntax-e _%$%g2575325774%_)))
                                (let ((_%$%hd2575625779%_
                                       (##car _%$%e2575525776%_))
                                      (_%$%tl2575725781%_
                                       (##cdr _%$%e2575525776%_)))
                                  (if (gx#stx-pair/null? _%$%tl2575725781%_)
                                      (let ((_g30792_
                                             (gx#syntax-split-splice
                                              _%$%tl2575725781%_
                                              '0)))
                                        (begin
                                          (let ((_g30793_
                                                 (if (##values? _g30792_)
                                                     (##values-length _g30792_)
                                                     1)))
                                            (if (not (##fx= _g30793_ 2))
                                                (error "Context expects 2 values"
                                                       _g30793_)))
                                          (let ((_%$%target2575825784%_
                                                 (##values-ref _g30792_ 0))
                                                (_%$%tl2576025786%_
                                                 (##values-ref _g30792_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl2576025786%_)
                                                (letrec ((_%$%loop2576125789%_
                                                          (lambda (_%$%hd2575925792%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%arg2576525794%_)
                    (if (gx#stx-pair? _%$%hd2575925792%_)
                        (let ((_%$%e2576225796%_
                               (gx#syntax-e _%$%hd2575925792%_)))
                          (let ((_%$%lp-hd2576325799%_
                                 (##car _%$%e2576225796%_))
                                (_%$%lp-tl2576425801%_
                                 (##cdr _%$%e2576225796%_)))
                            (let ((__tmp30794
                                   (cons _%$%lp-hd2576325799%_
                                         _%$%arg2576525794%_)))
                              (declare (not safe))
                              (_%$%loop2576125789%_
                               _%$%lp-tl2576425801%_
                               __tmp30794))))
                        (let* ((_%$%arg2576625804%_
                                (reverse _%$%arg2576525794%_))
                               (_%$e25820%_
                                (##unchecked-structure-ref
                                 _%self25749%_
                                 __constructor30379
                                 '#f
                                 '#f)))
                          (if _%$e25820%_
                              (cons _%$e25820%_
                                    (foldr (lambda (_%$%g2582425827%_
                                                    _%$%g2582525829%_)
                                             (cons _%$%g2582425827%_
                                                   _%$%g2582525829%_))
                                           '()
                                           _%$%arg2576625804%_))
                              (gx#raise-syntax-error
                               '#f
                               '"no constructor defined for class"
                               _%stx25750%_
                               _%self25749%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop2576125789%_
                                                     _%$%target2575825784%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2575225771%_
                                                   _%$%g2575325774%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2575225771%_
                                         _%$%g2575325774%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2575225771%_ _%$%g2575325774%_))))))
                  (declare (not safe))
                  (_%$%g2575125833%_ _%stx25750%_))))
            gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander)))
    (bind-specializer!
     gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander
     gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander::specialize)
    (bind-method!
     gerbil/core/mop~MOP-2#class-type-info::t
     'apply-macro-expander
     gerbil/core/mop~MOP-2#class-type-info::apply-macro-expander)
    (define gerbil/core/mop~MOP-2#declaration-type-value__%
      (lambda (_%id25735%_ _%lookup25736%_)
        (call-with-parameters
         (lambda () (_%lookup25736%_ _%id25735%_))
         gx#current-expander-phi
         (fx1- (gx#current-expander-phi)))))
    (define gerbil/core/mop~MOP-2#declaration-type-value__0
      (lambda (_%id25742%_)
        (let ((_%lookup25744%_ gx#syntax-local-value))
          (gerbil/core/mop~MOP-2#declaration-type-value__%
           _%id25742%_
           _%lookup25744%_))))
    (define gerbil/core/mop~MOP-2#declaration-type-value
      (lambda (_g30795_ #!optional (_g30796_ '#!missing-argument))
        (cond ((##eq? _g30796_ '#!missing-argument)
               (gerbil/core/mop~MOP-2#declaration-type-value__0 _g30795_))
              (else
               (gerbil/core/mop~MOP-2#declaration-type-value__%
                _g30795_
                _g30796_)))))
    (bind-method!
     gerbil/core/mop~MOP-2#runtime-type-info::t
     ':repr
     (lambda (_%self25732%_)
       (cons '%#call
             (cons (cons '%#ref (cons gerbil/core/mop~MOP-2#_g30797_ '()))
                   (cons (cons '%#quote-syntax
                               (cons (let ((__obj30684 _%self25732%_))
                                       (if (##structure-direct-instance-of?
                                            __obj30684
                                            'gerbil/core#runtime-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj30684
                                            '4
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/mop~MOP-2#runtime-type-info::t
                                            __obj30684
                                            'type-identifier)))
                                     '()))
                         '())))))
    (bind-method!
     gerbil/core/mop~MOP-2#class-type-info::t
     ':type
     (lambda (_%self25730%_)
       (cons 'class
             (cons (let ((__obj30685 _%self25730%_))
                     (if (##structure-direct-instance-of?
                          __obj30685
                          'gerbil/core#class-type-info::t)
                         (##unchecked-structure-ref __obj30685 '2 '#f '#f)
                         (class-slot-ref
                          gerbil/core/mop~MOP-2#class-type-info::t
                          __obj30685
                          'id)))
                   (cons (let ((__obj30686 _%self25730%_))
                           (if (##structure-direct-instance-of?
                                __obj30686
                                'gerbil/core#class-type-info::t)
                               (##unchecked-structure-ref
                                __obj30686
                                '4
                                '#f
                                '#f)
                               (class-slot-ref
                                gerbil/core/mop~MOP-2#class-type-info::t
                                __obj30686
                                'type-descriptor)))
                         (cons (let ((__obj30687 _%self25730%_))
                                 (if (##structure-direct-instance-of?
                                      __obj30687
                                      'gerbil/core#class-type-info::t)
                                     (##unchecked-structure-ref
                                      __obj30687
                                      '6
                                      '#f
                                      '#f)
                                     (class-slot-ref
                                      gerbil/core/mop~MOP-2#class-type-info::t
                                      __obj30687
                                      'super)))
                               (cons (let ((__obj30688 _%self25730%_))
                                       (if (##structure-direct-instance-of?
                                            __obj30688
                                            'gerbil/core#class-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj30688
                                            '7
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/mop~MOP-2#class-type-info::t
                                            __obj30688
                                            'slots)))
                                     (cons (let ((__obj30689 _%self25730%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj30689
                                                  'gerbil/core#class-type-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj30689
                                                  '14
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/mop~MOP-2#class-type-info::t
                                                  __obj30689
                                                  'constructor-method)))
                                           (cons (let ((__obj30690
                                                        _%self25730%_))
                                                   (if (##structure-direct-instance-of?
                                                        __obj30690
                                                        'gerbil/core#class-type-info::t)
                                                       (##unchecked-structure-ref
                                                        __obj30690
                                                        '10
                                                        '#f
                                                        '#f)
                                                       (class-slot-ref
                                                        gerbil/core/mop~MOP-2#class-type-info::t
                                                        __obj30690
                                                        'struct?)))
                                                 (cons (let ((__obj30691
                                                              _%self25730%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj30691
                                                              'gerbil/core#class-type-info::t)
                                                             (##unchecked-structure-ref
                                                              __obj30691
                                                              '11
                                                              '#f
                                                              '#f)
                                                             (class-slot-ref
                                                              gerbil/core/mop~MOP-2#class-type-info::t
                                                              __obj30691
                                                              'final?)))
                                                       (cons (let ((__obj30692
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%self25730%_))
                       (if (##structure-direct-instance-of?
                            __obj30692
                            'gerbil/core#class-type-info::t)
                           (##unchecked-structure-ref __obj30692 '12 '#f '#f)
                           (class-slot-ref
                            gerbil/core/mop~MOP-2#class-type-info::t
                            __obj30692
                            'system?)))
                     (cons (let ((__obj30693 _%self25730%_))
                             (if (##structure-direct-instance-of?
                                  __obj30693
                                  'gerbil/core#class-type-info::t)
                                 (##unchecked-structure-ref
                                  __obj30693
                                  '13
                                  '#f
                                  '#f)
                                 (class-slot-ref
                                  gerbil/core/mop~MOP-2#class-type-info::t
                                  __obj30693
                                  'metaclass)))
                           '()))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
    (define gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__%
      (lambda (_%stx25712%_ _%is?25713%_)
        (if (gx#identifier? _%stx25712%_)
            (let ((_%$%e2571425716%_
                   (gx#syntax-local-value _%stx25712%_ false)))
              (if _%$%e2571425716%_
                  (let ((_%e25718%_ _%$%e2571425716%_))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/mop~MOP-2#runtime-type-info::t
                           _%e25718%_))
                        (_%is?25713%_ _%e25718%_)
                        '#f))
                  '#f))
            '#f)))
    (define gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
      (lambda (_%stx25723%_)
        (let ((_%is?25725%_ true))
          (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__%
           _%stx25723%_
           _%is?25725%_))))
    (define gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?
      (lambda (_g30798_ #!optional (_g30799_ '#!missing-argument))
        (cond ((##eq? _g30799_ '#!missing-argument)
               (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__0
                _g30798_))
              (else
               (gerbil/core/mop~MOP-2#syntax-local-runtime-type-info?__%
                _g30798_
                _g30799_)))))
    (define gerbil/core/mop~MOP-2#syntax-local-class-type-info?__%
      (lambda (_%stx25693%_ _%is?25694%_)
        (if (gx#identifier? _%stx25693%_)
            (let ((_%$%e2569525697%_
                   (gx#syntax-local-value _%stx25693%_ false)))
              (if _%$%e2569525697%_
                  (let ((_%e25699%_ _%$%e2569525697%_))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/mop~MOP-2#class-type-info::t
                           _%e25699%_))
                        (_%is?25694%_ _%e25699%_)
                        '#f))
                  '#f))
            '#f)))
    (define gerbil/core/mop~MOP-2#syntax-local-class-type-info?__0
      (lambda (_%stx25704%_)
        (let ((_%is?25706%_ true))
          (gerbil/core/mop~MOP-2#syntax-local-class-type-info?__%
           _%stx25704%_
           _%is?25706%_))))
    (define gerbil/core/mop~MOP-2#syntax-local-class-type-info?
      (lambda (_g30800_ #!optional (_g30801_ '#!missing-argument))
        (cond ((##eq? _g30801_ '#!missing-argument)
               (gerbil/core/mop~MOP-2#syntax-local-class-type-info?__0
                _g30800_))
              (else
               (gerbil/core/mop~MOP-2#syntax-local-class-type-info?__%
                _g30800_
                _g30801_)))))))
