(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare
    (not optimize-dead-definitions
         builtin::t
         subtyped::t
         structure::t
         immediate::t
         special::t
         atom::t
         char::t
         boolean::t
         true::t
         false::t
         eof::t
         void::t
         unbound::t
         unbound2::t
         dssl-token::t
         optional::t
         rest::t
         key::t
         number::t
         real::t
         integer::t
         fixnum::t
         bignum::t
         ratnum::t
         flonum::t
         stflonum::t
         haflonum::t
         cpxnum::t
         symbolic::t
         symbol::t
         keyword::t
         pair::t
         null::t
         sequence::t
         vector::t
         string::t
         hvector::t
         u8vector::t
         s8vector::t
         u16vector::t
         s16vector::t
         u32vector::t
         s32vector::t
         u64vector::t
         s64vector::t
         f32vector::t
         f64vector::t
         values::t
         box::t
         frame::t
         continuation::t
         promise::t
         weak::t
         foreign::t
         procedure::t
         return::t))
  (define builtin::t
    (let ((__tmp203415 (cons t::t '())))
      (##fast-call __make-system-class 'builtin __tmp203415 '())))
  (define subtyped::t
    (let ((__tmp203416 (cons builtin::t '())))
      (##fast-call __make-system-class 'subtyped __tmp203416 '())))
  (define structure::t
    (let ((__tmp203417 (cons subtyped::t '())))
      (##fast-call __make-system-class 'structure __tmp203417 '())))
  (define immediate::t
    (let ((__tmp203418 (cons builtin::t '())))
      (##fast-call
       __make-system-class
       'immediate
       __tmp203418
       '((acyclic: . #t)))))
  (define special::t
    (let ((__tmp203419 (cons immediate::t '())))
      (##fast-call
       __make-system-class
       'special
       __tmp203419
       '((acyclic: . #t)))))
  (define atom::t
    (let ((__tmp203420 (cons special::t '())))
      (##fast-call __make-system-class 'atom __tmp203420 '((acyclic: . #t)))))
  (define char::t
    (let ((__tmp203421 (cons special::t '())))
      (##fast-call __make-system-class 'char __tmp203421 '((acyclic: . #t)))))
  (define boolean::t
    (let ((__tmp203422 (cons special::t '())))
      (##fast-call
       __make-system-class
       'boolean
       __tmp203422
       '((acyclic: . #t)))))
  (define true::t
    (let ((__tmp203423 (cons boolean::t (cons atom::t '()))))
      (##fast-call __make-system-class 'true __tmp203423 '((acyclic: . #t)))))
  (define false::t
    (let ((__tmp203424 (cons boolean::t (cons atom::t '()))))
      (##fast-call __make-system-class 'false __tmp203424 '((acyclic: . #t)))))
  (define eof::t
    (let ((__tmp203425 (cons atom::t '())))
      (##fast-call __make-system-class 'eof __tmp203425 '((acyclic: . #t)))))
  (define void::t
    (let ((__tmp203426 (cons atom::t '())))
      (##fast-call __make-system-class 'void __tmp203426 '((acyclic: . #t)))))
  (define unbound::t
    (let ((__tmp203427 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unbound
       __tmp203427
       '((acyclic: . #t)))))
  (define unbound2::t
    (let ((__tmp203428 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unbound2
       __tmp203428
       '((acyclic: . #t)))))
  (define unused::t
    (let ((__tmp203429 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unused
       __tmp203429
       '((acyclic: . #t)))))
  (define deleted::t
    (let ((__tmp203430 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'deleted
       __tmp203430
       '((acyclic: . #t)))))
  (define absent::t
    (let ((__tmp203431 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'absent
       __tmp203431
       '((acyclic: . #t)))))
  (define dssl-token::t
    (let ((__tmp203432 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'dssl-token
       __tmp203432
       '((acyclic: . #t)))))
  (define optional::t
    (let ((__tmp203433 (cons dssl-token::t '())))
      (##fast-call
       __make-system-class
       'optional
       __tmp203433
       '((acyclic: . #t)))))
  (define rest::t
    (let ((__tmp203434 (cons dssl-token::t '())))
      (##fast-call __make-system-class 'rest __tmp203434 '((acyclic: . #t)))))
  (define key::t
    (let ((__tmp203435 (cons dssl-token::t '())))
      (##fast-call __make-system-class 'key __tmp203435 '((acyclic: . #t)))))
  (define unknown::t
    (let ((__tmp203436 (cons atom::t '())))
      (##fast-call
       __make-system-class
       'unknown
       __tmp203436
       '((acyclic: . #t)))))
  (define number::t
    (let ((__tmp203437 (cons builtin::t '())))
      (##fast-call
       __make-system-class
       'number
       __tmp203437
       '((acyclic: . #t)))))
  (define real::t
    (let ((__tmp203438 (cons number::t '())))
      (##fast-call __make-system-class 'real __tmp203438 '((acyclic: . #t)))))
  (define integer::t
    (let ((__tmp203439 (cons real::t '())))
      (##fast-call
       __make-system-class
       'integer
       __tmp203439
       '((acyclic: . #t)))))
  (define fixnum::t
    (let ((__tmp203440 (cons integer::t (cons immediate::t '()))))
      (##fast-call
       __make-system-class
       'fixnum
       __tmp203440
       '((acyclic: . #t)))))
  (define bignum::t
    (let ((__tmp203441 (cons integer::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'bignum
       __tmp203441
       '((acyclic: . #t)))))
  (define ratnum::t
    (let ((__tmp203442 (cons real::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'ratnum
       __tmp203442
       '((acyclic: . #t)))))
  (define flonum::t
    (let ((__tmp203443 (cons real::t '())))
      (##fast-call
       __make-system-class
       'flonum
       __tmp203443
       '((acyclic: . #t)))))
  (define stflonum::t
    (let ((__tmp203444 (cons flonum::t (cons immediate::t '()))))
      (##fast-call
       __make-system-class
       'stflonum
       __tmp203444
       '((acyclic: . #t)))))
  (define haflonum::t
    (let ((__tmp203445 (cons flonum::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'haflonum
       __tmp203445
       '((acyclic: . #t)))))
  (define cpxnum::t
    (let ((__tmp203446 (cons number::t (cons subtyped::t '()))))
      (##fast-call
       __make-system-class
       'cpxnum
       __tmp203446
       '((acyclic: . #t)))))
  (define symbolic::t
    (let ((__tmp203447 (cons subtyped::t '())))
      (##fast-call
       __make-system-class
       'symbolic
       __tmp203447
       '((acyclic: . #t)))))
  (define symbol::t
    (let ((__tmp203448 (cons symbolic::t '())))
      (##fast-call
       __make-system-class
       'symbol
       __tmp203448
       '((acyclic: . #t)))))
  (define keyword::t
    (let ((__tmp203449 (cons symbolic::t '())))
      (##fast-call
       __make-system-class
       'keyword
       __tmp203449
       '((acyclic: . #t)))))
  (define pair::t
    (let ((__tmp203450 (cons subtyped::t '())))
      (##fast-call __make-system-class 'pair __tmp203450 '())))
  (define null::t
    (let ((__tmp203451 (cons atom::t '())))
      (##fast-call __make-system-class 'null __tmp203451 '((acyclic: . #t)))))
  (define sequence::t
    (let ((__tmp203452 (cons subtyped::t '())))
      (##fast-call __make-system-class 'sequence __tmp203452 '())))
  (define vector::t
    (let ((__tmp203453 (cons sequence::t '())))
      (##fast-call __make-system-class 'vector __tmp203453 '())))
  (define string::t
    (let ((__tmp203454 (cons sequence::t '())))
      (##fast-call
       __make-system-class
       'string
       __tmp203454
       '((acyclic: . #t)))))
  (define hvector::t
    (let ((__tmp203455 (cons sequence::t '())))
      (##fast-call
       __make-system-class
       'hvector
       __tmp203455
       '((acyclic: . #t)))))
  (define u8vector::t
    (let ((__tmp203456 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u8vector
       __tmp203456
       '((acyclic: . #t)))))
  (define s8vector::t
    (let ((__tmp203457 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's8vector
       __tmp203457
       '((acyclic: . #t)))))
  (define u16vector::t
    (let ((__tmp203458 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u16vector
       __tmp203458
       '((acyclic: . #t)))))
  (define s16vector::t
    (let ((__tmp203459 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's16vector
       __tmp203459
       '((acyclic: . #t)))))
  (define u32vector::t
    (let ((__tmp203460 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u32vector
       __tmp203460
       '((acyclic: . #t)))))
  (define s32vector::t
    (let ((__tmp203461 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's32vector
       __tmp203461
       '((acyclic: . #t)))))
  (define u64vector::t
    (let ((__tmp203462 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'u64vector
       __tmp203462
       '((acyclic: . #t)))))
  (define s64vector::t
    (let ((__tmp203463 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       's64vector
       __tmp203463
       '((acyclic: . #t)))))
  (define f32vector::t
    (let ((__tmp203464 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'f32vector
       __tmp203464
       '((acyclic: . #t)))))
  (define f64vector::t
    (let ((__tmp203465 (cons hvector::t '())))
      (##fast-call
       __make-system-class
       'f64vector
       __tmp203465
       '((acyclic: . #t)))))
  (define hunk::t
    (let ((__tmp203466 (cons subtyped::t '())))
      (##fast-call __make-system-class 'hunk __tmp203466 '())))
  (define values::t
    (let ((__tmp203467 (cons hunk::t (cons sequence::t '()))))
      (##fast-call __make-system-class 'values __tmp203467 '())))
  (define box::t
    (let ((__tmp203468 (cons hunk::t '())))
      (##fast-call __make-system-class 'box __tmp203468 '())))
  (define frame::t
    (let ((__tmp203469 (cons subtyped::t '())))
      (##fast-call __make-system-class 'frame __tmp203469 '())))
  (define continuation::t
    (let ((__tmp203470 (cons subtyped::t '())))
      (##fast-call __make-system-class 'continuation __tmp203470 '())))
  (define promise::t
    (let ((__tmp203471 (cons subtyped::t '())))
      (##fast-call __make-system-class 'promise __tmp203471 '())))
  (define weak::t
    (let ((__tmp203472 (cons subtyped::t '())))
      (##fast-call __make-system-class 'weak __tmp203472 '())))
  (define foreign::t
    (let ((__tmp203473 (cons subtyped::t '())))
      (##fast-call
       __make-system-class
       'foreign
       __tmp203473
       '((acyclic: . #t)))))
  (define procedure::t
    (let ((__tmp203474 (cons subtyped::t '())))
      (##fast-call __make-system-class 'procedure __tmp203474 '())))
  (define return::t
    (let ((__tmp203475 (cons subtyped::t '())))
      (##fast-call __make-system-class 'return __tmp203475 '())))
  (define time::t
    (let ((__tmp203476 (macro-type-time)))
      (##fast-call __shadow-class__% __tmp203476 '((acyclic: . #t)))))
  (define thread::t
    (let ((__tmp203477 (macro-type-thread)))
      (##fast-call __shadow-class__% __tmp203477 '())))
  (define thread-group::t
    (let ((__tmp203478 (macro-type-tgroup)))
      (##fast-call __shadow-class__% __tmp203478 '())))
  (define mutex::t
    (let ((__tmp203479 (macro-type-mutex)))
      (##fast-call __shadow-class__% __tmp203479 '())))
  (define condvar::t
    (let ((__tmp203480 (macro-type-condvar)))
      (##fast-call __shadow-class__% __tmp203480 '())))
  (define port::t
    (let ((__tmp203481 (macro-type-port)))
      (##fast-call __shadow-class__% __tmp203481 '())))
  (define object-port::t
    (let ((__tmp203482 (macro-type-object-port)))
      (##fast-call __shadow-class__% __tmp203482 '())))
  (define character-port::t
    (let ((__tmp203483 (macro-type-character-port)))
      (##fast-call __shadow-class__% __tmp203483 '())))
  (define byte-port::t
    (let ((__tmp203484 (macro-type-byte-port)))
      (##fast-call __shadow-class__% __tmp203484 '())))
  (define device-port::t
    (let ((__tmp203485 (macro-type-device-port)))
      (##fast-call __shadow-class__% __tmp203485 '())))
  (define vector-port::t
    (let ((__tmp203486 (macro-type-vector-port)))
      (##fast-call __shadow-class__% __tmp203486 '())))
  (define string-port::t
    (let ((__tmp203487 (macro-type-string-port)))
      (##fast-call __shadow-class__% __tmp203487 '())))
  (define u8vector-port::t
    (let ((__tmp203488 (macro-type-u8vector-port)))
      (##fast-call __shadow-class__% __tmp203488 '())))
  (define raw-device-port::t
    (let ((__tmp203489 (macro-type-raw-device-port)))
      (##fast-call __shadow-class__% __tmp203489 '())))
  (define tcp-server-port::t
    (let ((__tmp203490 (macro-type-tcp-server-port)))
      (##fast-call __shadow-class__% __tmp203490 '())))
  (define udp-port::t
    (let ((__tmp203491 (macro-type-udp-port)))
      (##fast-call __shadow-class__% __tmp203491 '())))
  (define directory-port::t
    (let ((__tmp203492 (macro-type-directory-port)))
      (##fast-call __shadow-class__% __tmp203492 '())))
  (define event-queue-port::t
    (let ((__tmp203493 (macro-type-event-queue-port)))
      (##fast-call __shadow-class__% __tmp203493 '())))
  (define table::t
    (let ((__tmp203494 (macro-type-table)))
      (##fast-call __shadow-class__% __tmp203494 '())))
  (define readenv::t
    (let ((__tmp203495 (macro-type-readenv)))
      (##fast-call __shadow-class__% __tmp203495 '())))
  (define writeenv::t
    (let ((__tmp203496 (macro-type-writeenv)))
      (##fast-call __shadow-class__% __tmp203496 '())))
  (define readtable::t
    (let ((__tmp203497 (macro-type-readtable)))
      (##fast-call __shadow-class__% __tmp203497 '())))
  (define processor::t
    (let ((__tmp203498 (macro-type-processor)))
      (##fast-call __shadow-class__% __tmp203498 '())))
  (define vm::t
    (let ((__tmp203499 (macro-type-vm)))
      (##fast-call __shadow-class__% __tmp203499 '())))
  (define file-info::t
    (let ((__tmp203500 (macro-type-file-info)))
      (##fast-call __shadow-class__% __tmp203500 '((acyclic: . #t)))))
  (define socket-info::t
    (let ((__tmp203501 (macro-type-socket-info)))
      (##fast-call __shadow-class__% __tmp203501 '((acyclic: . #t)))))
  (define address-info::t
    (let ((__tmp203502 (macro-type-address-info)))
      (##fast-call __shadow-class__% __tmp203502 '((acyclic: . #t)))))
  (define builtin-object?
    (lambda (_%obj203411%_)
      (let ((_%$e203413%_ (not (##structure? _%obj203411%_))))
        (if _%$e203413%_
            _%$e203413%_
            (not (##structure-instance-of?
                  (##structure-type _%obj203411%_)
                  'class))))))
  (define builtin-subtyped?
    (lambda (_%obj203408%_)
      (if (##mem-allocated? _%obj203408%_)
          (builtin-object? _%obj203408%_)
          '#f)))
  (define builtin-structure?
    (lambda (_%obj203406%_)
      (if (##structure? _%obj203406%_)
          (not (##structure-instance-of?
                (##structure-type _%obj203406%_)
                'class))
          '#f)))
  (define atom?
    (lambda (_%obj203403%_)
      (if (##special? _%obj203403%_)
          (##fx< (##type-cast _%obj203403%_ '0) '0)
          '#f)))
  (define special-object? (lambda (_%obj203400%_) (##special? _%obj203400%_)))
  (define unbound-object?
    (lambda (_%obj203398%_) (eq? _%obj203398%_ '#!unbound)))
  (define unbound2-object?
    (lambda (_%obj203396%_) (eq? _%obj203396%_ '#!unbound2)))
  (define unused-object?
    (lambda (_%obj203394%_) (eq? _%obj203394%_ (macro-unused-obj))))
  (define deleted-object?
    (lambda (_%obj203392%_) (eq? _%obj203392%_ (macro-deleted-obj))))
  (define absent-object?
    (lambda (_%obj203390%_) (eq? _%obj203390%_ (macro-absent-obj))))
  (define dssl-token?
    (lambda (_%obj203382%_)
      (let ((_%$e203384%_ (eq? _%obj203382%_ '#!key)))
        (if _%$e203384%_
            _%$e203384%_
            (let ((_%$e203387%_ (eq? _%obj203382%_ '#!optional)))
              (if _%$e203387%_ _%$e203387%_ (eq? _%obj203382%_ '#!rest)))))))
  (define dssl-key? (lambda (_%obj203380%_) (eq? _%obj203380%_ '#!key)))
  (define dssl-optional?
    (lambda (_%obj203378%_) (eq? _%obj203378%_ '#!optional)))
  (define dssl-rest? (lambda (_%obj203376%_) (eq? _%obj203376%_ '#!rest)))
  (define stflonum?
    (lambda (_%obj203373%_)
      (if (##mem-allocated? _%obj203373%_) '#f (flonum? _%obj203373%_))))
  (define haflonum?
    (lambda (_%obj203370%_)
      (if (##mem-allocated? _%obj203370%_) (flonum? _%obj203370%_) '#f)))
  (define __subtyped-class-sequence
    (let ((_%vec203367%_ (##make-vector '32 '#f)))
      (vector-set! _%vec203367%_ (macro-subtype-boxvalues) '#t)
      (vector-set! _%vec203367%_ (macro-subtype-vector) '#t)
      (vector-set! _%vec203367%_ (macro-subtype-string) '#t)
      (vector-set! _%vec203367%_ (macro-subtype-s8vector) '#t)
      (vector-set! _%vec203367%_ (macro-subtype-u8vector) '#t)
      (vector-set! _%vec203367%_ (macro-subtype-s16vector) '#t)
      (vector-set! _%vec203367%_ (macro-subtype-u16vector) '#t)
      (vector-set! _%vec203367%_ (macro-subtype-s32vector) '#t)
      (vector-set! _%vec203367%_ (macro-subtype-u32vector) '#t)
      (vector-set! _%vec203367%_ (macro-subtype-f32vector) '#t)
      (vector-set! _%vec203367%_ (macro-subtype-s64vector) '#t)
      (vector-set! _%vec203367%_ (macro-subtype-u64vector) '#t)
      (vector-set! _%vec203367%_ (macro-subtype-f64vector) '#t)
      _%vec203367%_))
  (define sequence?
    (lambda (_%obj203364%_)
      (if (##subtyped? _%obj203364%_)
          (##vector-ref __subtyped-class-sequence (##subtype _%obj203364%_))
          (##vector? _%obj203364%_))))
  (define __subtyped-class-hvector
    (let ((_%vec203361%_ (##make-vector '32 '#f)))
      (vector-set! _%vec203361%_ (macro-subtype-s8vector) '#t)
      (vector-set! _%vec203361%_ (macro-subtype-u8vector) '#t)
      (vector-set! _%vec203361%_ (macro-subtype-s16vector) '#t)
      (vector-set! _%vec203361%_ (macro-subtype-u16vector) '#t)
      (vector-set! _%vec203361%_ (macro-subtype-s32vector) '#t)
      (vector-set! _%vec203361%_ (macro-subtype-u32vector) '#t)
      (vector-set! _%vec203361%_ (macro-subtype-f32vector) '#t)
      (vector-set! _%vec203361%_ (macro-subtype-s64vector) '#t)
      (vector-set! _%vec203361%_ (macro-subtype-u64vector) '#t)
      (vector-set! _%vec203361%_ (macro-subtype-f64vector) '#t)
      _%vec203361%_))
  (define hvector?
    (lambda (_%obj203358%_)
      (if (##subtyped? _%obj203358%_)
          (##vector-ref __subtyped-class-hvector (##subtype _%obj203358%_))
          '#f)))
  (define weak?
    (lambda (_%obj203355%_)
      (if (##subtyped? _%obj203355%_)
          (eq? (##subtype _%obj203355%_) (macro-subtype-weak))
          '#f)))
  (define object-port?
    (lambda (_%obj203353%_)
      (##structure-instance-of?
       _%obj203353%_
       (##type-id (macro-type-object-port)))))
  (define character-port?
    (lambda (_%obj203351%_)
      (##structure-instance-of?
       _%obj203351%_
       (##type-id (macro-type-character-port)))))
  (define byte-port?
    (lambda (_%obj203349%_)
      (##structure-instance-of?
       _%obj203349%_
       (##type-id (macro-type-byte-port)))))
  (define device-port?
    (lambda (_%obj203347%_)
      (##structure-instance-of?
       _%obj203347%_
       (##type-id (macro-type-device-port)))))
  (define vector-port?
    (lambda (_%obj203345%_)
      (##structure-instance-of?
       _%obj203345%_
       (##type-id (macro-type-vector-port)))))
  (define string-port?
    (lambda (_%obj203343%_)
      (##structure-instance-of?
       _%obj203343%_
       (##type-id (macro-type-string-port)))))
  (define u8vector-port?
    (lambda (_%obj203341%_)
      (##structure-instance-of?
       _%obj203341%_
       (##type-id (macro-type-u8vector-port)))))
  (define raw-device-port?
    (lambda (_%obj203339%_)
      (##structure-instance-of?
       _%obj203339%_
       (##type-id (macro-type-raw-device-port)))))
  (define tcp-server-port?
    (lambda (_%obj203337%_)
      (##structure-instance-of?
       _%obj203337%_
       (##type-id (macro-type-tcp-server-port)))))
  (define udp-port?
    (lambda (_%obj203335%_)
      (##structure-instance-of?
       _%obj203335%_
       (##type-id (macro-type-udp-port)))))
  (define directory-port?
    (lambda (_%obj203333%_)
      (##structure-instance-of?
       _%obj203333%_
       (##type-id (macro-type-directory-port)))))
  (define event-queue-port?
    (lambda (_%obj203331%_)
      (##structure-instance-of?
       _%obj203331%_
       (##type-id (macro-type-event-queue-port)))))
  (define readenv?
    (lambda (_%obj203329%_)
      (##structure-instance-of?
       _%obj203329%_
       (##type-id (macro-type-readenv)))))
  (define writeenv?
    (lambda (_%obj203327%_)
      (##structure-instance-of?
       _%obj203327%_
       (##type-id (macro-type-writeenv)))))
  (define vm?
    (lambda (_%obj203325%_)
      (##structure-instance-of? _%obj203325%_ (##type-id (macro-type-vm))))))
