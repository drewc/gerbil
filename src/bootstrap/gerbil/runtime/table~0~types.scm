(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |[1]#_g188888_|
    (gx#core-deserialize-mark
     '(0
       (key . _%key187190%_)
       (default . _%default187264%_)
       (tab . _%tab187188%_)
       (seed . _%seed187223%_)
       (value . _%value187358%_)
       (size-hint . _%size-hint187514%_)
       (table . _%table187221%_))
     (gx#current-expander-context)))
  (define |[1]#_g188889_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g188888_|)
     #f))
  (define |[1]#_g188890_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g188891_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g188888_|)
     #f))
  (define |[1]#_g188892_|
    (gx#core-deserialize-mark
     '(0
       (key . _%key186826%_)
       (default . _%default186900%_)
       (tab . _%tab186824%_)
       (seed . _%seed186859%_)
       (value . _%value186994%_)
       (size-hint . _%size-hint187150%_)
       (table . _%table186857%_))
     (gx#current-expander-context)))
  (define |[1]#_g188893_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g188892_|)
     #f))
  (define |[1]#_g188894_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g188892_|)
     #f))
  (define |[1]#_g188895_|
    (gx#core-deserialize-mark
     '(0
       (key . _%key186462%_)
       (default . _%default186536%_)
       (tab . _%tab186460%_)
       (seed . _%seed186495%_)
       (value . _%value186630%_)
       (size-hint . _%size-hint186786%_)
       (table . _%table186493%_))
     (gx#current-expander-context)))
  (define |[1]#_g188896_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g188895_|)
     #f))
  (define |[1]#_g188897_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g188895_|)
     #f))
  (define |[1]#_g188898_|
    (gx#core-deserialize-mark
     '(0
       (key . _%key186098%_)
       (default . _%default186172%_)
       (tab . _%tab186096%_)
       (seed . _%seed186131%_)
       (value . _%value186266%_)
       (size-hint . _%size-hint186422%_)
       (table . _%table186129%_))
     (gx#current-expander-context)))
  (define |[1]#_g188899_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g188898_|)
     #f))
  (define |[1]#_g188900_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g188898_|)
     #f))
  (define |[1]#_g188901_|
    (gx#core-deserialize-mark
     '(0
       (key . _%key185734%_)
       (default . _%default185808%_)
       (tab . _%tab185732%_)
       (seed . _%seed185767%_)
       (value . _%value185902%_)
       (size-hint . _%size-hint186058%_)
       (table . _%table185765%_))
     (gx#current-expander-context)))
  (define |[1]#_g188902_|
    (##structure
     gx#syntax-quote::t
     'size-hint
     #f
     (gx#current-expander-context)
     (list |[1]#_g188901_|)
     #f))
  (define |[1]#_g188903_|
    (##structure
     gx#syntax-quote::t
     'seed
     #f
     (gx#current-expander-context)
     (list |[1]#_g188901_|)
     #f))
  (begin
    (define gerbil/runtime/table~0~types#&raw-table-count
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ())) :fixnum))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#&raw-table-free
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ())) :fixnum))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#make-raw-table
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((size-hint required #f ())
           (hash required #f ())
           (test required #f ())
           (seed optional #f ())
           (lock optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#make-raw-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((size-hint required #f ())
           (hash required #f ())
           (test required #f ())
           (seed optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#raw-table-new
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ()) (size-hint optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#make-eq-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g188889_| 'size-hint)
                               |[1]#_g188890_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g188891_| 'seed)
                               |[1]#_g188890_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-eq-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g188889_| 'size-hint)
                               |[1]#_g188890_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g188891_| 'seed)
                               |[1]#_g188890_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-eqv-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g188893_| 'size-hint)
                               |[1]#_g188890_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g188894_| 'seed)
                               |[1]#_g188890_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-eqv-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g188893_| 'size-hint)
                               |[1]#_g188890_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g188894_| 'seed)
                               |[1]#_g188890_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-symbolic-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g188896_| 'size-hint)
                               |[1]#_g188890_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g188897_| 'seed)
                               |[1]#_g188890_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-symbolic-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g188896_| 'size-hint)
                               |[1]#_g188890_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g188897_| 'seed)
                               |[1]#_g188890_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-string-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g188899_| 'size-hint)
                               |[1]#_g188890_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g188900_| 'seed)
                               |[1]#_g188890_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-string-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g188899_| 'size-hint)
                               |[1]#_g188890_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g188900_| 'seed)
                               |[1]#_g188890_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-immediate-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g188902_| 'size-hint)
                               |[1]#_g188890_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g188903_| 'seed)
                               |[1]#_g188890_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-immediate-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |[1]#_g188902_| 'size-hint)
                               |[1]#_g188890_|
                               '#f
                               '())
                         (list (gx#datum->syntax |[1]#_g188903_| 'seed)
                               |[1]#_g188890_|
                               '#f
                               '()))
                   '#f))
       '#f
       'lambda))
    (define gerbil/runtime/table~0~types#make-gc-table
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((size-hint required #f ())
           (klass optional #f ())
           (flags optional #f ())
           (lock optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#make-gc-table/lock
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((size-hint required #f ())
           (klass optional #f ())
           (flags optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#gc-table-new
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ()) (size-hint optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/table~0~types#table-new
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((tab required #f ()) (size-hint optional #f ())) #f))
       '#t
       'lambda))))
