(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gx[1]#_g235321_|
    (##structure
     gx#syntax-quote::t
     'identifier-wrap
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g235322_|
    (##structure
     gx#syntax-quote::t
     'syntax-wrap
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g235323_|
    (##structure
     gx#syntax-quote::t
     'syntax-quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/expander/stx~0~types#identifier-wrap?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235321_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#identifier-wrap-marks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235321_|)
       'marks
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#identifier-wrap-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235321_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#identifier-wrap-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235321_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#identifier-wrap-marks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235321_|)
       'marks
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#identifier-wrap-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235321_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#identifier-wrap-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235321_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#&identifier-wrap-marks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235321_|)
       'marks
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&identifier-wrap-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235321_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&identifier-wrap-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235321_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&identifier-wrap-marks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235321_|)
       'marks
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&identifier-wrap-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235321_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&identifier-wrap-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235321_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#syntax-wrap?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235322_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#syntax-wrap-mark
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235322_|)
       'mark
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-wrap-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235322_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-wrap-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235322_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-wrap-mark-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235322_|)
       'mark
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-wrap-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235322_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-wrap-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235322_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-wrap-mark
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235322_|)
       'mark
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-wrap-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235322_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-wrap-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235322_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-wrap-mark-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235322_|)
       'mark
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-wrap-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235322_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-wrap-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235322_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-marks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'marks
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-binding
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'binding
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-marks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'marks
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-binding-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'binding
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#syntax-quote-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-marks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'marks
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-binding
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'binding
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-marks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'marks
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-binding-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'binding
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#&syntax-quote-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g235323_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/stx~0~types#datum->syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (datum required #f ())
           (src optional #f ())
           (quote? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#stx-unwrap
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (marks optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#stx-identifier
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((template required #f ()) (args rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#genident
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((e optional #f ()) (src optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#stx-for-each
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((f required #f ()) (stx required #f ())) #f)
         (((f required #f ()) (xstx required #f ()) (ystx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#stx-map
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((f required #f ()) (stx required #f ())) #f)
         (((f required #f ()) (xstx required #f ()) (ystx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#stx-plist?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (key? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#stx-getq
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((key required #f ()) (stx required #f ()) (key=? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/stx~0~types#stx-plist-assq
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((key required #f ()) (stx required #f ()) (key=? optional #f ()))
          #f))
       '#t
       'lambda))))
