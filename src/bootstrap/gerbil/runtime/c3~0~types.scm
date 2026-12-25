(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/runtime/c3~0~types#c4-linearize
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((rhead required #f ())
         (supers required #f ())
         (get-precedence-list required get-precedence-list: ())
         (struct? optional struct: ())
         (eq optional eq: ())
         (get-name optional get-name: ()))
        (Values :t :t)))
     '#t
     'lambda))
  (define gerbil/runtime/c3~0~types#c4-linearize*
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((head required #f ())
         (parents required #f ())
         (get-precedence-list required get-precedence-list: ())
         (suffix? required suffix: ())
         (super-suffix optional super-suffix: ())
         (eq optional eq: ())
         (get-name optional get-name: ()))
        (Values :t :t)))
     '#t
     'lambda)))
