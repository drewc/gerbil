;;; -*- Gerbil -*-
;;; © vyzo
;;; binary serde texts
(import :std/test
        :std/error
        :std/io
        ./interface
        (only-in ./util load-class)
        ./scan
        ./serialize
        ./deserialize
        ./marshal
        ./unmarshal
        ./serde-test-support)
(export binary-serde-test)

(defsyntax-case check-marshal-unmarshal (?)
  ((_ obj)
   (syntax/loc stx
     (check (unmarshal (marshal obj)) => obj)))
  ((_ obj ? pred)
   (syntax/loc stx
     (check (unmarshal (marshal obj)) ? pred))))

(def binary-serde-test
  (test-suite "binary serde"
    (test-case "native records"
      (check-exception (marshal (make-mutex)) ContractViolation?)
      (check-exception (marshal [(make-condition-variable)]) ContractViolation?)
      ;; The descriptor's id is interned, but has no corresponding global.
      (let (klass (class-of (make-condition-variable)))
        (check-exception (load-class (symbol->string (class-type-id klass)))
                         ContractViolation?)))
    (test-case "numbers"
      (check-marshal-unmarshal 1234)
      (check-marshal-unmarshal 12345678901234567890)
      (check-marshal-unmarshal -1234)
      (check-marshal-unmarshal -12345678901234567890)
      (check-marshal-unmarshal 3.333)
      (check-marshal-unmarshal -3.333)
      (check-marshal-unmarshal 1/3)
      (check-marshal-unmarshal -1/3)
      (check-marshal-unmarshal 1+3i)
      (check-marshal-unmarshal 1-3i)
      (check-marshal-unmarshal +i)
      (check-marshal-unmarshal -i)
      (check-marshal-unmarshal +inf.0)
      (check-marshal-unmarshal -inf.0)
      (check-marshal-unmarshal +nan.0 ? nan?))
    (test-case "symbolic"
      (check-marshal-unmarshal 'foo)
      (check-marshal-unmarshal foo:))
    (test-case "strings"
      (check-marshal-unmarshal "the quick brown fox jumped over the fence")
      (check-marshal-unmarshal "")
      (check-marshal-unmarshal "café 中文 \U0001F600")
      ;; Following fields must not be consumed as extra UTF-8 characters.
      (check-marshal-unmarshal
       (list "café 中文 \U0001F600" 42
             (string->symbol "élan") 43
             (string->keyword "中文") 44 "")))
    (test-case "truncated bytevectors and text"
      (for-each
       (lambda (obj)
         (let* ((bytes (marshal obj))
                (size (u8vector-length bytes)))
           (let loop ((end 0))
             (when (< end size)
               (check-exception (unmarshal (subu8vector bytes 0 end)) io-error?)
               (loop (+ end 1))))))
       (list #u8(1 2 255) "ascii" "café 中文 \U0001F600"
             (string->symbol "élan") (string->keyword "中文"))))
    (test-case "lists"
      (check-marshal-unmarshal [])
      (check-marshal-unmarshal '(1 . 2))
      (check-marshal-unmarshal '(1 2 3))
      (check-marshal-unmarshal '(1 2 3 . 4))
      (check-marshal-unmarshal (iota 1000)))
    (test-case "dotted lists inside other objects"
      (check-marshal-unmarshal '((1 . 2) 3))
      (check-marshal-unmarshal '#((1 . 2) 3))
      (check-marshal-unmarshal '((a . 1) (b . "two") (c 3 . 4))))
    (test-case "shared tails"
      (for-each
        (lambda (tail)
          (for-each
            (lambda (obj)
              (let (copy (unmarshal (marshal obj)))
                (check copy => obj)
                (check (eq? (cdr (vector-ref copy 0)) (vector-ref copy 1)) => #t)))
            [(vector (cons 1 tail) tail) (vector (cons 1 tail) tail (cons 2 tail))]))
        [(list 2 3) (cons 2 3) (vector 2 3) (string #\a #\b)]))
    (test-case "the number of bytes"
      (for-each
        (lambda (obj)
          (let* ((writer (open-buffered-writer #f))
                 (wrote (BufferedWriter-serialize writer obj (marshal-context))))
            (check wrote => (u8vector-length (get-memory-output-u8vector writer)))))
        (let (shared (list 1 2 3))
          [[] '(1) '(1 . 2) (iota 10) '((1 2) (3 (4 5)) . 6)
           [shared shared] (cons shared shared)
           (vector) (vector 1) (vector 1 2 3) (vector shared '(4 5) shared)
           (u8vector) (u8vector 1) (u8vector 1 2 3) "abc"])))
    (test-case "sharing uses identity, including in DAG mode"
      (let* ((x (list 1))
             (y (list 1))
             (data (vector x x y)))
        (for-each
         (lambda (dag?)
           (let (v (unmarshal (marshal data (marshal-context dag: dag?))
                               (unmarshal-environment dag: dag?)))
             (check (eq? (vector-ref v 0) (vector-ref v 1)) => #t)
             (check (eq? (vector-ref v 0) (vector-ref v 2)) => #f)))
         [#t #f])))
    (test-case "without compression only cycles need anchors"
      (let ((ctx (marshal-context))
            (x (list 1))
            (cycle (vector #f)))
        (set! (ScanContext-compress? (WriteContext-scan ctx)) #f)
        (vector-set! cycle 0 cycle)
        (let* ((v (unmarshal (marshal (vector x x cycle) ctx)))
               (y (vector-ref v 2)))
          (check (eq? (vector-ref v 0) (vector-ref v 1)) => #f)
          (check (eq? (vector-ref y 0) y) => #t))))
    (test-case "nested dotted lists consume their closing marker"
      (check-marshal-unmarshal '(("/app/*" . 3) ("/app/db" . 1)))
      (check-marshal-unmarshal '#((a . b) following (c . (d . e))))
      (let* ((bytes (marshal '(a . b)))
             (size (u8vector-length bytes)))
        (check-exception (unmarshal (subu8vector bytes 0 (- size 1))) io-error?)
        (u8vector-set! bytes (- size 1) 0)
        (check-exception (unmarshal bytes) io-error?)))
    (test-case "cyclic lists"
      (let (x [1 . #f])
        (check-marshal-unmarshal x)
	(set-cdr! x x)
        (check-marshal-unmarshal x)
	(set-cdr! x [2 . x])
        (check-marshal-unmarshal x)
	(set-cdr! x [x . x])
        (check-marshal-unmarshal x))
      (let ((x [1 . #f])
	    (y [#f . #f]))
	(set-cdr! x x)
	(set-cdr! y y)
	(set-car! y x)
	(check-marshal-unmarshal x)))
    (test-case "shared list tails preserve identity"
      (let* ((tail (list 'a 'b))
             (input (list (cons 'x tail) (cons 'y tail)))
             (output (unmarshal (marshal input))))
        (check output => input)
        (check (eq? (cdar output) (cdr (cadr output))) => #t)))
    (test-case "mixed pair and vector cycles preserve shared references"
      (let ((pair (cons 'cycle #f)) (vec (vector #f #f)))
        (set-cdr! pair vec)
        (vector-set! vec 0 pair)
        (vector-set! vec 1 vec)
        (let* ((output (unmarshal (marshal (list pair vec pair))))
               (pair (car output))
               (vec (cadr output)))
          (check (car pair) => 'cycle)
          (check (eq? (cdr pair) vec) => #t)
          (check (eq? (vector-ref vec 0) pair) => #t)
          (check (eq? (vector-ref vec 1) vec) => #t)
          (check (eq? (caddr output) pair) => #t))))
    (test-case "vectors"
      (check-marshal-unmarshal '#(1 2 3))
      (let (x (vector 1 2 3))
        (vector-set! x 0 x)
        (check-marshal-unmarshal x))
      (check-marshal-unmarshal (values 1 2 3))
      (check-marshal-unmarshal '#u8(1 2 3))
      (check-marshal-unmarshal '#s8(1 2 3))
      (check-marshal-unmarshal '#u16(1 2 3))
      (check-marshal-unmarshal '#s16(1 2 3))
      (check-marshal-unmarshal '#u32(1 2 3))
      (check-marshal-unmarshal '#s32(1 2 3))
      (check-marshal-unmarshal '#u64(1 2 3))
      (check-marshal-unmarshal '#s64(1 2 3))
      (check-marshal-unmarshal '#f32(1. 2. 3.))
      (check-marshal-unmarshal '#f64(1. 2. 3.)))
    (test-case "objects"
      (let ()
	(def b (B x: 2))
	(def a (A b: b))
	(let (obj (unmarshal (marshal a)))
	  (check obj ? A?)
	  (check (A-b obj) ? B?)
	  (check (B-x (A-b obj)) => 2))))
    (test-case "slot-name anchors preserve symbolic values"
      (check (A-b (unmarshal (marshal (A b: 'b)))) => 'b)
      (let (result (unmarshal (marshal (list (A b: 'b) 'b "b" (A b: "b")))))
        (check (A-b (car result)) => 'b)
        (check (cadr result) => 'b)
        (check (caddr result) => "b")
        (check (A-b (cadddr result)) => "b"))
      (let (result (unmarshal (marshal (list 'b (A b: 'b)))))
        (check (car result) => 'b)
        (check (A-b (cadr result)) => 'b)))
    (test-case "cyclic objects"
      (let ()
	(def c (A b: #f))
	(set! (A-b c) c)
	(let (obj (unmarshal (marshal c)))
	  (check obj ? A?)
	  (check (A-b obj) => obj))))
    (test-case "interfaces"
      (def x (C (A b: 1)))
      (let (obj (unmarshal (marshal x)))
	(check obj ? C?)
	(check (C-foo! obj) => 1)))
    (test-case "hashes"
      (for-each
       (lambda (make-table)
         (let (table (make-table))
           (hash-put! table 'a 1)
           (hash-put! table 'b 2)
           (let (obj (unmarshal (marshal table)))
             (check obj ? HashTable?)
             (check (hash-length obj) => 2)
             (check (hash-ref obj 'a) => 1)
             (check (hash-ref obj 'b) => 2))))
       [make-hash-table make-hash-table-eq]))
    (test-case "table interfaces and storage classes"
      (def (check-table ht key)
        (hash-put! ht key 42)
        (let (copy (unmarshal (marshal ht)))
          (check (eq? (class-of copy) (class-of ht)) => #t)
          (check (eq? (class-of (&interface-instance-object copy))
                      (class-of (&interface-instance-object ht))) => #t)
          (check (hash-ref copy key) => 42)))
      (check-table (make-hash-table-eq) 'x)
      (check-table (make-hash-table-eq seed: 1) 'x)
      (check-table (make-hash-table-eqv) 1)
      (check-table (make-hash-table-immediate) 1)
      (check-table (make-hash-table-string) "x")
      (check-table (make-hash-table-symbolic) 'x)
      (check-table (make-hash-table test: string=? hash: string-hash) "x")
      (check-table (:> Counts (make-hash-table-string)) "x")
      (check-table (:> Counts (make-hash-table)) "x"))
    (test-case "named tables resolve references before checking values"
      (let (ht (make-hash-table-string))
        (hash-put! ht "self" ht)
        (let (copy (unmarshal (marshal ht)))
          (check (eq? (hash-ref copy "self") copy) => #t)))
      ;; A raw cast can assert an invalid contract. Decoding must verify it.
      (check-exception (unmarshal (marshal (Counts (hash ("x" "bad")))))
                       ContractViolation?)
      (check-exception (unmarshal (marshal (Counts (hash (1 42)))))
                       ContractViolation?))
    (test-case "named tables obey class filters"
      (let (ht (:> Counts (make-hash-table-string)))
        (check-exception
         (marshal ht (marshal-context allow-class: (lambda (k) (not (eq? k Counts::t)))))
         ContractViolation?)
        (check-exception
         (unmarshal (marshal ht)
                    (unmarshal-environment
                     allow-class: (lambda (name)
                                    (not (equal? name (symbol->string (class-type-id Counts::t)))))))
         ContractViolation?)))
    (test-case "dag"
      (let ()
	(def c (A b: #f))
	(set! (A-b c) c)
        (check-exception (marshal c (marshal-context dag: #t))
                         ContractViolation?)
        (let (b (marshal c))
          (check-exception (unmarshal b (unmarshal-environment dag: #t))
                           ContractViolation?))))))
