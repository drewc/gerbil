;;; -*- Gerbil -*-
;;; © vyzo
;;; buffered input
(import :std/error
        ../interface/base
        ../interface/bio
        ./types
        ./buffer
        ./cache
        ./macros)
(export #t)

(defrule (__bio-input-normalize! input-buffer buf rlo rhi need)
  (using (bio input-buffer :- basic-input-buffer)
    (let (buflen (u8vector-length buf))
      (if (fx<= (fx+ rhi need) buflen)
        rhi
        (let (new-rhi (fx- rhi rlo))
          (subu8vector-move! buf rlo rhi buf 0)
          (set! bio.rlo 0)
          (set! bio.rhi new-rhi)
          new-rhi)))))

(defrules __bio-read ()
  ((_ input-buffer output output-start output-end input-need
      __fill!
      __read
      __retry)
   (using (bio input-buffer :- basic-input-buffer)
     (let* ((input-want (fx- output-end output-start))
            (rlo bio.rlo)
            (rhi bio.rhi)
            (rlo+want (fx+ rlo input-want))
            (rlo+need (fx+ rlo input-need))
            (buf bio.buf))
       (cond
        ((fx<= rlo+want rhi)
         ;; have wanted
         (subu8vector-move! buf rlo rlo+want output output-start)
         (__bio-input-advance! bio rlo+want rhi)
         input-want)
        ((and (fx> input-need 0) (fx<= rlo+need rhi))
         ;; have needed
         (subu8vector-move! buf rlo rlo+need output output-start)
         (__bio-input-advance! bio rlo+need rhi)
         input-need)
        ((fx< rlo rhi)
         ;; have some, try to read at least needed
         (subu8vector-move! buf rlo rhi output output-start)
         (__bio-input-consume! bio)
         (let* ((have (fx- rhi rlo))
                (output-start (fx+ output-start have))
                (input-need
                 (if (fx> input-need 0)
                   (if (fx> input-need have)
                     (fx- input-need have)
                     0)
                   0))
                (read (__read bio output output-start output-end input-need)))
           (fx+ have read)))
        ;; empty buffer (rlo=rhi=0)
        ((or (fx>= input-need (u8vector-length buf))
             (fx>= input-want (u8vector-length buf)))
         ;; needed/wanted bytes exceed buffer size, read unbuffered
         (__read bio output output-start output-end input-need))
        (else
         (let (read (__fill! bio buf 0 input-need))
           (if (fx> read 0)
             (__retry bio output output-start output-end input-need)
             0)))))))
  ((_ input-buffer output output-start output-end input-need)
   (__bio-read-bytes input-buffer output output-start output-end input-need
                     __bio-input-buffer-fill1
                     __bio-input-buffer-read
                     __bio-input-buffer-read)))

(defrules __bio-read-u8 ()
  ((_ input-buffer __fill!)
  (using (bio input-buffer :- basic-input-buffer)
    (let ((rlo bio.rlo)
          (rhi bio.rhi)
          (buf bio.buf))
      (if (fx< rlo rhi)
        (let ((u8 (u8vector-ref buf rlo))
              (rlo+1 (fx+ rlo 1)))
          (__bio-input-advance! bio rlo+1 rhi)
          u8)
        ;; empty buffer
        (let (read (__fill! bio buf 0 0))
          (if (fx> read 0)
            (let (u8 (u8vector-ref buf 0))
              (__bio-input-advance! bio 1 read)
              u8)
            '#!eof))))))
  ((_ input-buffer)
   (__bio-read-u8 input-buffer __bio-input-buffer-fill!)))

(defrules __bio-peek-u8 ()
  ((_ input-buffer __fill!)
   (using (bio input-buffer : basic-input-buffer)
     (let ((rlo bio.rlo)
           (rhi bio.rhi)
           (buf bio.buf))
       (if (fx< rlo rhi)
         (u8vector-ref buf rlo)
         ;; empty buffer
         (let (read (__fill! bio buf 0 0))
           (if (fx> read 0)
             (u8vector-ref buf 0)
             '#!eof))))))
  ((_ input-buffer)
   (__bio-peek-u8 input-buffer __bio-input-buffer-fill!)))

(def (bio-put-back (bio            : basic-input-buffer)
                   (previous-input : :t))
  => :void
  (__check-buffer-open! bio-put-back bio)
  (if (fixnum? previous-input)
    (__bio-put-back-one bio previous-input)
    (__bio-put-back-many bio previous-input)))

(def (bio-put-back-one (bio : basic-input-buffer)
                       (u8  : :fixnum))
  => :void
  (if (fx> bio.rlo 0)
    (let (start (fx- bio.rlo 1))
      (u8vector-set! bio.buf start u8)
      (set! bio.rlo start)
      (void))
    (__bio-prepend! bio 1 (lambda (buf start) (u8vector-set! buf start u8)))))

(def (bio-put-back-many (bio            : basic-input-buffer)
                        (previous-input : List))
  => :void
  (def (write! buf start)
    (let loop ((rest previous-input) (i start))
      (match rest
        ([u8 . rest]
         (u8vector-set! buf i u8)
         (loop rest (fx+ i 1)))
        (else (void)))))
  (let (n (length previous-input))
    (if (fx>= bio.rlo n)
      (let (start (fx- bio.rlo n))
        (write! bio.buf start)
        (set! bio.rlo start)
        (void))
      (__bio-prepend! bio n write!))))

;; The prefix no longer fits before rlo. Shift unread bytes just far enough
;; to put the prefix at zero and leave the remaining capacity for refills.
(def (bio-prepend! (bio    : basic-input-buffer)
                   (n      : :fixnum)
                   (write! : :procedure))
  => :void
  (let* ((old bio.buf)
         (capacity (u8vector-length old))
         (unread (fx- bio.rhi bio.rlo))
         (buf (if (fx<= n (fx- capacity unread))
                old
                ;; Keep the existing one-page increment for small buffers.
                (let (size (max (+ n unread) (+ capacity 4096) (* 2 capacity)))
                  (unless (fixnum? size)
                    (raise-bad-argument bio-put-back "buffer size" size))
                  (if bio.cached?
                    (buffer-cache.get size)
                    (make-u8vector size)))))
         (end (fx+ n unread)))
    (unless (fxzero? unread)
      (subu8vector-move! old bio.rlo bio.rhi buf n)
      ;; Keep the unread range valid even if write! rejects a byte.
      (set! bio.rlo n)
      (set! bio.rhi end))
    (unless (eq? buf old)
      (set! bio.buf buf)
      (when bio.cached?
        (buffer-cache.put! old)))
    (write! buf 0)
    (set! bio.rlo 0)
    (set! bio.rhi end)
    (void)))

(defrules __bio-skip-input ()
  ((_ input-buffer count __read)
   (using (bio input-buffer :- basic-input-buffer)
     (when (fx> count 0)
       (let* ((rlo bio.rlo)
              (rhi bio.rhi)
              (have (fx- rhi rlo)))
         (if (fx>= have count)
           (let (rlo+count (fx+ rlo count))
             (__bio-input-advance! bio rlo+count rhi)
             (void))
           (begin
             (when (fx> have 0)
               (__bio-input-consume! bio))
             (let* ((buf bio.buf)
                    (buflen (u8vector-length buf)))
               (let loop ((skip (fx- count have)))
                 (cond
                  ((fx= skip 0) (void))
                  ((fx<= skip buflen)
                   (__read bio buf 0 skip skip)
                   (void))
                  (else
                   (__read bio buf 0 buflen buflen)
                   (loop (fx- skip buflen))))))))))))
  ((_ input-buffer count)
   (__bio-skip-input input-buffer count __bio-input-buffer-read)))

(defrules __bio-close-input ()
  ((_ input-buffer __close)
   (using (bio input-buffer :- basic-input-buffer)
     (unless bio.closed?
       (set! bio.closed? #t)
       (when bio.cached?
         (buffer-cache.put! bio.buf))
       (set! bio.buf #f)
       (__close bio))))
  ((_ input-buffer)
   (__bio-close-input input-buffer __bio-input-buffer-close)))

(def (bio-input-available (bio : basic-input-buffer))
  => :fixnum
  (__check-buffer-open! bio-input-available bio)
  (fx- bio.rhi bio.rlo))

(defmethod {put-back basic-input-buffer}
  __bio-put-back
  interface: BufferedReader)

(defmethod {available basic-input-buffer}
  __bio-input-available
  interface: BufferedReader)
