(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/expander/top~0~types#core-bind-head-properties!
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((bind required #f ())
         (props required #f ())
         (pending required #f ())
         (interface? optional #f ()))
        #f))
     '#t
     'lambda))
  (define gerbil/expander/top~0~types#core-bind-runtime-properties!
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((bind required #f ())
         (props required #f ())
         (interface? optional #f ()))
        #f))
     '#t
     'lambda))
  (define gerbil/expander/top~0~types#core-expand-lambda%
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((stx required #f ()) (wrap? optional #f ())) #f))
     '#t
     'lambda))
  (define gerbil/expander/top~0~types#core-expand-letrec-values%
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((stx required #f ()) (form optional #f ())) #f))
     '#t
     'lambda))
  (define gerbil/expander/top~0~types#core-expand-let-bind-syntax!
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((bind required #f ()) (e required #f ()) (rebind? optional #f ()))
        #f))
     '#t
     'lambda))
  (define gerbil/expander/top~0~types#macro-expand-let-values
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((stx required #f ()) (form optional #f ())) #f))
     '#t
     'lambda))
  (define gerbil/expander/top~0~types#check-duplicate-identifiers
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((stx required #f ()) (where optional #f ())) #f))
     '#t
     'lambda))
  (define gerbil/expander/top~0~types#core-bind-values!
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((stx required #f ())
         (rebind? optional #f ())
         (phi optional #f ())
         (ctx optional #f ()))
        #f))
     '#t
     'lambda))
  (define gerbil/expander/top~0~types#core-bind-runtime!
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((id required #f ())
         (rebind? optional #f ())
         (phi optional #f ())
         (ctx optional #f ()))
        #f))
     '#t
     'lambda))
  (define gerbil/expander/top~0~types#core-bind-runtime-reference!
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((id required #f ())
         (eid required #f ())
         (rebind? optional #f ())
         (phi optional #f ())
         (ctx optional #f ()))
        #f))
     '#t
     'lambda))
  (define gerbil/expander/top~0~types#core-bind-extern!
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((id required #f ())
         (eid required #f ())
         (rebind? optional #f ())
         (phi optional #f ())
         (ctx optional #f ()))
        #f))
     '#t
     'lambda))
  (define gerbil/expander/top~0~types#core-bind-syntax!
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((id required #f ())
         (e required #f ())
         (rebind? optional #f ())
         (phi optional #f ())
         (ctx optional #f ()))
        #f))
     '#t
     'lambda))
  (define gerbil/expander/top~0~types#core-bind-root-syntax!
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((id required #f ()) (e required #f ()) (rebind? optional #f ())) #f))
     '#t
     'lambda))
  (define gerbil/expander/top~0~types#core-bind-alias!
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((id required #f ())
         (alias-id required #f ())
         (rebind? optional #f ())
         (phi optional #f ())
         (ctx optional #f ()))
        #f))
     '#t
     'lambda))
  (define gerbil/expander/top~0~types#make-binding-id
    (gerbil/core/contract~TypeInfo#restore-signature
     '((((key required #f ())
         (syntax? optional #f ())
         (phi optional #f ())
         (ctx optional #f ()))
        #f))
     '#t
     'lambda)))
