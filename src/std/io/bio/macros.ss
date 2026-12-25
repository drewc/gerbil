;;; -*- Gerbil -*-
;;; © vyzo
;;; utility macros
(import :std/error
        ../interface/base
        ../interface/bio
        ./types)
(export #t)

(defrule (__zero arg ...) 0)
(defrule (__fail-output! where arg ...)
  (raise-io-error where "unable to perform output operation" args: [arg ...]))

(defrule (__check-buffer-open! where buffer)
  (using (bio buffer :- basic-buffer)
    (when bio.closed?
      (raise-io-closed where "buffer closed"))))

(defrule (is-input-buffer-instance? reader)
  (basic-input-buffer? (&interface-instance-object reader)))
(defrule (is-output-buffer-instance? writer)
  (basic-output-buffer? (&interface-instance-object writer)))

;; Advancing to the physical end resets both input cursors for the next fill.
(defrule (__bio-input-consume! input-buffer)
  (using (bio input-buffer :- basic-input-buffer)
    (set! bio.rlo 0)
    (set! bio.rhi 0)))

(defrule (__bio-input-advance! input-buffer new-rlo rhi)
  (using (bio input-buffer :- basic-input-buffer)
    (let (rlo new-rlo)
      (if (fx< rlo rhi)
        (set! bio.rlo rlo)
        (__bio-input-consume! bio)))))

(defrule (__bio-output-advance! output whi)
  (using (bio output :- basic-output-buffer)
    (set! bio.whi whi)))

;; Only these delimiters delegate to an ordinary byte buffer. Their input
;; can be either a raw implementation or a BufferedReader interface.
(def (__delimited-input-buffer (input : :t)) => (Maybe basic-input-buffer)
  (let loop ((obj input))
    (cond
     ((basic-input-buffer? obj)
      (using (bio obj :- basic-input-buffer)
        (and (not bio.closed?) bio)))
     ((delimited-input-buffer? obj)
      (using (d obj :- delimited-input-buffer)
        (and (not d.closed?) (loop d.input))))
     ((BufferedReader? obj) (loop (&interface-instance-object obj)))
     (else #f))))

(defrule (__input-buffer reader)
  (let (obj (interface-instance-object reader))
    (if (basic-input-buffer? obj) obj (__delimited-input-buffer obj))))

(defrule (__output-buffer writer)
  (let (obj (interface-instance-object writer))
    (and (basic-output-buffer? obj) obj)))

;; The buffer object can be selected once for a whole codec operation.
;; Always fetch the byte vector and cursors again after any other I/O.
(defrule (__if-input-buffer reader selected (buf start end advance!) fast slow)
  (let (obj selected)
    (if obj
      (using (bio obj :- basic-input-buffer)
        (let* ((direct? (eq? bio (&interface-instance-object reader)))
               (lo bio.rlo)
               (hi (if direct? bio.rhi (fx+ lo (BufferedReader-available reader)))))
          (if (and (not bio.closed?) (fx< lo hi))
            (let ((buf bio.buf) (start lo) (end hi))
              (defrule (advance! pos)
                (if direct?
                  (__bio-input-advance! bio pos hi)
                  (BufferedReader-skip reader (fx- pos lo))))
              fast)
            slow)))
      slow)))

;; A bad cursor must not put later reads or writes outside the buffer.
(defrule (__checked-advance! advance! pos lo hi)
  (let (next pos)
    (unless (and (fixnum? next) (fx<= lo next hi))
      (raise-bad-argument 'advance! "position within buffer window" next))
    (advance! next)))

(defrule (if-input-buffer reader (buf start end advance!) fast slow)
  (let (in reader)
    (__if-input-buffer in (__input-buffer in) (buf start end commit!)
      (let ()
        (defrule (advance! pos) (__checked-advance! commit! pos start end))
        fast)
      slow)))

(defrule (__if-output-buffer selected need (buf start advance!) fast slow)
  (let ((obj selected) (n need))
    (if obj
      (using (bio obj :- basic-output-buffer)
        (let ((bytes bio.buf) (lo bio.whi))
          (if (and (not bio.closed?) (fx<= 0 n (fx- (u8vector-length bytes) lo)))
            (let ((buf bytes) (start lo))
              (defrule (advance! pos) (__bio-output-advance! bio pos))
              fast)
            slow)))
      slow)))

(defrule (if-output-buffer writer need (buf start advance!) fast slow)
  (let (size need)
    (__if-output-buffer (__output-buffer writer) size (buf start commit!)
      (let ()
        (defrule (advance! pos) (__checked-advance! commit! pos start (fx+ start size)))
        fast)
      slow)))

(defsyntax-case defreader-ext ()
  ((_ (method reader . args) body ...)
   (identifier? #'method)
   (with-identifiers
       ((checked-macro    #'method "BufferedReader-"  #'method)
        (unchecked-macro  #'method "&" #'checked-macro)
        (checked-method   #'method "::" #'checked-macro)
        (unchecked-method #'method "__" #'checked-macro))
     #'(begin
         (definterface-extension-method BufferedReader (method reader . args)
           body ...)
         (export checked-macro unchecked-macro checked-method unchecked-method)))))

(defrules defreader-ext* ()
  ((_ (method reader . args) body ...)
   (identifier? #'method)
   (definterface-extension-method BufferedReader (method reader . args)
     body ...)))

(defsyntax-case defwriter-ext ()
  ((_ (method writer . args) body ...)
   (identifier? #'method)
   (with-identifiers
       ((checked-macro    #'method "BufferedWriter-"  #'method)
        (unchecked-macro  #'method "&" #'checked-macro)
        (checked-method   #'method "::" #'checked-macro)
        (unchecked-method #'method "__" #'checked-macro))
     #'(begin
         (definterface-extension-method BufferedWriter (method writer . args)
           => :fixnum
           body ...)
         (export checked-macro unchecked-macro checked-method unchecked-method)))))

(defrules defwriter-ext* ()
  ((_ (method writer . args) body ...)
   (identifier? #'method)
   (definterface-extension-method BufferedWriter (method writer . args)
           => :fixnum
           body ...)))
