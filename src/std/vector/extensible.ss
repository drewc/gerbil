;;; -*- gerbil -*-
;;; © fare, vyzo
(export ExtensibleVectorOf
        ExtensibleVector
        make-ExtensibleVector
        ExtensibleVector?
        ExtensibleVector-fill-pointer
        vector->ExtensibleVector ExtensibleVector->vector
        list->ExtensibleVector ExtensibleVector->list
        memoize-recursive-sequence
        ExtensibleVector-ref ExtensibleVector-set! ExtensibleVector-ref-set!
        ExtensibleVector-extend! ExtensibleVector-push!
        (rename: ExtensibleVector-set-fill-pointer! ExtensibleVector-fill-pointer-set!)

        make-ExtensibleU8Vector ExtensibleU8Vector? ExtensibleU8Vector-fill-pointer
        u8vector->ExtensibleU8Vector ExtensibleU8Vector->u8vector
        string->ExtensibleU8Vector
        ExtensibleU8Vector-ref ExtensibleU8Vector-set! ExtensibleU8Vector-ref-set!
        ExtensibleU8Vector-extend! ExtensibleU8Vector-push!
        (rename: ExtensibleU8Vector-set-fill-pointer! ExtensibleU8Vector-fill-pointer-set!)

        make-ExtensibleBitVector ExtensibleBitVector? ExtensibleBitVector-fill-pointer
        bits->ExtensibleBitVector ExtensibleBitVector->bits
        ExtensibleBitVector-set? ExtensibleBitVector-ref ExtensibleBitVector-set!
        ExtensibleBitVector-ref-set! ExtensibleBitVector-extend! ExtensibleBitVector-push!
        (rename: ExtensibleBitVector-set-fill-pointer! ExtensibleBitVector-fill-pointer-set!))

;; simple extensible vectors, byte-vectors, and bit-vectors
;; they double their size each time they need to grow,
;; or you can insist on controlling what size they grow to.

(import
  :std/error
  :std/vector/u8vector
  :std/number/misc)

(declare (not safe))

(deftemplate {T} ExtensibleVectorOf
  (struct ()
    ((vector : (Vector T))
     (length : :fixnum))
    transparent: #t
    constructor: :init!
    final: #t))

(definstance ExtensibleVector (ExtensibleVectorOf :t))

(defstruct ExtensibleU8Vector ((u8vector : :u8vector)
                               (fill-pointer : :fixnum))
  transparent: #t
  constructor: :init!)

(defstruct ExtensibleBitVector ((bits : :u8vector)
                                (fill-pointer : :fixnum))
  transparent: #t
  constructor: :init!)

(def {T} (init-vector! (self : (ExtensibleVectorOf T))
                       (v    : :vector)
                       (fp   :~ (in-range-inclusive? 0 (vector-length v)) :- :fixnum))
  ;; The concrete slot contract checks the supplied storage once.
  (set! self.vector v)
  (set! self.length fp))

(defmethod {:init! ExtensibleVectorOf::template} init-vector!)

(defmethod {:init! ExtensibleU8Vector}
  (lambda (self (bytes : :u8vector) (fp :~ nonnegative-fixnum? :- :fixnum))
    (set! self.u8vector bytes)
    (set! self.fill-pointer fp)))

(defmethod {:init! ExtensibleBitVector}
  (lambda (self (bytes : :u8vector) (fp :~ nonnegative-fixnum? :- :fixnum))
    (set! self.bits bytes)
    (set! self.fill-pointer fp)))

(def {T :> Result : (ExtensibleVectorOf T) := ExtensibleVector}
  (vector->ExtensibleVector (v : :vector))
  => Result
  (Result v (vector-length v)))

(def {T :> Result : (ExtensibleVectorOf T) := ExtensibleVector}
  (list->ExtensibleVector (l :^ (List T)))
  => Result
  (let (v (list->vector l))
    (Result v (vector-length v))))

(def {T} (ExtensibleVector-fill-pointer (e : (ExtensibleVectorOf T)))
  => :fixnum
  e.length)

;; Indexed operations can also address reserved slots past the fill pointer.
(def {T} (ExtensibleVector-ref (e : (ExtensibleVectorOf T))
                              (i :~ (in-range? 0 (vector-length e.vector)) :- :fixnum))
  => (:- T)
  (vector-ref e.vector i))

(def {T} (ExtensibleVector-set! (e : (ExtensibleVectorOf T))
                               (i :~ (in-range? 0 (vector-length e.vector)) :- :fixnum)
                               (x : T))
  => :void
  (vector-set! e.vector i x)
  (void))

(defalias ExtensibleVector-ref-set! ExtensibleVector-set!)

(def {T} (grow-vector! (e  : (ExtensibleVectorOf T))
                       (ll : :fixnum)
                       (iv : T))
  (let* ((v e.vector)
         (vv (make-vector ll iv)))
    (vector-copy! vv 0 v 0 (vector-length v))
    ;; Both the old storage and the fill value already satisfy T.
    (&ExtensibleVectorOf::template-unchecked-vector-set! e vv)
    (void)))

(def {T} (ExtensibleVector-extend! (e  : (ExtensibleVectorOf T))
                                  (ll :~ nonnegative-fixnum? :- :fixnum)
                                  (iv #f))
  => :void
  (when (> ll (vector-length e.vector))
    (grow-vector! e ll iv)))

(def {T} (ExtensibleVector-set-fill-pointer! (e  : (ExtensibleVectorOf T))
                                            (fp :~ nonnegative-fixnum? :- :fixnum)
                                            (iv #f)
                                            (extend #t))
  => (Maybe :fixnum)
  (cond
   ((<= fp (vector-length e.vector))
    (set! e.length fp)
    fp)
   ((or (eq? extend #t) (and (fixnum? extend) (< 0 extend)))
    (grow-vector! e (if (eq? extend #t)
                      (fxarithmetic-shift 1 (max 4 (integer-length fp)))
                      (fx+ extend fp))
                  iv)
    (set! e.length fp)
    fp)
   (else #f)))

(def {T} (ExtensibleVector-push! (e : (ExtensibleVectorOf T))
                                (x : T)
                                (iv (if (ExtensibleVector? e) #f x))
                                (extend #t))
  => (Maybe :fixnum)
  (let (i e.length)
    (and (__ExtensibleVector-set-fill-pointer! e (fx1+ i) iv extend)
         (begin
           (vector-set! e.vector i x)
           i))))

(def {T} (ExtensibleVector->vector (e : (ExtensibleVectorOf T)))
  => (:- (Vector T))
  (vector-copy e.vector 0 e.length))

(def {T} (ExtensibleVector->list (e : (ExtensibleVectorOf T)))
  => (:- (List T))
  (vector->list e.vector 0 e.length))

;; Publish only completed entries. Recursive calls can read the entire
;; previous prefix, and a failed computation leaves the next index free.
(def {T} (memoize-recursive-sequence (fun : (Fn (:fixnum) T))
                                    init: (init :^ (List T) := [])
                                    cache: (cache : (ExtensibleVectorOf T) := (list->ExtensibleVector init)))
  => (:- (Fn (:fixnum) T))
  (lambda ((n :~ nonnegative-fixnum? :- :fixnum))
    (let loop ()
      (let (i cache.length)
        (if (< n i)
          (vector-ref cache.vector n)
          (let (v (fun i))
            ;; The contract on fun checks its result against the cache.
            (__ExtensibleVector-push! cache v)
            (if (= i n) v (loop))))))))

(def (u8vector->ExtensibleU8Vector (b : :u8vector)) => ExtensibleU8Vector
  (make-ExtensibleU8Vector b (u8vector-length b)))

(def (string->ExtensibleU8Vector (s : :string)) => ExtensibleU8Vector
  (__u8vector->ExtensibleU8Vector (string->utf8 s)))

(def (ExtensibleU8Vector-ref (e : ExtensibleU8Vector)
                             (i :~ (in-range? 0 (##u8vector-length e.u8vector)) :- :fixnum))
  (##u8vector-ref e.u8vector i))

(def (ExtensibleU8Vector-set! (e : ExtensibleU8Vector)
                              (i :~ (in-range? 0 (##u8vector-length e.u8vector)) :- :fixnum)
                              (x :~ uint8? :- :fixnum))
  (##u8vector-set! e.u8vector i x)
  (void))

(defalias ExtensibleU8Vector-ref-set! ExtensibleU8Vector-set!)

(def (ExtensibleU8Vector-extend! (e : ExtensibleU8Vector)
                                 (ll :~ nonnegative-fixnum? :- :fixnum)
                                 (iv :~ uint8? : :fixnum := 0))
  (let (b e.u8vector)
    (when (> ll (u8vector-length b))
      (let (bb (make-u8vector ll iv))
        (set! e.u8vector bb)
        (subu8vector-move! b 0 e.fill-pointer bb 0)
        (void)))))

(def (ExtensibleU8Vector-set-fill-pointer! (e : ExtensibleU8Vector)
                                           (fp :~ nonnegative-fixnum? :- :fixnum)
                                           (iv :~ uint8? :- :fixnum := 0)
                                           (extend #t))
  (let (l (u8vector-length e.u8vector))
    (let/cc return
      (when (> fp l)
        (unless (or (eq? extend #t) (and (fixnum? extend) (< 0 extend)))
          (return #f))
        (__ExtensibleU8Vector-extend! e (if (eq? extend #t)
                                 (fxarithmetic-shift 1 (max 4 (integer-length fp)))
                                 (fx+ extend fp))
                             iv))
      (set! e.fill-pointer fp)
      fp)))

(def (ExtensibleU8Vector-push! (e : ExtensibleU8Vector)
                               x
                               (iv :~ uint8? :- :fixnum := 0)
                               (extend #t))
  (let (i e.fill-pointer)
    (def bb (cond
             ((u8vector? x) x)
             ((uint8? x) (make-u8vector 1 x))
             ((string? x) (string->utf8 x))))
    (def ll (u8vector-length bb))
    (and (ExtensibleU8Vector-set-fill-pointer! e (+ i ll) iv extend)
         (begin
           (subu8vector-move! bb 0 ll e.u8vector i)
           i))))

(def (ExtensibleU8Vector->u8vector (e : ExtensibleU8Vector)) => :u8vector
  (subu8vector e.u8vector 0 e.fill-pointer))

(def (ExtensibleU8Vector->string (e : ExtensibleU8Vector)) => :string
  (utf8->string (__ExtensibleU8Vector->u8vector e)))

;; u8vector as extensible bit vectors in little-endian way

(def (bits->ExtensibleBitVector (b : :integer) (l :~ nonnegative-fixnum? :- :fixnum))
  (let* ((ll (n-bits->n-u8 l))
         (bb (make-u8vector ll 0)))
    (u8vector-uint-set! bb 0 b little ll)
    (make-ExtensibleBitVector bb l)))

(def (ExtensibleBitVector-set? (e : ExtensibleBitVector)
                               (i :~ (in-range? 0 (fxarithmetic-shift (##u8vector-length e.bits) 3)) :- :fixnum))
  => :boolean
  (bit-set? (fxand i 7) (##u8vector-ref e.bits (fxarithmetic-shift i -3))))

(def (ExtensibleBitVector-ref (e : ExtensibleBitVector)
                              (i :~ (in-range? 0 (fxarithmetic-shift (##u8vector-length e.bits) 3)) :- :fixnum))
  => :fixnum
  (if (__ExtensibleBitVector-set? e i) 1 0))

(def (ExtensibleBitVector-set! (e : ExtensibleBitVector)
                               (i :~ (in-range? 0 (fxarithmetic-shift (##u8vector-length e.bits) 3)) :- :fixnum)
                               (x :~ uint1? :- :fixnum))
  (let* ((ii (fxarithmetic-shift i -3))
         (bit (fxarithmetic-shift 1 (fxand i 7)))
         (b e.bits)
         (y (##u8vector-ref b ii)))
    (##u8vector-set! b ii (if (fxzero? x) (fxand y (fxnot bit)) (fxior y bit)))
    (void)))

(defalias ExtensibleBitVector-ref-set! ExtensibleBitVector-set!)

(def (ExtensibleBitVector-extend! (e : ExtensibleBitVector)
                                  (ll :~ nonnegative-fixnum?)
                                  (iv :~ uint1? :- :fixnum := 0))
  (let ((b e.bits)
        (bl (n-bits->n-u8 ll)))
    (when (fx> bl (u8vector-length b))
      (let (bb (make-u8vector bl (if (fxzero? iv) 0 255)))
        (set! (ExtensibleBitVector-bits e) bb)
        (subu8vector-move! b 0 (n-bits->n-u8 e.fill-pointer) bb 0)
        (void)))))

(def (ExtensibleBitVector-set-fill-pointer! (e : ExtensibleBitVector)
                                            (fp :~ nonnegative-fixnum?)
                                            (iv :~ uint1? :- :fixnum := 0)
                                            (extend #t)) => (Maybe :fixnum)
  (let ((l (u8vector-length e.bits))
        (bl (n-bits->n-u8 fp)))
    (let/cc return
      (when (fx> bl l)
        (unless (or (eq? extend #t) (and (fixnum? extend) (< 0 extend)))
          (return #f))
        (__ExtensibleBitVector-extend! e (if (eq? extend #t)
                             (fxarithmetic-shift 1 (max 6 (integer-length fp)))
                             (fx+ extend fp))
                         iv))
      (set! e.fill-pointer fp)
      fp)))

(def (ExtensibleBitVector-push! (e : ExtensibleBitVector)
                                (x :~ uint1? :- :fixnum)
                                (iv :~ uint1? :- :fixnum := 0)
                                (extend #t)) => (Maybe :fixnum)
  (let (i e.fill-pointer)
    (and (__ExtensibleBitVector-set-fill-pointer! e (fx1+ i) iv extend)
         (begin
           (__ExtensibleBitVector-set! e i x)
           i))))

(def (ExtensibleBitVector->bits (e : ExtensibleBitVector)) => :integer
  (let (l e.fill-pointer)
    (clear-bit-field (modulo (- l) 8) l
                     (u8vector-uint-ref e.bits 0 little (n-bits->n-u8 l)))))
