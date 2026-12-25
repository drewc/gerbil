;;; -*- Gerbil -*-
;;; © vyzo
;;; serialization macro
(import	:std/io/interface
        :std/io/bio/api
	./interface
        ./scan
	./scanner)
(export #t)

(defrules do-write ()
  ((_ (wr init) write-op rest ... end)
   (identifier? #'wr)
   (let* ((wr init)
          (wr (fx+ wr write-op))
          (wr (fx+ wr rest)) ...)
     end)))

(def (do-serialize! obj (ctx : ScanContext) (do-object : :procedure) (do-anchor : :procedure) (do-reference : :procedure))
  => :fixnum
  (defrule (do-anchor! obj id)
    (begin
      (ctx.written.set! obj id)
      (do-anchor obj id)))

  (: (cond
      ((or (immediate? obj)
           (not ctx))
       (do-object obj))
      ((ctx.written.ref obj #f)
       => (cut do-reference <>))
      (else
       (unless (ctx.scanned.ref obj #f)
         (scan-object! obj ctx))
       (cond
        ((ctx.anchors.ref obj #f) => (lambda (id) (do-anchor! obj id)))
        (else (do-object obj)))))
     :fixnum))

(defsyntax-case @serialize! ()
  ((_ writer obj ctx rule)
   (with-identifiers ((do-object    'do-object)
		      (do-anchor    'do-anchor)
		      (do-reference 'do-reference)
		      (ctx.scan
		       #'ctx #'ctx ".scan")
		      (ctx.methods.write-anchor-begin
		       #'ctx #'ctx ".methods.write-anchor-begin")
		      (ctx.methods.write-anchor-end
		       #'ctx #'ctx ".methods.write-anchor-end")
		      (ctx.methods.write-reference
		       #'ctx #'ctx ".methods.write-reference"))
     #'(let ()
	 (def (do-object obj)
	   rule)
	 (def (do-anchor obj id)
	   (do-write (wr 0)
	     (ctx.methods.write-anchor-begin writer id ctx)
	     (do-object obj)
	     (ctx.methods.write-anchor-end writer ctx)
	     wr))
	 (def (do-reference id)
	   (ctx.methods.write-reference writer id ctx))

	 (do-serialize! obj ctx.scan do-object do-anchor do-reference)))))

(defwriter-ext (serialize writer obj (ctx : WriteContext))
  ;; FIXME: class-of currently reports unknown for NUL. Use the primitive predicate
  ;; before class dispatch so every character reaches the character writer.
  (if (char? obj)
    (ctx.methods.write-char writer obj ctx)
    (__object-write obj writer ctx)))

;; standard classes
(defwriter-ext (write-object-type writer (klass : :class) (ctx : WriteContext))
  (if (ctx.allow-class? klass)
    (@serialize! writer klass ctx
      (ctx.methods.write-class writer klass ctx))
    (runtime-contract-violation! serialize (ctx.allow-class? klass) klass)))

(defobject-writer :class (write-class writer klass ctx)
  (@serialize! writer klass ctx
    (do-write (wr 0)
      (ctx.methods.write-object-begin writer klass ctx)
      (writer.write-object-type (class-type klass) ctx)
      (writer.write-field 'id (##type-id klass) ctx)
      (ctx.methods.write-object-end writer ctx)
      wr)))

;; standard objects
(defwriter-ext (write-field writer (slot : :symbol) (obj : :t) (ctx : WriteContext))
  (def (do-object slot)
    (ctx.methods.write-slot writer slot ctx))
  (def (do-anchor slot id)
    (do-write (wr 0)
      (ctx.methods.write-anchor-begin writer id ctx)
      (do-object slot)
      (ctx.methods.write-anchor-end writer ctx)
      wr))
  (def (do-reference id)
    (ctx.methods.write-reference writer id ctx))

  (do-write (wr 0)
    (ctx.methods.write-delimiter writer ctx)
    (do-serialize! slot ctx.scan
      do-object do-anchor do-reference)
    (ctx.methods.write-field-delimiter writer ctx)
    (writer.serialize obj ctx)
    wr))

(defwriter-ext (write-slot writer (obj : :object) (slot : :symbol) (offset : :fixnum) (ctx : WriteContext))
  (writer.write-field slot (unchecked-field-ref obj offset) ctx))

(defwriter-ext (write-object-slots writer obj (klass : :class) (ctx : WriteContext))
  (let (len (##structure-length obj))
    (if (fx> len 1)
      (if ctx.scan.all-slots?
        (let (slots (class-type-field-list klass))
          (let loop ((rest slots) (offset 1 :- :fixnum) (wr 0 :- :fixnum))
            => :fixnum
            (match rest
              ([slot . rest]
               (using (slot :- :symbol)
                 (do-write (wr wr)
                   (writer.write-slot obj slot offset ctx)
                   (loop rest (fx+ offset 1) wr))))
              (else wr))))
	(let (slots (class-type-printable-slots klass))
          ;; print spec: [[slot . offset] ...]
          (let loop ((rest slots) (wr 0 :- :fixnum))
            => :fixnum
            (match rest
              ([print-spec . rest]
               (using ((spec   print-spec :- :pair)
                       (slot   (car spec) :- :symbol)
                       (offset (cdr spec) :- :fixnum))
		 (do-write (wr wr)
                   (writer.write-slot obj slot offset ctx)
                   (loop rest wr))))
              (else wr)))))
      0)))

(defwriter-ext (write-object-raw writer obj (klass : :class) (ctx : WriteContext))
  (do-write (wr 0)
    (ctx.methods.write-object-begin writer obj ctx)
    (writer.write-object-type klass ctx)
    (writer.write-object-slots obj klass ctx)
    (ctx.methods.write-object-end writer ctx)
    wr))

(defobject-writer :object (write-object writer obj ctx)
  (let (klass (object-class obj))
    (@serialize! writer obj ctx
      (writer.write-object-raw obj klass ctx))))

(defwriter-ext (write-interface-instance-raw writer (inst : interface-instance) (ctx : WriteContext))
  (do-write (wr 0)
    (ctx.methods.write-object-begin writer inst ctx)
    (writer.write-object-type (object-class inst) ctx)
    (writer.write-field 'object inst.object ctx)
    (ctx.methods.write-object-end writer ctx)
    wr))

(defobject-writer interface-instance (write-interface-instance writer inst ctx)
  (@serialize! writer inst ctx
    (writer.write-interface-instance-raw inst ctx)))

;; hash tables are special cased to accomodate their central
;; semantics in most serialization protocols.
(defobject-writer Table::template (write-hash-table writer ht ctx)
  (@serialize! writer ht ctx
    (ctx.methods.write-hash-table writer ht ctx)))

;; builtin objects
(defobject-writer :builtin (write-builtin-object writer obj ctx)
  (let (klass (class-of obj))
    (@serialize! writer obj ctx
      (do-write (wr 0)
	(ctx.methods.write-object-begin writer obj ctx)
	(writer.write-object-type klass ctx)
	(ctx.methods.write-object-end writer ctx)
	wr))))

(defobject-writer :char (write-char writer char ctx)
  (ctx.methods.write-char writer char ctx))

(defobject-writer :boolean (write-boolean writer bool ctx)
  (ctx.methods.write-boolean writer bool ctx))

(defobject-writer :special (write-special writer atom ctx)
  (ctx.methods.write-special writer atom ctx))

(defobject-writer :integer (write-integer writer int ctx)
  (@serialize! writer int ctx
    (ctx.methods.write-integer writer int ctx)))

(defobject-writer :flonum (write-flonum writer num ctx)
  (@serialize! writer num ctx
    (ctx.methods.write-flonum writer num ctx)))

(defobject-writer :ratnum (write-ratnum writer num ctx)
  (@serialize! writer num ctx
    (ctx.methods.write-ratnum writer num ctx)))

(defobject-writer :cpxnum (write-cpxnum writer num ctx)
  (@serialize! writer num ctx
    (ctx.methods.write-cpxnum writer num ctx)))

(defobject-writer :symbol (write-symbol writer sym ctx)
  (@serialize! writer sym ctx
    (ctx.methods.write-symbol writer sym ctx)))

(defobject-writer :keyword (write-keyword writer sym ctx)
  (@serialize! writer sym ctx
    (ctx.methods.write-keyword writer sym ctx)))

(defsyntax-case do-serialize-list ()
  ((_ (writer ctx) body rest ...)
   (with-syntax ((do-serialize           (syntax-local-introduce 'do-serialize))
                 (do-serialize-reference (syntax-local-introduce 'do-serialize-reference)))
     (with-identifiers ((ctx.methods.write-delimiter
			 #'ctx #'ctx ".methods.write-delimiter")
			(ctx.methods.write-pair-delimiter
			 #'ctx #'ctx ".methods.write-pair-delimiter")
			(ctx.methods.write-reference
			 #'ctx #'ctx ".methods.write-reference")
                        (writer.serialize
			 #'writer #'writer ".serialize"))
       #'(let ()
           ;; these return the number of bytes that they write
           (def (do-serialize obj)
             (do-write (wr 0)
               (ctx.methods.write-delimiter writer ctx)
               (writer.serialize obj ctx)
               wr))

           (def (do-serialize-reference id)
             (do-write (wr 0)
               (ctx.methods.write-delimiter writer ctx)
               (ctx.methods.write-reference writer id ctx)
               wr))

           body rest ...)))))

(defobject-writer (:pair :null) (write-list writer lst ctx)
  (do-serialize-list (writer ctx)
    (def (loop rest (wr :- :fixnum))
      => :fixnum

      (defrule (do-loop obj)
        (with ([hd . tl] obj)
          (do-write (wr wr)
            (do-serialize hd)
            (loop tl wr))))

      (defrule (do-tail wr continue)
        (do-write (wr wr)
          (ctx.methods.write-delimiter writer ctx)
          (ctx.methods.write-pair-delimiter writer ctx)
          continue
          (ctx.methods.write-list-end writer ctx)
          wr))

      (cond
       ((pair? rest)
        (do-serialize! rest ctx.scan
                    (lambda (obj) => :fixnum
                       (do-loop obj))
                    (lambda (obj id) => :fixnum
                       (do-tail wr
                         (do-write (wr 0)
                           (ctx.methods.write-delimiter writer ctx)
                           (do-anchor obj id)
                           wr)))
                    (lambda (id) => :fixnum
                       (do-tail wr
                         (do-serialize-reference id)))))
       ((null? rest)
        (do-write (wr wr)
	  (ctx.methods.write-list-end writer ctx)
          wr))
       (else
        (do-tail wr
          (do-serialize rest)))))

    ;; do-serialize! has already marked obj as written, so writer.serialize
    ;; would only write a reference to it
    (def (do-object obj)
      => :fixnum
      (do-write (wr 0)
        (ctx.methods.write-list-begin writer ctx)
        (writer.serialize (car obj) ctx)
        (loop (cdr obj) 0)
        wr))

    (def (do-anchor obj id)
      => :fixnum
      (do-write (wr 0)
        (ctx.methods.write-anchor-begin writer id ctx)
        (do-object obj)
        (ctx.methods.write-anchor-end writer ctx)
        wr))

    (if (pair? lst)
      (do-serialize! lst ctx.scan do-object do-anchor
                  (lambda (id) => :fixnum
		     (ctx.methods.write-reference writer id ctx)))
      (do-write (wr 0)
	(ctx.methods.write-list-begin writer ctx)
	(ctx.methods.write-list-end writer ctx)
	wr))))

(defobject-writer :string (write-string writer str ctx)
  (@serialize! writer str ctx
    (ctx.methods.write-string writer str ctx)))

(defsyntax-case do-write-vector ()
  ((_ writer v ctx write-begin write-end v-length v-ref)
   (with-identifiers ((writer.serialize
		       #'writer #'writer ".serialize")
		      (ctx.methods.write-begin
		       #'ctx #'ctx ".methods." #'write-begin)
		      (ctx.methods.write-end
		       #'ctx #'ctx ".methods." #'write-end)
		      (ctx.methods.write-delimiter
		       #'ctx #'ctx ".methods.write-delimiter"))
     #'(do-write (wr 0)
         (ctx.methods.write-begin writer v ctx)
         (let* ((len   (v-length v) :- :fixnum)
                (len-1 (fx- len 1)))
           (let loop ((i 0 :- :fixnum) (wr 0 :- :fixnum)) => :fixnum
                (cond
                 ((fx< i len-1)
                  (do-write (wr wr)
                    (writer.serialize (v-ref v i) ctx)
                    (ctx.methods.write-delimiter writer ctx)
                    (loop (fx+ i 1) wr)))
                 ((fx< i len)
                  (do-write (wr wr)
                    (writer.serialize (v-ref v i) ctx)
                    wr))
                 (else wr))))
	 (ctx.methods.write-end writer ctx)
         wr))))

(defobject-writer :vector (write-vector writer v ctx)
  (@serialize! writer v ctx
    (do-write-vector writer v ctx
                     write-vector-begin
		     write-vector-end
                     ##vector-length
                     ##vector-ref)))

(defobject-writer :values (write-values writer v ctx)
  (@serialize! writer v ctx
    (do-write-vector writer v ctx
                     write-values-begin
		     write-values-end
                     ##values-length
                     ##values-ref)))

(defsyntax-case do-write-hvector ()
  ((_ writer v ctx v-length v-ref write-method)
   (with-identifiers ((ctx.methods.write-method
		       #'ctx #'ctx ".methods." #'write-method)
		      (ctx.methods.write-begin
		       #'ctx #'ctx ".methods.write-hvector-begin")
		      (ctx.methods.write-end
		       #'ctx #'ctx ".methods.write-hvector-end")
		      (ctx.methods.write-delimiter
		       #'ctx #'ctx ".methods.write-delimiter"))
     #'(do-write (wr 0)
         (ctx.methods.write-begin writer v ctx)
         (let* ((len   (v-length v) :- :fixnum)
                (len-1 (fx- len 1)))
           (let loop ((i 0 :- :fixnum) (wr 0 :- :fixnum)) => :fixnum
                (cond
                 ((fx< i len-1)
                  (do-write (wr wr)
                    (ctx.methods.write-method writer (v-ref v i) ctx)
                    (ctx.methods.write-delimiter writer ctx)
                    (loop (fx+ i 1) wr)))
                 ((fx< i len)
                  (do-write (wr wr)
                    (ctx.methods.write-method writer (v-ref v i) ctx)
                    wr))
                 (else wr))))
	 (ctx.methods.write-end writer ctx)
         wr))))

(defobject-writer :u8vector (write-u8vector writer v ctx)
  (do-write-hvector writer v ctx
                   ##u8vector-length
                   ##u8vector-ref
                   write-integer))

(defobject-writer :u16vector (write-u16vector writer v ctx)
  (do-write-hvector writer v ctx
                   ##u16vector-length
                   ##u16vector-ref
                   write-integer))

(defobject-writer :u32vector (write-u32vector writer v ctx)
  (do-write-hvector writer v ctx
                   ##u32vector-length
                   ##u32vector-ref
                   write-integer))

(defobject-writer :u64vector (write-u64vector writer v ctx)
  (do-write-hvector writer v ctx
                   ##u64vector-length
                   ##u64vector-ref
                   write-integer))

(defobject-writer :s8vector (write-s8vector writer v ctx)
  (do-write-hvector writer v ctx
                   ##s8vector-length
                   ##s8vector-ref
                   write-integer))

(defobject-writer :s16vector (write-s16vector writer v ctx)
  (do-write-hvector writer v ctx
                   ##s16vector-length
                   ##s16vector-ref
                   write-integer))

(defobject-writer :s32vector (write-s32vector writer v ctx)
  (do-write-hvector writer v ctx
                   ##s32vector-length
                   ##s32vector-ref
                   write-integer))

(defobject-writer :s64vector (write-s64vector writer v ctx)
  (do-write-hvector writer v ctx
                   ##s64vector-length
                   ##s64vector-ref
                   write-integer))

(defobject-writer :f32vector (write-f32vector writer v ctx)
  (do-write-hvector writer v ctx
                   ##f32vector-length
                   ##f32vector-ref
                   write-flonum))

(defobject-writer :f64vector (write-f64vector writer v ctx)
  (do-write-hvector writer v ctx
                   ##f64vector-length
                   ##f64vector-ref
                   write-flonum))

(defobject-writer :box (write-box writer v ctx)
  (@serialize! writer v ctx
    (do-write (wr 0)
      (ctx.methods.write-box-begin writer ctx)
      (writer.serialize (unbox v) ctx)
      (ctx.methods.write-box-end writer ctx)
      wr)))

(defobject-writer :promise (write-promise writer v ctx)
  (@serialize! writer v ctx
    (writer.serialize (force v) ctx)))

(defobject-writer :procedure (write-procedure writer proc ctx)
  (@serialize! writer proc ctx
    (do-write (wr 0)
      (ctx.methods.write-object-begin writer proc ctx)
      (writer.write-object-type procedure::t ctx)
      (let (name (##procedure-name proc))
	(if name
	  (writer.write-field 'name name ctx)
	  0))
      (ctx.methods.write-object-end writer ctx)
      wr)))

(defobject-writer :thread (write-thread writer thread ctx)
  (@serialize! writer thread ctx
    (do-write (wr 0)
      (ctx.methods.write-object-begin writer thread ctx)
      (writer.write-object-type thread::t ctx)
      (writer.write-field 'name (thread-name thread) ctx)
      (ctx.methods.write-object-end writer ctx)
      wr)))

(defobject-writer :foreign (write-foreign writer obj ctx)
  (@serialize! writer obj ctx
    (do-write (wr 0)
      (ctx.methods.write-object-begin writer obj ctx)
      (writer.write-object-type foreign::t ctx)
      (ctx.methods.write-delimiter writer ctx)
      (writer.serialize (##foreign-tags obj) ctx)
      (ctx.methods.write-object-end writer ctx)
      wr)))

(defobject-writer :structure (write-structure writer obj ctx)
  (let (klass (class-of obj))
    (@serialize! writer obj ctx
      (writer.write-object-raw obj klass ctx))))

;; Gambit's own record types (exceptions, mutexes, condition variables)
;; have only t as an ancestor.
(defobject-writer :t (write-native-object writer obj ctx)
  (let (klass (class-of obj))
    (@serialize! writer obj ctx
      (if (##structure? obj)
        (writer.write-object-raw obj klass ctx)
        (do-write (wr 0)
          (ctx.methods.write-object-begin writer obj ctx)
          (writer.write-object-type klass ctx)
          (ctx.methods.write-object-end writer ctx)
          wr)))))
