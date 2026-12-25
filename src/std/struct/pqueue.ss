;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; heap based priority queues
(import :std/error
        :std/interface
        :std/iter/interface
        :std/iter/iterators)
(export PQueueOf PQueue PQueue?
        make-PQueue
        pqueue-empty? pqueue-size
        pqueue-peek pqueue-pop! pqueue-push! pqueue->list
        pqueue-copy
        PQueueIterator PQueueIterator?
        in-pqueue in-pqueue!)

;; so that we don't have to write ##vector-ref/set!
;; the module is statically type checked anyway.
(declare (not safe))

(deftemplate {T P} PQueueOf
  (struct ()
    ((e    : :vector)
     (cmp  : (Fn (P P) :t))
     (prio : (Fn (T) P)))
    constructor: :init!
    final: #t))

(definstance PQueue (PQueueOf :t :real))

;; prio: compute the priority used by cmp for each inserted element.
;; cmp: heap comparison function, defaults to < (min-heap)
;; isz: positive initial capacity; index zero holds the heap size.
(def {T P} (init-pqueue! (self : (PQueueOf T P))
                         (prio : (Fn (T) P))
                         (cmp  : (Fn (P P) :t))
                         (isz  : :fixnum))
  (let (e (make-vector (fx1+ isz)))
    (set! (heap-size e) 0)
    (set! self.e e)
    ;; The parameters above already check the two procedures at T and P.
    ;; The abstract template's erased setters would require a wider domain.
    (&PQueueOf::template-unchecked-cmp-set! self cmp)
    (&PQueueOf::template-unchecked-prio-set! self prio)))

(defmethod {:init! PQueueOf::template}
  (lambda (self prio (cmp <)
           (isz :~ (in-range? 1 (##greatest-fixnum)) :- :fixnum := 15))
    (init-pqueue! self prio cmp isz)))

(def {T P} (pqueue-empty? (pq : (PQueueOf T P)))
  => :boolean
  (fxzero? (heap-size pq.e)))

(def {T P} (pqueue-size (pq : (PQueueOf T P)))
  => :fixnum
  (heap-size pq.e))

(def* {T P D} pqueue-peek
  (((pq : (PQueueOf T P)))
   => (:- T)
   (if (pqueue-empty? pq)
     (raise-context-error pqueue-peek "empty pqueue" pq)
     (heap-top pq.e)))
  (((pq : (PQueueOf T P)) (default : D))
   => (:- (U T D))
   (if (pqueue-empty? pq) default (heap-top pq.e))))

(def (pop-top! (pq :- PQueueOf::template))
  (let (obj (heap-top pq.e))
    (heap-pop! pq.e pq.cmp)
    obj))

(def* {T P D} pqueue-pop!
  (((pq : (PQueueOf T P)))
   => (:- T)
   (if (pqueue-empty? pq)
     (raise-context-error pqueue-pop! "Cannot pop; empty pqueue" pq)
     (pop-top! pq)))
  (((pq : (PQueueOf T P)) (default : D))
   => (:- (U T D))
   (if (pqueue-empty? pq) default (pop-top! pq))))

(def {T P} (pqueue-push! (pq  : (PQueueOf T P))
                         (obj : T))
  => :void
  (let (e* (heap-push! pq.e pq.cmp (pq.prio obj) obj))
    (unless (eq? pq.e e*)   ; avoid store if same vector (most likely)
      (set! pq.e e*))))

(def {Q} (pqueue-copy (pq :~ PQueueOf::instance? : Q))
  => (:- Q)
  (let (new (struct-copy pq) :- PQueueOf::template)
    (set! new.e (vector-copy new.e))
    new))

(defstruct PQueueIterator ((pq :- PQueueOf::template))
  final: #t)

(implement Iterator PQueueIterator
  (next!
   (lambda (self)
     (pqueue-pop! self.pq '#!eof))))

(def (in-pqueue! (pq : PQueueOf::template))
  => Iterator
  (Iterator (make-PQueueIterator pq)))

(def {T P} (in-pqueue (pq : (PQueueOf T P)))
  => Iterator
  (in-pqueue! (pqueue-copy pq)))

(implement Iterable PQueueOf::template
  (iter __in-pqueue!))

;; Copy elements in heap-array order. Iteration with in-pqueue yields priority order.
(def {T P} (pqueue->list (pq : (PQueueOf T P)))
  => (:- (List T))
  (let (e pq.e)
    (let loop ((i (vector-ref e 0) :- :fixnum) (a []))
      (if (fxzero? i)
        a
        (loop (fx- i 1) (cons (cdr (vector-ref e i)) a))))))

;; heap operations
;; the heap is stored in a resizable vector, with the heap size in the first element
;; this allows us to use 1-based indexing for array operations (cf CLR)
;; the elements of the vector are pairs, with priority as the car and the value as the cdr
(def (heap-size (e : :vector))
  => :fixnum
  (:- (vector-ref e 0) :fixnum))

(def (heap-size-set! (e : :vector) (sz : :fixnum))
  (vector-set! e 0 sz))

(def (heap-top (e : :vector))
  => :t
  (cdr (vector-ref e 1)))

(def (heap-prio (e : :vector) (i : :fixnum))
  => :t
  (car (vector-ref e i)))

(def (heap-parent (i : :fixnum))
  => :fixnum
  (fxquotient i 2))

(def (heap-left (i : :fixnum))
  => :fixnum
  (fx* i 2))

(def (heap-right (i : :fixnum))
  => :fixnum
  (fx+ (heap-left i) 1))

(def (heap-pop! (e : :vector) (cmp : :procedure))
  (let* ((sz (heap-size e))
         (sz-1 (fx- sz 1)))
    (set! (heap-size e) sz-1)
    (unless (fxzero? sz-1)
      (vector-set! e 1 (vector-ref e sz))
      (let lp ((i 1 :- :fixnum))
        (let* ((l (heap-left i))
               (r (heap-right i))
               (xchg
                (if (and (fx<= l sz-1)
                         (cmp (heap-prio e l)
                              (heap-prio e i)))
                  l i))
               (xchg
                (if (and (fx<= r sz-1)
                         (cmp (heap-prio e r)
                              (heap-prio e xchg)))
                  r xchg)))
          (when (not (fx= xchg i))
            (heap-swap! e xchg i)
            (lp xchg)))))))

(def (heap-push! (e : :vector) (cmp : :procedure) prio obj)
  => :vector
  (let* ((sz (heap-size e))
         (sz+1 (fx+ sz 1))
         (e (heap-resize! e sz+1)))
    (vector-set! e sz+1 (cons prio obj))
    (let lp ((i sz+1 :- :fixnum))
      => :vector
      (using (e :- :vector)
        (if (fx> i 1)
          (let (parent (heap-parent i))
            (if (cmp (heap-prio e i)
                     (heap-prio e parent))
              (begin
                (heap-swap! e parent i)
                (lp parent))
              e))
          e)))))

(def (heap-swap! (e : :vector) (i : :fixnum) (j : :fixnum))
  => :void
  (vector-swap! e i j))

(def (heap-resize! (e : :vector) (sz+1 : :fixnum))
  => :vector
  (let (len (vector-length e))
    (if (fx< sz+1 len)
      (begin
        (set! (heap-size e) sz+1)
        e)
      (let* ((new-len (or (##fx+? len (fxquotient len 2))
                          (raise-context-error heap-resize! "priority queue is too large" len)))
             (new (make-vector new-len)))
        (set! (heap-size new) sz+1)
        (##subvector-move! e 1 len new 1)
        new))))
