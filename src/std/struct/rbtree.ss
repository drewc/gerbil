;;; -*- Gerbil -*-
;;; © vyzo
;;; red-black trees
;;; Based on Ivan Raikov's chicken implementation which is in turn based on
;;; the SML/NJ library implementation, which is in turn based on Chris Okasaki's
;;; implementation; delete is based on CLR...

(import :std/error
        :std/interface
        :std/iter/interface
        :std/iter/iterators)
(export RBTreeOf RBTree RBTree? make-RBTree
        rbtree-ref rbtree-get
        rbtree-put! rbtree-put
        rbtree-update! rbtree-update
        rbtree-remove! rbtree-remove
        rbtree-empty?
        rbtree-copy
        rbtree-clear!
        rbtree-size
        rbtree-for-each
        rbtree-for-eachr
        rbtree-fold
        rbtree-foldr
        rbtree->list
        rbtree->listr
        list->rbtree
        in-rbtree-keys in-rbtree-values
        string-cmp
        symbol-cmp
        symbol-hash-cmp
        RBTree-cmp)

;; rbtree structure
(deftemplate {K V} RBTreeOf
  (struct ()
    (root
     (cmp : (Fn (K K) :t)))
    final: #t constructor: :init!))

(definstance RBTree (RBTreeOf :t :t))

(defmethod {:init! RBTreeOf::template}
  (lambda (self (cmp : :procedure) (root +empty+))
    (set! self.root root)
    (set! self.cmp cmp)))

(def* {K V D} rbtree-ref
  (((t : (RBTreeOf K V)) (key : K))
   => (:- V)
   (cond ((tree-find t.cmp t.root key) => &Tree-value)
         (else (raise-unbound-key rbtree-ref t key))))
  (((t : (RBTreeOf K V)) (key : K) (default : D))
   => (:- (U V D))
   (cond ((tree-find t.cmp t.root key) => &Tree-value)
         (else default))))

(def {K V} (rbtree-get (t   : (RBTreeOf K V))
                       (key : K))
  => (Maybe V)
  (rbtree-ref t key #f))

(def {K V} (rbtree-put! (t     : (RBTreeOf K V))
                        (key   : K)
                        (value : V))
  => :void
  (set! t.root (tree-insert t.cmp t.root key value))
  (void))

(def {K V} (rbtree-put (t     : (RBTreeOf K V))
                       (key   : K)
                       (value : V))
  => (:- (RBTreeOf K V))
  (let (new (rbtree-copy t))
    (set! new.root (tree-insert t.cmp t.root key value))
    new))

(def* {K V D} rbtree-update!
  (((t : (RBTreeOf K V)) (key : K) (update : (Fn ((U V :void)) V)))
   => :void
   (rbtree-update! t key update #!void))
  (((t : (RBTreeOf K V)) (key : K) (update : (Fn ((U V D)) V)) (default : D))
   => :void
   (rbtree-put! t key (update (rbtree-ref t key default)))))

(def* {K V D} rbtree-update
  (((t : (RBTreeOf K V)) (key : K) (update : (Fn ((U V :void)) V)))
   => (:- (RBTreeOf K V))
   (rbtree-update t key update #!void))
  (((t : (RBTreeOf K V)) (key : K) (update : (Fn ((U V D)) V)) (default : D))
   => (:- (RBTreeOf K V))
   (rbtree-put t key (update (rbtree-ref t key default)))))

(def {K V} (rbtree-remove! (t   : (RBTreeOf K V))
                           (key : K))
  => :void
  (cond
   ((tree-delete t.cmp t.root key)
    => (lambda (new-root)
         (set! t.root new-root))))
  (void))

(def {K V} (rbtree-remove (t   : (RBTreeOf K V))
                          (key : K))
  => (:- (RBTreeOf K V))
  (cond
   ((tree-delete t.cmp t.root key)
    => (lambda (new-root)
         (let (new (rbtree-copy t))
           (set! new.root new-root)
           new)))
   (else t)))

(def {K V} (rbtree-empty? (t : (RBTreeOf K V)))
  => :boolean
  (Empty? t.root))

(def {Q} (rbtree-copy (t :~ RBTreeOf::instance? : Q))
  => (:- Q)
  (struct-copy t))

(def {K V} (rbtree-clear! (t : (RBTreeOf K V)))
  => :void
  (set! t.root +empty+)
  (void))

;; O(n) — rbtree does not track size; add a size field to the struct for O(1) if needed
(def {K V} (rbtree-size (t : (RBTreeOf K V)))
  => (:- :fixnum)
  (rbtree-fold (lambda (_k _v r) (fx1+ r)) 0 t))

(def {K V} (rbtree-for-each (proc : (Fn (K V) :t))
                            (t    : (RBTreeOf K V)))
  => :void
  (let loop ((root t.root))
    => :void
    (match root
      ((Tree _ left right key value)
       (loop left)
       (proc key value)
       (loop right))
      ((Empty)
       (void)))))

(def {K V} (rbtree-for-eachr (proc : (Fn (K V) :t))
                             (t    : (RBTreeOf K V)))
  => :void
  (let loop ((root t.root))
    => :void
    (match root
      ((Tree _ left right key value)
       (loop right)
       (proc key value)
       (loop left))
      ((Empty)
       (void)))))

(def {K V I R} (rbtree-fold (proc : (Fn (K V (U I R)) R))
                            (iv   : I)
                            (t    : (RBTreeOf K V)))
  => (:- (U I R))
  (let (r iv)
    (rbtree-for-each
     (lambda (k v)
       (set! r (proc k v r)))
     t)
    r))

(def {K V I R} (rbtree-foldr (proc : (Fn (K V (U I R)) R))
                             (iv   : I)
                             (t    : (RBTreeOf K V)))
  => (:- (U I R))
  (let (r iv)
    (rbtree-for-eachr
     (lambda (k v)
       (set! r (proc k v r)))
     t)
    r))

(def {K V} (rbtree->list (t : (RBTreeOf K V)))
  => (:- (AList K V))
  (rbtree-foldr (lambda (k v r) (cons (cons k v) r)) [] t))

(def {K V} (rbtree->listr (t : (RBTreeOf K V)))
  => (:- (AList K V))
  (rbtree-fold (lambda (k v r) (cons (cons k v) r)) [] t))

(def {K V :> Result : (RBTreeOf K V) := RBTree}
  (list->rbtree (cmp : :procedure)
                (lst :^ (AList K V)))
  => Result
  (let (t (Result cmp))
    (for-each
      (match <>
        ([k . v] (rbtree-put! t k v)))
      lst)
    t))

;;; iterators

;; Push all leftmost nodes onto the stack, establishing in-order traversal state.
(def (push-left stack node)
  (match node
    ((Tree _ left _ _ _) (push-left (cons node stack) left))
    ((Empty) stack)))

;; The initial stack for in-order iteration from the root.
(def (iterator-head (t : RBTreeOf::template))
  (push-left [] t.root))

(defstruct RBTreeIterator (stack (value :- :procedure))
  final: #t)

(implement Iterator RBTreeIterator
  (next!
   (lambda (self)
     (match self.stack
       ([node . rest]
        (match node
          ((Tree _ _ right key value)
           (set! self.stack (push-left rest right))
           (self.value key value))))
       (else #!eof)))))

(def {K V} (in-rbtree-keys (t : (RBTreeOf K V)))
  => Iterator
  (Iterator (make-RBTreeIterator (iterator-head t) (lambda (k _) k))))

(def {K V} (in-rbtree-values (t : (RBTreeOf K V)))
  => Iterator
  (Iterator (make-RBTreeIterator (iterator-head t) (lambda (_ v) v))))

(implement Iterable RBTreeOf::template
  (iter (lambda (self)
          (Iterator (make-RBTreeIterator (iterator-head self) cons)))))

;; Table supplies the result parameter when the tree is viewed through its interface.
(def {K V D} (rbtree-table-ref (self    :- RBTreeOf::template)
                               (key     : K)
                               (default : D))
  => (:- (U V D))
  (rbtree-ref self key default))

(implement Table::template RBTreeOf::template
  (ref      rbtree-table-ref)
  (set!     (lambda (self key val) (rbtree-put! self key val)))
  (update!  (lambda (self key proc default) (rbtree-update! self key proc default)))
  (delete!  (lambda (self key) (rbtree-remove! self key)))
  (for-each (lambda (self proc) (rbtree-for-each proc self)))
  (copy     (lambda (self) (HashTable (rbtree-copy self))))
  (new      (lambda (self size-hint)
              (let (new (rbtree-copy self))
                (rbtree-clear! new)
                (HashTable new))))
  (clear!   (lambda (self) (rbtree-clear! self)))
  (length   (lambda (self) (rbtree-size self))))

;;; common comparison functions
(def (string-cmp (a : :string) (b : :string))
  => :fixnum
  (let* ((len-a (string-length a))
         (len-b (string-length b))
         (len (fxmin len-a len-b)))
    (let lp ((i 0))
      => :fixnum
      (using (i :- :fixnum)
        (if (fx< i len)
          (let ((ca (##string-ref a i) :- :char)
                (cb (##string-ref b i) :- :char))
            (if (eq? ca cb)
              (lp (fx+ i 1))
              (fx- (char->integer ca) (char->integer cb))))
          (fx- len-a len-b))))))

(def (symbol-cmp (a : :symbol) (b : :symbol))
  => :fixnum
  (if (eq? a b)
    0
    (string-cmp (symbol->string a) (symbol->string b))))

(def (symbol-hash-cmp (a : :symbol) (b : :symbol))
  => :fixnum
  (if (eq? a b)
    0
    (let* ((ha (symbol-hash a))
           (hb (symbol-hash b))
           (ha-hb (fx- ha hb)))
      (if (fx= ha-hb 0)
        (string-cmp (symbol->string a) (symbol->string b))
        ha-hb))))

;;; tree implementation

;; tree nodes
(defstruct Empty ()
  final: #t)
(defstruct Tree (color left right key value)
  final: #t)

(def +empty+ (Empty))

;; zippers
(defstruct Top ()
  final: #t)
(defstruct Left (color key value tree zipper)
  final: #t)
(defstruct Right (color key value tree zipper)
  final: #t)

(defrule (dispatch-on-key cmp e- e= e+)
  (using (r cmp : :fixnum)
      (cond
       ((fx< r 0) e-)
       ((fx= r 0) e=)
       (else e+))))

(def (tree-insert cmp root key value)
  (let ins ((root root))
    (match root
      ((Empty)
       (Tree 'red +empty+ +empty+ key value))
      ((Tree color a b yk y)
       (dispatch-on-key (cmp key yk)
         ;; Case 1: key < yk
         (match a
           ((Tree 'red c d zk z)
            (dispatch-on-key (cmp key zk)
              ;; Case 1.1: key < zk
              (let (c1 (ins c))
                (match c1
                  ((Tree 'red e f wk w)
                   (Tree 'red (Tree 'black e f wk w) (Tree 'black d b yk y) zk z))
                  (else
                   (Tree 'black (Tree 'red c1 d zk z) b yk y))))
              ;; Case 1.2: key = zk
              (Tree color (Tree 'red c d key value) b yk y)
              ;; Case 1.3: key > zk
              (let (d1 (ins d))
                (match d1
                  ((Tree 'red e f wk w)
                   (Tree 'red (Tree 'black c e zk z) (Tree 'black f b yk y) wk w))
                  (else
                   (Tree 'black (Tree 'red c d1 zk z) b yk y))))))
           (else
            (let (a1 (ins a))
              (Tree 'black a1 b yk y))))
         ;; Case 2: key = yk
         (Tree color a b key value)
         ;; Case 3: key > yk
         (match b
           ((Tree 'red c d zk z)
            (dispatch-on-key (cmp key zk)
              ;; Case 3.1: key < zk
              (let (c1 (ins c))
                (match c1
                  ((Tree 'red e f wk w)
                   (Tree 'red (Tree 'black a e yk y) (Tree 'black f d zk z) wk w))
                  (else
                   (Tree 'black a (Tree 'red c1 d zk z) yk y))))
              ;; Case 3.2: key = zk
              (Tree color a (Tree 'red c d key value) yk y)
              ;; Case 3.3: key > zk
              (let (d1 (ins d))
                (match d1
                  ((Tree 'red e f wk w)
                   (Tree 'red (Tree 'black a c yk y) (Tree 'black e f wk w) zk z))
                  (else
                   (Tree 'black a (Tree 'red c d1 zk z) yk y))))))
            (else
             (let (b1 (ins b))
               (Tree 'black a b1 yk y)))))))))

(def (tree-find cmp root key)
  (let loop ((root root))
    (match root
      ((Empty) #f)
      ((Tree _ a b yk _)
       (dispatch-on-key (cmp key yk)
         (loop a)
         root
         (loop b))))))

(def (tree-delete cmp root key)
  (def (zip zipper tree)
    (match zipper
      ((Top) tree)
      ((Left color xk x b z)
       (zip z (Tree color tree b xk x)))
      ((Right color xk x a z)
       (zip z (Tree color a tree xk x)))))

  ;; bbZip propagates a black deficit up the tree until either
  ;; the top is reached, or the deficit can be covered.  It
  ;; returns a boolean that is true if there is still a deficit
  ;; and the zipped tree.
  (def (bbZip zipper tree)
    (match zipper
      ((Top)
       (cons #t tree))
      ;; case 1L
      ((Left 'black xk x (Tree 'red c d yk y) z)
       (bbZip (Left 'red xk x c (Left 'black yk y d z)) tree))
      ;; case 3L
      ((Left color xk x (Tree 'black (Tree 'red c d yk y) e wk w) z)
       (bbZip (Left color xk x (Tree 'black c (Tree 'red d e wk w) yk y) z) tree))
      ;; case 4L
      ((Left color xk x (Tree 'black c (Tree 'red d e wk w) yk y) z)
       (cons #f (zip z (Tree color (Tree 'black tree c xk x) (Tree 'black d e wk w) yk y))))
      ;; case 2L
      ((Left 'red xk x (Tree 'black c d yk y) z)
       (cons #f (zip z (Tree 'black tree (Tree 'red c d yk y) xk x))))
      ;; case 2L
      ((Left 'black xk x (Tree 'black c d yk y) z)
       (bbZip z (Tree 'black tree (Tree 'red c d yk y) xk x)))
      ;; case 1R
      ((Right color xk x (Tree 'red c d yk y) z)
       (bbZip (Right 'red xk x d (Right 'black yk y c z)) tree))
      ;; case 3R
      ((Right color xk x (Tree 'black (Tree 'red c d wk w) e yk y) z)
       (bbZip (Right color xk x (Tree 'black c (Tree 'red d e yk y) wk w) z) tree))
      ;; case 4R
      ((Right color xk x (Tree 'black c (Tree 'red d e wk w) yk y) z)
       (cons #f (zip z (Tree color c (Tree 'black (Tree 'red d e wk w) tree xk x) yk y))))
      ;; case 2R
      ((Right 'red xk x (Tree 'black c d yk y) z)
       (cons #f (zip z (Tree 'black (Tree 'red c d yk y) tree xk x))))
      ;; case 2R
      ((Right 'black xk x (Tree 'black c d yk y) z)
       (bbZip z (Tree 'black (Tree 'red c d yk y) tree xk x)))
      (else
       (cons #f (zip zipper tree)))))

  (def (delMin tree z)
    (match tree
      ((Tree 'red (Empty) b yk y)
       (values yk y (cons #f (zip z b))))
      ((Tree 'black (Empty) b yk y)
       (values yk y (bbZip z b)))
      ((Tree color a b yk y)
       (delMin a (Left color yk y b z)))))

  (def (join color a b z)
    (match* (color a b z)
      (('red (Empty) (Empty) z)
       (zip z (Empty)))
      ((_ a (Empty) z)
       (cdr (bbZip z a)))
      ((_ (Empty) b z)
       (cdr (bbZip z b)))
      (else
       (let ((values xk x b) (delMin b (Top)))
         (with ([r . b1] b)
           (if r
             (cdr (bbZip z (Tree color a b1 xk x)))
             (zip z (Tree color a b1 xk x))))))))

  (def (del tree key z)
    (match tree
      ((Empty) #f)
      ((Tree color a b yk y)
       (dispatch-on-key (cmp key yk)
         (del a key (Left color yk y b z))
         (join color a b z)
         (del b key (Right color yk y a z))))))

  (del root key (Top)))
