;;; -*- Gerbil -*-
;;; © vyzo
;;; interface unit-test
(import :std/test
        :std/interface
        (only-in :gerbil/runtime/error contract-violation-error?)
        (only-in :gerbil/runtime/interface interface-descriptor-methods interface-instance
                 interface-subclass?
                 resolve-interface-prototype with-prototype))
(export interface-test)

(defstruct X (x))
(defclass (Y X) (y)
  constructor: :init!)

(defmethod {:init! Y}
  (lambda (self x y: y)
    (set! (X-x self) x)
    (set! (@ self y) y)))

(interface A
  (a x))
(interface B
  (b x))
(interface (C A B)
  (c x))

(defmethod {a X}
  (lambda (self arg) (+ (X-x self) arg))
  interface: A)
(defmethod {b X}
  (lambda (self arg) (- (X-x self) arg))
  interface: B)
(defmethod {c X}
  (lambda (self arg) (* (X-x self) arg))
  interface: C)

(defmethod {a Y}
  (lambda (self arg)
    (* (+ (X-x self) arg) (Y-y self)))
  interface: A)
(defmethod {b Y}
  (lambda (self arg)
    (* (- (X-x self) arg) (Y-y self)))
  interface: B)
(defmethod {c Y}
  (lambda (self arg)
    (* (X-x self) (Y-y self) arg))
  interface: C)

(defstruct DynamicOnly ())
(defmethod {a DynamicOnly} (lambda (self x) x))

(interface KeywordMethod
  (combine (a : :fixnum) (b : :fixnum)
           scale: (scale 2 : :fixnum))
  => :fixnum)

(defmethod {combine X}
  (lambda (self a b scale: scale)
    (fx* (fx+ a b) scale))
  interface: KeywordMethod)

(@implement KeywordMethod X)
(defcall-interface-method KeywordMethod combine (combine-default obj a b))

(interface RestMethods
  (collect . args) => List
  (prepend (first : :fixnum) . args) => List)

(defmethod {collect X}
  (lambda (self . args) (cons (X-x self) args))
  interface: RestMethods)
(defmethod {prepend X}
  (lambda (self first . args) (cons first args))
  interface: RestMethods)
(@implement RestMethods X)

(definterface-extension-method RestMethods (extend self . args) => List
  (apply RestMethods-collect self args))
(definterface-extension-method RestMethods (extend-from self (first : :fixnum) . args) => List
  (cons first args))

;; Two interfaces named Probe: one imported under a prefix, one local.
(module probe-backend
  (export #t)
  (interface Probe (value (x : :fixnum)) => :fixnum)
  (definterface-extension-method Probe (twice self (x : :fixnum)) => :fixnum
    (fx* 2 (self.value x))))
(import (prefix-in probe-backend backend/))
(interface Probe (value) => :fixnum)
(definterface-extension-method Probe (twice self) => :fixnum
  (fx* 2 (self.value)))
;; This extension belongs to backend/Probe but is defined in its client.
(definterface-extension-method backend/Probe (triple self (x : :fixnum)) => :fixnum
  (fx* 3 (self.value x)))
(definterface-extension-method backend/Probe (again self) => backend/Probe self)
(defstruct ProbeImpl ())
(defmethod {value ProbeImpl}
  (lambda (self (x : :fixnum)) (fx+ x 1))
  interface: backend/Probe)
(defstruct ProbeFacade ((inner : backend/Probe)))
(defmethod {value ProbeFacade}
  (lambda (self) (self.inner.twice 20))
  interface: Probe)
(def (backend-probe (p : backend/Probe))
  (let (q (p.again))
    [(p.value 42) (p.twice 42) (q.triple 42)]))
(def (local-probe (p : Probe)) [(p.value) (p.twice)])

(def interface-test
  (test-suite "test :std/interface"
    (test-case "late method binding preserves unrelated interface prototypes"
      (defstruct CacheBase () abstract: #t)
      (defstruct (Item CacheBase) ())
      (defmethod {a Item} (lambda (_ x) x) interface: A)
      (@implement A Item)
      (let (item (Item))
        (def (a-prototype)
          (let ((values prototype _) (resolve-interface-prototype (@interface-descriptor A) item))
            prototype))
        (let (before (a-prototype))
          (defmethod {b CacheBase} (lambda (_ x) x) interface: B)
          (check (B-b (B item) 42) => 42)
          (check (eq? before (a-prototype)) => #t))))
    (test-case "adapt a wrapper through its abstract superclass"
      (defstruct (Wrapper interface-instance) () abstract: #t)
      (defstruct (View Wrapper) ())
      (let* ((raw (make-X 10))
             (view (make-View raw)))
        (check (interface-subclass? View::t) => #t)
        (check (A-a (A view) 2) => 12)))
    (test-case "nullable interface binding"
      (def evaluations 0)
      (def bodies 0)
      (for-each
        (lambda (value)
          (using (obj (begin (set! evaluations (+ evaluations 1)) value) :? A)
            (set! bodies (+ bodies 1))
            (check (if obj (obj.a 1) #f) => (and value 2))
            (check (not obj) => (not value))))
        (list #f (A (make-X 1))))
      (check evaluations => 2)
      (check bodies => 2)
      (check (:? #f A) => #f)
      (check-exception (:? (make-X 1) A) contract-violation-error?)
      (check-exception (using (obj 42 :? A) obj) contract-violation-error?)
      (check-exception (using (obj #f :? A) (obj.?a 1)) contract-violation-error?))
    (test-case "prototype calls enforce the method contract on raw and wrapped receivers"
      (let (x (X 0))
        (for-each
         (lambda (obj)
           (check (combine-default obj 3 4) => 14)
           (check-exception (combine-default obj 3 "bad") contract-violation-error?))
         [x (KeywordMethod x)])))
    (test-case "typed method positional and keyword arguments"
      (using (obj (KeywordMethod (make-X 0)) : KeywordMethod)
        (check (obj.combine 3 4) => 14)
        (check (obj.combine 3 4 scale: 3) => 21)
        (check-exception (obj.combine 3 4 scale: "bad") contract-violation-error?)))

    (test-case "rest-only interface and extension methods"
      (using (obj (RestMethods (make-X 1)) : RestMethods)
        (check (obj.collect) => [1])
        (check (obj.collect 2 3) => [1 2 3])
        (check (RestMethods-collect obj) => [1])
        (check (&RestMethods-collect obj 2 3) => [1 2 3])
        (check (obj.extend) => [1])
        (check (obj.extend 2 3) => [1 2 3])
        (check (&RestMethods-extend obj 2 3) => [1 2 3])
        ;; A method used as a value must lift to its actual procedure.
        (for-each
         (lambda (proc)
           (check (proc obj) => [1])
           (check (apply proc obj [2 3]) => [1 2 3]))
         [RestMethods-collect &RestMethods-collect
          RestMethods-extend &RestMethods-extend])))

    (test-case "fixed arguments before rest retain their contracts"
      (using (obj (RestMethods (make-X 1)) : RestMethods)
        (check (obj.prepend 2) => [2])
        (check (obj.prepend 2 3 4) => [2 3 4])
        (check (obj.extend-from 2) => [2])
        (check (obj.extend-from 2 3 4) => [2 3 4])
        (check-exception (obj.prepend "bad") contract-violation-error?)
        (check-exception (obj.extend-from "bad") contract-violation-error?)
        (for-each
         (lambda (proc)
           (check (proc obj 2) => [2])
           (check (apply proc obj [2 3 4]) => [2 3 4]))
         [RestMethods-prepend &RestMethods-prepend
          RestMethods-extend-from &RestMethods-extend-from])
        (for-each
         (lambda (proc)
           (check-exception (proc obj "bad") contract-violation-error?))
         [RestMethods-prepend RestMethods-extend-from])))

    (test-case "dotted calls use the identity of the receiver's interface"
      (let* ((impl (backend/Probe (ProbeImpl)))
             (facade (Probe (ProbeFacade impl))))
        (check (backend-probe impl) => [43 86 129])
        (check (local-probe facade) => [42 84])))

    (test-case "a bare dynamic method cannot satisfy an interface"
      (let (obj (DynamicOnly))
        (check {obj.a 7} => 7)
        (check (is-A? obj) => #f)
        (check-exception (A obj) interface-cast-error?)))

    (test-case "failed casts report the missing method on cache hits"
      (defstruct Empty ())
      (def (missing-method thunk)
        (with-catch
          (lambda (e)
            (if (interface-cast-error? e)
              (pgetq method: (error-irritants e))
              (raise e)))
          thunk))
      (let* ((obj (Empty))
             (a (car (interface-descriptor-methods (@interface-descriptor A))))
             (descriptor (@interface-descriptor B))
             (b (car (interface-descriptor-methods descriptor))))
        (check (missing-method (cut A obj)) => a)
        (check (missing-method (cut A obj)) => a)
        (check (is-B? obj) => #f)
        (check (missing-method (cut B obj)) => b)
        (check (missing-method (cut resolve-interface-prototype descriptor obj)) => b)
        (check (missing-method (cut with-prototype descriptor obj void void)) => b)))

    (test-case "test dispatch"
      (def x (make-X 1))
      (def y (make-Y 1 y: 2))

      (check (is-A? x) => #t)
      (check (is-B? x) => #t)
      (check (is-C? x) => #t)

      (check (A-a (A x) 1) => 2)
      (check (B-b (B x) 1) => 0)
      (check (C-a (C x) 1) => 2)
      (check (C-b (C x) 1) => 0)
      (check (C-c (C x) 1) => 1)

      (check (is-A? y) => #t)
      (check (is-B? y) => #t)
      (check (is-C? y) => #t)

      (check (A-a (A y) 1) => 4)
      (check (B-b (B y) 1) => 0)
      (check (C-a (C y) 1) => 4)
      (check (C-b (C y) 1) => 0)
      (check (C-c (C y) 1) => 2))

    (test-case "test conversions"
      (def x (make-X 1))
      (def y (make-Y 1 y: 2))

      (def xa (A x))
      (def xb (B x))
      (def xc (C x))

      (def ya (A y))
      (def yb (B y))
      (def yc (C y))

      (check (A? xa) => #t)
      (check (B? xa) => #f)
      (check (C? xa) => #f)

      (check (A? xb) => #f)
      (check (B? xb) => #t)
      (check (C? xb) => #f)

      (check (A? xc) => #f)
      (check (B? xc) => #f)
      (check (C? xc) => #t)

      (check (A? ya) => #t)
      (check (B? ya) => #f)
      (check (C? ya) => #f)

      (check (A? yb) => #f)
      (check (B? yb) => #t)
      (check (C? yb) => #f)

      (check (A? yc) => #f)
      (check (B? yc) => #f)
      (check (C? yc) => #t)

      (check (B-b (B xa) 1) => 0)
      (check (C-a (C xb) 1) => 2)
      (check (C-b (C xb) 1) => 0)
      (check (C-c (C xb) 1) => 1)
      (check (A-a (A xc) 1) => 2)

      (check (B-b (B ya) 1) => 0)
      (check (C-a (C yb) 1) => 4)
      (check (C-b (C yb) 1) => 0)
      (check (C-c (C yb) 1) => 2)
      (check (A-a (A yc) 1) => 4))))
