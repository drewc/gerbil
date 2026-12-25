;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; LRU cache

(import :std/error
        :std/interface
        :std/iter/interface
        :std/iter/iterators)
(export LRUCacheOf LRUCache LRUCache?
        make-LRUCache
        lru-cache-ref lru-cache-get lru-cache-put! lru-cache-remove!
        LRUCache-size LRUCache-cap
        lru-cache-flush! lru-cache-for-each lru-cache-walk
        lru-cache-fold lru-cache-foldr lru-cache->list
        in-lru-cache-keys in-lru-cache-values)
(declare (not safe))

(deftype @Node Node)

(defstruct Node
  (key val
   (prev :- (Maybe @Node))
   (next :- (Maybe @Node)))
  final: #t)

(definstance NodeTable (Table :t Node))

(deftemplate {K V} LRUCacheOf
  (struct ()
    ((ht   :- NodeTable)
     (hd   :- (Maybe Node))
     (tl   :- (Maybe Node))
     (size : :fixnum)
     (cap  : :fixnum))
    constructor: :init!
    final: #t))

(definstance LRUCache (LRUCacheOf :t :t))

(defmethod {:init! LRUCacheOf::template}
  (lambda (self (cap :~ fx>1? :- :fixnum))
    (set! self.ht (:> NodeTable (make-hash-table)))
    (set! self.hd #f)
    (set! self.tl #f)
    (set! self.size 0)
    (set! self.cap cap)))

(def (fx>1? cap)
  (and (fixnum? cap) (fx> cap 1)))

(def (lru-cache-find-node (lru :- LRUCacheOf::template) key)
  => (Maybe Node)
  (alet (n (lru.ht.ref key #f))
    (lru-cache-touch! lru n)
    n))

(def* {K V D} lru-cache-ref
  (((lru : (LRUCacheOf K V)) (key : K))
   => (:- V)
   (cond ((lru-cache-find-node lru key) => &Node-val)
         (else (raise-unbound-key lru-cache-ref lru key))))
  (((lru : (LRUCacheOf K V)) (key : K) (default : D))
   => (:- (U V D))
   (cond ((lru-cache-find-node lru key) => &Node-val)
         (else default))))

(def (lru-cache-touch! (lru :- LRUCacheOf::template) (n :- Node))
  (using ((hd lru.hd :- Node)
          (tl lru.tl :- Node))
    (cond
     ((eq? n hd))
     ((eq? n tl)
      (using (prev n.prev :- Node)
        (set! prev.next #f)
        (set! lru.tl prev)
        (set! n.next hd)
        (set! hd.prev n)
        (set! n.prev #f)
        (set! lru.hd n)))
     (else
      (using ((prev n.prev :- Node)
              (next n.next :- Node))
        (set! prev.next next)
        (set! next.prev prev)
        (set! n.next hd)
        (set! hd.prev n)
        (set! n.prev #f)
        (set! lru.hd n))))))

(def {K V} (lru-cache-get (lru : (LRUCacheOf K V))
                          (key : K))
  => (Maybe V)
  (lru-cache-ref lru key #f))

(def {K V} (lru-cache-put! (lru : (LRUCacheOf K V))
                           (key : K)
                           (val : V))
  => :void
  (cond
   ((lru.ht.ref key #f)
    => (lambda (n)
         ;; Update in place and move to the front.
         (set! n.val val)
         (lru-cache-touch! lru n)
         (void)))
   (else
    (let ((n (Node key val #f #f))
          (sz lru.size))
      (lru.ht.set! key n)
      (cond
       ((fx= sz 0)
        ;; empty cache
        (set! lru.hd n)
        (set! lru.tl n)
        (set! lru.size 1))
       ((fx< sz lru.cap)
        ;; we have space, add to front
        (using (hd lru.hd :- Node)
          (set! hd.prev n)
          (set! n.next hd)
          (set! lru.hd n)
          (set! lru.size (fx+ sz 1))))
       (else
        ;; cache is full, drop tail node and add to front
        (using ((hd lru.hd :- Node)
                (tl lru.tl :- Node)
                (xl tl.prev :- Node)) ; cap > 1, so this is not #f
          (lru.ht.delete! tl.key)
          (set! xl.next #f)
          (set! lru.tl xl)
          (set! hd.prev n)
          (set! n.next hd)
          (set! lru.hd n))))
      (void)))))

(def {K V} (lru-cache-remove! (lru : (LRUCacheOf K V))
                              (key : K))
  => :void
  (alet (n (lru.ht.ref key #f))
    (lru.ht.delete! key)
    (set! lru.size (fx- lru.size 1))
    (cond
     ((eq? n lru.hd)
      (if (eq? n lru.tl)
        (begin
          (set! lru.hd #f)
          (set! lru.tl #f))
        (using (next n.next :- Node)
          (set! next.prev #f)
          (set! lru.hd next))))
     ((eq? n lru.tl)
      (using (prev n.prev :- Node)
        (set! prev.next #f)
        (set! lru.tl prev)))
     (else
      (using ((prev n.prev :- Node)
              (next n.next :- Node))
        (set! prev.next next)
        (set! next.prev prev)))))
  (void))

(def {K V} (lru-cache-flush! (lru : (LRUCacheOf K V)))
  => :void
  (when (fx> lru.size 0)
    (set! lru.ht (:> NodeTable (make-hash-table)))
    (set! lru.hd #f)
    (set! lru.tl #f)
    (set! lru.size 0)
    (void)))

(def {K V} (lru-cache-for-each (proc : (Fn (K V) :t))
                               (lru  : (LRUCacheOf K V)))
  => :void
  (let lp ((n lru.hd))
    => :void
    (when n
      (using (n :- Node)
        (proc n.key n.val)
        (lp n.next)))))

(def {K V} (lru-cache-walk (proc : (Fn (K V) :t))
                           (lru  : (LRUCacheOf K V)))
  => :void
  (lru-cache-for-each proc lru))

(def {K V I R} (lru-cache-fold (proc : (Fn (K V (U I R)) R))
                               (iv   : I)
                               (lru  : (LRUCacheOf K V)))
  => (:- (U I R))
  (let lp ((n lru.hd) (r iv))
    (if n
      (using (n :- Node)
        (lp n.next (proc n.key n.val r)))
      r)))

(def {K V I R} (lru-cache-foldr (proc : (Fn (K V (U I R)) R))
                                (iv   : I)
                                (lru  : (LRUCacheOf K V)))
  => (:- (U I R))
  (let lp ((n lru.tl) (r iv))
    (if n
      (using (n :- Node)
        (lp n.prev (proc n.key n.val r)))
      r)))

(def {K V} (lru-cache->list (lru : (LRUCacheOf K V)))
  => (:- (AList K V))
  (lru-cache-foldr (lambda (k v r) (cons (cons k v) r)) [] lru))

;;; iterators

(defstruct LRUCacheIterator (cursor (value :- :procedure))
  final: #t)

(implement Iterator LRUCacheIterator
  (next!
   (lambda (self)
     (let (n self.cursor)
       (if n
         (using (n :- Node)
           (let (result (self.value n.key n.val))
             (set! self.cursor n.next)
             result))
         #!eof)))))

(def {K V} (in-lru-cache-keys (lru : (LRUCacheOf K V)))
  => Iterator
  (Iterator (make-LRUCacheIterator lru.hd (lambda (k _) k))))

(def {K V} (in-lru-cache-values (lru : (LRUCacheOf K V)))
  => Iterator
  (Iterator (make-LRUCacheIterator lru.hd (lambda (_ v) v))))

(implement Iterable LRUCacheOf::template
  (iter (lambda (self)
          (Iterator (make-LRUCacheIterator self.hd cons)))))
