;;; -*- Gerbil -*-
;;; © vyzo
;;; MOP tests
(import :std/test
        (only-in :gerbil/runtime/mop class-slot-ref class-slot-set!))
(export mop-dispatch-test)

(defclass A ())
(defclass (B A) ())
(defclass (C A) ())
(defclass (D B C) ())

(defclass Left ((a : :fixnum)))
(defclass Right ((b : :fixnum)))
(defclass (Joined Left Right) ((c : :fixnum)))

;; The :init! method gives the constructor its signature, without self.
(defstruct InitPoint ((x : :fixnum) (y : :fixnum))
  constructor: :init!
  final: #t)
(defmethod {:init! InitPoint}
  (lambda (self (x : :fixnum) (y :? :fixnum := 0))
    (set! self.x x)
    (set! self.y y)))

;; the formals and result of each arm of a binding's signature, or #f
(defsyntax (signature-of stx)
  (def (arm-repr arm)
    [(map (lambda (formal) (syntax->datum (slot-ref formal 'name)))
          (slot-ref arm 'formals))
     (syntax->datum (slot-ref arm 'result))])
  (syntax-case stx ()
    ((_ id)
     (let (type (runtime-binding-type (resolve-identifier #'id)))
       (with-syntax ((repr (and type (map arm-repr (slot-ref type 'arms)))))
         #''repr)))))

(def mop-dispatch-test
  (test-suite "MOP dispatch"
    (test-case "class-of distinguishes vectors, user classes and Gambit shadow classes"
      (let (objects [(A) '#(1 2) (current-thread) (B) (vector) (A)])
        (check (map class-of objects)
               => [A::t vector::t thread::t B::t vector::t A::t])
        (check (map sequence? objects) => [#f #t #f #f #t #f])
        (check (map builtin-subtyped? objects) => [#f #t #t #f #t #f])))

    (test-case "an :init! method gives the constructor its signature"
      (check (signature-of make-InitPoint) => '(((x y) InitPoint)))
      (check (InitPoint-y (make-InitPoint 3)) => 0)
      (check (InitPoint-y (make-InitPoint 3 4)) => 4))

    (test-case "typed constructor follows descriptor order for sibling mixins"
      (let (v (Joined a: 10 b: 20 c: 30))
        (check (Left-a v) => 10)
        (check (Right-b v) => 20)
        (check (Joined-c v) => 30)))

    (test-case "class slot lookup uses the receiver's layout"
      (let (v (Joined a: 10 b: 20 c: 30))
        (check (class-slot-ref Left::t v 'c) => 30)
        (class-slot-set! Left::t v 'c 31)
        (check (Joined-c v) => 31)
        (check (with-catch error-message (cut class-slot-ref Left::t v 'missing))
               => "Cannot find slot")
        (check (with-catch error-message (cut class-slot-set! Left::t v 'missing 0))
               => "Cannot find slot")
        (check (with-catch error-message (cut class-slot-ref A::t v 'c))
               => "not an instance")
        (check (with-catch error-message (cut class-slot-set! Left::t #f 'a 0))
               => "not an instance")))

    (test-case "class accessor for an inherited struct field"
      (defstruct Base (x))
      (defclass (Child Base) (y))
      (let ((get-x (make-class-slot-accessor Child::t 'x))
            (set-x! (make-class-slot-mutator Child::t 'x))
            (v (Child x: 10 y: 20)))
        (check (get-x v) => 10)
        (set-x! v 11)
        (check (get-x v) => 11)
        (check (Child-y v) => 20)))

    (test-case "bottom methods"
      (defmethod {identify :t}
        (lambda (obj) 't))
      (defmethod {identify :object}
        (lambda (obj) 'object))
      (check {identify (A)} => 'object)
      (check {identify (B)} => 'object)
      (check {identify (C)} => 'object)
      (check {identify (D)} => 'object)
      (check {identify '(1 2 3)} => 't)
      (check {identify (current-thread)} => 't))

    (test-case "class methods"
      (defmethod {identify A}
        (lambda (obj) 'A))
      (check {identify (A)} => 'A)
      (check {identify (B)} => 'A)
      (check {identify (C)} => 'A)
      (check {identify (D)} => 'A)

      (defmethod {identify C}
        (lambda (obj) 'C))
      (check {identify (A)} => 'A)
      (check {identify (B)} => 'A)
      (check {identify (C)} => 'C)
      (check {identify (D)} => 'C)

      (defmethod {identify D}
        (lambda (obj) 'D))
      (check {identify (A)} => 'A)
      (check {identify (B)} => 'A)
      (check {identify (C)} => 'C)
      (check {identify (D)} => 'D))

    (test-case "system classes are abstract"
      (for-each
       (lambda (klass)
         (check (class-type-abstract? klass) => #t)
         (check (with-catch error-message (cut new-instance klass))
                => "cannot instantiate abstract class"))
       [t::t (class-of 1) (class-of (current-thread))]))

    (test-case "system class methods"
      (defmethod {identify :pair}
        (lambda (obj) 'pair))
      (defmethod {identify :null}
        (lambda (obj) 'null))
      (defmethod {identify :number}
        (lambda (obj) 'number))
      (defmethod {identify :fixnum}
        (lambda (obj) 'fixnum))

      (check {identify '(1 2 3)} => 'pair)
      (check {identify '(a . b)} => 'pair)
      (check {identify '()} => 'null)
      (check {identify 1} => 'fixnum)
      (check {identify 1.0} => 'number))

    (test-case "shadow class method"
      (defmethod {identify :thread}
        (lambda (obj) 'thread))

      (check {identify (current-thread)} => 'thread))

    (test-case "equality"
      ;; Equality without inheritance
      (defstruct a (x) transparent: #f) ;; transparent is the new default
      (let (x (a 4)) (check (equal? x x) => #t))
      (check (equal? (a 4) (a 4)) => #f)
      (check (equal? (a 4) (a 5)) => #f)
      (defstruct b (x) transparent: #t) ;; transparent implies equal
      (check (equal? (b 4) (b 4)) => #t)
      (check (equal? (b 4) (b 5)) => #f)
      (defstruct c (x) equal: #t transparent: #f) ;; equal: objects are equal if same slots
      (check (equal? (c 4) (c 4)) => #t)
      (check (equal? (c 4) (c 5)) => #f)
      (defstruct d (x) equal: #f transparent: #f) ;; opaque: only eq? objects are equal!
      (let (x (d 4)) (check (equal? x x) => #t))
      (check (equal? (d 4) (d 4)) => #f)
      (check (equal? (d 4) (d 5)) => #f)
      (defstruct e (x y) equal: (x)) ;; equality comparison with a single slot
      (check (equal? (e 1 2) (e 1 2)) => #t)
      (check (equal? (e 1 2) (e 1 3)) => #t)
      (check (equal? (e 2 2) (e 1 2)) => #f)
      (defstruct f (x y) equal: ()) ;; not opaque, but no slots to compare: all objects are equal!
      (check (equal? (f 5 6) (f 7 8)) => #t)
      (defstruct f2 (x y) equal: #f) ;; equal: #f is opaque, regardless of transparent: default
      (check (equal? (f2 5 6) (f2 7 8)) => #f)
      (defstruct g (x y) equal: #t) ;; equality comparison with two slots
      (check (equal? (g 1 2) (g 1 2)) => #t)
      (check (equal? (g 1 2) (g 1 3)) => #f)
      (check (equal? (g 2 2) (g 1 2)) => #f)
      ;; Now with inheritance. Opacity is sticky: once an ancestor is opaque (eq?
      ;; subsumes every per-slot test), no descendant can lift it by declaring its
      ;; own equal:/transparent: -- such a declaration becomes moot.
      (defstruct (D d) (y)) ;; inherit from opaque, remain opaque
      (check (equal? (D 1 2) (D 1 2)) => #f)
      (defstruct (DD d) (y) equal: #t) ;; inherit from opaque: equal: #t here is moot, still opaque
      (check (equal? (DD 0 1) (DD 0 1)) => #f)
      (check (equal? (DD 0 2) (DD 1 2)) => #f)
      (check (equal? (DD 0 2) (DD 0 3)) => #f)
      (check (equal? (DD 0 2) (DD 1 3)) => #f)
      (defstruct (DDD d) () equal: #t) ;; inherit from opaque: equal: #t here is moot, still opaque
      (check (equal? (DDD 1) (DDD 2)) => #f)
      (defstruct (C c) (y) equal: #t) ;; inherit from equal, remain equal
      (check (equal? (C 1 2) (C 1 2)) => #t)
      (check (equal? (C 1 2) (C 1 3)) => #f)
      (check (equal? (C 1 2) (C 0 2)) => #f)
      (defstruct (CC c) (y) equal: #f) ;; equal: #f here makes CC itself opaque, even though c isn't
      (check (equal? (CC 0 1) (CC 0 1)) => #f)
      (check (equal? (CC 0 2) (CC 1 2)) => #f)
      (check (equal? (CC 0 2) (CC 0 3)) => #f)
      (check (equal? (CC 0 2) (CC 1 3)) => #f))))

(export class-of-test)

(def class-of-test
  (test-suite "class-of"
    (def (check-class obj id)
      (check (##type-name (class-of obj)) => id))

    (test-case "numbers"
      (check-class 1 'fixnum)
      (check-class (expt 2 80) 'bignum)
      (check-class 1/2 'ratnum)
      (check-class +i 'cpxnum)
      (check (memq (##type-name (class-of 1.5)) '(stflonum haflonum)) ? true))

    (test-case "special objects"
      (check-class #\a 'char)
      (check-class '() 'null)
      (check-class #t 'true)
      (check-class #f 'false)
      (check-class #!void 'void)
      (check-class #!eof 'eof)
      (check-class #!optional 'optional)
      (check-class #!rest 'rest)
      (check-class #!key 'key))

    (test-case "subtyped objects"
      (check-class '(1) 'pair)
      (check-class 'a 'symbol)
      (check-class a: 'keyword)
      (check-class "a" 'string)
      (check-class (vector) 'vector)
      (check-class (box 1) 'box)
      (check-class (values 1 2) 'values)
      (check-class car 'procedure)
      (check-class (lambda (x) x) 'procedure)
      (check-class (delay (list 1)) 'promise)
      (check-class (make-will (list 1) void) 'weak)
      (check-class (u8vector 1) 'u8vector)
      (check-class (s8vector 1) 's8vector)
      (check-class (u16vector 1) 'u16vector)
      (check-class (s16vector 1) 's16vector)
      (check-class (u32vector 1) 'u32vector)
      (check-class (s32vector 1) 's32vector)
      (check-class (u64vector 1) 'u64vector)
      (check-class (s64vector 1) 's64vector)
      (check-class (f32vector 1.) 'f32vector)
      (check-class (f64vector 1.) 'f64vector))

    (test-case "structures"
      (check (class-of (A)) => A::t)
      (check (class-of A::t) => class::t)
      (check-class (current-thread) 'thread)
      (check-class (make-table) 'table))

    (test-case "predicates"
      (check (map immediate? [1 #\a #f #!void "a" '(1) 'a]) => [#t #t #t #t #f #f #f])
      (check (map atom? [#f '() #!eof #\a 1 "a"]) => [#t #t #t #f #f #f])
      (check (map (lambda (x) (and (sequence? x) #t))
                  ["a" (u8vector) (vector) (vector 1) '(1) 1])
             => [#t #t #t #t #f #f])
      (check (map (lambda (x) (and (builtin-subtyped? x) #t))
                  ["a" (vector 1) (A) '(1) 1])
             => [#t #t #f #t #f])
      (check (map (lambda (x) (and (hvector? x) #t))
                  [(u8vector) (f64vector) (vector) "a"])
             => [#t #t #f #f])
      (check (weak? (make-will (list 1) void)) => #t)
      (check (weak? (list 1)) => #f))))
