(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/contract~TypeInfo#_g160724_
    (##structure
     gx#syntax-quote::t
     'restore-quantified-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160729_
    (##structure
     gx#syntax-quote::t
     'values-of
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160730_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160733_
    (##structure
     gx#syntax-quote::t
     'make-type-application-info
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160734_
    (##structure
     gx#syntax-quote::t
     'declaration-type-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160735_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160742_
    (##structure
     gx#syntax-quote::t
     'union-of
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160743_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160751_
    (##structure
     gx#syntax-quote::t
     'datum->syntax
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160752_
    (##structure
     gx#syntax-quote::t
     'local-signature-syntax
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160753_
    (##structure
     gx#syntax-quote::t
     'list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160754_
    (##structure
     gx#syntax-quote::t
     'cons
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160766_
    (##structure
     gx#syntax-quote::t
     'register-interface-extension!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160774_
    (##structure
     gx#syntax-quote::t
     'restore-signature
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160779_
    (##structure
     gx#syntax-quote::t
     'make-slot-operation
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160780_
    (##structure
     gx#syntax-quote::t
     'interface-instance::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/contract~TypeInfo#_g160784_
    (##structure
     gx#syntax-quote::t
     'cast
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/core/contract~TypeInfo#interface-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#interface-info::t
       'interface-info
       (list gerbil/core/mop~MOP-2#runtime-type-info::t)
       '(namespace
         interface-mixin
         interface-methods
         interface-precedence-list
         interface-descriptor
         instance-constructor
         instance-try-constructor
         instance-predicate
         instance-satisfies-predicate
         implementation-methods
         unchecked-implementation-methods
         implementation-macros
         unchecked-implementation-macros
         prototype-call-macros
         extension-methods)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#interface-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#interface-info::t))
    (define gerbil/core/contract~TypeInfo#make-interface-info
      (lambda _%$args62472%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#interface-info::t
               _%$args62472%_)))
    (define gerbil/core/contract~TypeInfo#interface-info-namespace
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-mixin
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-precedence-list
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-try-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-satisfies-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#interface-info-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-unchecked-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-unchecked-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-prototype-call-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-extension-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-id
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#interface-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#interface-info-type-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#interface-info-type-identifier
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#interface-info-namespace-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-mixin-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-precedence-list-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#interface-info-interface-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-try-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#interface-info-instance-satisfies-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#interface-info-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-unchecked-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-unchecked-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-prototype-call-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#interface-info-extension-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#interface-info-id-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#interface-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#interface-info-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#interface-info-type-identifier-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&interface-info-namespace
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-mixin
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-precedence-list
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-try-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-satisfies-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&interface-info-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-unchecked-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-unchecked-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-prototype-call-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-extension-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-id
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&interface-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&interface-info-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&interface-info-type-identifier
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&interface-info-namespace-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-mixin-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-precedence-list-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&interface-info-interface-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-try-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&interface-info-instance-satisfies-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&interface-info-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-unchecked-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-unchecked-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-prototype-call-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&interface-info-extension-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#&interface-info-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&interface-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&interface-info-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&interface-info-type-identifier-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#template-interface-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#template-interface-info::t
       'template-interface-info
       (list gerbil/core/contract~TypeInfo#interface-info::t)
       '(method-signatures)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#template-interface-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#template-interface-info::t))
    (define gerbil/core/contract~TypeInfo#make-template-interface-info
      (lambda _%$args62469%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#template-interface-info::t
               _%$args62469%_)))
    (define gerbil/core/contract~TypeInfo#template-interface-info-method-signatures
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'method-signatures))
    (define gerbil/core/contract~TypeInfo#template-interface-info-namespace
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-mixin
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-precedence-list
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-try-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-satisfies-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#template-interface-info-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-unchecked-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-unchecked-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-prototype-call-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-extension-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-id
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#template-interface-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#template-interface-info-type-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-type-identifier
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#template-interface-info-method-signatures-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'method-signatures))
    (define gerbil/core/contract~TypeInfo#template-interface-info-namespace-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-mixin-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-precedence-list-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#template-interface-info-interface-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-try-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#template-interface-info-instance-satisfies-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#template-interface-info-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-unchecked-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-unchecked-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-prototype-call-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#template-interface-info-extension-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#template-interface-info-id-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#template-interface-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#template-interface-info-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#template-interface-info-type-identifier-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-method-signatures
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'method-signatures))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-namespace
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-mixin
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-precedence-list
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-try-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-satisfies-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-unchecked-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-unchecked-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-prototype-call-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-extension-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-id
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-type-identifier
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-method-signatures-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'method-signatures))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-namespace-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-mixin-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-precedence-list-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-interface-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-try-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-instance-satisfies-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-unchecked-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-unchecked-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-prototype-call-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-extension-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&template-interface-info-type-identifier-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instantiated-interface-info
       (list gerbil/core/contract~TypeInfo#interface-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t))
    (define gerbil/core/contract~TypeInfo#make-instantiated-interface-info
      (lambda _%$args62466%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#instantiated-interface-info::t
               _%$args62466%_)))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-namespace
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-mixin
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-precedence-list
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-try-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-satisfies-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-unchecked-implementation-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-unchecked-implementation-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-prototype-call-macros
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-extension-methods
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-id
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-type-descriptor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-type-identifier
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-namespace-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-mixin-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-precedence-list-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-interface-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-try-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-instance-satisfies-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-unchecked-implementation-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-unchecked-implementation-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-prototype-call-macros-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-extension-methods-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-id-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-type-descriptor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#instantiated-interface-info-type-identifier-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-namespace
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-mixin
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-precedence-list
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-try-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-satisfies-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-unchecked-implementation-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-unchecked-implementation-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-prototype-call-macros
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-extension-methods
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-id
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-type-descriptor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-type-identifier
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-namespace-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'namespace))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-mixin-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-mixin))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-precedence-list-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-precedence-list))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-interface-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'interface-descriptor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-constructor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-try-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-try-constructor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-predicate))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-instance-satisfies-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'instance-satisfies-predicate))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-unchecked-implementation-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'implementation-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-unchecked-implementation-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'unchecked-implementation-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-prototype-call-macros-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'prototype-call-macros))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-extension-methods-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'extension-methods))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-type-descriptor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-descriptor))
    (define gerbil/core/contract~TypeInfo#&instantiated-interface-info-type-identifier-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instantiated-interface-info::t
       'type-identifier))
    (define gerbil/core/contract~TypeInfo#procedure-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#procedure-type-info::t
       'procedure-type-info
       (list)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#procedure-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#procedure-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-procedure-type-info
      (lambda _%$args62463%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#procedure-type-info::t
               _%$args62463%_)))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'procedure-formal-info
       (list)
       '(name kind keyword contract)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#procedure-formal-info::t))
    (define gerbil/core/contract~TypeInfo#make-procedure-formal-info
      (lambda _%$args62460%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#procedure-formal-info::t
               _%$args62460%_)))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-kind
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-keyword
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-contract
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-kind-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-keyword-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#procedure-formal-info-contract-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-kind
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-keyword
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-contract
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-kind-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-keyword-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#&procedure-formal-info-contract-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'predicate-formal-info
       (list gerbil/core/contract~TypeInfo#procedure-formal-info::t)
       '(helper)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#predicate-formal-info::t))
    (define gerbil/core/contract~TypeInfo#make-predicate-formal-info
      (lambda _%$args62457%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#predicate-formal-info::t
               _%$args62457%_)))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-helper
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'helper))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-kind
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-keyword
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-contract
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-helper-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'helper))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-kind-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-keyword-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#predicate-formal-info-contract-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-helper
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'helper))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-kind
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-keyword
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-contract
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-helper-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'helper))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-kind-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'kind))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-keyword-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'keyword))
    (define gerbil/core/contract~TypeInfo#&predicate-formal-info-contract-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-formal-info::t
       'contract))
    (define gerbil/core/contract~TypeInfo#procedure-formal-helper
      (lambda (_%formal62455%_)
        (if (##structure-instance-of?
             _%formal62455%_
             'gerbil/core/contract~TypeInfo#predicate-formal-info::t)
            (##unchecked-structure-ref _%formal62455%_ '5 '#f '#f)
            '#f)))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'procedure-arm-info
       (list)
       '(formals result)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#procedure-arm-info::t))
    (define gerbil/core/contract~TypeInfo#make-procedure-arm-info
      (lambda _%$args62452%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#procedure-arm-info::t
               _%$args62452%_)))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info-formals
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'formals))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info-result
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'result))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info-formals-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'formals))
    (define gerbil/core/contract~TypeInfo#procedure-arm-info-result-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'result))
    (define gerbil/core/contract~TypeInfo#&procedure-arm-info-formals
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'formals))
    (define gerbil/core/contract~TypeInfo#&procedure-arm-info-result
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'result))
    (define gerbil/core/contract~TypeInfo#&procedure-arm-info-formals-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'formals))
    (define gerbil/core/contract~TypeInfo#&procedure-arm-info-result-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#procedure-arm-info::t
       'result))
    (define gerbil/core/contract~TypeInfo#lambda-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#lambda-type-info::t
       'lambda-type-info
       (list gerbil/core/contract~TypeInfo#procedure-type-info::t)
       '(arms)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#lambda-type-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#lambda-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-lambda-type-info
      (lambda _%$args62449%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#lambda-type-info::t
               _%$args62449%_)))
    (define gerbil/core/contract~TypeInfo#lambda-type-info-arms
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#lambda-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#lambda-type-info-arms-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#lambda-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&lambda-type-info-arms
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#lambda-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&lambda-type-info-arms-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#lambda-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#fn-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#fn-type-info::t
       'fn-type-info
       (list gerbil/core/contract~TypeInfo#lambda-type-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#fn-type-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#fn-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-fn-type-info
      (lambda _%$args62446%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#fn-type-info::t
               _%$args62446%_)))
    (define gerbil/core/contract~TypeInfo#fn-type-info-arms
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#fn-type-info-arms-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&fn-type-info-arms
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&fn-type-info-arms-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#type-parameter-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-parameter-info::t
       'type-parameter-info
       (list)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#type-parameter-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#type-parameter-info::t))
    (define gerbil/core/contract~TypeInfo#make-type-parameter-info
      (lambda _%$args62443%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-parameter-info::t
               _%$args62443%_)))
    (define gerbil/core/contract~TypeInfo#variadic-parameter-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'variadic-parameter-info
       (list gerbil/core/contract~TypeInfo#type-parameter-info::t)
       '(dots)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#variadic-parameter-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t))
    (define gerbil/core/contract~TypeInfo#make-variadic-parameter-info
      (lambda _%$args62440%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#variadic-parameter-info::t
               _%$args62440%_)))
    (define gerbil/core/contract~TypeInfo#variadic-parameter-info-dots
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'dots))
    (define gerbil/core/contract~TypeInfo#variadic-parameter-info-dots-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'dots))
    (define gerbil/core/contract~TypeInfo#&variadic-parameter-info-dots
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'dots))
    (define gerbil/core/contract~TypeInfo#&variadic-parameter-info-dots-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#variadic-parameter-info::t
       'dots))
    (define gerbil/core/contract~TypeInfo#quantified-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#quantified-type-info::t
       'quantified-type-info
       (list gerbil/core/contract~TypeInfo#procedure-type-info::t)
       '(bindings signature)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#quantified-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#quantified-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-quantified-type-info
      (lambda _%$args62437%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#quantified-type-info::t
               _%$args62437%_)))
    (define gerbil/core/contract~TypeInfo#quantified-type-info-bindings
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#quantified-type-info-signature
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'signature))
    (define gerbil/core/contract~TypeInfo#quantified-type-info-bindings-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#quantified-type-info-signature-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'signature))
    (define gerbil/core/contract~TypeInfo#&quantified-type-info-bindings
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#&quantified-type-info-signature
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'signature))
    (define gerbil/core/contract~TypeInfo#&quantified-type-info-bindings-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#&quantified-type-info-signature-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#quantified-type-info::t
       'signature))
    (define gerbil/core/contract~TypeInfo#scoped-signature::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#scoped-signature::t
       'scoped-signature
       (list)
       '(bindings signature)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#scoped-signature?
      (make-class-predicate gerbil/core/contract~TypeInfo#scoped-signature::t))
    (define gerbil/core/contract~TypeInfo#make-scoped-signature
      (lambda _%$args62434%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#scoped-signature::t
               _%$args62434%_)))
    (define gerbil/core/contract~TypeInfo#scoped-signature-bindings
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#scoped-signature-signature
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'signature))
    (define gerbil/core/contract~TypeInfo#scoped-signature-bindings-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#scoped-signature-signature-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'signature))
    (define gerbil/core/contract~TypeInfo#&scoped-signature-bindings
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#&scoped-signature-signature
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'signature))
    (define gerbil/core/contract~TypeInfo#&scoped-signature-bindings-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'bindings))
    (define gerbil/core/contract~TypeInfo#&scoped-signature-signature-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#scoped-signature::t
       'signature))
    (define gerbil/core/contract~TypeInfo#current-type-bindings
      (make-parameter '()))
    (define gerbil/core/contract~TypeInfo#type-parameter-bindings
      (lambda (_%names62420%_)
        (let* ((_%dots62422%_
                (if (pair? _%names62420%_)
                    (if (gx#ellipsis? (##last _%names62420%_))
                        (##last _%names62420%_)
                        '#f)
                    '#f))
               (_%ids62424%_
                (if _%dots62422%_
                    (drop-right _%names62420%_ '1)
                    _%names62420%_)))
          (if (or (and _%dots62422%_ (null? _%ids62424%_))
                  (ormap gx#ellipsis? _%ids62424%_))
              (gx#raise-syntax-error
               '#f
               '"Expected one trailing variadic type parameter"
               _%names62420%_)
              '#!void)
          (let ((_%pack62430%_ (if _%dots62422%_ (last _%ids62424%_) '#f)))
            (map (lambda (_%id62432%_)
                   (cons _%id62432%_
                         (if (eq? _%id62432%_ _%pack62430%_)
                             (let ((__obj160462
                                    (##structure
                                     gerbil/core/contract~TypeInfo#variadic-parameter-info::t
                                     '#f)))
                               (##unchecked-structure-set!
                                __obj160462
                                _%dots62422%_
                                '1
                                '#f
                                '#f)
                               __obj160462)
                             (let ((__obj160461
                                    (##structure
                                     gerbil/core/contract~TypeInfo#type-parameter-info::t)))
                               __obj160461))))
                 _%ids62424%_)))))
    (define gerbil/core/contract~TypeInfo#variadic-binding
      (lambda (_%bindings62416%_)
        (find (lambda (_%p62418%_)
                (let ((__tmp160720 (cdr _%p62418%_)))
                  (declare (not safe))
                  (class-instance?
                   gerbil/core/contract~TypeInfo#variadic-parameter-info::t
                   __tmp160720)))
              _%bindings62416%_)))
    (define gerbil/core/contract~TypeInfo#parameter-syntax
      (lambda (_%bindings62406%_)
        (let* ((_%names62408%_ (map car _%bindings62406%_))
               (_%$e62410%_
                (gerbil/core/contract~TypeInfo#variadic-binding
                 _%bindings62406%_)))
          (if _%$e62410%_
              (append _%names62408%_
                      (cons (let ((__obj160463 (cdr _%$e62410%_)))
                              (if (##structure-direct-instance-of?
                                   __obj160463
                                   'gerbil/core/contract~TypeInfo#variadic-parameter-info::t)
                                  (##unchecked-structure-ref
                                   __obj160463
                                   '1
                                   '#f
                                   '#f)
                                  (class-slot-ref
                                   gerbil/core/contract~TypeInfo#variadic-parameter-info::t
                                   __obj160463
                                   'dots)))
                            '()))
              _%names62408%_))))
    (define gerbil/core/contract~TypeInfo#repeated-formal?
      (lambda (_%f62404%_)
        (eq? (##structure-ref
              _%f62404%_
              '2
              gerbil/core/contract~TypeInfo#procedure-formal-info::t
              '#f)
             'repeat)))
    (define gerbil/core/contract~TypeInfo#repeated-arm?
      (lambda (_%arm62402%_)
        (ormap gerbil/core/contract~TypeInfo#repeated-formal?
               (##structure-ref
                _%arm62402%_
                '1
                gerbil/core/contract~TypeInfo#procedure-arm-info::t
                '#f))))
    (define gerbil/core/contract~TypeInfo#check-variadic-arm!
      (lambda (_%stx62285%_ _%arm62286%_ _%pack62287%_)
        (letrec ((_%contains?62289%_
                  (lambda (_%e62397%_)
                    (if (gx#stx-pair? _%e62397%_)
                        (let ((_%$e62399%_
                               (let ((__tmp160721 (gx#stx-car _%e62397%_)))
                                 (declare (not safe))
                                 (_%contains?62289%_ __tmp160721))))
                          (if _%$e62399%_
                              _%$e62399%_
                              (let ((__tmp160722 (gx#stx-cdr _%e62397%_)))
                                (declare (not safe))
                                (_%contains?62289%_ __tmp160722))))
                        (if (gx#identifier? _%e62397%_)
                            (gx#bound-identifier=?
                             (gx#core-quote-syntax _%e62397%_)
                             _%pack62287%_)
                            '#f))))
                 (_%check62290%_
                  (lambda (_%e62299%_)
                    (let* ((_%__stx147911147912%_ _%e62299%_)
                           (_%$%g6230362323%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx147911147912%_))))
                      (let ((_%__kont147913147914%_
                             (lambda (_%$%g6230562379%_
                                      _%$%g6230662380%_
                                      _%$%g6230762381%_)
                               (if (let ()
                                     (declare (not safe))
                                     (_%contains?62289%_ _%$%g6230762381%_))
                                   '#!void
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Repeated type must contain the variadic parameter"
                                    _%stx62285%_
                                    _%$%g6230762381%_))
                               (let ()
                                 (declare (not safe))
                                 (_%check62290%_ _%$%g6230562379%_))))
                            (_%__kont147915147916%_
                             (lambda (_%$%g6231462343%_ _%$%g6231562344%_)
                               (let ()
                                 (declare (not safe))
                                 (_%check62290%_ _%$%g6231562344%_))
                               (let ()
                                 (declare (not safe))
                                 (_%check62290%_ _%$%g6231462343%_))))
                            (_%__kont147917147918%_
                             (lambda ()
                               (if (let ()
                                     (declare (not safe))
                                     (_%contains?62289%_ _%e62299%_))
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Variadic type parameter requires an ellipsis"
                                    _%stx62285%_
                                    _%e62299%_)
                                   '#!void))))
                        (let ((_%__match147930147931%_
                               (lambda (_%$%e6230862363%_
                                        _%$%hd6230962366%_
                                        _%$%tl6231062368%_
                                        _%$%e6231162371%_
                                        _%$%hd6231262374%_
                                        _%$%tl6231362376%_)
                                 (let ((_%$%g6230562379%_ _%$%tl6231362376%_)
                                       (_%$%g6230662380%_ _%$%hd6231262374%_)
                                       (_%$%g6230762381%_ _%$%hd6230962366%_))
                                   (if (gx#ellipsis? _%$%g6230662380%_)
                                       (_%__kont147913147914%_
                                        _%$%g6230562379%_
                                        _%$%g6230662380%_
                                        _%$%g6230762381%_)
                                       (_%__kont147915147916%_
                                        _%$%tl6231062368%_
                                        _%$%hd6230962366%_))))))
                          (if (gx#stx-pair? _%__stx147911147912%_)
                              (let ((_%$%e6230862363%_
                                     (gx#syntax-e _%__stx147911147912%_)))
                                (let ((_%$%tl6231062368%_
                                       (##cdr _%$%e6230862363%_))
                                      (_%$%hd6230962366%_
                                       (##car _%$%e6230862363%_)))
                                  (if (gx#stx-pair? _%$%tl6231062368%_)
                                      (let ((_%$%e6231162371%_
                                             (gx#syntax-e _%$%tl6231062368%_)))
                                        (let ((_%$%tl6231362376%_
                                               (##cdr _%$%e6231162371%_))
                                              (_%$%hd6231262374%_
                                               (##car _%$%e6231162371%_)))
                                          (_%__match147930147931%_
                                           _%$%e6230862363%_
                                           _%$%hd6230962366%_
                                           _%$%tl6231062368%_
                                           _%$%e6231162371%_
                                           _%$%hd6231262374%_
                                           _%$%tl6231362376%_)))
                                      (_%__kont147915147916%_
                                       _%$%tl6231062368%_
                                       _%$%hd6230962366%_))))
                              (_%__kont147917147918%_))))))))
          (for-each
           (lambda (_%formal62292%_)
             (let* ((_%contract62294%_
                     (##structure-ref
                      _%formal62292%_
                      '4
                      gerbil/core/contract~TypeInfo#procedure-formal-info::t
                      '#f))
                    (_%$e62296%_
                     (##structure-ref
                      _%formal62292%_
                      '2
                      gerbil/core/contract~TypeInfo#procedure-formal-info::t
                      '#f)))
               (if (eq? 'repeat _%$e62296%_)
                   (if (let ()
                         (declare (not safe))
                         (_%contains?62289%_ _%contract62294%_))
                       '#!void
                       (gx#raise-syntax-error
                        '#f
                        '"Repeated type must contain the variadic parameter"
                        _%stx62285%_
                        _%contract62294%_))
                   (if (eq? 'required _%$e62296%_)
                       (begin
                         (if (##structure-ref
                              _%formal62292%_
                              '3
                              gerbil/core/contract~TypeInfo#procedure-formal-info::t
                              '#f)
                             (gx#raise-syntax-error
                              '#f
                              '"Unexpected keyword in a variadic signature"
                              _%stx62285%_)
                             '#!void)
                         (let ()
                           (declare (not safe))
                           (_%check62290%_ _%contract62294%_)))
                       (gx#raise-syntax-error
                        '#f
                        '"Expected positional arguments in a variadic signature"
                        _%stx62285%_)))))
           (##structure-ref
            _%arm62286%_
            '1
            gerbil/core/contract~TypeInfo#procedure-arm-info::t
            '#f))
          (let ((__tmp160723
                 (##structure-ref
                  _%arm62286%_
                  '2
                  gerbil/core/contract~TypeInfo#procedure-arm-info::t
                  '#f)))
            (declare (not safe))
            (_%check62290%_ __tmp160723)))))
    (define gerbil/core/contract~TypeInfo#restore-quantified-type
      (lambda (_%names62282%_ _%signature62283%_)
        (let ((__obj160464
               (##structure
                gerbil/core/contract~TypeInfo#quantified-type-info::t
                '#f
                '#f)))
          (##unchecked-structure-set!
           __obj160464
           (gerbil/core/contract~TypeInfo#type-parameter-bindings
            (gx#syntax->list _%names62282%_))
           '1
           '#f
           '#f)
          (##unchecked-structure-set!
           __obj160464
           _%signature62283%_
           '2
           '#f
           '#f)
          __obj160464)))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::type
      (lambda (_%self62278%_)
        (let ((_%bindings62280%_
               (let ((__obj160465 _%self62278%_))
                 (if (##structure-direct-instance-of?
                      __obj160465
                      'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                     (##unchecked-structure-ref __obj160465 '1 '#f '#f)
                     (class-slot-ref
                      gerbil/core/contract~TypeInfo#quantified-type-info::t
                      __obj160465
                      'bindings)))))
          (cons 'forall
                (cons (map cdr _%bindings62280%_)
                      (cons (##structure
                             gerbil/core/contract~TypeInfo#scoped-signature::t
                             _%bindings62280%_
                             (let ((__obj160466 _%self62278%_))
                               (if (##structure-direct-instance-of?
                                    __obj160466
                                    'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                   (##unchecked-structure-ref
                                    __obj160466
                                    '2
                                    '#f
                                    '#f)
                                   (class-slot-ref
                                    gerbil/core/contract~TypeInfo#quantified-type-info::t
                                    __obj160466
                                    'signature))))
                            '()))))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::type::specialize
      (lambda (__klass147634 __method-table147635)
        (if (subclass?
             __klass147634
             gerbil/core/contract~TypeInfo#quantified-type-info::t)
            (let ((__signature147636
                   (let ((__slot147638
                          (class-slot-offset __klass147634 'signature)))
                     (if __slot147638
                         __slot147638
                         (error '"Unknown slot" 'signature))))
                  (__bindings147637
                   (let ((__slot147639
                          (class-slot-offset __klass147634 'bindings)))
                     (if __slot147639
                         __slot147639
                         (error '"Unknown slot" 'bindings)))))
              (lambda (_%self62278%_)
                (let ((_%bindings62280%_
                       (##unchecked-structure-ref
                        _%self62278%_
                        __bindings147637
                        '#f
                        '#f)))
                  (cons 'forall
                        (cons (map cdr _%bindings62280%_)
                              (cons (##structure
                                     gerbil/core/contract~TypeInfo#scoped-signature::t
                                     _%bindings62280%_
                                     (##unchecked-structure-ref
                                      _%self62278%_
                                      __signature147636
                                      '#f
                                      '#f))
                                    '()))))))
            gerbil/core/contract~TypeInfo#quantified-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#quantified-type-info:::type
     gerbil/core/contract~TypeInfo#quantified-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#quantified-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#quantified-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature
      (lambda (_%self62152%_ _%project62153%_)
        (call-with-parameters
         (lambda ()
           (call-method
            (##structure-ref
             _%self62152%_
             '2
             gerbil/core/contract~TypeInfo#scoped-signature::t
             '#f)
            ':cast-signature
            _%project62153%_))
         gerbil/core/contract~TypeInfo#current-type-bindings
         (append (##structure-ref
                  _%self62152%_
                  '1
                  gerbil/core/contract~TypeInfo#scoped-signature::t
                  '#f)
                 (let ()
                   (declare (not safe))
                   (gerbil/core/contract~TypeInfo#current-type-bindings))))))
    (define gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature::specialize
      (lambda (__klass147640 __method-table147641)
        (if (subclass?
             __klass147640
             gerbil/core/contract~TypeInfo#scoped-signature::t)
            (let ((__signature147642
                   (let ((__slot147644
                          (class-slot-offset __klass147640 'signature)))
                     (if __slot147644
                         __slot147644
                         (error '"Unknown slot" 'signature))))
                  (__bindings147643
                   (let ((__slot147645
                          (class-slot-offset __klass147640 'bindings)))
                     (if __slot147645
                         __slot147645
                         (error '"Unknown slot" 'bindings)))))
              (lambda (_%self62152%_ _%project62153%_)
                (call-with-parameters
                 (lambda ()
                   (call-method
                    (##unchecked-structure-ref
                     _%self62152%_
                     __signature147642
                     '#f
                     '#f)
                    ':cast-signature
                    _%project62153%_))
                 gerbil/core/contract~TypeInfo#current-type-bindings
                 (append (##unchecked-structure-ref
                          _%self62152%_
                          __bindings147643
                          '#f
                          '#f)
                         (let ()
                           (declare (not safe))
                           (gerbil/core/contract~TypeInfo#current-type-bindings))))))
            gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature
     gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#scoped-signature::t
     ':cast-signature
     gerbil/core/contract~TypeInfo#scoped-signature:::cast-signature
     '#f)
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr__%
      (lambda (_%self62017%_ _%compact?62018%_)
        (cons '%#call
              (cons (cons '%#ref
                          (cons gerbil/core/contract~TypeInfo#_g160724_ '()))
                    (cons (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                           (gerbil/core/contract~TypeInfo#parameter-syntax
                            (let ((__obj160467 _%self62017%_))
                              (if (##structure-direct-instance-of?
                                   __obj160467
                                   'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                  (##unchecked-structure-ref
                                   __obj160467
                                   '1
                                   '#f
                                   '#f)
                                  (class-slot-ref
                                   gerbil/core/contract~TypeInfo#quantified-type-info::t
                                   __obj160467
                                   'bindings))))
                           '#f)
                          (cons (call-method
                                 (let ((__obj160468 _%self62017%_))
                                   (if (##structure-direct-instance-of?
                                        __obj160468
                                        'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                       (##unchecked-structure-ref
                                        __obj160468
                                        '2
                                        '#f
                                        '#f)
                                       (class-slot-ref
                                        gerbil/core/contract~TypeInfo#quantified-type-info::t
                                        __obj160468
                                        'signature)))
                                 ':repr
                                 _%compact?62018%_)
                                '()))))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr__0
      (lambda (_%self62023%_)
        (let ((_%compact?62025%_ '#t))
          (gerbil/core/contract~TypeInfo#quantified-type-info:::repr__%
           _%self62023%_
           _%compact?62025%_))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr
      (lambda (_g160725_ #!optional (_g160726_ '#!missing-argument))
        (cond ((##eq? _g160726_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#quantified-type-info:::repr__0
                _g160725_))
              (else
               (gerbil/core/contract~TypeInfo#quantified-type-info:::repr__%
                _g160725_
                _g160726_)))))
    (define gerbil/core/contract~TypeInfo#quantified-type-info:::repr::specialize
      (lambda (__klass147646 __method-table147647)
        (if (subclass?
             __klass147646
             gerbil/core/contract~TypeInfo#quantified-type-info::t)
            (let ((__signature147648
                   (let ((__slot147650
                          (class-slot-offset __klass147646 'signature)))
                     (if __slot147650
                         __slot147650
                         (error '"Unknown slot" 'signature))))
                  (__bindings147649
                   (let ((__slot147651
                          (class-slot-offset __klass147646 'bindings)))
                     (if __slot147651
                         __slot147651
                         (error '"Unknown slot" 'bindings)))))
              (let ((_%$%opt-lambda6201562020%_
                     (lambda (_%self62017%_ _%compact?62018%_)
                       (cons '%#call
                             (cons (cons '%#ref
                                         (cons gerbil/core/contract~TypeInfo#_g160724_
                                               '()))
                                   (cons (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                          (gerbil/core/contract~TypeInfo#parameter-syntax
                                           (##unchecked-structure-ref
                                            _%self62017%_
                                            __bindings147649
                                            '#f
                                            '#f))
                                          '#f)
                                         (cons (call-method
                                                (##unchecked-structure-ref
                                                 _%self62017%_
                                                 __signature147648
                                                 '#f
                                                 '#f)
                                                ':repr
                                                _%compact?62018%_)
                                               '())))))))
                (lambda (_g160727_ #!optional (_g160728_ '#!missing-argument))
                  (cond ((##eq? _g160728_ '#!missing-argument)
                         ((lambda (_%self62023%_)
                            (let ((_%compact?62025%_ '#t))
                              (declare (not safe))
                              (_%$%opt-lambda6201562020%_
                               _%self62023%_
                               _%compact?62025%_)))
                          _g160727_))
                        (else
                         ((lambda (_%self62027%_ _%compact?62028%_)
                            (let ()
                              (declare (not safe))
                              (_%$%opt-lambda6201562020%_
                               _%self62027%_
                               _%compact?62028%_)))
                          _g160727_
                          _g160728_))))))
            gerbil/core/contract~TypeInfo#quantified-type-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#quantified-type-info:::repr
     gerbil/core/contract~TypeInfo#quantified-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#quantified-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#quantified-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-method-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'interface-method-type-info
       (list gerbil/core/contract~TypeInfo#lambda-type-info::t)
       '(meta method checked? extension?)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#interface-method-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-interface-method-type-info
      (lambda _%$args61891%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#interface-method-type-info::t
               _%$args61891%_)))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-method
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'method))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-checked?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-extension?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'extension?))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-arms
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-method-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'method))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-checked?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-extension?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'extension?))
    (define gerbil/core/contract~TypeInfo#interface-method-type-info-arms-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-method
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'method))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-checked?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-extension?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'extension?))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-arms
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-method-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'method))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-checked?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-extension?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'extension?))
    (define gerbil/core/contract~TypeInfo#&interface-method-type-info-arms-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-method-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#type-macro::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-macro::t
       'type-macro
       (list)
       '(transformer)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#type-macro?
      (make-class-predicate gerbil/core/contract~TypeInfo#type-macro::t))
    (define gerbil/core/contract~TypeInfo#make-type-macro
      (lambda _%$args61888%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-macro::t
               _%$args61888%_)))
    (define gerbil/core/contract~TypeInfo#type-macro-transformer
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-macro::t
       'transformer))
    (define gerbil/core/contract~TypeInfo#type-macro-transformer-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-macro::t
       'transformer))
    (define gerbil/core/contract~TypeInfo#&type-macro-transformer
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-macro::t
       'transformer))
    (define gerbil/core/contract~TypeInfo#&type-macro-transformer-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-macro::t
       'transformer))
    (define gerbil/core/contract~TypeInfo#type-macro::apply-type-expander
      (lambda (_%self61885%_ _%stx61886%_)
        ((let ((__obj160471 _%self61885%_))
           (if (##structure-direct-instance-of?
                __obj160471
                'gerbil/core/contract~TypeInfo#type-macro::t)
               (##unchecked-structure-ref __obj160471 '1 '#f '#f)
               (class-slot-ref
                gerbil/core/contract~TypeInfo#type-macro::t
                __obj160471
                'transformer)))
         _%stx61886%_)))
    (define gerbil/core/contract~TypeInfo#type-macro::apply-type-expander::specialize
      (lambda (__klass147652 __method-table147653)
        (if (subclass?
             __klass147652
             gerbil/core/contract~TypeInfo#type-macro::t)
            (let ((__transformer147654
                   (let ((__slot147655
                          (class-slot-offset __klass147652 'transformer)))
                     (if __slot147655
                         __slot147655
                         (error '"Unknown slot" 'transformer)))))
              (lambda (_%self61885%_ _%stx61886%_)
                ((##unchecked-structure-ref
                  _%self61885%_
                  __transformer147654
                  '#f
                  '#f)
                 _%stx61886%_)))
            gerbil/core/contract~TypeInfo#type-macro::apply-type-expander)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-macro::apply-type-expander
     gerbil/core/contract~TypeInfo#type-macro::apply-type-expander::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-macro::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#type-macro::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#expand-type-value
      (lambda (_%self61760%_ _%stx61761%_)
        (if (gx#stx-pair? _%stx61761%_)
            (gx#raise-syntax-error
             '#f
             '"This type takes no arguments; use its name"
             _%stx61761%_)
            '#!void)
        _%self61760%_))
    (define gerbil/core/contract~TypeInfo#runtime-type-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/mop~MOP-2#runtime-type-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#runtime-type-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#procedure-type-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#procedure-type-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#procedure-type-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#type-parameter-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-parameter-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#type-parameter-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#type-parameter-info:::type
      (lambda (_%_61392%_) '(rigid)))
    (bind-method!
     gerbil/core/contract~TypeInfo#type-parameter-info::t
     ':type
     gerbil/core/contract~TypeInfo#type-parameter-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#type-parameter-info:::runtime-type
      (lambda (_%_61268%_) (gx#datum->syntax '#f ':t)))
    (bind-method!
     gerbil/core/contract~TypeInfo#type-parameter-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#type-parameter-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#union-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#union-type-info::t
       'union-type-info
       (list)
       '(members)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#union-type-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#union-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-union-type-info
      (lambda _%$args61143%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#union-type-info::t
               _%$args61143%_)))
    (define gerbil/core/contract~TypeInfo#union-type-info-members
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#union-type-info::t
       'members))
    (define gerbil/core/contract~TypeInfo#union-type-info-members-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#union-type-info::t
       'members))
    (define gerbil/core/contract~TypeInfo#&union-type-info-members
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#union-type-info::t
       'members))
    (define gerbil/core/contract~TypeInfo#&union-type-info-members-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#union-type-info::t
       'members))
    (define gerbil/core/contract~TypeInfo#union-type-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#union-type-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#union-type-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#values-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#values-type-info::t
       'values-type-info
       (list)
       '(components)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#values-type-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#values-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-values-type-info
      (lambda _%$args61018%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#values-type-info::t
               _%$args61018%_)))
    (define gerbil/core/contract~TypeInfo#values-type-info-components
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#values-type-info::t
       'components))
    (define gerbil/core/contract~TypeInfo#values-type-info-components-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#values-type-info::t
       'components))
    (define gerbil/core/contract~TypeInfo#&values-type-info-components
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#values-type-info::t
       'components))
    (define gerbil/core/contract~TypeInfo#&values-type-info-components-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#values-type-info::t
       'components))
    (define gerbil/core/contract~TypeInfo#values-type-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#values-type-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#values-of
      (lambda (_%components60894%_)
        (if (and (pair? _%components60894%_)
                 (null? (##cdr _%components60894%_)))
            (##car _%components60894%_)
            (let ((__obj160474
                   (##structure
                    gerbil/core/contract~TypeInfo#values-type-info::t
                    '#f)))
              (##unchecked-structure-set!
               __obj160474
               _%components60894%_
               '1
               '#f
               '#f)
              __obj160474))))
    (define gerbil/core/contract~TypeInfo#values-type-info:::type
      (lambda (_%self60892%_)
        (cons 'values
              (let ((__obj160475 _%self60892%_))
                (if (##structure-direct-instance-of?
                     __obj160475
                     'gerbil/core/contract~TypeInfo#values-type-info::t)
                    (##unchecked-structure-ref __obj160475 '1 '#f '#f)
                    (class-slot-ref
                     gerbil/core/contract~TypeInfo#values-type-info::t
                     __obj160475
                     'components))))))
    (define gerbil/core/contract~TypeInfo#values-type-info:::type::specialize
      (lambda (__klass147656 __method-table147657)
        (if (subclass?
             __klass147656
             gerbil/core/contract~TypeInfo#values-type-info::t)
            (let ((__components147658
                   (let ((__slot147659
                          (class-slot-offset __klass147656 'components)))
                     (if __slot147659
                         __slot147659
                         (error '"Unknown slot" 'components)))))
              (lambda (_%self60892%_)
                (cons 'values
                      (##unchecked-structure-ref
                       _%self60892%_
                       __components147658
                       '#f
                       '#f))))
            gerbil/core/contract~TypeInfo#values-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#values-type-info:::type
     gerbil/core/contract~TypeInfo#values-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#values-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#values-type-info:::repr
      (lambda (_%self60766%_)
        (cons '%#call
              (cons (cons '%#ref
                          (cons gerbil/core/contract~TypeInfo#_g160729_ '()))
                    (cons (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g160730_
                                                  '()))
                                      (map (lambda (_%type60768%_)
                                             (call-method
                                              _%type60768%_
                                              ':repr))
                                           (let ((__obj160476 _%self60766%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj160476
                                                  'gerbil/core/contract~TypeInfo#values-type-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj160476
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/contract~TypeInfo#values-type-info::t
                                                  __obj160476
                                                  'components))))))
                          '())))))
    (define gerbil/core/contract~TypeInfo#values-type-info:::repr::specialize
      (lambda (__klass147660 __method-table147661)
        (if (subclass?
             __klass147660
             gerbil/core/contract~TypeInfo#values-type-info::t)
            (let ((__components147662
                   (let ((__slot147663
                          (class-slot-offset __klass147660 'components)))
                     (if __slot147663
                         __slot147663
                         (error '"Unknown slot" 'components)))))
              (lambda (_%self60766%_)
                (cons '%#call
                      (cons (cons '%#ref
                                  (cons gerbil/core/contract~TypeInfo#_g160729_
                                        '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref
                                                    (cons gerbil/core/contract~TypeInfo#_g160730_
                                                          '()))
                                              (map (lambda (_%type60768%_)
                                                     (call-method
                                                      _%type60768%_
                                                      ':repr))
                                                   (##unchecked-structure-ref
                                                    _%self60766%_
                                                    __components147662
                                                    '#f
                                                    '#f))))
                                  '())))))
            gerbil/core/contract~TypeInfo#values-type-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#values-type-info:::repr
     gerbil/core/contract~TypeInfo#values-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#values-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#values-type-info:::type-initializer
      (lambda (_%self60642%_) (call-method _%self60642%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#values-type-info:::type-initializer::specialize
      (lambda (__klass147664 __method-table147665)
        (let ((__:repr147666
               (make-promise
                (lambda ()
                  (let ((__method147667
                         (symbolic-table-ref __method-table147665 ':repr '#f)))
                    (if __method147667
                        __method147667
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self60642%_) ((force __:repr147666) _%self60642%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#values-type-info:::type-initializer
     gerbil/core/contract~TypeInfo#values-type-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#values-type-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#values-type-info:::runtime-type
      (lambda (_%_60518%_) (gx#datum->syntax '#f ':values)))
    (bind-method!
     gerbil/core/contract~TypeInfo#values-type-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#values-type-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#type-operation::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-operation::t
       'type-operation
       (list)
       '(operator arity receiver value component)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#type-operation?
      (make-class-predicate gerbil/core/contract~TypeInfo#type-operation::t))
    (define gerbil/core/contract~TypeInfo#make-type-operation
      (lambda _%$args60393%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-operation::t
               _%$args60393%_)))
    (define gerbil/core/contract~TypeInfo#type-operation-operator
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'operator))
    (define gerbil/core/contract~TypeInfo#type-operation-arity
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'arity))
    (define gerbil/core/contract~TypeInfo#type-operation-receiver
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#type-operation-value
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'value))
    (define gerbil/core/contract~TypeInfo#type-operation-component
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'component))
    (define gerbil/core/contract~TypeInfo#type-operation-operator-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'operator))
    (define gerbil/core/contract~TypeInfo#type-operation-arity-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'arity))
    (define gerbil/core/contract~TypeInfo#type-operation-receiver-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#type-operation-value-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'value))
    (define gerbil/core/contract~TypeInfo#type-operation-component-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'component))
    (define gerbil/core/contract~TypeInfo#&type-operation-operator
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'operator))
    (define gerbil/core/contract~TypeInfo#&type-operation-arity
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&type-operation-receiver
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#&type-operation-value
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'value))
    (define gerbil/core/contract~TypeInfo#&type-operation-component
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-operation::t
       'component))
    (define gerbil/core/contract~TypeInfo#&type-operation-operator-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'operator))
    (define gerbil/core/contract~TypeInfo#&type-operation-arity-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&type-operation-receiver-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#&type-operation-value-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'value))
    (define gerbil/core/contract~TypeInfo#&type-operation-component-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-operation::t
       'component))
    (define gerbil/core/contract~TypeInfo#type-constructor-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-constructor-info::t
       'type-constructor-info
       (list)
       '(name arity runtime predicate reduction operations)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#type-constructor-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#type-constructor-info::t))
    (define gerbil/core/contract~TypeInfo#make-type-constructor-info
      (lambda _%$args60390%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-constructor-info::t
               _%$args60390%_)))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-arity
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-runtime
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-reduction
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-operations
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-arity-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-runtime-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-reduction-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#type-constructor-info-operations-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-arity
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-runtime
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-reduction
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-operations
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-arity-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-runtime-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-reduction-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&type-constructor-info-operations-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#template-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#template-info::t
       'template-info
       (list gerbil/core/contract~TypeInfo#type-constructor-info::t)
       '(builder backing parameters)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#template-info?
      (make-class-predicate gerbil/core/contract~TypeInfo#template-info::t))
    (define gerbil/core/contract~TypeInfo#make-template-info
      (lambda _%$args60387%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#template-info::t
               _%$args60387%_)))
    (define gerbil/core/contract~TypeInfo#template-info-builder
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'builder))
    (define gerbil/core/contract~TypeInfo#template-info-backing
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'backing))
    (define gerbil/core/contract~TypeInfo#template-info-parameters
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'parameters))
    (define gerbil/core/contract~TypeInfo#template-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#template-info-arity
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#template-info-runtime
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#template-info-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#template-info-reduction
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#template-info-operations
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#template-info-builder-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'builder))
    (define gerbil/core/contract~TypeInfo#template-info-backing-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'backing))
    (define gerbil/core/contract~TypeInfo#template-info-parameters-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'parameters))
    (define gerbil/core/contract~TypeInfo#template-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#template-info-arity-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#template-info-runtime-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#template-info-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#template-info-reduction-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#template-info-operations-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&template-info-builder
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'builder))
    (define gerbil/core/contract~TypeInfo#&template-info-backing
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'backing))
    (define gerbil/core/contract~TypeInfo#&template-info-parameters
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'parameters))
    (define gerbil/core/contract~TypeInfo#&template-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&template-info-arity
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&template-info-runtime
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&template-info-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&template-info-reduction
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&template-info-operations
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#template-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&template-info-builder-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'builder))
    (define gerbil/core/contract~TypeInfo#&template-info-backing-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'backing))
    (define gerbil/core/contract~TypeInfo#&template-info-parameters-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'parameters))
    (define gerbil/core/contract~TypeInfo#&template-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&template-info-arity-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&template-info-runtime-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&template-info-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&template-info-reduction-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&template-info-operations-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#template-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#template-check-selector
      (lambda (_%family60384%_ _%index60385%_)
        (make-symbol
         _%family60384%_
         '"::check-argument-"
         (number->string _%index60385%_))))
    (define gerbil/core/contract~TypeInfo#slot-set-selector
      (lambda (_%slot60382%_) (make-symbol 'slot-set! '"::" _%slot60382%_)))
    (define gerbil/core/contract~TypeInfo#construction-result::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#construction-result::t
       'construction-result
       (list)
       '(type constructor assertion)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#construction-result?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#construction-result::t))
    (define gerbil/core/contract~TypeInfo#make-construction-result
      (lambda _%$args60379%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#construction-result::t
               _%$args60379%_)))
    (define gerbil/core/contract~TypeInfo#construction-result-type
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'type))
    (define gerbil/core/contract~TypeInfo#construction-result-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#construction-result-assertion
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'assertion))
    (define gerbil/core/contract~TypeInfo#construction-result-type-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'type))
    (define gerbil/core/contract~TypeInfo#construction-result-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#construction-result-assertion-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'assertion))
    (define gerbil/core/contract~TypeInfo#&construction-result-type
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'type))
    (define gerbil/core/contract~TypeInfo#&construction-result-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#&construction-result-assertion
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#construction-result::t
       'assertion))
    (define gerbil/core/contract~TypeInfo#&construction-result-type-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'type))
    (define gerbil/core/contract~TypeInfo#&construction-result-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#&construction-result-assertion-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#construction-result::t
       'assertion))
    (define gerbil/core/contract~TypeInfo#construction-result::apply-type-expander
      (lambda (_%self60376%_ _%stx60377%_)
        (gerbil/core/contract~TypeInfo#expand-type-value
         _%self60376%_
         _%stx60377%_)
        (##structure-ref
         _%self60376%_
         '1
         gerbil/core/contract~TypeInfo#construction-result::t
         '#f)))
    (define gerbil/core/contract~TypeInfo#construction-result::apply-type-expander::specialize
      (lambda (__klass147668 __method-table147669)
        (if (subclass?
             __klass147668
             gerbil/core/contract~TypeInfo#construction-result::t)
            (let ((__type147670
                   (let ((__slot147671
                          (class-slot-offset __klass147668 'type)))
                     (if __slot147671
                         __slot147671
                         (error '"Unknown slot" 'type)))))
              (lambda (_%self60376%_ _%stx60377%_)
                (gerbil/core/contract~TypeInfo#expand-type-value
                 _%self60376%_
                 _%stx60377%_)
                (##unchecked-structure-ref
                 _%self60376%_
                 __type147670
                 '#f
                 '#f)))
            gerbil/core/contract~TypeInfo#construction-result::apply-type-expander)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#construction-result::apply-type-expander
     gerbil/core/contract~TypeInfo#construction-result::apply-type-expander::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#construction-result::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#construction-result::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander
      (lambda (_%self60145%_ _%stx60146%_)
        (let* ((_%$%g6014860158%_
                (lambda (_%$%g6014960155%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g6014960155%_)))
               (_%$%g6014760251%_
                (lambda (_%$%g6014960161%_)
                  (if (gx#stx-pair? _%$%g6014960161%_)
                      (let ((_%$%e6015160163%_
                             (gx#syntax-e _%$%g6014960161%_)))
                        (let ((_%$%hd6015260166%_ (##car _%$%e6015160163%_))
                              (_%$%tl6015360168%_ (##cdr _%$%e6015160163%_)))
                          (let* ((_%$%g6018260200%_
                                  (lambda (_%$%g6018360197%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g6018360197%_)))
                                 (_%$%g6018160248%_
                                  (lambda (_%$%g6018360203%_)
                                    (if (gx#stx-pair? _%$%g6018360203%_)
                                        (let ((_%$%e6018760205%_
                                               (gx#syntax-e
                                                _%$%g6018360203%_)))
                                          (let ((_%$%hd6018860208%_
                                                 (##car _%$%e6018760205%_))
                                                (_%$%tl6018960210%_
                                                 (##cdr _%$%e6018760205%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl6018960210%_)
                                                (let ((_%$%e6019060213%_
                                                       (gx#syntax-e
                                                        _%$%tl6018960210%_)))
                                                  (let ((_%$%hd6019160216%_
                                                         (##car _%$%e6019060213%_))
                                                        (_%$%tl6019260218%_
                                                         (##cdr _%$%e6019060213%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl6019260218%_)
                                                        (let ((_%$%e6019360221%_
                                                               (gx#syntax-e
                                                                _%$%tl6019260218%_)))
                                                          (let ((_%$%hd6019460224%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e6019360221%_))
                        (_%$%tl6019560226%_ (##cdr _%$%e6019360221%_)))
                    (if (gx#stx-null? _%$%tl6019560226%_)
                        (cons _%$%hd6019160216%_
                              (cons (cons _%$%hd6018860208%_
                                          _%$%tl6015360168%_)
                                    (cons _%$%hd6019460224%_ '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g6018260200%_ _%$%g6018360203%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g6018260200%_ _%$%g6018360203%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g6018260200%_
                                                   _%$%g6018360203%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g6018260200%_
                                           _%$%g6018360203%_)))))
                                 (__tmp160731
                                  (list (##structure-ref
                                         _%self60145%_
                                         '2
                                         gerbil/core/contract~TypeInfo#construction-result::t
                                         '#f)
                                        (##structure-ref
                                         _%self60145%_
                                         '3
                                         gerbil/core/contract~TypeInfo#construction-result::t
                                         '#f)
                                        (##structure-ref
                                         _%self60145%_
                                         '1
                                         gerbil/core/contract~TypeInfo#construction-result::t
                                         '#f))))
                            (declare (not safe))
                            (_%$%g6018160248%_ __tmp160731))))
                      (let ()
                        (declare (not safe))
                        (_%$%g6014860158%_ _%$%g6014960161%_))))))
          (declare (not safe))
          (_%$%g6014760251%_ _%stx60146%_))))
    (define gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander::specialize
      (lambda (__klass147672 __method-table147673)
        (if (subclass?
             __klass147672
             gerbil/core/contract~TypeInfo#construction-result::t)
            (let ((__constructor147674
                   (let ((__slot147677
                          (class-slot-offset __klass147672 'constructor)))
                     (if __slot147677
                         __slot147677
                         (error '"Unknown slot" 'constructor))))
                  (__type147675
                   (let ((__slot147678
                          (class-slot-offset __klass147672 'type)))
                     (if __slot147678
                         __slot147678
                         (error '"Unknown slot" 'type))))
                  (__assertion147676
                   (let ((__slot147679
                          (class-slot-offset __klass147672 'assertion)))
                     (if __slot147679
                         __slot147679
                         (error '"Unknown slot" 'assertion)))))
              (lambda (_%self60145%_ _%stx60146%_)
                (let* ((_%$%g6014860158%_
                        (lambda (_%$%g6014960155%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g6014960155%_)))
                       (_%$%g6014760251%_
                        (lambda (_%$%g6014960161%_)
                          (if (gx#stx-pair? _%$%g6014960161%_)
                              (let ((_%$%e6015160163%_
                                     (gx#syntax-e _%$%g6014960161%_)))
                                (let ((_%$%hd6015260166%_
                                       (##car _%$%e6015160163%_))
                                      (_%$%tl6015360168%_
                                       (##cdr _%$%e6015160163%_)))
                                  (let* ((_%$%g6018260200%_
                                          (lambda (_%$%g6018360197%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g6018360197%_)))
                                         (_%$%g6018160248%_
                                          (lambda (_%$%g6018360203%_)
                                            (if (gx#stx-pair?
                                                 _%$%g6018360203%_)
                                                (let ((_%$%e6018760205%_
                                                       (gx#syntax-e
                                                        _%$%g6018360203%_)))
                                                  (let ((_%$%hd6018860208%_
                                                         (##car _%$%e6018760205%_))
                                                        (_%$%tl6018960210%_
                                                         (##cdr _%$%e6018760205%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl6018960210%_)
                                                        (let ((_%$%e6019060213%_
                                                               (gx#syntax-e
                                                                _%$%tl6018960210%_)))
                                                          (let ((_%$%hd6019160216%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e6019060213%_))
                        (_%$%tl6019260218%_ (##cdr _%$%e6019060213%_)))
                    (if (gx#stx-pair? _%$%tl6019260218%_)
                        (let ((_%$%e6019360221%_
                               (gx#syntax-e _%$%tl6019260218%_)))
                          (let ((_%$%hd6019460224%_ (##car _%$%e6019360221%_))
                                (_%$%tl6019560226%_ (##cdr _%$%e6019360221%_)))
                            (if (gx#stx-null? _%$%tl6019560226%_)
                                (cons _%$%hd6019160216%_
                                      (cons (cons _%$%hd6018860208%_
                                                  _%$%tl6015360168%_)
                                            (cons _%$%hd6019460224%_ '())))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g6018260200%_ _%$%g6018360203%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g6018260200%_ _%$%g6018360203%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g6018260200%_ _%$%g6018360203%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g6018260200%_
                                                   _%$%g6018360203%_)))))
                                         (__tmp160732
                                          (list (##unchecked-structure-ref
                                                 _%self60145%_
                                                 __constructor147674
                                                 '#f
                                                 '#f)
                                                (##unchecked-structure-ref
                                                 _%self60145%_
                                                 __assertion147676
                                                 '#f
                                                 '#f)
                                                (##unchecked-structure-ref
                                                 _%self60145%_
                                                 __type147675
                                                 '#f
                                                 '#f))))
                                    (declare (not safe))
                                    (_%$%g6018160248%_ __tmp160732))))
                              (let ()
                                (declare (not safe))
                                (_%$%g6014860158%_ _%$%g6014960161%_))))))
                  (declare (not safe))
                  (_%$%g6014760251%_ _%stx60146%_))))
            gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander
     gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#construction-result::t
     'apply-macro-expander
     gerbil/core/contract~TypeInfo#construction-result::apply-macro-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'default-type-constructor-info
       (list gerbil/core/contract~TypeInfo#type-constructor-info::t)
       '(defaults)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t))
    (define gerbil/core/contract~TypeInfo#make-default-type-constructor-info
      (lambda _%$args60020%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#default-type-constructor-info::t
               _%$args60020%_)))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-defaults
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'defaults))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-name
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-arity
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-runtime
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-predicate
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-reduction
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-operations
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-defaults-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'defaults))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-name-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-arity-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-runtime-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-predicate-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-reduction-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#default-type-constructor-info-operations-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-defaults
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'defaults))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-name
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-arity
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-runtime
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-predicate
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-reduction
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-operations
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-defaults-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'defaults))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-name-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'name))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-arity-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'arity))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-runtime-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-predicate-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'predicate))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-reduction-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'reduction))
    (define gerbil/core/contract~TypeInfo#&default-type-constructor-info-operations-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#default-type-constructor-info::t
       'operations))
    (define gerbil/core/contract~TypeInfo#type-application-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#type-application-info::t
       'type-application-info
       (list)
       '(id constructor runtime arguments)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#type-application-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#type-application-info::t))
    (define gerbil/core/contract~TypeInfo#make-type-application-info
      (lambda _%$args60017%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#type-application-info::t
               _%$args60017%_)))
    (define gerbil/core/contract~TypeInfo#type-application-info-id
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#type-application-info-constructor
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#type-application-info-runtime
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#type-application-info-arguments
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'arguments))
    (define gerbil/core/contract~TypeInfo#type-application-info-id-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#type-application-info-constructor-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#type-application-info-runtime-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#type-application-info-arguments-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'arguments))
    (define gerbil/core/contract~TypeInfo#&type-application-info-id
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&type-application-info-constructor
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#&type-application-info-runtime
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&type-application-info-arguments
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#type-application-info::t
       'arguments))
    (define gerbil/core/contract~TypeInfo#&type-application-info-id-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'id))
    (define gerbil/core/contract~TypeInfo#&type-application-info-constructor-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'constructor))
    (define gerbil/core/contract~TypeInfo#&type-application-info-runtime-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'runtime))
    (define gerbil/core/contract~TypeInfo#&type-application-info-arguments-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#type-application-info::t
       'arguments))
    (define gerbil/core/contract~TypeInfo#applied-template?
      (lambda (_%type60015%_)
        (if (##structure-instance-of?
             _%type60015%_
             'gerbil/core/contract~TypeInfo#type-application-info::t)
            (##structure-instance-of?
             (##unchecked-structure-ref _%type60015%_ '2 '#f '#f)
             'gerbil/core/contract~TypeInfo#template-info::t)
            '#f)))
    (define gerbil/core/contract~TypeInfo#apply-type-constructor
      (lambda (_%id60010%_ _%constructor60011%_ _%runtime60012%_ _%args60013%_)
        (if (and (##structure-ref
                  _%constructor60011%_
                  '5
                  gerbil/core/contract~TypeInfo#type-constructor-info::t
                  '#f)
                 (##structure-instance-of?
                  (car _%args60013%_)
                  'gerbil/core/contract~TypeInfo#type-application-info::t)
                 (eq? _%id60010%_
                      (##structure-ref
                       (car _%args60013%_)
                       '1
                       gerbil/core/contract~TypeInfo#type-application-info::t
                       '#f)))
            (car _%args60013%_)
            (##structure
             gerbil/core/contract~TypeInfo#type-application-info::t
             _%id60010%_
             _%constructor60011%_
             _%runtime60012%_
             _%args60013%_))))
    (define gerbil/core/contract~TypeInfo#type-application-info::apply-type-expander
      gerbil/core/contract~TypeInfo#expand-type-value)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     'apply-type-expander
     gerbil/core/contract~TypeInfo#type-application-info::apply-type-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::type
      (lambda (_%self59883%_)
        (let ((_%id59885%_
               (##structure-ref
                _%self59883%_
                '1
                gerbil/core/contract~TypeInfo#type-application-info::t
                '#f))
              (_%law59886%_
               (##structure-ref
                (##structure-ref
                 _%self59883%_
                 '2
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 '#f)
                '5
                gerbil/core/contract~TypeInfo#type-constructor-info::t
                '#f)))
          (cons 'application
                (cons (if _%law59886%_
                          (cons 'flatten
                                (cons _%law59886%_ (cons _%id59885%_ '())))
                          _%id59885%_)
                      (cons (##structure-ref
                             _%self59883%_
                             '3
                             gerbil/core/contract~TypeInfo#type-application-info::t
                             '#f)
                            (##structure-ref
                             _%self59883%_
                             '4
                             gerbil/core/contract~TypeInfo#type-application-info::t
                             '#f)))))))
    (define gerbil/core/contract~TypeInfo#type-application-info:::type::specialize
      (lambda (__klass147680 __method-table147681)
        (if (subclass?
             __klass147680
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__constructor147682
                   (let ((__slot147686
                          (class-slot-offset __klass147680 'constructor)))
                     (if __slot147686
                         __slot147686
                         (error '"Unknown slot" 'constructor))))
                  (__runtime147683
                   (let ((__slot147687
                          (class-slot-offset __klass147680 'runtime)))
                     (if __slot147687
                         __slot147687
                         (error '"Unknown slot" 'runtime))))
                  (__arguments147684
                   (let ((__slot147688
                          (class-slot-offset __klass147680 'arguments)))
                     (if __slot147688
                         __slot147688
                         (error '"Unknown slot" 'arguments))))
                  (__id147685
                   (let ((__slot147689 (class-slot-offset __klass147680 'id)))
                     (if __slot147689
                         __slot147689
                         (error '"Unknown slot" 'id)))))
              (lambda (_%self59883%_)
                (let ((_%id59885%_
                       (##unchecked-structure-ref
                        _%self59883%_
                        __id147685
                        '#f
                        '#f))
                      (_%law59886%_
                       (##structure-ref
                        (##unchecked-structure-ref
                         _%self59883%_
                         __constructor147682
                         '#f
                         '#f)
                        '5
                        gerbil/core/contract~TypeInfo#type-constructor-info::t
                        '#f)))
                  (cons 'application
                        (cons (if _%law59886%_
                                  (cons 'flatten
                                        (cons _%law59886%_
                                              (cons _%id59885%_ '())))
                                  _%id59885%_)
                              (cons (##unchecked-structure-ref
                                     _%self59883%_
                                     __runtime147683
                                     '#f
                                     '#f)
                                    (##unchecked-structure-ref
                                     _%self59883%_
                                     __arguments147684
                                     '#f
                                     '#f)))))))
            gerbil/core/contract~TypeInfo#type-application-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::type
     gerbil/core/contract~TypeInfo#type-application-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':type
     gerbil/core/contract~TypeInfo#type-application-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules
      (lambda (_%self59753%_)
        (let ((_%family59755%_
               (##structure-ref
                _%self59753%_
                '1
                gerbil/core/contract~TypeInfo#type-application-info::t
                '#f)))
          (map (lambda (_%op59757%_)
                 (let ((_%value59759%_
                        (##structure-ref
                         _%op59757%_
                         '4
                         gerbil/core/contract~TypeInfo#type-operation::t
                         '#f)))
                   (cons (##structure-ref
                          _%op59757%_
                          '1
                          gerbil/core/contract~TypeInfo#type-operation::t
                          '#f)
                         (cons (if _%value59759%_ 'call-argument 'call-result)
                               (cons (##structure-ref
                                      _%op59757%_
                                      '2
                                      gerbil/core/contract~TypeInfo#type-operation::t
                                      '#f)
                                     (cons 'component
                                           (cons _%family59755%_
                                                 (cons (##structure-ref
                                                        _%op59757%_
                                                        '3
                                                        gerbil/core/contract~TypeInfo#type-operation::t
                                                        '#f)
                                                       (cons (##structure-ref
                                                              _%op59757%_
                                                              '5
                                                              gerbil/core/contract~TypeInfo#type-operation::t
                                                              '#f)
                                                             (if _%value59759%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%value59759%_ '())
                         '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
               (##structure-ref
                (##structure-ref
                 _%self59753%_
                 '2
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 '#f)
                '6
                gerbil/core/contract~TypeInfo#type-constructor-info::t
                '#f)))))
    (define gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules::specialize
      (lambda (__klass147690 __method-table147691)
        (if (subclass?
             __klass147690
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__constructor147692
                   (let ((__slot147694
                          (class-slot-offset __klass147690 'constructor)))
                     (if __slot147694
                         __slot147694
                         (error '"Unknown slot" 'constructor))))
                  (__id147693
                   (let ((__slot147695 (class-slot-offset __klass147690 'id)))
                     (if __slot147695
                         __slot147695
                         (error '"Unknown slot" 'id)))))
              (lambda (_%self59753%_)
                (let ((_%family59755%_
                       (##unchecked-structure-ref
                        _%self59753%_
                        __id147693
                        '#f
                        '#f)))
                  (map (lambda (_%op59757%_)
                         (let ((_%value59759%_
                                (##structure-ref
                                 _%op59757%_
                                 '4
                                 gerbil/core/contract~TypeInfo#type-operation::t
                                 '#f)))
                           (cons (##structure-ref
                                  _%op59757%_
                                  '1
                                  gerbil/core/contract~TypeInfo#type-operation::t
                                  '#f)
                                 (cons (if _%value59759%_
                                           'call-argument
                                           'call-result)
                                       (cons (##structure-ref
                                              _%op59757%_
                                              '2
                                              gerbil/core/contract~TypeInfo#type-operation::t
                                              '#f)
                                             (cons 'component
                                                   (cons _%family59755%_
                                                         (cons (##structure-ref
                                                                _%op59757%_
                                                                '3
                                                                gerbil/core/contract~TypeInfo#type-operation::t
                                                                '#f)
                                                               (cons (##structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%op59757%_
                              '5
                              gerbil/core/contract~TypeInfo#type-operation::t
                              '#f)
                             (if _%value59759%_
                                 (cons _%value59759%_ '())
                                 '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                       (##structure-ref
                        (##unchecked-structure-ref
                         _%self59753%_
                         __constructor147692
                         '#f
                         '#f)
                        '6
                        gerbil/core/contract~TypeInfo#type-constructor-info::t
                        '#f)))))
            gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules
     gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':type-operation-rules
     gerbil/core/contract~TypeInfo#type-application-info:::type-operation-rules
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::runtime-type
      (lambda (_%self59629%_)
        (call-method
         (##structure-ref
          _%self59629%_
          '3
          gerbil/core/contract~TypeInfo#type-application-info::t
          '#f)
         ':runtime-type)))
    (define gerbil/core/contract~TypeInfo#type-application-info:::runtime-type::specialize
      (lambda (__klass147696 __method-table147697)
        (if (subclass?
             __klass147696
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__runtime147698
                   (let ((__slot147699
                          (class-slot-offset __klass147696 'runtime)))
                     (if __slot147699
                         __slot147699
                         (error '"Unknown slot" 'runtime)))))
              (lambda (_%self59629%_)
                (call-method
                 (##unchecked-structure-ref
                  _%self59629%_
                  __runtime147698
                  '#f
                  '#f)
                 ':runtime-type)))
            gerbil/core/contract~TypeInfo#type-application-info:::runtime-type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::runtime-type
     gerbil/core/contract~TypeInfo#type-application-info:::runtime-type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#type-application-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::repr
      (lambda (_%self59501%_)
        (let ((_%name59503%_
               (##structure-ref
                (##structure-ref
                 _%self59501%_
                 '2
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 '#f)
                '1
                gerbil/core/contract~TypeInfo#type-constructor-info::t
                '#f)))
          (cons '%#call
                (cons (cons '%#ref
                            (cons gerbil/core/contract~TypeInfo#_g160733_ '()))
                      (cons (cons '%#quote
                                  (cons (##structure-ref
                                         _%self59501%_
                                         '1
                                         gerbil/core/contract~TypeInfo#type-application-info::t
                                         '#f)
                                        '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref
                                                    (cons gerbil/core/contract~TypeInfo#_g160734_
                                                          '()))
                                              (cons (cons '%#quote-syntax
                                                          (cons _%name59503%_
                                                                '()))
                                                    '())))
                                  (cons (call-method
                                         (##structure-ref
                                          _%self59501%_
                                          '3
                                          gerbil/core/contract~TypeInfo#type-application-info::t
                                          '#f)
                                         ':repr)
                                        (cons (cons '%#call
                                                    (cons (cons '%#ref
                                                                (cons gerbil/core/contract~TypeInfo#_g160735_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '()))
                  (map (lambda (_%type59505%_)
                         (call-method _%type59505%_ ':repr))
                       (##structure-ref
                        _%self59501%_
                        '4
                        gerbil/core/contract~TypeInfo#type-application-info::t
                        '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))))))))
    (define gerbil/core/contract~TypeInfo#type-application-info:::repr::specialize
      (lambda (__klass147700 __method-table147701)
        (if (subclass?
             __klass147700
             gerbil/core/contract~TypeInfo#type-application-info::t)
            (let ((__constructor147702
                   (let ((__slot147706
                          (class-slot-offset __klass147700 'constructor)))
                     (if __slot147706
                         __slot147706
                         (error '"Unknown slot" 'constructor))))
                  (__runtime147703
                   (let ((__slot147707
                          (class-slot-offset __klass147700 'runtime)))
                     (if __slot147707
                         __slot147707
                         (error '"Unknown slot" 'runtime))))
                  (__arguments147704
                   (let ((__slot147708
                          (class-slot-offset __klass147700 'arguments)))
                     (if __slot147708
                         __slot147708
                         (error '"Unknown slot" 'arguments))))
                  (__id147705
                   (let ((__slot147709 (class-slot-offset __klass147700 'id)))
                     (if __slot147709
                         __slot147709
                         (error '"Unknown slot" 'id)))))
              (lambda (_%self59501%_)
                (let ((_%name59503%_
                       (##structure-ref
                        (##unchecked-structure-ref
                         _%self59501%_
                         __constructor147702
                         '#f
                         '#f)
                        '1
                        gerbil/core/contract~TypeInfo#type-constructor-info::t
                        '#f)))
                  (cons '%#call
                        (cons (cons '%#ref
                                    (cons gerbil/core/contract~TypeInfo#_g160733_
                                          '()))
                              (cons (cons '%#quote
                                          (cons (##unchecked-structure-ref
                                                 _%self59501%_
                                                 __id147705
                                                 '#f
                                                 '#f)
                                                '()))
                                    (cons (cons '%#call
                                                (cons (cons '%#ref
                                                            (cons gerbil/core/contract~TypeInfo#_g160734_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons (cons '%#quote-syntax (cons _%name59503%_ '())) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (call-method
                                                 (##unchecked-structure-ref
                                                  _%self59501%_
                                                  __runtime147703
                                                  '#f
                                                  '#f)
                                                 ':repr)
                                                (cons (cons '%#call
                                                            (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons gerbil/core/contract~TypeInfo#_g160735_
                                      '()))
                          (map (lambda (_%type59505%_)
                                 (call-method _%type59505%_ ':repr))
                               (##unchecked-structure-ref
                                _%self59501%_
                                __arguments147704
                                '#f
                                '#f))))
              '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
            gerbil/core/contract~TypeInfo#type-application-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::repr
     gerbil/core/contract~TypeInfo#type-application-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':repr
     gerbil/core/contract~TypeInfo#type-application-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::type-initializer
      (lambda (_%self59377%_) (call-method _%self59377%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#type-application-info:::type-initializer::specialize
      (lambda (__klass147710 __method-table147711)
        (let ((__:repr147712
               (make-promise
                (lambda ()
                  (let ((__method147713
                         (symbolic-table-ref __method-table147711 ':repr '#f)))
                    (if __method147713
                        __method147713
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self59377%_) ((force __:repr147712) _%self59377%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#type-application-info:::type-initializer
     gerbil/core/contract~TypeInfo#type-application-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#type-application-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#runtime-type-info:::same-type?
      (lambda (_%self59252%_ _%other59253%_)
        (gerbil/core/contract~TypeInfo#same-type?
         _%self59252%_
         _%other59253%_)))
    (bind-method!
     gerbil/core/mop~MOP-2#runtime-type-info::t
     ':same-type?
     gerbil/core/contract~TypeInfo#runtime-type-info:::same-type?
     '#f)
    (define gerbil/core/contract~TypeInfo#type-application-info:::same-type?
      (lambda (_%self59127%_ _%other59128%_)
        (gerbil/core/contract~TypeInfo#same-type?
         _%self59127%_
         _%other59128%_)))
    (bind-method!
     gerbil/core/contract~TypeInfo#type-application-info::t
     ':same-type?
     gerbil/core/contract~TypeInfo#type-application-info:::same-type?
     '#f)
    (define gerbil/core/contract~TypeInfo#same-type?
      (lambda (_%left58971%_ _%right58972%_)
        (letrec ((_%same-syntax?58974%_
                  (lambda (_%a58999%_ _%b59000%_)
                    (if (gx#identifier? _%a58999%_)
                        (if (gx#identifier? _%b59000%_)
                            (gx#free-identifier=? _%a58999%_ _%b59000%_)
                            '#f)
                        (if (gx#stx-pair? _%a58999%_)
                            (if (gx#stx-pair? _%b59000%_)
                                (if (let ((__tmp160737 (gx#stx-car _%a58999%_))
                                          (__tmp160736
                                           (gx#stx-car _%b59000%_)))
                                      (declare (not safe))
                                      (_%same-syntax?58974%_
                                       __tmp160737
                                       __tmp160736))
                                    (let ((__tmp160739 (gx#stx-cdr _%a58999%_))
                                          (__tmp160738
                                           (gx#stx-cdr _%b59000%_)))
                                      (declare (not safe))
                                      (_%same-syntax?58974%_
                                       __tmp160739
                                       __tmp160738))
                                    '#f)
                                '#f)
                            (equal? (gx#stx-e _%a58999%_)
                                    (gx#stx-e _%b59000%_)))))))
          (let ((_%$e58976%_ (eq? _%left58971%_ _%right58972%_)))
            (if _%$e58976%_
                _%$e58976%_
                (let ((_%$e58979%_
                       (if (##structure-instance-of?
                            _%left58971%_
                            'gerbil/core/contract~TypeInfo#type-application-info::t)
                           (if (##structure-instance-of?
                                _%right58972%_
                                'gerbil/core/contract~TypeInfo#type-application-info::t)
                               (if (eq? (##unchecked-structure-ref
                                         _%left58971%_
                                         '1
                                         '#f
                                         '#f)
                                        (##unchecked-structure-ref
                                         _%right58972%_
                                         '1
                                         '#f
                                         '#f))
                                   (andmap gerbil/core/contract~TypeInfo#same-type?
                                           (##unchecked-structure-ref
                                            _%left58971%_
                                            '4
                                            '#f
                                            '#f)
                                           (##unchecked-structure-ref
                                            _%right58972%_
                                            '4
                                            '#f
                                            '#f))
                                   '#f)
                               '#f)
                           '#f)))
                  (if _%$e58979%_
                      _%$e58979%_
                      (let ((_%$e58982%_
                             (if (let ()
                                   (declare (not safe))
                                   (class-instance?
                                    gerbil/core/mop~MOP-2#runtime-type-info::t
                                    _%left58971%_))
                                 (if (let ()
                                       (declare (not safe))
                                       (class-instance?
                                        gerbil/core/mop~MOP-2#runtime-type-info::t
                                        _%right58972%_))
                                     (eq? (let ((__obj160483 _%left58971%_))
                                            (if (##structure-direct-instance-of?
                                                 __obj160483
                                                 'gerbil/core#runtime-type-info::t)
                                                (##unchecked-structure-ref
                                                 __obj160483
                                                 '1
                                                 '#f
                                                 '#f)
                                                (unchecked-slot-ref
                                                 __obj160483
                                                 'id)))
                                          (let ((__obj160484 _%right58972%_))
                                            (if (##structure-direct-instance-of?
                                                 __obj160484
                                                 'gerbil/core#runtime-type-info::t)
                                                (##unchecked-structure-ref
                                                 __obj160484
                                                 '1
                                                 '#f
                                                 '#f)
                                                (unchecked-slot-ref
                                                 __obj160484
                                                 'id))))
                                     '#f)
                                 '#f)))
                        (if _%$e58982%_
                            _%$e58982%_
                            (let ((_%$e58985%_
                                   (if (let ()
                                         (declare (not safe))
                                         (class-instance?
                                          gerbil/core/contract~TypeInfo#fn-type-info::t
                                          _%left58971%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (class-instance?
                                              gerbil/core/contract~TypeInfo#fn-type-info::t
                                              _%right58972%_))
                                           (let ((__tmp160741
                                                  (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
                                                   _%left58971%_
                                                   '#f))
                                                 (__tmp160740
                                                  (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
                                                   _%right58972%_
                                                   '#f)))
                                             (declare (not safe))
                                             (_%same-syntax?58974%_
                                              __tmp160741
                                              __tmp160740))
                                           '#f)
                                       '#f)))
                              (if _%$e58985%_
                                  _%$e58985%_
                                  (let ((_%$e58991%_
                                         (if (let ()
                                               (declare (not safe))
                                               (class-instance?
                                                gerbil/core/contract~TypeInfo#values-type-info::t
                                                _%left58971%_))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (class-instance?
                                                    gerbil/core/contract~TypeInfo#values-type-info::t
                                                    _%right58972%_))
                                                 (let ((_%a58988%_
                                                        (let ((__obj160485
                                                               _%left58971%_))
                                                          (if (##structure-direct-instance-of?
                                                               __obj160485
                                                               'gerbil/core/contract~TypeInfo#values-type-info::t)
                                                              (##unchecked-structure-ref
                                                               __obj160485
                                                               '1
                                                               '#f
                                                               '#f)
                                                              (unchecked-slot-ref
                                                               __obj160485
                                                               'components))))
                                                       (_%b58989%_
                                                        (let ((__obj160486
                                                               _%right58972%_))
                                                          (if (##structure-direct-instance-of?
                                                               __obj160486
                                                               'gerbil/core/contract~TypeInfo#values-type-info::t)
                                                              (##unchecked-structure-ref
                                                               __obj160486
                                                               '1
                                                               '#f
                                                               '#f)
                                                              (unchecked-slot-ref
                                                               __obj160486
                                                               'components)))))
                                                   (if (##fx= (length _%a58988%_)
                                                              (length _%b58989%_))
                                                       (andmap gerbil/core/contract~TypeInfo#same-type?
                                                               _%a58988%_
                                                               _%b58989%_)
                                                       '#f))
                                                 '#f)
                                             '#f)))
                                    (if _%$e58991%_
                                        _%$e58991%_
                                        (if (let ()
                                              (declare (not safe))
                                              (class-instance?
                                               gerbil/core/contract~TypeInfo#union-type-info::t
                                               _%left58971%_))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (class-instance?
                                                   gerbil/core/contract~TypeInfo#union-type-info::t
                                                   _%right58972%_))
                                                (let ((_%a58994%_
                                                       (let ((__obj160487
                                                              _%left58971%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj160487
                                                              'gerbil/core/contract~TypeInfo#union-type-info::t)
                                                             (##unchecked-structure-ref
                                                              __obj160487
                                                              '1
                                                              '#f
                                                              '#f)
                                                             (unchecked-slot-ref
                                                              __obj160487
                                                              'members))))
                                                      (_%b58995%_
                                                       (let ((__obj160488
                                                              _%right58972%_))
                                                         (if (##structure-direct-instance-of?
                                                              __obj160488
                                                              'gerbil/core/contract~TypeInfo#union-type-info::t)
                                                             (##unchecked-structure-ref
                                                              __obj160488
                                                              '1
                                                              '#f
                                                              '#f)
                                                             (unchecked-slot-ref
                                                              __obj160488
                                                              'members)))))
                                                  (if (##fx= (length _%a58994%_)
                                                             (length _%b58995%_))
                                                      (andmap (lambda (_%t58997%_)
                                                                (member _%t58997%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%b58995%_
                                gerbil/core/contract~TypeInfo#same-type?))
                      _%a58994%_)
              '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f)
                                            '#f))))))))))))))
    (define gerbil/core/contract~TypeInfo#union-of
      (lambda (_%types58956%_)
        (##call-with-current-continuation
         (lambda (_%return58958%_)
           (letrec ((_%add58960%_
                     (lambda (_%type58964%_ _%members58965%_)
                       (if (let ()
                             (declare (not safe))
                             (class-instance?
                              gerbil/core/contract~TypeInfo#union-type-info::t
                              _%type58964%_))
                           (foldl _%add58960%_
                                  _%members58965%_
                                  (let ((__obj160490 _%type58964%_))
                                    (if (##structure-direct-instance-of?
                                         __obj160490
                                         'gerbil/core/contract~TypeInfo#union-type-info::t)
                                        (##unchecked-structure-ref
                                         __obj160490
                                         '1
                                         '#f
                                         '#f)
                                        (unchecked-slot-ref
                                         __obj160490
                                         'members))))
                           (if (and (let ()
                                      (declare (not safe))
                                      (class-instance?
                                       gerbil/core/mop~MOP-2#class-type-info::t
                                       _%type58964%_))
                                    (eq? (let ((__obj160489 _%type58964%_))
                                           (if (##structure-direct-instance-of?
                                                __obj160489
                                                'gerbil/core#class-type-info::t)
                                               (##unchecked-structure-ref
                                                __obj160489
                                                '2
                                                '#f
                                                '#f)
                                               (unchecked-slot-ref
                                                __obj160489
                                                'id)))
                                         't))
                               (_%return58958%_ _%type58964%_)
                               (if (member _%type58964%_
                                           _%members58965%_
                                           gerbil/core/contract~TypeInfo#same-type?)
                                   _%members58965%_
                                   (cons _%type58964%_ _%members58965%_)))))))
             (let ((_%members58962%_ (foldl _%add58960%_ '() _%types58956%_)))
               (if (and (pair? _%members58962%_)
                        (null? (##cdr _%members58962%_)))
                   (##car _%members58962%_)
                   (let ((__obj160491
                          (##structure
                           gerbil/core/contract~TypeInfo#union-type-info::t
                           '#f)))
                     (##unchecked-structure-set!
                      __obj160491
                      (reverse! _%members58962%_)
                      '1
                      '#f
                      '#f)
                     __obj160491))))))))
    (define gerbil/core/contract~TypeInfo#nullable-base-type
      (lambda (_%type58945%_)
        (if (let ()
              (declare (not safe))
              (class-instance?
               gerbil/core/contract~TypeInfo#union-type-info::t
               _%type58945%_))
            (let* ((_%members58947%_
                    (let ((__obj160492 _%type58945%_))
                      (if (##structure-direct-instance-of?
                           __obj160492
                           'gerbil/core/contract~TypeInfo#union-type-info::t)
                          (##unchecked-structure-ref __obj160492 '1 '#f '#f)
                          (unchecked-slot-ref __obj160492 'members))))
                   (_%$%false-type5894858952%_
                    (find (lambda (_%member58950%_)
                            (if (let ()
                                  (declare (not safe))
                                  (class-instance?
                                   gerbil/core/mop~MOP-2#class-type-info::t
                                   _%member58950%_))
                                (eq? (let ((__obj160493 _%member58950%_))
                                       (if (##structure-direct-instance-of?
                                            __obj160493
                                            'gerbil/core#class-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj160493
                                            '2
                                            '#f
                                            '#f)
                                           (unchecked-slot-ref
                                            __obj160493
                                            'id)))
                                     'false)
                                '#f))
                          _%members58947%_)))
              (if _%$%false-type5894858952%_
                  (let ((_%false-type58954%_ _%$%false-type5894858952%_))
                    (gerbil/core/contract~TypeInfo#union-of
                     (remq _%false-type58954%_ _%members58947%_)))
                  '#f))
            '#f)))
    (define gerbil/core/contract~TypeInfo#union-type-info:::type
      (lambda (_%self58937%_)
        (let ((_%$e58939%_
               (gerbil/core/contract~TypeInfo#nullable-base-type
                _%self58937%_)))
          (if _%$e58939%_
              (cons 'nullable (cons _%$e58939%_ '()))
              (cons 'union
                    (let ((__obj160494 _%self58937%_))
                      (if (##structure-direct-instance-of?
                           __obj160494
                           'gerbil/core/contract~TypeInfo#union-type-info::t)
                          (##unchecked-structure-ref __obj160494 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#union-type-info::t
                           __obj160494
                           'members))))))))
    (define gerbil/core/contract~TypeInfo#union-type-info:::type::specialize
      (lambda (__klass147714 __method-table147715)
        (if (subclass?
             __klass147714
             gerbil/core/contract~TypeInfo#union-type-info::t)
            (let ((__members147716
                   (let ((__slot147717
                          (class-slot-offset __klass147714 'members)))
                     (if __slot147717
                         __slot147717
                         (error '"Unknown slot" 'members)))))
              (lambda (_%self58937%_)
                (let ((_%$e58939%_
                       (gerbil/core/contract~TypeInfo#nullable-base-type
                        _%self58937%_)))
                  (if _%$e58939%_
                      (cons 'nullable (cons _%$e58939%_ '()))
                      (cons 'union
                            (##unchecked-structure-ref
                             _%self58937%_
                             __members147716
                             '#f
                             '#f))))))
            gerbil/core/contract~TypeInfo#union-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#union-type-info:::type
     gerbil/core/contract~TypeInfo#union-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#union-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#union-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#union-type-info:::repr
      (lambda (_%self58811%_)
        (cons '%#call
              (cons (cons '%#ref
                          (cons gerbil/core/contract~TypeInfo#_g160742_ '()))
                    (cons (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g160743_
                                                  '()))
                                      (map (lambda (_%type58813%_)
                                             (call-method
                                              _%type58813%_
                                              ':repr))
                                           (let ((__obj160495 _%self58811%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj160495
                                                  'gerbil/core/contract~TypeInfo#union-type-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj160495
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/contract~TypeInfo#union-type-info::t
                                                  __obj160495
                                                  'members))))))
                          '())))))
    (define gerbil/core/contract~TypeInfo#union-type-info:::repr::specialize
      (lambda (__klass147718 __method-table147719)
        (if (subclass?
             __klass147718
             gerbil/core/contract~TypeInfo#union-type-info::t)
            (let ((__members147720
                   (let ((__slot147721
                          (class-slot-offset __klass147718 'members)))
                     (if __slot147721
                         __slot147721
                         (error '"Unknown slot" 'members)))))
              (lambda (_%self58811%_)
                (cons '%#call
                      (cons (cons '%#ref
                                  (cons gerbil/core/contract~TypeInfo#_g160742_
                                        '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref
                                                    (cons gerbil/core/contract~TypeInfo#_g160743_
                                                          '()))
                                              (map (lambda (_%type58813%_)
                                                     (call-method
                                                      _%type58813%_
                                                      ':repr))
                                                   (##unchecked-structure-ref
                                                    _%self58811%_
                                                    __members147720
                                                    '#f
                                                    '#f))))
                                  '())))))
            gerbil/core/contract~TypeInfo#union-type-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#union-type-info:::repr
     gerbil/core/contract~TypeInfo#union-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#union-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#union-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#union-type-info:::type-initializer
      (lambda (_%self58687%_) (call-method _%self58687%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#union-type-info:::type-initializer::specialize
      (lambda (__klass147722 __method-table147723)
        (let ((__:repr147724
               (make-promise
                (lambda ()
                  (let ((__method147725
                         (symbolic-table-ref __method-table147723 ':repr '#f)))
                    (if __method147725
                        __method147725
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self58687%_) ((force __:repr147724) _%self58687%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#union-type-info:::type-initializer
     gerbil/core/contract~TypeInfo#union-type-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#union-type-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#union-type-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type
      (lambda (_%self58563%_)
        (let ((__obj160496 _%self58563%_))
          (if (##structure-direct-instance-of?
               __obj160496
               'gerbil/core#runtime-type-info::t)
              (##unchecked-structure-ref __obj160496 '4 '#f '#f)
              (class-slot-ref
               gerbil/core/mop~MOP-2#runtime-type-info::t
               __obj160496
               'type-identifier)))))
    (define gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type::specialize
      (lambda (__klass147726 __method-table147727)
        (if (subclass?
             __klass147726
             gerbil/core/mop~MOP-2#runtime-type-info::t)
            (let ((__type-identifier147728
                   (let ((__slot147729
                          (class-slot-offset __klass147726 'type-identifier)))
                     (if __slot147729
                         __slot147729
                         (error '"Unknown slot" 'type-identifier)))))
              (lambda (_%self58563%_)
                (##unchecked-structure-ref
                 _%self58563%_
                 __type-identifier147728
                 '#f
                 '#f)))
            gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type
     gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type::specialize)
    (bind-method!
     gerbil/core/mop~MOP-2#runtime-type-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#runtime-type-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#procedure-type-info:::runtime-type
      (lambda (_%self58439%_) (gx#datum->syntax '#f ':procedure)))
    (bind-method!
     gerbil/core/contract~TypeInfo#procedure-type-info::t
     ':runtime-type
     gerbil/core/contract~TypeInfo#procedure-type-info:::runtime-type
     '#f)
    (define gerbil/core/contract~TypeInfo#local-signature-syntax?
      (lambda (_%e58306%_)
        (letrec* ((_%anchor58308%_
                   (gx#core-quote-syntax
                    'signature
                    '#f
                    (gx#current-expander-context)
                    '())))
          (let _%recur58310%_ ((_%e58312%_ _%e58306%_))
            (if (gx#identifier? _%e58312%_)
                (gx#bound-identifier=?
                 (gx#core-quote-syntax _%e58312%_)
                 (gx#datum->syntax _%anchor58308%_ (gx#stx-e _%e58312%_)))
                (if (gx#stx-pair? _%e58312%_)
                    (gx#stx-andmap _%recur58310%_ _%e58312%_)
                    '#t))))))
    (define gerbil/core/contract~TypeInfo#local-signature-syntax
      (lambda (_%datum58304%_)
        (gx#datum->syntax
         (gx#core-quote-syntax
          'signature
          '#f
          (gx#current-expander-context)
          '())
         _%datum58304%_)))
    (define gerbil/core/contract~TypeInfo#capture-signature-syntax
      (lambda (_%e58299%_)
        (if (gx#identifier? _%e58299%_)
            (gx#core-quote-syntax _%e58299%_)
            (if (gx#stx-pair? _%e58299%_)
                (gx#stx-map
                 gerbil/core/contract~TypeInfo#capture-signature-syntax
                 _%e58299%_)
                _%e58299%_))))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'source-fn-type-info
       (list gerbil/core/contract~TypeInfo#fn-type-info::t)
       '(publish)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#source-fn-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-source-fn-type-info
      (lambda _%$args58296%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#source-fn-type-info::t
               _%$args58296%_)))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info-publish
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'publish))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info-arms
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info-publish-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'publish))
    (define gerbil/core/contract~TypeInfo#source-fn-type-info-arms-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&source-fn-type-info-publish
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'publish))
    (define gerbil/core/contract~TypeInfo#&source-fn-type-info-arms
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#&source-fn-type-info-publish-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'publish))
    (define gerbil/core/contract~TypeInfo#&source-fn-type-info-arms-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#source-fn-type-info::t
       'arms))
    (define gerbil/core/contract~TypeInfo#publish-binding-type
      (lambda (_%type58271%_ _%lift58272%_)
        (if _%lift58272%_
            (if (##structure-instance-of?
                 _%type58271%_
                 'gerbil/core/contract~TypeInfo#type-application-info::t)
                (##structure
                 gerbil/core/contract~TypeInfo#type-application-info::t
                 (##unchecked-structure-ref _%type58271%_ '1 '#f '#f)
                 (##unchecked-structure-ref _%type58271%_ '2 '#f '#f)
                 (##unchecked-structure-ref _%type58271%_ '3 '#f '#f)
                 (map (lambda (_%$%g5827558277%_)
                        (gerbil/core/contract~TypeInfo#publish-binding-type
                         _%$%g5827558277%_
                         _%lift58272%_))
                      (##unchecked-structure-ref _%type58271%_ '4 '#f '#f)))
                (if (let ()
                      (declare (not safe))
                      (class-instance?
                       gerbil/core/contract~TypeInfo#quantified-type-info::t
                       _%type58271%_))
                    (let ((_%bindings58281%_
                           (let ((__obj160501 _%type58271%_))
                             (if (##structure-direct-instance-of?
                                  __obj160501
                                  'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                 (##unchecked-structure-ref
                                  __obj160501
                                  '1
                                  '#f
                                  '#f)
                                 (unchecked-slot-ref __obj160501 'bindings)))))
                      (call-with-parameters
                       (lambda ()
                         (let ((__obj160503
                                (##structure
                                 gerbil/core/contract~TypeInfo#quantified-type-info::t
                                 '#f
                                 '#f)))
                           (##unchecked-structure-set!
                            __obj160503
                            _%bindings58281%_
                            '1
                            '#f
                            '#f)
                           (##unchecked-structure-set!
                            __obj160503
                            (gerbil/core/contract~TypeInfo#publish-binding-type
                             (let ((__obj160502 _%type58271%_))
                               (if (##structure-direct-instance-of?
                                    __obj160502
                                    'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                                   (##unchecked-structure-ref
                                    __obj160502
                                    '2
                                    '#f
                                    '#f)
                                   (unchecked-slot-ref
                                    __obj160502
                                    'signature)))
                             _%lift58272%_)
                            '2
                            '#f
                            '#f)
                           __obj160503))
                       gerbil/core/contract~TypeInfo#current-type-bindings
                       (append _%bindings58281%_
                               (let ()
                                 (declare (not safe))
                                 (gerbil/core/contract~TypeInfo#current-type-bindings)))))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/contract~TypeInfo#values-type-info::t
                           _%type58271%_))
                        (gerbil/core/contract~TypeInfo#values-of
                         (map (lambda (_%$%g5828458286%_)
                                (gerbil/core/contract~TypeInfo#publish-binding-type
                                 _%$%g5828458286%_
                                 _%lift58272%_))
                              (let ((__obj160500 _%type58271%_))
                                (if (##structure-direct-instance-of?
                                     __obj160500
                                     'gerbil/core/contract~TypeInfo#values-type-info::t)
                                    (##unchecked-structure-ref
                                     __obj160500
                                     '1
                                     '#f
                                     '#f)
                                    (unchecked-slot-ref
                                     __obj160500
                                     'components)))))
                        (if (let ()
                              (declare (not safe))
                              (class-instance?
                               gerbil/core/contract~TypeInfo#source-fn-type-info::t
                               _%type58271%_))
                            ((let ((__obj160499 _%type58271%_))
                               (if (##structure-direct-instance-of?
                                    __obj160499
                                    'gerbil/core/contract~TypeInfo#source-fn-type-info::t)
                                   (##unchecked-structure-ref
                                    __obj160499
                                    '2
                                    '#f
                                    '#f)
                                   (unchecked-slot-ref __obj160499 'publish)))
                             _%lift58272%_)
                            (if (let ()
                                  (declare (not safe))
                                  (class-instance?
                                   gerbil/core/contract~TypeInfo#union-type-info::t
                                   _%type58271%_))
                                (gerbil/core/contract~TypeInfo#union-of
                                 (map (lambda (_%$%g5829058292%_)
                                        (gerbil/core/contract~TypeInfo#publish-binding-type
                                         _%$%g5829058292%_
                                         _%lift58272%_))
                                      (let ((__obj160498 _%type58271%_))
                                        (if (##structure-direct-instance-of?
                                             __obj160498
                                             'gerbil/core/contract~TypeInfo#union-type-info::t)
                                            (##unchecked-structure-ref
                                             __obj160498
                                             '1
                                             '#f
                                             '#f)
                                            (unchecked-slot-ref
                                             __obj160498
                                             'members)))))
                                _%type58271%_)))))
            _%type58271%_)))
    (define gerbil/core/contract~TypeInfo#declared-procedure-arm__%
      (lambda (_%formals58218%_
               _%result58219%_
               _%predicate-sigil58220%_
               _%lift58221%_
               _%capture?58222%_)
        (letrec ((_%capture58224%_
                  (lambda (_%e58253%_)
                    (if _%capture?58222%_
                        (gerbil/core/contract~TypeInfo#capture-signature-syntax
                         _%e58253%_)
                        _%e58253%_))))
          (let _%loop58226%_ ((_%rest58228%_ _%formals58218%_)
                              (_%prefix58229%_ '())
                              (_%out58230%_ '()))
            (if (null? _%rest58228%_)
                (##structure
                 gerbil/core/contract~TypeInfo#procedure-arm-info::t
                 (reverse! _%out58230%_)
                 _%result58219%_)
                (let* ((_%formal58232%_ (car _%rest58228%_))
                       (_%name58234%_
                        (##structure-ref
                         _%formal58232%_
                         '1
                         gerbil/core/contract~TypeInfo#procedure-formal-info::t
                         '#f))
                       (_%contract58236%_
                        (##structure-ref
                         _%formal58232%_
                         '4
                         gerbil/core/contract~TypeInfo#procedure-formal-info::t
                         '#f))
                       (_%helper58238%_
                        (if _%lift58221%_
                            (if (gx#stx-pair? _%contract58236%_)
                                (if (gx#free-identifier=?
                                     (gx#stx-car _%contract58236%_)
                                     _%predicate-sigil58220%_)
                                    (_%lift58221%_
                                     _%name58234%_
                                     (reverse _%prefix58229%_)
                                     (gx#stx-list-ref _%contract58236%_ '1))
                                    '#f)
                                '#f)
                            '#f))
                       (_%decl58243%_
                        (if _%helper58238%_
                            (##structure
                             gerbil/core/contract~TypeInfo#predicate-formal-info::t
                             (let ()
                               (declare (not safe))
                               (_%capture58224%_ _%name58234%_))
                             (##structure-ref
                              _%formal58232%_
                              '2
                              gerbil/core/contract~TypeInfo#procedure-formal-info::t
                              '#f)
                             (##structure-ref
                              _%formal58232%_
                              '3
                              gerbil/core/contract~TypeInfo#procedure-formal-info::t
                              '#f)
                             (let ()
                               (declare (not safe))
                               (_%capture58224%_ _%contract58236%_))
                             _%helper58238%_)
                            (if _%capture?58222%_
                                (##structure
                                 gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                 (if _%name58234%_
                                     (let ()
                                       (declare (not safe))
                                       (_%capture58224%_ _%name58234%_))
                                     '#f)
                                 (##structure-ref
                                  _%formal58232%_
                                  '2
                                  gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                  '#f)
                                 (##structure-ref
                                  _%formal58232%_
                                  '3
                                  gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                  '#f)
                                 (let ()
                                   (declare (not safe))
                                   (_%capture58224%_ _%contract58236%_)))
                                _%formal58232%_)))
                       (_%prior58251%_
                        (if _%lift58221%_
                            (let ((_%id58249%_
                                   (let ((_%$e58246%_ _%name58234%_))
                                     (if _%$e58246%_
                                         _%$e58246%_
                                         (gx#genident 'arg)))))
                              (cons (if (gx#stx-null? _%contract58236%_)
                                        _%id58249%_
                                        (cons _%id58249%_ _%contract58236%_))
                                    _%prefix58229%_))
                            '#f)))
                  (let ((__tmp160745 (cdr _%rest58228%_))
                        (__tmp160744 (cons _%decl58243%_ _%out58230%_)))
                    (declare (not safe))
                    (_%loop58226%_
                     __tmp160745
                     _%prior58251%_
                     __tmp160744))))))))
    (define gerbil/core/contract~TypeInfo#declared-procedure-arm__0
      (lambda (_%formals58258%_
               _%result58259%_
               _%predicate-sigil58260%_
               _%lift58261%_)
        (let ((_%capture?58263%_ '#f))
          (gerbil/core/contract~TypeInfo#declared-procedure-arm__%
           _%formals58258%_
           _%result58259%_
           _%predicate-sigil58260%_
           _%lift58261%_
           _%capture?58263%_))))
    (define gerbil/core/contract~TypeInfo#declared-procedure-arm
      (lambda (_g160746_
               _g160747_
               _g160748_
               _g160749_
               #!optional
               (_g160750_ '#!missing-argument))
        (cond ((##eq? _g160750_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#declared-procedure-arm__0
                _g160746_
                _g160747_
                _g160748_
                _g160749_))
              (else
               (gerbil/core/contract~TypeInfo#declared-procedure-arm__%
                _g160746_
                _g160747_
                _g160748_
                _g160749_
                _g160750_)))))
    (define gerbil/core/contract~TypeInfo#signature-syntax-repr__%
      (lambda (_%stx58189%_ _%compact?58190%_)
        (let _%recur58192%_ ((_%e58194%_ _%stx58189%_))
          (if (gx#identifier? _%e58194%_)
              (let* ((_%id58197%_ (gx#core-quote-syntax _%e58194%_))
                     (_%ref58199%_
                      (cons '%#quote-syntax (cons _%id58197%_ '()))))
                (if (and (interned-symbol? (gx#stx-e _%id58197%_))
                         (pair? (gx#core-identifier-key _%id58197%_))
                         (not (gx#syntax-binding?
                               (gx#resolve-identifier _%id58197%_))))
                    (cons '%#call
                          (cons (cons '%#ref
                                      (cons gerbil/core/contract~TypeInfo#_g160751_
                                            '()))
                                (cons _%ref58199%_
                                      (cons (cons '%#quote
                                                  (cons (gx#stx-e _%id58197%_)
                                                        '()))
                                            '()))))
                    _%ref58199%_))
              (if (gx#stx-pair? _%e58194%_)
                  (if (and _%compact?58190%_
                           (gerbil/core/contract~TypeInfo#local-signature-syntax?
                            _%e58194%_))
                      (cons '%#call
                            (cons (cons '%#ref
                                        (cons gerbil/core/contract~TypeInfo#_g160752_
                                              '()))
                                  (cons (cons '%#quote
                                              (cons (gx#syntax->datum
                                                     _%e58194%_)
                                                    '()))
                                        '())))
                      (if (gx#stx-list? _%e58194%_)
                          (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g160753_
                                                  '()))
                                      (gx#stx-map _%recur58192%_ _%e58194%_)))
                          (cons '%#call
                                (cons (cons '%#ref
                                            (cons gerbil/core/contract~TypeInfo#_g160754_
                                                  '()))
                                      (cons (let ((__tmp160755
                                                   (gx#stx-car _%e58194%_)))
                                              (declare (not safe))
                                              (_%recur58192%_ __tmp160755))
                                            (cons (let ((__tmp160756
                                                         (gx#stx-cdr
                                                          _%e58194%_)))
                                                    (declare (not safe))
                                                    (_%recur58192%_
                                                     __tmp160756))
                                                  '()))))))
                  (cons '%#quote (cons (gx#syntax->datum _%e58194%_) '())))))))
    (define gerbil/core/contract~TypeInfo#signature-syntax-repr__0
      (lambda (_%stx58210%_)
        (let ((_%compact?58212%_ '#t))
          (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
           _%stx58210%_
           _%compact?58212%_))))
    (define gerbil/core/contract~TypeInfo#signature-syntax-repr
      (lambda (_g160757_ #!optional (_g160758_ '#!missing-argument))
        (cond ((##eq? _g160758_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#signature-syntax-repr__0
                _g160757_))
              (else
               (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                _g160757_
                _g160758_)))))
    (define gerbil/core/contract~TypeInfo#signature-arms-syntax__%
      (lambda (_%sig58160%_ _%helpers?58161%_)
        (letrec ((_%formal-e58163%_
                  (lambda (_%formal58168%_)
                    (let* ((_%fields58170%_
                            (cons (##structure-ref
                                   _%formal58168%_
                                   '1
                                   gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                   '#f)
                                  (cons (##structure-ref
                                         _%formal58168%_
                                         '2
                                         gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                         '#f)
                                        (cons (##structure-ref
                                               _%formal58168%_
                                               '3
                                               gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                               '#f)
                                              (cons (##structure-ref
                                                     _%formal58168%_
                                                     '4
                                                     gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                                     '#f)
                                                    '())))))
                           (_%$e58172%_
                            (if _%helpers?58161%_
                                (gerbil/core/contract~TypeInfo#procedure-formal-helper
                                 _%formal58168%_)
                                '#f)))
                      (if _%$e58172%_
                          (append _%fields58170%_ (cons _%$e58172%_ '()))
                          _%fields58170%_))))
                 (_%arm-e58164%_
                  (lambda (_%arm58166%_)
                    (cons (map _%formal-e58163%_
                               (##structure-ref
                                _%arm58166%_
                                '1
                                gerbil/core/contract~TypeInfo#procedure-arm-info::t
                                '#f))
                          (cons (##structure-ref
                                 _%arm58166%_
                                 '2
                                 gerbil/core/contract~TypeInfo#procedure-arm-info::t
                                 '#f)
                                '())))))
          (map _%arm-e58164%_
               (let ((__obj160504 _%sig58160%_))
                 (if (##structure-direct-instance-of?
                      __obj160504
                      'gerbil/core/contract~TypeInfo#lambda-type-info::t)
                     (##unchecked-structure-ref __obj160504 '1 '#f '#f)
                     (class-slot-ref
                      gerbil/core/contract~TypeInfo#lambda-type-info::t
                      __obj160504
                      'arms)))))))
    (define gerbil/core/contract~TypeInfo#signature-arms-syntax__0
      (lambda (_%sig58181%_)
        (let ((_%helpers?58183%_ '#t))
          (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
           _%sig58181%_
           _%helpers?58183%_))))
    (define gerbil/core/contract~TypeInfo#signature-arms-syntax
      (lambda (_g160759_ #!optional (_g160760_ '#!missing-argument))
        (cond ((##eq? _g160760_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#signature-arms-syntax__0
                _g160759_))
              (else
               (gerbil/core/contract~TypeInfo#signature-arms-syntax__%
                _g160759_
                _g160760_)))))
    (define gerbil/core/contract~TypeInfo#restore-procedure-arms
      (lambda (_%arms57922%_)
        (letrec ((_%restore-formal57924%_
                  (lambda (_%formal57982%_)
                    (let* ((_%__stx147939147940%_ _%formal57982%_)
                           (_%$%g5798558027%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx147939147940%_))))
                      (let ((_%__kont147941147942%_
                             (lambda (_%$%g5798758131%_
                                      _%$%g5798858132%_
                                      _%$%g5798958133%_
                                      _%$%g5799058134%_
                                      _%$%g5799158135%_)
                               (##structure
                                gerbil/core/contract~TypeInfo#predicate-formal-info::t
                                _%$%g5799158135%_
                                (gx#stx-e _%$%g5799058134%_)
                                (gx#stx-e _%$%g5798958133%_)
                                _%$%g5798858132%_
                                _%$%g5798758131%_)))
                            (_%__kont147943147944%_
                             (lambda (_%$%g5800758064%_
                                      _%$%g5800858065%_
                                      _%$%g5800958066%_
                                      _%$%g5801058067%_)
                               (##structure
                                gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                (if (gx#identifier? _%$%g5801058067%_)
                                    _%$%g5801058067%_
                                    '#f)
                                (gx#stx-e _%$%g5800958066%_)
                                (gx#stx-e _%$%g5800858065%_)
                                _%$%g5800758064%_))))
                        (let ((_%__match148000148001%_
                               (lambda (_%$%e5801158032%_
                                        _%$%hd5801258035%_
                                        _%$%tl5801358037%_
                                        _%$%e5801458040%_
                                        _%$%hd5801558043%_
                                        _%$%tl5801658045%_
                                        _%$%e5801758048%_
                                        _%$%hd5801858051%_
                                        _%$%tl5801958053%_
                                        _%$%e5802058056%_
                                        _%$%hd5802158059%_
                                        _%$%tl5802258061%_)
                                 (if (gx#stx-null? _%$%tl5802258061%_)
                                     (_%__kont147943147944%_
                                      _%$%hd5802158059%_
                                      _%$%hd5801858051%_
                                      _%$%hd5801558043%_
                                      _%$%hd5801258035%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g5798558027%_))))))
                          (if (gx#stx-pair? _%__stx147939147940%_)
                              (let ((_%$%e5799258091%_
                                     (gx#syntax-e _%__stx147939147940%_)))
                                (let ((_%$%tl5799458096%_
                                       (##cdr _%$%e5799258091%_))
                                      (_%$%hd5799358094%_
                                       (##car _%$%e5799258091%_)))
                                  (if (gx#stx-pair? _%$%tl5799458096%_)
                                      (let ((_%$%e5799558099%_
                                             (gx#syntax-e _%$%tl5799458096%_)))
                                        (let ((_%$%tl5799758104%_
                                               (##cdr _%$%e5799558099%_))
                                              (_%$%hd5799658102%_
                                               (##car _%$%e5799558099%_)))
                                          (if (gx#stx-pair? _%$%tl5799758104%_)
                                              (let ((_%$%e5799858107%_
                                                     (gx#syntax-e
                                                      _%$%tl5799758104%_)))
                                                (let ((_%$%tl5800058112%_
                                                       (##cdr _%$%e5799858107%_))
                                                      (_%$%hd5799958110%_
                                                       (##car _%$%e5799858107%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl5800058112%_)
                                                      (let ((_%$%e5800158115%_
                                                             (gx#syntax-e
                                                              _%$%tl5800058112%_)))
                                                        (let ((_%$%tl5800358120%_
                                                               (##cdr _%$%e5800158115%_))
                                                              (_%$%hd5800258118%_
                                                               (##car _%$%e5800158115%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl5800358120%_)
                                                              (let ((_%$%e5800458123%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl5800358120%_)))
                        (let ((_%$%tl5800658128%_ (##cdr _%$%e5800458123%_))
                              (_%$%hd5800558126%_ (##car _%$%e5800458123%_)))
                          (if (gx#stx-null? _%$%tl5800658128%_)
                              (_%__kont147941147942%_
                               _%$%hd5800558126%_
                               _%$%hd5800258118%_
                               _%$%hd5799958110%_
                               _%$%hd5799658102%_
                               _%$%hd5799358094%_)
                              (let ()
                                (declare (not safe))
                                (_%$%g5798558027%_)))))
                      (_%__match148000148001%_
                       _%$%e5799258091%_
                       _%$%hd5799358094%_
                       _%$%tl5799458096%_
                       _%$%e5799558099%_
                       _%$%hd5799658102%_
                       _%$%tl5799758104%_
                       _%$%e5799858107%_
                       _%$%hd5799958110%_
                       _%$%tl5800058112%_
                       _%$%e5800158115%_
                       _%$%hd5800258118%_
                       _%$%tl5800358120%_))))
              (let () (declare (not safe)) (_%$%g5798558027%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g5798558027%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g5798558027%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g5798558027%_)))))))))
          (gx#stx-map
           (lambda (_%arm57926%_)
             (let* ((_%$%g5792857942%_
                     (lambda (_%$%g5792957939%_)
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%$%g5792957939%_)))
                    (_%$%g5792757979%_
                     (lambda (_%$%g5792957945%_)
                       (if (gx#stx-pair? _%$%g5792957945%_)
                           (let ((_%$%e5793257947%_
                                  (gx#syntax-e _%$%g5792957945%_)))
                             (let ((_%$%hd5793357950%_
                                    (##car _%$%e5793257947%_))
                                   (_%$%tl5793457952%_
                                    (##cdr _%$%e5793257947%_)))
                               (if (gx#stx-pair? _%$%tl5793457952%_)
                                   (let ((_%$%e5793557955%_
                                          (gx#syntax-e _%$%tl5793457952%_)))
                                     (let ((_%$%hd5793657958%_
                                            (##car _%$%e5793557955%_))
                                           (_%$%tl5793757960%_
                                            (##cdr _%$%e5793557955%_)))
                                       (if (gx#stx-null? _%$%tl5793757960%_)
                                           (##structure
                                            gerbil/core/contract~TypeInfo#procedure-arm-info::t
                                            (gx#stx-map
                                             _%restore-formal57924%_
                                             _%$%hd5793357950%_)
                                            (if (gx#stx-e _%$%hd5793657958%_)
                                                _%$%hd5793657958%_
                                                '#f))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g5792857942%_
                                              _%$%g5792957945%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g5792857942%_ _%$%g5792957945%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g5792857942%_ _%$%g5792957945%_))))))
               (declare (not safe))
               (_%$%g5792757979%_ _%arm57926%_)))
           _%arms57922%_))))
    (define gerbil/core/contract~TypeInfo#interface-extension::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#interface-extension::t
       'interface-extension
       (list)
       '(interface method procedure receiver)
       (cons (cons 'struct: '#t) '())
       '#f))
    (define gerbil/core/contract~TypeInfo#interface-extension?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#interface-extension::t))
    (define gerbil/core/contract~TypeInfo#make-interface-extension
      (lambda _%$args57919%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#interface-extension::t
               _%$args57919%_)))
    (define gerbil/core/contract~TypeInfo#interface-extension-interface
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'interface))
    (define gerbil/core/contract~TypeInfo#interface-extension-method
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'method))
    (define gerbil/core/contract~TypeInfo#interface-extension-procedure
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'procedure))
    (define gerbil/core/contract~TypeInfo#interface-extension-receiver
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#interface-extension-interface-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'interface))
    (define gerbil/core/contract~TypeInfo#interface-extension-method-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'method))
    (define gerbil/core/contract~TypeInfo#interface-extension-procedure-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'procedure))
    (define gerbil/core/contract~TypeInfo#interface-extension-receiver-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#&interface-extension-interface
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'interface))
    (define gerbil/core/contract~TypeInfo#&interface-extension-method
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'method))
    (define gerbil/core/contract~TypeInfo#&interface-extension-procedure
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'procedure))
    (define gerbil/core/contract~TypeInfo#&interface-extension-receiver
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-extension::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#&interface-extension-interface-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'interface))
    (define gerbil/core/contract~TypeInfo#&interface-extension-method-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'method))
    (define gerbil/core/contract~TypeInfo#&interface-extension-procedure-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'procedure))
    (define gerbil/core/contract~TypeInfo#&interface-extension-receiver-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-extension::t
       'receiver))
    (define gerbil/core/contract~TypeInfo#register-interface-extension!__%
      (lambda (_%interface57874%_
               _%method57875%_
               _%procedure57876%_
               _%receiver57877%_)
        (letrec ((_%same-provider?57879%_
                  (lambda (_%a57899%_ _%b57900%_)
                    (let ((_%$e57902%_ (eq? _%a57899%_ _%b57900%_)))
                      (if _%$e57902%_
                          _%$e57902%_
                          (if (gx#module-context? _%a57899%_)
                              (if (gx#module-context? _%b57900%_)
                                  (if (gx#expander-context-id _%a57899%_)
                                      (eq? (gx#expander-context-id _%a57899%_)
                                           (gx#expander-context-id _%b57900%_))
                                      '#f)
                                  '#f)
                              '#f))))))
          (let* ((_%info57881%_
                  (let ()
                    (##fast-call
                     gerbil/core/mop~MOP-2#declaration-type-value__0
                     _%interface57874%_)))
                 (_%table57888%_
                  (let ((_%$e57883%_
                         (let ((__obj160506 _%info57881%_))
                           (if (##structure-direct-instance-of?
                                __obj160506
                                'gerbil/core/contract~TypeInfo#interface-info::t)
                               (##unchecked-structure-ref
                                __obj160506
                                '19
                                '#f
                                '#f)
                               (class-slot-ref
                                gerbil/core/contract~TypeInfo#interface-info::t
                                __obj160506
                                'extension-methods)))))
                    (if _%$e57883%_
                        _%$e57883%_
                        (let ((_%table57886%_ (make-hash-table-eq)))
                          (let ((__obj160507 _%info57881%_))
                            (if (##structure-direct-instance-of?
                                 __obj160507
                                 'gerbil/core/contract~TypeInfo#interface-info::t)
                                (##unchecked-structure-set!
                                 __obj160507
                                 _%table57886%_
                                 '19
                                 '#f
                                 '#f)
                                (class-slot-set!
                                 gerbil/core/contract~TypeInfo#interface-info::t
                                 __obj160507
                                 'extension-methods
                                 _%table57886%_)))
                          _%table57886%_))))
                 (_%provider57890%_ (gx#core-context-top))
                 (_%entries57892%_
                  (hash-ref _%table57888%_ _%method57875%_ '()))
                 (_%extension57894%_
                  (##structure
                   gerbil/core/contract~TypeInfo#interface-extension::t
                   _%interface57874%_
                   _%method57875%_
                   _%procedure57876%_
                   _%receiver57877%_)))
            (hash-put!
             _%table57888%_
             _%method57875%_
             (cons (cons _%provider57890%_ _%extension57894%_)
                   (filter (lambda (_%entry57897%_)
                             (not (let ((__tmp160761 (car _%entry57897%_)))
                                    (declare (not safe))
                                    (_%same-provider?57879%_
                                     _%provider57890%_
                                     __tmp160761))))
                           _%entries57892%_)))
            _%extension57894%_))))
    (define gerbil/core/contract~TypeInfo#register-interface-extension!__0
      (lambda (_%interface57908%_ _%method57909%_ _%procedure57910%_)
        (let ((_%receiver57912%_ '0))
          (gerbil/core/contract~TypeInfo#register-interface-extension!__%
           _%interface57908%_
           _%method57909%_
           _%procedure57910%_
           _%receiver57912%_))))
    (define gerbil/core/contract~TypeInfo#register-interface-extension!
      (lambda (_g160762_
               _g160763_
               _g160764_
               #!optional
               (_g160765_ '#!missing-argument))
        (cond ((##eq? _g160765_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#register-interface-extension!__0
                _g160762_
                _g160763_
                _g160764_))
              (else
               (gerbil/core/contract~TypeInfo#register-interface-extension!__%
                _g160762_
                _g160763_
                _g160764_
                _g160765_)))))
    (define gerbil/core/contract~TypeInfo#interface-extension:::repr
      (lambda (_%self57871%_)
        (cons '%#call
              (cons (cons '%#ref
                          (cons gerbil/core/contract~TypeInfo#_g160766_ '()))
                    (cons (cons '%#quote-syntax
                                (cons (##structure-ref
                                       _%self57871%_
                                       '1
                                       gerbil/core/contract~TypeInfo#interface-extension::t
                                       '#f)
                                      '()))
                          (cons (cons '%#quote
                                      (cons (##structure-ref
                                             _%self57871%_
                                             '2
                                             gerbil/core/contract~TypeInfo#interface-extension::t
                                             '#f)
                                            '()))
                                (cons (cons '%#quote-syntax
                                            (cons (##structure-ref
                                                   _%self57871%_
                                                   '3
                                                   gerbil/core/contract~TypeInfo#interface-extension::t
                                                   '#f)
                                                  '()))
                                      (cons (cons '%#quote
                                                  (cons (##structure-ref
                                                         _%self57871%_
                                                         '4
                                                         gerbil/core/contract~TypeInfo#interface-extension::t
                                                         '#f)
                                                        '()))
                                            '()))))))))
    (define gerbil/core/contract~TypeInfo#interface-extension:::repr::specialize
      (lambda (__klass147730 __method-table147731)
        (if (subclass?
             __klass147730
             gerbil/core/contract~TypeInfo#interface-extension::t)
            (let ((__procedure147732
                   (let ((__slot147736
                          (class-slot-offset __klass147730 'procedure)))
                     (if __slot147736
                         __slot147736
                         (error '"Unknown slot" 'procedure))))
                  (__receiver147733
                   (let ((__slot147737
                          (class-slot-offset __klass147730 'receiver)))
                     (if __slot147737
                         __slot147737
                         (error '"Unknown slot" 'receiver))))
                  (__method147734
                   (let ((__slot147738
                          (class-slot-offset __klass147730 'method)))
                     (if __slot147738
                         __slot147738
                         (error '"Unknown slot" 'method))))
                  (__interface147735
                   (let ((__slot147739
                          (class-slot-offset __klass147730 'interface)))
                     (if __slot147739
                         __slot147739
                         (error '"Unknown slot" 'interface)))))
              (lambda (_%self57871%_)
                (cons '%#call
                      (cons (cons '%#ref
                                  (cons gerbil/core/contract~TypeInfo#_g160766_
                                        '()))
                            (cons (cons '%#quote-syntax
                                        (cons (##unchecked-structure-ref
                                               _%self57871%_
                                               __interface147735
                                               '#f
                                               '#f)
                                              '()))
                                  (cons (cons '%#quote
                                              (cons (##unchecked-structure-ref
                                                     _%self57871%_
                                                     __method147734
                                                     '#f
                                                     '#f)
                                                    '()))
                                        (cons (cons '%#quote-syntax
                                                    (cons (##unchecked-structure-ref
                                                           _%self57871%_
                                                           __procedure147732
                                                           '#f
                                                           '#f)
                                                          '()))
                                              (cons (cons '%#quote
                                                          (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%self57871%_
                         __receiver147733
                         '#f
                         '#f)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))))
            gerbil/core/contract~TypeInfo#interface-extension:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#interface-extension:::repr
     gerbil/core/contract~TypeInfo#interface-extension:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#interface-extension::t
     ':repr
     gerbil/core/contract~TypeInfo#interface-extension:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#restore-signature__%
      (lambda (_%arms57683%_
               _%local?57684%_
               _%kind57685%_
               _%meta57686%_
               _%method57687%_
               _%checked?57688%_
               _%extension?57689%_)
        (let* ((_%arms57691%_
                (gerbil/core/contract~TypeInfo#restore-procedure-arms
                 (if _%local?57684%_
                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                      _%arms57683%_)
                     _%arms57683%_)))
               (_%$e57693%_ _%kind57685%_))
          (if (eq? 'Fn _%$e57693%_)
              (let ((__obj160510
                     (##structure
                      gerbil/core/contract~TypeInfo#fn-type-info::t
                      '#f)))
                (##unchecked-structure-set!
                 __obj160510
                 _%arms57691%_
                 '1
                 '#f
                 '#f)
                __obj160510)
              (if (eq? 'interface-method _%$e57693%_)
                  (let ((__obj160509
                         (##structure
                          gerbil/core/contract~TypeInfo#interface-method-type-info::t
                          '#f
                          '#f
                          '#f
                          '#f
                          '#f)))
                    (##unchecked-structure-set!
                     __obj160509
                     _%arms57691%_
                     '1
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj160509
                     _%meta57686%_
                     '2
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj160509
                     _%method57687%_
                     '3
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj160509
                     _%checked?57688%_
                     '4
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     __obj160509
                     _%extension?57689%_
                     '5
                     '#f
                     '#f)
                    __obj160509)
                  (let ((__obj160508
                         (##structure
                          gerbil/core/contract~TypeInfo#lambda-type-info::t
                          '#f)))
                    (##unchecked-structure-set!
                     __obj160508
                     _%arms57691%_
                     '1
                     '#f
                     '#f)
                    __obj160508))))))
    (define gerbil/core/contract~TypeInfo#restore-signature__0
      (lambda (_%arms57699%_ _%local?57700%_ _%kind57701%_)
        (let* ((_%meta57703%_ '#f)
               (_%method57705%_ '#f)
               (_%checked?57707%_ '#f)
               (_%extension?57709%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57699%_
           _%local?57700%_
           _%kind57701%_
           _%meta57703%_
           _%method57705%_
           _%checked?57707%_
           _%extension?57709%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature__1
      (lambda (_%arms57711%_ _%local?57712%_ _%kind57713%_ _%meta57714%_)
        (let* ((_%method57716%_ '#f)
               (_%checked?57718%_ '#f)
               (_%extension?57720%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57711%_
           _%local?57712%_
           _%kind57713%_
           _%meta57714%_
           _%method57716%_
           _%checked?57718%_
           _%extension?57720%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature__2
      (lambda (_%arms57722%_
               _%local?57723%_
               _%kind57724%_
               _%meta57725%_
               _%method57726%_)
        (let* ((_%checked?57728%_ '#f) (_%extension?57730%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57722%_
           _%local?57723%_
           _%kind57724%_
           _%meta57725%_
           _%method57726%_
           _%checked?57728%_
           _%extension?57730%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature__3
      (lambda (_%arms57732%_
               _%local?57733%_
               _%kind57734%_
               _%meta57735%_
               _%method57736%_
               _%checked?57737%_)
        (let ((_%extension?57739%_ '#f))
          (gerbil/core/contract~TypeInfo#restore-signature__%
           _%arms57732%_
           _%local?57733%_
           _%kind57734%_
           _%meta57735%_
           _%method57736%_
           _%checked?57737%_
           _%extension?57739%_))))
    (define gerbil/core/contract~TypeInfo#restore-signature
      (lambda (_g160767_
               _g160768_
               _g160769_
               #!optional
               (_g160770_ '#!missing-argument)
               (_g160771_ '#!missing-argument)
               (_g160772_ '#!missing-argument)
               (_g160773_ '#!missing-argument))
        (cond ((##eq? _g160770_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__0
                _g160767_
                _g160768_
                _g160769_))
              ((##eq? _g160771_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__1
                _g160767_
                _g160768_
                _g160769_
                _g160770_))
              ((##eq? _g160772_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__2
                _g160767_
                _g160768_
                _g160769_
                _g160770_
                _g160771_))
              ((##eq? _g160773_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#restore-signature__3
                _g160767_
                _g160768_
                _g160769_
                _g160770_
                _g160771_
                _g160772_))
              (else
               (gerbil/core/contract~TypeInfo#restore-signature__%
                _g160767_
                _g160768_
                _g160769_
                _g160770_
                _g160771_
                _g160772_
                _g160773_)))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr__%
      (lambda (_%sig57659%_ _%compact?57660%_)
        (let* ((_%arms57662%_
                (gerbil/core/contract~TypeInfo#signature-arms-syntax__0
                 _%sig57659%_))
               (_%local?57664%_
                (if _%compact?57660%_
                    (gerbil/core/contract~TypeInfo#local-signature-syntax?
                     _%arms57662%_)
                    '#f))
               (_%kind57669%_
                (if (let ()
                      (declare (not safe))
                      (class-instance?
                       gerbil/core/contract~TypeInfo#interface-method-type-info::t
                       _%sig57659%_))
                    'interface-method
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/contract~TypeInfo#fn-type-info::t
                           _%sig57659%_))
                        'Fn
                        'lambda))))
          (cons '%#call
                (cons (cons '%#ref
                            (cons gerbil/core/contract~TypeInfo#_g160774_ '()))
                      (cons (if _%local?57664%_
                                (cons '%#quote
                                      (cons (gx#syntax->datum _%arms57662%_)
                                            '()))
                                (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                 _%arms57662%_
                                 _%compact?57660%_))
                            (cons (cons '%#quote (cons _%local?57664%_ '()))
                                  (cons (cons '%#quote
                                              (cons _%kind57669%_ '()))
                                        (if (eq? _%kind57669%_
                                                 'interface-method)
                                            (cons (call-method
                                                   (let ((__obj160511
                                                          _%sig57659%_))
                                                     (if (##structure-direct-instance-of?
                                                          __obj160511
                                                          'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                                         (##unchecked-structure-ref
                                                          __obj160511
                                                          '2
                                                          '#f
                                                          '#f)
                                                         (class-slot-ref
                                                          gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                                          __obj160511
                                                          'meta)))
                                                   ':repr)
                                                  (cons (cons '%#quote
                                                              (cons (let ((__obj160512
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%sig57659%_))
                              (if (##structure-direct-instance-of?
                                   __obj160512
                                   'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                  (##unchecked-structure-ref
                                   __obj160512
                                   '3
                                   '#f
                                   '#f)
                                  (class-slot-ref
                                   gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                   __obj160512
                                   'method)))
                            '()))
                (cons (cons '%#quote
                            (cons (let ((__obj160513 _%sig57659%_))
                                    (if (##structure-direct-instance-of?
                                         __obj160513
                                         'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                        (##unchecked-structure-ref
                                         __obj160513
                                         '4
                                         '#f
                                         '#f)
                                        (class-slot-ref
                                         gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                         __obj160513
                                         'checked?)))
                                  '()))
                      (cons (cons '%#quote
                                  (cons (let ((__obj160514 _%sig57659%_))
                                          (if (##structure-direct-instance-of?
                                               __obj160514
                                               'gerbil/core/contract~TypeInfo#interface-method-type-info::t)
                                              (##unchecked-structure-ref
                                               __obj160514
                                               '5
                                               '#f
                                               '#f)
                                              (class-slot-ref
                                               gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                               __obj160514
                                               'extension?)))
                                        '()))
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))))))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr__0
      (lambda (_%sig57675%_)
        (let ((_%compact?57677%_ '#t))
          (gerbil/core/contract~TypeInfo#lambda-type-info:::repr__%
           _%sig57675%_
           _%compact?57677%_))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr
      (lambda (_g160775_ #!optional (_g160776_ '#!missing-argument))
        (cond ((##eq? _g160776_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#lambda-type-info:::repr__0
                _g160775_))
              (else
               (gerbil/core/contract~TypeInfo#lambda-type-info:::repr__%
                _g160775_
                _g160776_)))))
    (define gerbil/core/contract~TypeInfo#lambda-type-info:::repr::specialize
      (lambda (__klass147740 __method-table147741)
        (if (subclass?
             __klass147740
             gerbil/core/contract~TypeInfo#interface-method-type-info::t)
            (let ((__extension?147742
                   (let ((__slot147746
                          (class-slot-offset __klass147740 'extension?)))
                     (if __slot147746
                         __slot147746
                         (error '"Unknown slot" 'extension?))))
                  (__checked?147743
                   (let ((__slot147747
                          (class-slot-offset __klass147740 'checked?)))
                     (if __slot147747
                         __slot147747
                         (error '"Unknown slot" 'checked?))))
                  (__method147744
                   (let ((__slot147748
                          (class-slot-offset __klass147740 'method)))
                     (if __slot147748
                         __slot147748
                         (error '"Unknown slot" 'method))))
                  (__meta147745
                   (let ((__slot147749
                          (class-slot-offset __klass147740 'meta)))
                     (if __slot147749
                         __slot147749
                         (error '"Unknown slot" 'meta)))))
              (let ((_%$%opt-lambda5765757672%_
                     (lambda (_%sig57659%_ _%compact?57660%_)
                       (let* ((_%arms57662%_
                               (gerbil/core/contract~TypeInfo#signature-arms-syntax__0
                                _%sig57659%_))
                              (_%local?57664%_
                               (if _%compact?57660%_
                                   (gerbil/core/contract~TypeInfo#local-signature-syntax?
                                    _%arms57662%_)
                                   '#f))
                              (_%kind57669%_
                               (if (let ()
                                     (declare (not safe))
                                     (class-instance?
                                      gerbil/core/contract~TypeInfo#interface-method-type-info::t
                                      _%sig57659%_))
                                   'interface-method
                                   (if (let ()
                                         (declare (not safe))
                                         (class-instance?
                                          gerbil/core/contract~TypeInfo#fn-type-info::t
                                          _%sig57659%_))
                                       'Fn
                                       'lambda))))
                         (cons '%#call
                               (cons (cons '%#ref
                                           (cons gerbil/core/contract~TypeInfo#_g160774_
                                                 '()))
                                     (cons (if _%local?57664%_
                                               (cons '%#quote
                                                     (cons (gx#syntax->datum
                                                            _%arms57662%_)
                                                           '()))
                                               (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                                _%arms57662%_
                                                _%compact?57660%_))
                                           (cons (cons '%#quote
                                                       (cons _%local?57664%_
                                                             '()))
                                                 (cons (cons '%#quote
                                                             (cons _%kind57669%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (if (eq? _%kind57669%_ 'interface-method)
                   (cons (call-method
                          (##unchecked-structure-ref
                           _%sig57659%_
                           __meta147745
                           '#f
                           '#f)
                          ':repr)
                         (cons (cons '%#quote
                                     (cons (##unchecked-structure-ref
                                            _%sig57659%_
                                            __method147744
                                            '#f
                                            '#f)
                                           '()))
                               (cons (cons '%#quote
                                           (cons (##unchecked-structure-ref
                                                  _%sig57659%_
                                                  __checked?147743
                                                  '#f
                                                  '#f)
                                                 '()))
                                     (cons (cons '%#quote
                                                 (cons (##unchecked-structure-ref
                                                        _%sig57659%_
                                                        __extension?147742
                                                        '#f
                                                        '#f)
                                                       '()))
                                           '()))))
                   '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (lambda (_g160777_ #!optional (_g160778_ '#!missing-argument))
                  (cond ((##eq? _g160778_ '#!missing-argument)
                         ((lambda (_%sig57675%_)
                            (let ((_%compact?57677%_ '#t))
                              (declare (not safe))
                              (_%$%opt-lambda5765757672%_
                               _%sig57675%_
                               _%compact?57677%_)))
                          _g160777_))
                        (else
                         ((lambda (_%sig57679%_ _%compact?57680%_)
                            (let ()
                              (declare (not safe))
                              (_%$%opt-lambda5765757672%_
                               _%sig57679%_
                               _%compact?57680%_)))
                          _g160777_
                          _g160778_))))))
            gerbil/core/contract~TypeInfo#lambda-type-info:::repr)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#lambda-type-info:::repr
     gerbil/core/contract~TypeInfo#lambda-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#lambda-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#lambda-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer
      (lambda (_%self57534%_) (call-method _%self57534%_ ':repr)))
    (define gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer::specialize
      (lambda (__klass147750 __method-table147751)
        (let ((__:repr147752
               (make-promise
                (lambda ()
                  (let ((__method147753
                         (symbolic-table-ref __method-table147751 ':repr '#f)))
                    (if __method147753
                        __method147753
                        (error '"Missing method" ':repr)))))))
          (lambda (_%self57534%_) ((force __:repr147752) _%self57534%_)))))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer
     gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#procedure-type-info::t
     ':type-initializer
     gerbil/core/contract~TypeInfo#procedure-type-info:::type-initializer
     '#f)
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'mop-procedure-type-info
       (list gerbil/core/contract~TypeInfo#procedure-type-info::t)
       '(meta)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-mop-procedure-type-info
      (lambda _%$args57409%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
               _%$args57409%_)))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&mop-procedure-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&mop-procedure-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#predicate-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#predicate-type-info::t
       'predicate-type-info
       (list gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#predicate-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#predicate-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-predicate-type-info
      (lambda _%$args57406%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#predicate-type-info::t
               _%$args57406%_)))
    (define gerbil/core/contract~TypeInfo#predicate-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#predicate-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&predicate-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&predicate-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'instance-predicate-type-info
       (list gerbil/core/contract~TypeInfo#predicate-type-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-instance-predicate-type-info
      (lambda _%$args57403%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
               _%$args57403%_)))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&instance-predicate-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&instance-predicate-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'interface-satisfiability-predicate-type-info
       (list gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
       '()
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-interface-satisfiability-predicate-type-info
      (lambda _%$args57400%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
               _%$args57400%_)))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&interface-satisfiability-predicate-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&interface-satisfiability-predicate-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#accessor-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#accessor-type-info::t
       'accessor-type-info
       (list gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
       '(slot checked?)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#accessor-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#accessor-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-accessor-type-info
      (lambda _%$args57397%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#accessor-type-info::t
               _%$args57397%_)))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-slot
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-checked?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-slot-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-checked?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#accessor-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-slot
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-checked?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-slot-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-checked?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&accessor-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#accessor-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#mutator-type-info::t
      (make-class-type
       'gerbil/core/contract~TypeInfo#mutator-type-info::t
       'mutator-type-info
       (list gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
       '(slot checked? contract?)
       '()
       '#f))
    (define gerbil/core/contract~TypeInfo#mutator-type-info?
      (make-class-predicate
       gerbil/core/contract~TypeInfo#mutator-type-info::t))
    (define gerbil/core/contract~TypeInfo#make-mutator-type-info
      (lambda _%$args57394%_
        (apply make-instance
               gerbil/core/contract~TypeInfo#mutator-type-info::t
               _%$args57394%_)))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-slot
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-checked?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-contract?
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'contract?))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-meta
      (make-class-slot-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-slot-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-checked?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-contract?-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'contract?))
    (define gerbil/core/contract~TypeInfo#mutator-type-info-meta-set!
      (make-class-slot-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-slot
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-checked?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-contract?
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'contract?))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-meta
      (make-class-slot-unchecked-accessor
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-slot-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'slot))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-checked?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'checked?))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-contract?-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'contract?))
    (define gerbil/core/contract~TypeInfo#&mutator-type-info-meta-set!
      (make-class-slot-unchecked-mutator
       gerbil/core/contract~TypeInfo#mutator-type-info::t
       'meta))
    (define gerbil/core/contract~TypeInfo#predicate-type-info:::type
      (lambda (_%self57392%_)
        (cons 'predicate
              (cons (let ((__obj160521 _%self57392%_))
                      (if (##structure-direct-instance-of?
                           __obj160521
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj160521 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj160521
                           'meta)))
                    '()))))
    (define gerbil/core/contract~TypeInfo#predicate-type-info:::type::specialize
      (lambda (__klass147754 __method-table147755)
        (if (subclass?
             __klass147754
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (let ((__meta147756
                   (let ((__slot147757
                          (class-slot-offset __klass147754 'meta)))
                     (if __slot147757
                         __slot147757
                         (error '"Unknown slot" 'meta)))))
              (lambda (_%self57392%_)
                (cons 'predicate
                      (cons (##unchecked-structure-ref
                             _%self57392%_
                             __meta147756
                             '#f
                             '#f)
                            '()))))
            gerbil/core/contract~TypeInfo#predicate-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#predicate-type-info:::type
     gerbil/core/contract~TypeInfo#predicate-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#predicate-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#predicate-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type
      (lambda (_%self57268%_)
        (cons 'instance-predicate
              (cons (let ((__obj160522 _%self57268%_))
                      (if (##structure-direct-instance-of?
                           __obj160522
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj160522 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj160522
                           'meta)))
                    '()))))
    (define gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type::specialize
      (lambda (__klass147758 __method-table147759)
        (if (subclass?
             __klass147758
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (let ((__meta147760
                   (let ((__slot147761
                          (class-slot-offset __klass147758 'meta)))
                     (if __slot147761
                         __slot147761
                         (error '"Unknown slot" 'meta)))))
              (lambda (_%self57268%_)
                (cons 'instance-predicate
                      (cons (##unchecked-structure-ref
                             _%self57268%_
                             __meta147760
                             '#f
                             '#f)
                            '()))))
            gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type
     gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#instance-predicate-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type
      (lambda (_%self57144%_)
        (cons 'interface-satisfiability-predicate
              (cons (let ((__obj160523 _%self57144%_))
                      (if (##structure-direct-instance-of?
                           __obj160523
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj160523 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj160523
                           'meta)))
                    '()))))
    (define gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type::specialize
      (lambda (__klass147762 __method-table147763)
        (if (subclass?
             __klass147762
             gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
            (let ((__meta147764
                   (let ((__slot147765
                          (class-slot-offset __klass147762 'meta)))
                     (if __slot147765
                         __slot147765
                         (error '"Unknown slot" 'meta)))))
              (lambda (_%self57144%_)
                (cons 'interface-satisfiability-predicate
                      (cons (##unchecked-structure-ref
                             _%self57144%_
                             __meta147764
                             '#f
                             '#f)
                            '()))))
            gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type
     gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#accessor-type-info:::type
      (lambda (_%self57020%_)
        (cons 'accessor
              (cons (let ((__obj160524 _%self57020%_))
                      (if (##structure-direct-instance-of?
                           __obj160524
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj160524 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj160524
                           'meta)))
                    (cons (let ((__obj160525 _%self57020%_))
                            (if (##structure-direct-instance-of?
                                 __obj160525
                                 'gerbil/core/contract~TypeInfo#accessor-type-info::t)
                                (##unchecked-structure-ref
                                 __obj160525
                                 '2
                                 '#f
                                 '#f)
                                (class-slot-ref
                                 gerbil/core/contract~TypeInfo#accessor-type-info::t
                                 __obj160525
                                 'slot)))
                          (cons (let ((__obj160526 _%self57020%_))
                                  (if (##structure-direct-instance-of?
                                       __obj160526
                                       'gerbil/core/contract~TypeInfo#accessor-type-info::t)
                                      (##unchecked-structure-ref
                                       __obj160526
                                       '3
                                       '#f
                                       '#f)
                                      (class-slot-ref
                                       gerbil/core/contract~TypeInfo#accessor-type-info::t
                                       __obj160526
                                       'checked?)))
                                '()))))))
    (define gerbil/core/contract~TypeInfo#accessor-type-info:::type::specialize
      (lambda (__klass147766 __method-table147767)
        (if (subclass?
             __klass147766
             gerbil/core/contract~TypeInfo#accessor-type-info::t)
            (if (subclass?
                 __klass147766
                 gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                (let ((__checked?147768
                       (let ((__slot147771
                              (class-slot-offset __klass147766 'checked?)))
                         (if __slot147771
                             __slot147771
                             (error '"Unknown slot" 'checked?))))
                      (__slot147769
                       (let ((__slot147772
                              (class-slot-offset __klass147766 'slot)))
                         (if __slot147772
                             __slot147772
                             (error '"Unknown slot" 'slot))))
                      (__meta147770
                       (let ((__slot147773
                              (class-slot-offset __klass147766 'meta)))
                         (if __slot147773
                             __slot147773
                             (error '"Unknown slot" 'meta)))))
                  (lambda (_%self57020%_)
                    (cons 'accessor
                          (cons (##unchecked-structure-ref
                                 _%self57020%_
                                 __meta147770
                                 '#f
                                 '#f)
                                (cons (##unchecked-structure-ref
                                       _%self57020%_
                                       __slot147769
                                       '#f
                                       '#f)
                                      (cons (##unchecked-structure-ref
                                             _%self57020%_
                                             __checked?147768
                                             '#f
                                             '#f)
                                            '()))))))
                gerbil/core/contract~TypeInfo#accessor-type-info:::type)
            gerbil/core/contract~TypeInfo#accessor-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#accessor-type-info:::type
     gerbil/core/contract~TypeInfo#accessor-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#accessor-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#accessor-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#mutator-type-info:::type
      (lambda (_%self56896%_)
        (cons 'mutator
              (cons (let ((__obj160527 _%self56896%_))
                      (if (##structure-direct-instance-of?
                           __obj160527
                           'gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                          (##unchecked-structure-ref __obj160527 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
                           __obj160527
                           'meta)))
                    (cons (let ((__obj160528 _%self56896%_))
                            (if (##structure-direct-instance-of?
                                 __obj160528
                                 'gerbil/core/contract~TypeInfo#mutator-type-info::t)
                                (##unchecked-structure-ref
                                 __obj160528
                                 '2
                                 '#f
                                 '#f)
                                (class-slot-ref
                                 gerbil/core/contract~TypeInfo#mutator-type-info::t
                                 __obj160528
                                 'slot)))
                          (cons (let ((__obj160529 _%self56896%_))
                                  (if (##structure-direct-instance-of?
                                       __obj160529
                                       'gerbil/core/contract~TypeInfo#mutator-type-info::t)
                                      (##unchecked-structure-ref
                                       __obj160529
                                       '3
                                       '#f
                                       '#f)
                                      (class-slot-ref
                                       gerbil/core/contract~TypeInfo#mutator-type-info::t
                                       __obj160529
                                       'checked?)))
                                (cons (let ((__obj160530 _%self56896%_))
                                        (if (##structure-direct-instance-of?
                                             __obj160530
                                             'gerbil/core/contract~TypeInfo#mutator-type-info::t)
                                            (##unchecked-structure-ref
                                             __obj160530
                                             '4
                                             '#f
                                             '#f)
                                            (class-slot-ref
                                             gerbil/core/contract~TypeInfo#mutator-type-info::t
                                             __obj160530
                                             'contract?)))
                                      '())))))))
    (define gerbil/core/contract~TypeInfo#mutator-type-info:::type::specialize
      (lambda (__klass147774 __method-table147775)
        (if (subclass?
             __klass147774
             gerbil/core/contract~TypeInfo#mutator-type-info::t)
            (if (subclass?
                 __klass147774
                 gerbil/core/contract~TypeInfo#mop-procedure-type-info::t)
                (let ((__contract?147776
                       (let ((__slot147780
                              (class-slot-offset __klass147774 'contract?)))
                         (if __slot147780
                             __slot147780
                             (error '"Unknown slot" 'contract?))))
                      (__checked?147777
                       (let ((__slot147781
                              (class-slot-offset __klass147774 'checked?)))
                         (if __slot147781
                             __slot147781
                             (error '"Unknown slot" 'checked?))))
                      (__slot147778
                       (let ((__slot147782
                              (class-slot-offset __klass147774 'slot)))
                         (if __slot147782
                             __slot147782
                             (error '"Unknown slot" 'slot))))
                      (__meta147779
                       (let ((__slot147783
                              (class-slot-offset __klass147774 'meta)))
                         (if __slot147783
                             __slot147783
                             (error '"Unknown slot" 'meta)))))
                  (lambda (_%self56896%_)
                    (cons 'mutator
                          (cons (##unchecked-structure-ref
                                 _%self56896%_
                                 __meta147779
                                 '#f
                                 '#f)
                                (cons (##unchecked-structure-ref
                                       _%self56896%_
                                       __slot147778
                                       '#f
                                       '#f)
                                      (cons (##unchecked-structure-ref
                                             _%self56896%_
                                             __checked?147777
                                             '#f
                                             '#f)
                                            (cons (##unchecked-structure-ref
                                                   _%self56896%_
                                                   __contract?147776
                                                   '#f
                                                   '#f)
                                                  '())))))))
                gerbil/core/contract~TypeInfo#mutator-type-info:::type)
            gerbil/core/contract~TypeInfo#mutator-type-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#mutator-type-info:::type
     gerbil/core/contract~TypeInfo#mutator-type-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#mutator-type-info::t
     ':type
     gerbil/core/contract~TypeInfo#mutator-type-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#make-slot-operation
      (lambda (_%kind56765%_
               _%meta56766%_
               _%slot56767%_
               _%checked?56768%_
               _%contract?56769%_)
        (let ((_%$e56771%_ _%kind56765%_))
          (if (eq? 'predicate _%$e56771%_)
              (let ((__obj160535
                     (##structure
                      gerbil/core/contract~TypeInfo#predicate-type-info::t
                      '#f)))
                (##unchecked-structure-set!
                 __obj160535
                 _%meta56766%_
                 '1
                 '#f
                 '#f)
                __obj160535)
              (if (eq? 'instance-predicate _%$e56771%_)
                  (let ((__obj160534
                         (##structure
                          gerbil/core/contract~TypeInfo#instance-predicate-type-info::t
                          '#f)))
                    (##unchecked-structure-set!
                     __obj160534
                     _%meta56766%_
                     '1
                     '#f
                     '#f)
                    __obj160534)
                  (if (eq? 'interface-satisfiability-predicate _%$e56771%_)
                      (let ((__obj160533
                             (##structure
                              gerbil/core/contract~TypeInfo#interface-satisfiability-predicate-type-info::t
                              '#f)))
                        (##unchecked-structure-set!
                         __obj160533
                         _%meta56766%_
                         '1
                         '#f
                         '#f)
                        __obj160533)
                      (if (eq? 'accessor _%$e56771%_)
                          (let ((__obj160532
                                 (##structure
                                  gerbil/core/contract~TypeInfo#accessor-type-info::t
                                  '#f
                                  '#f
                                  '#f)))
                            (##unchecked-structure-set!
                             __obj160532
                             _%meta56766%_
                             '1
                             '#f
                             '#f)
                            (##unchecked-structure-set!
                             __obj160532
                             _%slot56767%_
                             '2
                             '#f
                             '#f)
                            (##unchecked-structure-set!
                             __obj160532
                             _%checked?56768%_
                             '3
                             '#f
                             '#f)
                            __obj160532)
                          (if (eq? 'mutator _%$e56771%_)
                              (let ((__obj160531
                                     (##structure
                                      gerbil/core/contract~TypeInfo#mutator-type-info::t
                                      '#f
                                      '#f
                                      '#f
                                      '#f)))
                                (##unchecked-structure-set!
                                 __obj160531
                                 _%meta56766%_
                                 '1
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 __obj160531
                                 _%slot56767%_
                                 '2
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 __obj160531
                                 _%checked?56768%_
                                 '3
                                 '#f
                                 '#f)
                                (##unchecked-structure-set!
                                 __obj160531
                                 _%contract?56769%_
                                 '4
                                 '#f
                                 '#f)
                                __obj160531)
                              '#!void))))))))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr
      (lambda (_%self56754%_)
        (let* ((_%decl56756%_ (call-method _%self56754%_ ':type))
               (_%kind56758%_ (car _%decl56756%_))
               (_%meta56760%_ (cadr _%decl56756%_))
               (_%args56762%_ (cddr _%decl56756%_)))
          (cons '%#call
                (cons (cons '%#ref
                            (cons gerbil/core/contract~TypeInfo#_g160779_ '()))
                      (cons (cons '%#quote (cons _%kind56758%_ '()))
                            (cons (call-method _%meta56760%_ ':repr)
                                  (cons (cons '%#quote
                                              (cons (if (pair? _%args56762%_)
                                                        (##car _%args56762%_)
                                                        '#f)
                                                    '()))
                                        (cons (cons '%#quote
                                                    (cons (if (pair? _%args56762%_)
                                                              (cadr _%args56762%_)
                                                              '#f)
                                                          '()))
                                              (cons (cons '%#quote
                                                          (cons (if (eq? _%kind56758%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 'mutator)
                            (caddr _%args56762%_)
                            '#f)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))))))
    (define gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr::specialize
      (lambda (__klass147784 __method-table147785)
        (let ((__:type147786
               (make-promise
                (lambda ()
                  (let ((__method147787
                         (symbolic-table-ref __method-table147785 ':type '#f)))
                    (if __method147787
                        __method147787
                        (error '"Missing method" ':type)))))))
          (lambda (_%self56754%_)
            (let* ((_%decl56756%_ ((force __:type147786) _%self56754%_))
                   (_%kind56758%_ (car _%decl56756%_))
                   (_%meta56760%_ (cadr _%decl56756%_))
                   (_%args56762%_ (cddr _%decl56756%_)))
              (cons '%#call
                    (cons (cons '%#ref
                                (cons gerbil/core/contract~TypeInfo#_g160779_
                                      '()))
                          (cons (cons '%#quote (cons _%kind56758%_ '()))
                                (cons (call-method _%meta56760%_ ':repr)
                                      (cons (cons '%#quote
                                                  (cons (if (pair? _%args56762%_)
                                                            (##car _%args56762%_)
                                                            '#f)
                                                        '()))
                                            (cons (cons '%#quote
                                                        (cons (if (pair? _%args56762%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cadr _%args56762%_)
                          '#f)
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons '%#quote
                                                              (cons (if (eq? _%kind56758%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     'mutator)
                                (caddr _%args56762%_)
                                '#f)
                            '()))
                '()))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
    (bind-specializer!
     gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr
     gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#mop-procedure-type-info::t
     ':repr
     gerbil/core/contract~TypeInfo#mop-procedure-type-info:::repr
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-info:::type
      (lambda (_%self56626%_)
        (let ((_%id56628%_
               (let ((__obj160536 _%self56626%_))
                 (if (##structure-direct-instance-of?
                      __obj160536
                      'gerbil/core#runtime-type-info::t)
                     (##unchecked-structure-ref __obj160536 '1 '#f '#f)
                     (class-slot-ref
                      gerbil/core/mop~MOP-2#runtime-type-info::t
                      __obj160536
                      'id))))
              (_%wrapper56629%_
               (let ((__obj160537 _%self56626%_))
                 (if (##structure-direct-instance-of?
                      __obj160537
                      'gerbil/core#runtime-type-info::t)
                     (##unchecked-structure-ref __obj160537 '3 '#f '#f)
                     (class-slot-ref
                      gerbil/core/mop~MOP-2#runtime-type-info::t
                      __obj160537
                      'type-descriptor))))
              (_%methods56630%_
               (map car
                    (let ((__obj160538 _%self56626%_))
                      (if (##structure-direct-instance-of?
                           __obj160538
                           'gerbil/core/contract~TypeInfo#interface-info::t)
                          (##unchecked-structure-ref __obj160538 '7 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#interface-info::t
                           __obj160538
                           'interface-methods))))))
          (if (let ()
                (declare (not safe))
                (class-instance?
                 gerbil/core/contract~TypeInfo#template-interface-info::t
                 _%self56626%_))
              (cons 'class
                    (cons _%id56628%_
                          (cons _%wrapper56629%_
                                (cons (cons gerbil/core/contract~TypeInfo#_g160780_
                                            '())
                                      (cons _%methods56630%_
                                            (cons '#f
                                                  (cons '#t
                                                        (cons '#f
                                                              (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons '#f '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
              (cons 'interface
                    (cons _%id56628%_
                          (cons _%wrapper56629%_
                                (cons (let ((__obj160539 _%self56626%_))
                                        (if (##structure-direct-instance-of?
                                             __obj160539
                                             'gerbil/core/contract~TypeInfo#interface-info::t)
                                            (##unchecked-structure-ref
                                             __obj160539
                                             '9
                                             '#f
                                             '#f)
                                            (class-slot-ref
                                             gerbil/core/contract~TypeInfo#interface-info::t
                                             __obj160539
                                             'interface-descriptor)))
                                      (cons (if (let ()
                                                  (declare (not safe))
                                                  (class-instance?
                                                   gerbil/core/contract~TypeInfo#instantiated-interface-info::t
                                                   _%self56626%_))
                                                (let ((__obj160541
                                                       (gx#syntax-local-value
                                                        (car (let ((__obj160540
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%self56626%_))
                       (if (##structure-direct-instance-of?
                            __obj160540
                            'gerbil/core/contract~TypeInfo#interface-info::t)
                           (##unchecked-structure-ref __obj160540 '6 '#f '#f)
                           (unchecked-slot-ref
                            __obj160540
                            'interface-mixin)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (##structure-direct-instance-of?
                                                       __obj160541
                                                       'gerbil/core#runtime-type-info::t)
                                                      (##unchecked-structure-ref
                                                       __obj160541
                                                       '3
                                                       '#f
                                                       '#f)
                                                      (class-slot-ref
                                                       gerbil/core/mop~MOP-2#runtime-type-info::t
                                                       __obj160541
                                                       'type-descriptor)))
                                                gerbil/core/contract~TypeInfo#_g160780_)
                                            (cons _%methods56630%_
                                                  '()))))))))))
    (define gerbil/core/contract~TypeInfo#interface-info:::type::specialize
      (lambda (__klass147788 __method-table147789)
        (if (subclass?
             __klass147788
             gerbil/core/mop~MOP-2#runtime-type-info::t)
            (if (subclass?
                 __klass147788
                 gerbil/core/contract~TypeInfo#interface-info::t)
                (let ((__interface-methods147790
                       (let ((__slot147795
                              (class-slot-offset
                               __klass147788
                               'interface-methods)))
                         (if __slot147795
                             __slot147795
                             (error '"Unknown slot" 'interface-methods))))
                      (__interface-descriptor147791
                       (let ((__slot147796
                              (class-slot-offset
                               __klass147788
                               'interface-descriptor)))
                         (if __slot147796
                             __slot147796
                             (error '"Unknown slot" 'interface-descriptor))))
                      (__interface-mixin147792
                       (let ((__slot147797
                              (class-slot-offset
                               __klass147788
                               'interface-mixin)))
                         (if __slot147797
                             __slot147797
                             (error '"Unknown slot" 'interface-mixin))))
                      (__type-descriptor147793
                       (let ((__slot147798
                              (class-slot-offset
                               __klass147788
                               'type-descriptor)))
                         (if __slot147798
                             __slot147798
                             (error '"Unknown slot" 'type-descriptor))))
                      (__id147794
                       (let ((__slot147799
                              (class-slot-offset __klass147788 'id)))
                         (if __slot147799
                             __slot147799
                             (error '"Unknown slot" 'id)))))
                  (lambda (_%self56626%_)
                    (let ((_%id56628%_
                           (##unchecked-structure-ref
                            _%self56626%_
                            __id147794
                            '#f
                            '#f))
                          (_%wrapper56629%_
                           (##unchecked-structure-ref
                            _%self56626%_
                            __type-descriptor147793
                            '#f
                            '#f))
                          (_%methods56630%_
                           (map car
                                (##unchecked-structure-ref
                                 _%self56626%_
                                 __interface-methods147790
                                 '#f
                                 '#f))))
                      (if (let ()
                            (declare (not safe))
                            (class-instance?
                             gerbil/core/contract~TypeInfo#template-interface-info::t
                             _%self56626%_))
                          (cons 'class
                                (cons _%id56628%_
                                      (cons _%wrapper56629%_
                                            (cons (cons gerbil/core/contract~TypeInfo#_g160780_
                                                        '())
                                                  (cons _%methods56630%_
                                                        (cons '#f
                                                              (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons '#f (cons '#f (cons '#f '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          (cons 'interface
                                (cons _%id56628%_
                                      (cons _%wrapper56629%_
                                            (cons (##unchecked-structure-ref
                                                   _%self56626%_
                                                   __interface-descriptor147791
                                                   '#f
                                                   '#f)
                                                  (cons (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (class-instance?
                                                               gerbil/core/contract~TypeInfo#instantiated-interface-info::t
                                                               _%self56626%_))
                                                            (let ((__obj160542
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-local-value
                            (car (##unchecked-structure-ref
                                  _%self56626%_
                                  __interface-mixin147792
                                  '#f
                                  '#f)))))
                      (if (##structure-direct-instance-of?
                           __obj160542
                           'gerbil/core#runtime-type-info::t)
                          (##unchecked-structure-ref __obj160542 '3 '#f '#f)
                          (class-slot-ref
                           gerbil/core/mop~MOP-2#runtime-type-info::t
                           __obj160542
                           'type-descriptor)))
                    gerbil/core/contract~TypeInfo#_g160780_)
                (cons _%methods56630%_ '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                gerbil/core/contract~TypeInfo#interface-info:::type)
            gerbil/core/contract~TypeInfo#interface-info:::type)))
    (bind-specializer!
     gerbil/core/contract~TypeInfo#interface-info:::type
     gerbil/core/contract~TypeInfo#interface-info:::type::specialize)
    (bind-method!
     gerbil/core/contract~TypeInfo#interface-info::t
     ':type
     gerbil/core/contract~TypeInfo#interface-info:::type
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-info::apply-macro-expander
      (let* ((_%$%g5633856345%_
              (lambda (_%$%g5633956342%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g5633956342%_)))
             (_%$%g5633756501%_
              (lambda (_%$%g5633956348%_)
                (lambda (_%self56359%_ _%stx56360%_)
                  (let* ((_%__stx148005148006%_ _%stx56360%_)
                         (_%$%g5636356376%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx148005148006%_))))
                    (let ((_%__kont148007148008%_
                           (lambda (_%$%g5636556434%_)
                             (let* ((_%$%g5644556459%_
                                     (lambda (_%$%g5644656456%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g5644656456%_)))
                                    (_%$%g5644456495%_
                                     (lambda (_%$%g5644656462%_)
                                       (if (gx#stx-pair? _%$%g5644656462%_)
                                           (let ((_%$%e5644956464%_
                                                  (gx#syntax-e
                                                   _%$%g5644656462%_)))
                                             (let ((_%$%hd5645056467%_
                                                    (##car _%$%e5644956464%_))
                                                   (_%$%tl5645156469%_
                                                    (##cdr _%$%e5644956464%_)))
                                               (if (gx#stx-pair?
                                                    _%$%tl5645156469%_)
                                                   (let ((_%$%e5645256472%_
                                                          (gx#syntax-e
                                                           _%$%tl5645156469%_)))
                                                     (let ((_%$%hd5645356475%_
                                                            (##car _%$%e5645256472%_))
                                                           (_%$%tl5645456477%_
                                                            (##cdr _%$%e5645256472%_)))
                                                       (if (gx#stx-null?
                                                            _%$%tl5645456477%_)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'begin-annotation)
                         (cons (cons (gx#datum->syntax '#f '@type)
                                     (cons _%$%hd5645356475%_ '()))
                               (cons (cons _%$%g5633956348%_
                                           (cons _%$%hd5645056467%_
                                                 (cons _%$%g5636556434%_ '())))
                                     '())))
                   (let ()
                     (declare (not safe))
                     (_%$%g5644556459%_ _%$%g5644656462%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g5644556459%_
                                                      _%$%g5644656462%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g5644556459%_
                                              _%$%g5644656462%_)))))
                                    (__tmp160781
                                     (list (let ((__obj160543 _%self56359%_))
                                             (if (##structure-direct-instance-of?
                                                  __obj160543
                                                  'gerbil/core/contract~TypeInfo#interface-info::t)
                                                 (##unchecked-structure-ref
                                                  __obj160543
                                                  '9
                                                  '#f
                                                  '#f)
                                                 (class-slot-ref
                                                  gerbil/core/contract~TypeInfo#interface-info::t
                                                  __obj160543
                                                  'interface-descriptor)))
                                           _%self56359%_)))
                               (declare (not safe))
                               (_%$%g5644456495%_ __tmp160781))))
                          (_%__kont148009148010%_
                           (lambda ()
                             (let* ((_%$%g5638356390%_
                                     (lambda (_%$%g5638456387%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g5638456387%_)))
                                    (_%$%g5638256410%_
                                     (lambda (_%$%g5638456393%_)
                                       _%$%g5638456393%_))
                                    (__tmp160782
                                     (let ((__obj160544 _%self56359%_))
                                       (if (##structure-direct-instance-of?
                                            __obj160544
                                            'gerbil/core/contract~TypeInfo#interface-info::t)
                                           (##unchecked-structure-ref
                                            __obj160544
                                            '9
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/contract~TypeInfo#interface-info::t
                                            __obj160544
                                            'interface-descriptor)))))
                               (declare (not safe))
                               (_%$%g5638256410%_ __tmp160782)))))
                      (let ((_%$%g5636256413%_
                             (lambda ()
                               (if (gx#identifier? _%stx56360%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%__kont148009148010%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g5636356376%_))))))
                        (if (gx#stx-pair? _%__stx148005148006%_)
                            (let ((_%$%e5636656418%_
                                   (gx#syntax-e _%__stx148005148006%_)))
                              (let ((_%$%tl5636856423%_
                                     (##cdr _%$%e5636656418%_))
                                    (_%$%hd5636756421%_
                                     (##car _%$%e5636656418%_)))
                                (if (gx#stx-pair? _%$%tl5636856423%_)
                                    (let ((_%$%e5636956426%_
                                           (gx#syntax-e _%$%tl5636856423%_)))
                                      (let ((_%$%tl5637156431%_
                                             (##cdr _%$%e5636956426%_))
                                            (_%$%hd5637056429%_
                                             (##car _%$%e5636956426%_)))
                                        (if (gx#stx-null? _%$%tl5637156431%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont148007148008%_
                                               _%$%hd5637056429%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g5636256413%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g5636256413%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g5636256413%_)))))))))
             (__tmp160783 gerbil/core/contract~TypeInfo#_g160784_))
        (declare (not safe))
        (_%$%g5633756501%_ __tmp160783)))
    (bind-method!
     gerbil/core/contract~TypeInfo#interface-info::t
     'apply-macro-expander
     gerbil/core/contract~TypeInfo#interface-info::apply-macro-expander
     '#f)
    (define gerbil/core/contract~TypeInfo#interface-identifier->precedence-list
      (lambda (_%id56214%_)
        (cons _%id56214%_
              (let ((__obj160545 (gx#syntax-local-value _%id56214%_)))
                (if (##structure-direct-instance-of?
                     __obj160545
                     'gerbil/core/contract~TypeInfo#interface-info::t)
                    (##unchecked-structure-ref __obj160545 '8 '#f '#f)
                    (class-slot-ref
                     gerbil/core/contract~TypeInfo#interface-info::t
                     __obj160545
                     'interface-precedence-list))))))
    (define gerbil/core/contract~TypeInfo#interface-mixin->precedence-list
      (lambda (_%lst56209%_)
        (let ((_g160785_
               (c4-linearize
                '()
                _%lst56209%_
                'get-precedence-list:
                gerbil/core/contract~TypeInfo#interface-identifier->precedence-list
                'struct:
                false
                'eq:
                gx#free-identifier=?
                'get-name:
                gx#stx-e)))
          (begin
            (let ((_g160786_
                   (if (##values? _g160785_) (##values-length _g160785_) 1)))
              (if (not (##fx= _g160786_ 2))
                  (error "Context expects 2 values" _g160786_)))
            (let ((_%linearized56211%_ (##values-ref _g160785_ 0))
                  (_%_56212%_ (##values-ref _g160785_ 1)))
              _%linearized56211%_)))))
    (define gerbil/core/contract~TypeInfo#make-interface-method-specs
      (lambda (_%specs56150%_)
        (letrec ((_%formal56152%_
                  (lambda (_%arg56204%_)
                    (if (gx#stx-pair? _%arg56204%_)
                        (gx#syntax->list _%arg56204%_)
                        (if (gx#stx-keyword? _%arg56204%_)
                            (gx#stx-e _%arg56204%_)
                            _%arg56204%_)))))
          (gx#stx-map
           (lambda (_%spec56154%_)
             (let* ((_%$%g5615556166%_ (gx#syntax->list _%spec56154%_))
                    (_%$%E5615756170%_
                     (lambda ()
                       (error '"No clause matching"
                              _%$%g5615556166%_
                              '([name args result . binders]))
                       (void)))
                    (_%$%K5615856178%_
                     (lambda (_%binders56173%_
                              _%result56174%_
                              _%args56175%_
                              _%name56176%_)
                       (cons (gx#stx-e _%name56176%_)
                             (cons (gx#stx-map _%formal56152%_ _%args56175%_)
                                   (cons _%result56174%_ _%binders56173%_))))))
               (if (pair? _%$%g5615556166%_)
                   (let ((_%$%hd5615956181%_ (##car _%$%g5615556166%_))
                         (_%$%tl5616056183%_ (##cdr _%$%g5615556166%_)))
                     (let ((_%name56186%_ _%$%hd5615956181%_))
                       (if (pair? _%$%tl5616056183%_)
                           (let ((_%$%hd5616156188%_
                                  (##car _%$%tl5616056183%_))
                                 (_%$%tl5616256190%_
                                  (##cdr _%$%tl5616056183%_)))
                             (let ((_%args56193%_ _%$%hd5616156188%_))
                               (if (pair? _%$%tl5616256190%_)
                                   (let ((_%$%hd5616356195%_
                                          (##car _%$%tl5616256190%_))
                                         (_%$%tl5616456197%_
                                          (##cdr _%$%tl5616256190%_)))
                                     (let* ((_%result56200%_
                                             _%$%hd5616356195%_)
                                            (_%binders56202%_
                                             _%$%tl5616456197%_))
                                       (declare (not safe))
                                       (_%$%K5615856178%_
                                        _%binders56202%_
                                        _%result56200%_
                                        _%args56193%_
                                        _%name56186%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E5615756170%_)))))
                           (let () (declare (not safe)) (_%$%E5615756170%_)))))
                   (let () (declare (not safe)) (_%$%E5615756170%_)))))
           _%specs56150%_))))
    (define gerbil/core/contract~TypeInfo#interface-info-method-signature
      (lambda (_%info56140%_ _%method56141%_)
        (let ((_%$%sig5614256146%_
               (find (lambda (_%sig56144%_)
                       (eq? _%method56141%_ (car _%sig56144%_)))
                     (let ((__obj160546 _%info56140%_))
                       (if (##structure-direct-instance-of?
                            __obj160546
                            'gerbil/core/contract~TypeInfo#interface-info::t)
                           (##unchecked-structure-ref __obj160546 '7 '#f '#f)
                           (class-slot-ref
                            gerbil/core/contract~TypeInfo#interface-info::t
                            __obj160546
                            'interface-methods))))))
          (if _%$%sig5614256146%_
              (let ((_%sig56148%_ _%$%sig5614256146%_)) (cdr _%sig56148%_))
              '#f))))
    (define gerbil/core/contract~TypeInfo#interface-info-method-offset
      (lambda (_%info56097%_ _%method56098%_)
        (let ((_%methods56100%_
               (let ((__obj160547 _%info56097%_))
                 (if (##structure-direct-instance-of?
                      __obj160547
                      'gerbil/core/contract~TypeInfo#interface-info::t)
                     (##unchecked-structure-ref __obj160547 '7 '#f '#f)
                     (class-slot-ref
                      gerbil/core/contract~TypeInfo#interface-info::t
                      __obj160547
                      'interface-methods)))))
          (let _%loop56102%_ ((_%rest56104%_ _%methods56100%_)
                              (_%index56105%_ '2))
            (let* ((_%$%rest5610656114%_ _%rest56104%_)
                   (_%$%else5610856122%_ (lambda () '#f))
                   (_%$%K5611056128%_
                    (lambda (_%rest56125%_ _%method-sig56126%_)
                      (if (eq? _%method56098%_ (car _%method-sig56126%_))
                          _%index56105%_
                          (let ((__tmp160787
                                 (let ((_g147882_ _%index56105%_)
                                       (_g147883_ '1))
                                   (let ((_g147884_
                                          (##fx+? _g147882_ _g147883_)))
                                     (if _g147884_
                                         _g147884_
                                         (fx+ _g147882_ _g147883_))))))
                            (declare (not safe))
                            (_%loop56102%_ _%rest56125%_ __tmp160787))))))
              (if (pair? _%$%rest5610656114%_)
                  (let ((_%$%hd5611156131%_ (##car _%$%rest5610656114%_))
                        (_%$%tl5611256133%_ (##cdr _%$%rest5610656114%_)))
                    (let* ((_%method-sig56136%_ _%$%hd5611156131%_)
                           (_%rest56138%_ _%$%tl5611256133%_))
                      (declare (not safe))
                      (_%$%K5611056128%_ _%rest56138%_ _%method-sig56136%_)))
                  (let () (declare (not safe)) (_%$%else5610856122%_))))))))
    (define gerbil/core/contract~TypeInfo#syntax-local-interface-info?__%
      (lambda (_%stx56079%_ _%is?56080%_)
        (if (gx#identifier? _%stx56079%_)
            (let ((_%$%e5608156083%_
                   (gx#syntax-local-value _%stx56079%_ false)))
              (if _%$%e5608156083%_
                  (let ((_%e56085%_ _%$%e5608156083%_))
                    (if (let ()
                          (declare (not safe))
                          (class-instance?
                           gerbil/core/contract~TypeInfo#interface-info::t
                           _%e56085%_))
                        (_%is?56080%_ _%e56085%_)
                        '#f))
                  '#f))
            '#f)))
    (define gerbil/core/contract~TypeInfo#syntax-local-interface-info?__0
      (lambda (_%stx56090%_)
        (let ((_%is?56092%_ true))
          (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__%
           _%stx56090%_
           _%is?56092%_))))
    (define gerbil/core/contract~TypeInfo#syntax-local-interface-info?
      (lambda (_g160788_ #!optional (_g160789_ '#!missing-argument))
        (cond ((##eq? _g160789_ '#!missing-argument)
               (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__0
                _g160788_))
              (else
               (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__%
                _g160788_
                _g160789_)))))))
