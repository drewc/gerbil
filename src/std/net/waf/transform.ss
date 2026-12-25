;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Translated from OWASP Coraza v3.8.1 (Apache License 2.0) and golang.org/x/net/html (BSD): see NOTICE
;;; in this directory.
;;; The firewall's transformations (t:...), as Coraza v3.8.1 does them
;;;
;;; A value is an octet string: a string whose characters are bytes (codes 0 to 255), as a
;;; request's text is before anyone decodes it. Each transformation takes one and returns one.
;;; Where Coraza works on UTF-8 (lowercase, removeWhitespace, utf8toUnicode...), so do these,
;;; byte for byte as Go's own functions: an invalid byte reads as U+FFFD.
(import :std/error
        :std/crypto/digest
        ./tables)
(export transformation transformation-names
        octets->string string->octets)

;; the procedure for a transformation's name, any case; #f if there's none
(def (transformation (name : :string))
  => (:- (Maybe :procedure))
  (hash-get transformations (string-downcase name)))

(def (transformation-names)
  => :list
  (hash-keys transformations))

;;; Octet strings
;; a byte is one of these, without a list to search
(defrules one-of? ()
  ((_ x n ...) (let (v x) (or (eq? v n) ...))))

(def (octet (s :- :string) (i :- :fixnum)) => :fixnum (char->integer (string-ref s i)))

;; text as its UTF-8, an octet string; and back
(def (string->octets (s : :string))
  => :string
  (let* ((bytes (string->utf8 s)) (n (u8vector-length bytes)) (out (make-string n)))
    (let loop ((i 0))
      (when (fx< i n)
        (string-set! out i (integer->char (u8vector-ref bytes i)))
        (loop (fx+ i 1))))
    out))

(def (octets->string (s : :string))
  => :string
  (let* ((n (string-length s)) (bytes (make-u8vector n)))
    (let loop ((i 0))
      (when (fx< i n)
        (u8vector-set! bytes i (fxand (octet s i) 255))
        (loop (fx+ i 1))))
    (utf8->string bytes)))

;; A builder: characters written into a string that grows
(defstruct builder ((text :- :string) (size :- :fixnum)) final: #t)

(def (new-builder (capacity :- :fixnum))
  (make-builder (make-string (fxmax capacity 16)) 0))

(def (put! (b :- builder) (byte :- :fixnum))
  (let ((text b.text) (size b.size))
    (when (fx= size (string-length text))
      (let (bigger (make-string (fx* 2 (string-length text))))
        (substring-move! text 0 size bigger 0)
        (set! b.text bigger)))
    (string-set! b.text size (integer->char byte))
    (set! b.size (fx+ size 1))))

(def (put-range! (b :- builder) (s :- :string) (start :- :fixnum) (end :- :fixnum))
  (let loop ((i start))
    (when (fx< i end)
      (put! b (octet s i))
      (loop (fx+ i 1)))))

(def (put-string! (b :- builder) (s :- :string))
  (put-range! b s 0 (string-length s)))

(def (built (b :- builder)) => :string
  (if (fx= b.size (string-length b.text))
    b.text
    (substring b.text 0 b.size)))

;; a code point as UTF-8, as Go's utf8.EncodeRune: U+FFFD for one that isn't valid
(def (put-rune! (b :- builder) (r :- :fixnum))
  (let (r (if (or (fx< r 0) (fx> r #x10FFFF) (fx<= #xD800 r #xDFFF)) #xFFFD r))
    (cond
     ((fx< r #x80) (put! b r))
     ((fx< r #x800)
      (put! b (fxior #xC0 (fxarithmetic-shift-right r 6)))
      (put! b (fxior #x80 (fxand r #x3F))))
     ((fx< r #x10000)
      (put! b (fxior #xE0 (fxarithmetic-shift-right r 12)))
      (put! b (fxior #x80 (fxand (fxarithmetic-shift-right r 6) #x3F)))
      (put! b (fxior #x80 (fxand r #x3F))))
     (else
      (put! b (fxior #xF0 (fxarithmetic-shift-right r 18)))
      (put! b (fxior #x80 (fxand (fxarithmetic-shift-right r 12) #x3F)))
      (put! b (fxior #x80 (fxand (fxarithmetic-shift-right r 6) #x3F)))
      (put! b (fxior #x80 (fxand r #x3F)))))))

;; A code point and its length in bytes as one fixnum, so decoding allocates nothing
(defrules rune () ((_ r size) (fxior (fxarithmetic-shift-left r 3) size)))
(defrules rune-point () ((_ x) (fxarithmetic-shift-right x 3)))
(defrules rune-size () ((_ x) (fxand x 7)))

;; The code point at `i` and its length in bytes (as `rune`), as Go's utf8.DecodeRuneInString:
;; an invalid or short sequence is U+FFFD, one byte long.
(def (decode-rune (s :- :string) (i :- :fixnum)) => :fixnum
  (let* ((n (string-length s))
         (b0 (octet s i)))
    (def (cont k)
      (and (fx< (fx+ i k) n)
           (let (b (octet s (fx+ i k)))
             (and (fx<= #x80 b #xBF) b))))
    (def (bad) (rune #xFFFD 1))
    (cond
     ((fx< b0 #x80) (rune b0 1))
     ((fx< b0 #xC2) (bad))
     ((fx< b0 #xE0)
      (let (b1 (cont 1))
        (if b1 (rune (fxior (fxarithmetic-shift-left (fxand b0 #x1F) 6) (fxand b1 #x3F)) 2) (bad))))
     ((fx< b0 #xF0)
      (let* ((b1 (cont 1)) (b2 (and b1 (cont 2))))
        (if (and b1 b2
                 (not (and (fx= b0 #xE0) (fx< b1 #xA0)))
                 (not (and (fx= b0 #xED) (fx> b1 #x9F))))
          (rune (fxior (fxarithmetic-shift-left (fxand b0 #x0F) 12)
                         (fxarithmetic-shift-left (fxand b1 #x3F) 6)
                         (fxand b2 #x3F))
                  3)
          (bad))))
     ((fx< b0 #xF5)
      (let* ((b1 (cont 1)) (b2 (and b1 (cont 2))) (b3 (and b2 (cont 3))))
        (if (and b1 b2 b3
                 (not (and (fx= b0 #xF0) (fx< b1 #x90)))
                 (not (and (fx= b0 #xF4) (fx> b1 #x8F))))
          (rune (fxior (fxarithmetic-shift-left (fxand b0 #x07) 18)
                         (fxarithmetic-shift-left (fxand b1 #x3F) 12)
                         (fxarithmetic-shift-left (fxand b2 #x3F) 6)
                         (fxand b3 #x3F))
                  4)
          (bad))))
     (else (bad)))))

(def (ascii? (s :- :string))
  (let loop ((i 0))
    (or (fx= i (string-length s))
        (and (fx< (octet s i) #x80) (loop (fx+ i 1))))))

;; every byte passes the test
(def (every-octet? test (s :- :string))
  (let loop ((i 0))
    (or (fx= i (string-length s))
        (and (test (octet s i)) (loop (fx+ i 1))))))

;; Go's strings.Map: each code point mapped; #f drops it; invalid bytes become U+FFFD
(def (map-runes f (s :- :string))
  (let ((n (string-length s)) (b (new-builder (string-length s))))
    (let loop ((i 0))
      (if (fx>= i n)
        (built b)
        (let* ((x (decode-rune s i)) (r (rune-point x)) (size (rune-size x)))
          (let (m (f r))
            (when m (put-rune! b m)))
          (loop (fx+ i size)))))))

(def (hex-digit? (c :- :fixnum))
  (or (fx<= 48 c 57) (fx<= 97 c 102) (fx<= 65 c 70)))

(def (hex-value (c :- :fixnum)) => :fixnum
  (cond ((fx<= 48 c 57) (fx- c 48))
        ((fx<= 97 c 102) (fx- c 87))
        ((fx<= 65 c 70) (fx- c 55))
        (else -1)))

;; ModSecurity's x2c and xsingle2c: what they give for a hex digit (and for anything else)
(def (x1c (c :- :fixnum)) => :fixnum
  (fxand 255 (if (fx>= c 65) (fx+ (fx- (fxand c #xDF) 65) 10) (fx- c 48))))

(def (x2c (s :- :string) (i :- :fixnum)) => :fixnum
  (fxand 255 (fx+ (fx* 16 (x1c (octet s i))) (x1c (octet s (fx+ i 1))))))

(def (index-of (s :- :string) (byte :- :fixnum) (start 0))
  (let loop ((i start))
    (cond ((fx>= i (string-length s)) #f)
          ((fx= (octet s i) byte) i)
          (else (loop (fx+ i 1))))))

;;; The transformations
(def (t-none (s : :string)) s)

(def (t-lowercase (s : :string))
  (cond
   ((every-octet? (lambda (c) (and (fx< c #x80) (not (fx<= 65 c 90)))) s) s)
   ((ascii? s)
    (string-downcase s))
   (else
    (map-runes (lambda (r) (char->integer (char-downcase (integer->char r)))) s))))

(def (t-uppercase (s : :string))
  (cond
   ((every-octet? (lambda (c) (and (fx< c #x80) (not (fx<= 97 c 122)))) s) s)
   ((ascii? s)
    (string-upcase s))
   (else
    (map-runes (lambda (r) (char->integer (char-upcase (integer->char r)))) s))))

(def (t-length (s : :string))
  (number->string (string-length s)))

(def (t-remove-nulls (s : :string))
  (if (index-of s 0)
    (list->string (filter (lambda (c) (not (eqv? c #\nul))) (string->list s)))
    s))

(def (t-replace-nulls (s : :string))
  (if (index-of s 0)
    (list->string (map (lambda (c) (if (eqv? c #\nul) #\space c)) (string->list s)))
    s))

;; Go's unicode.IsSpace
(def (unicode-space? (r :- :fixnum))
  (or (fx<= 9 r 13) (fx= r 32) (fx= r #x85) (fx= r #xA0) (fx= r #x1680)
      (fx<= #x2000 r #x200A) (fx= r #x2028) (fx= r #x2029) (fx= r #x202F)
      (fx= r #x205F) (fx= r #x3000)))

(def (t-remove-whitespace (s : :string))
  (let loop ((i 0))
    (cond
     ((fx= i (string-length s)) s)
     ((let (r (rune-point (decode-rune s i))) (or (unicode-space? r) (fx= r #xFFFD)))
      (map-runes (lambda (r) (and (not (unicode-space? r)) r)) s))
     (else (loop (fx+ i 1))))))

(def (trim-from (s :- :string) left? right?)
  (let* ((n (string-length s))
         (start (if left?
                  (let loop ((i 0))
                    (if (and (fx< i n) (one-of? (octet s i) 32 9 10 13 12 11)) (loop (fx+ i 1)) i))
                  0))
         (end (if right?
                (let loop ((i n))
                  (if (and (fx> i start) (one-of? (octet s (fx- i 1)) 32 9 10 13 12 11)) (loop (fx- i 1)) i))
                n)))
    (if (and (fx= start 0) (fx= end n)) s (substring s start end))))

(def (t-trim (s : :string)) (trim-from s #t #t))
(def (t-trim-left (s : :string)) (trim-from s #t #f))
(def (t-trim-right (s : :string)) (trim-from s #f #t))

(def (t-hex-encode (s : :string))
  (let (b (new-builder (fx* 2 (string-length s))))
    (string-for-each
     (lambda (c)
       (let (x (char->integer c))
         (put! b (char->integer (string-ref "0123456789abcdef" (fxarithmetic-shift-right x 4))))
         (put! b (char->integer (string-ref "0123456789abcdef" (fxand x 15))))))
     s)
    (built b)))

;; Go's hex.DecodeString: an error (here the value unchanged, as Coraza keeps it) for an odd
;; length or a character that isn't a hex digit
(def (t-hex-decode (s : :string))
  (let (n (string-length s))
    (if (or (fxodd? n)
            (let loop ((i 0))
              (and (fx< i n) (or (not (hex-digit? (octet s i))) (loop (fx+ i 1))))))
      s
      (let (b (new-builder (fxquotient n 2)))
        (let loop ((i 0))
          (when (fx< i n)
            (put! b (fx+ (fx* 16 (hex-value (octet s i))) (hex-value (octet s (fx+ i 1)))))
            (loop (fx+ i 2))))
        (built b)))))

(def (t-url-encode (s : :string))
  (let (b (new-builder (fx* 3 (string-length s))))
    (string-for-each
     (lambda (c)
       (let (x (char->integer c))
         (cond
          ((fx= x 32) (put! b 43))
          ((or (fx= x 42) (fx<= 48 x 57) (fx<= 65 x 90) (fx<= 97 x 122)) (put! b x))
          (else
           (put! b 37)
           (put! b (char->integer (string-ref "0123456789abcdef" (fxarithmetic-shift-right x 4))))
           (put! b (char->integer (string-ref "0123456789abcdef" (fxand x 15))))))))
     s)
    (built b)))

(def (t-url-decode (s : :string))
  (let (n (string-length s))
    (if (not (or (index-of s 37) (index-of s 43)))
      s
      (let (b (new-builder n))
        (let loop ((i 0))
          (cond
           ((fx>= i n) (built b))
           ((fx= (octet s i) 37)
            (if (and (fx< (fx+ i 2) n)
                     (hex-digit? (octet s (fx+ i 1))) (hex-digit? (octet s (fx+ i 2))))
              (begin (put! b (x2c s (fx+ i 1))) (loop (fx+ i 3)))
              (begin (put! b 37) (loop (fx+ i 1)))))
           ((fx= (octet s i) 43) (put! b 32) (loop (fx+ i 1)))
           (else (put! b (octet s i)) (loop (fx+ i 1)))))))))

(def (t-url-decode-uni (s : :string))
  (let (n (string-length s))
    (if (not (or (index-of s 37) (index-of s 43)))
      s
      (let (b (new-builder n))
        (def (nibble i) (hex-value (octet s i)))
        (let loop ((i 0))
          (cond
           ((fx>= i n) (built b))
           ((fx= (octet s i) 43) (put! b 32) (loop (fx+ i 1)))
           ((not (fx= (octet s i) 37)) (put! b (octet s i)) (loop (fx+ i 1)))
           ((and (fx< (fx+ i 1) n) (one-of? (octet s (fx+ i 1)) 117 85))
            (if (and (fx< (fx+ i 5) n)
                     (fx>= (nibble (fx+ i 2)) 0) (fx>= (nibble (fx+ i 3)) 0)
                     (fx>= (nibble (fx+ i 4)) 0) (fx>= (nibble (fx+ i 5)) 0))
              (let* ((h2 (nibble (fx+ i 2))) (h3 (nibble (fx+ i 3)))
                     (h4 (nibble (fx+ i 4))) (h5 (nibble (fx+ i 5)))
                     (code (fxior (fxarithmetic-shift-left h2 12) (fxarithmetic-shift-left h3 8)
                                  (fxarithmetic-shift-left h4 4) h5))
                     (fit (best-fit-ascii code)))
                (put! b (or fit
                            (let (low (fxior (fxarithmetic-shift-left h4 4) h5))
                              (if (and (fx> low 0) (fx< low #x5F) (fx= h2 15) (fx= h3 15))
                                (fx+ low #x20)
                                low))))
                (loop (fx+ i 6)))
              (begin (put! b (octet s i)) (put! b (octet s (fx+ i 1))) (loop (fx+ i 2)))))
           ((and (fx< (fx+ i 2) n) (fx>= (nibble (fx+ i 1)) 0) (fx>= (nibble (fx+ i 2)) 0))
            (put! b (fxior (fxarithmetic-shift-left (nibble (fx+ i 1)) 4) (nibble (fx+ i 2))))
            (loop (fx+ i 3)))
           (else (put! b 37) (loop (fx+ i 1)))))))))

(def (t-utf8-to-unicode (s : :string))
  (if (ascii? s)
    s
    (let ((n (string-length s)) (b (new-builder (fx* 2 (string-length s)))))
      (let loop ((i 0))
        (if (fx>= i n)
          (built b)
          (let* ((x (decode-rune s i)) (r (rune-point x)) (size (rune-size x)))
            (if (fx< r #x80)
              (put! b r)
              (let (digits (number->string r 16))
                (put! b 37) (put! b 117)
                (let pad ((k (fx- 4 (string-length digits))))
                  (when (fx> k 0) (put! b 48) (pad (fx- k 1))))
                (put-string! b (string-downcase digits))))
            (loop (fx+ i size))))))))

(def (latin-space? (r :- :fixnum))
  (or (fx<= 9 r 13) (fx= r 32) (fx= r #x85) (fx= r #xA0)))

(def (t-compress-whitespace (s : :string))
  (if (let loop ((i 0) (space? #f))
        ;; ASCII with no whitespace but single spaces: nothing to compress
        (or (fx= i (string-length s))
            (let (c (octet s i))
              (and (fx< c #x80) (not (fx<= 9 c 13))
                   (not (and space? (fx= c 32)))
                   (loop (fx+ i 1) (fx= c 32))))))
    s
    (t-compress-whitespace* s)))

(def (t-compress-whitespace* (s :- :string))
  (let ((n (string-length s)) (b (new-builder (string-length s))))
    (let loop ((i 0) (in-space? #f))
      (if (fx>= i n)
        (built b)
        (let* ((x (decode-rune s i)) (r (rune-point x)) (size (rune-size x)))
          (if (or (latin-space? r) (fx= (octet s i) #xA0))
            (begin (unless in-space? (put! b 32)) (loop (fx+ i size) #t))
            (begin (put-range! b s i (fx+ i size)) (loop (fx+ i size) #f))))))))

(def (cmd-line-transforms? (c :- :fixnum))
  (or (fx<= 65 c 90) (one-of? c 34 39 92 94 32 44 59 9 13 10 47 40)))

(def (t-cmd-line (s : :string))
  (if (every-octet? (lambda (c) (not (cmd-line-transforms? c))) s)
    s
    (t-cmd-line* s)))

(def (t-cmd-line* (s :- :string))
  (let ((n (string-length s)) (b (new-builder (string-length s))))
    (let loop ((i 0) (space? #f))
      (if (fx>= i n)
        (built b)
        (let (a (octet s i))
          (cond
           ((one-of? a 34 39 92 94) (loop (fx+ i 1) space?))
           ((one-of? a 32 44 59 9 13 10)
            (unless space? (put! b 32))
            (loop (fx+ i 1) #t))
           ((one-of? a 47 40)
            (when space? (set! (builder-size b) (fx- (builder-size b) 1)))
            (put! b a)
            (loop (fx+ i 1) #f))
           (else
            (put! b (if (fx<= 65 a 90) (fx+ a 32) a))
            (loop (fx+ i 1) #f))))))))

(def (t-remove-comments-char (s : :string))
  (let ((n (string-length s)) (b (new-builder (string-length s))))
    (def (at? i c) (and (fx< i n) (fx= (octet s i) c)))
    (let loop ((i 0))
      (cond
       ((fx>= i n) (built b))
       ((and (at? i 47) (at? (fx+ i 1) 42)) (loop (fx+ i 2)))
       ((and (at? i 42) (at? (fx+ i 1) 47)) (loop (fx+ i 2)))
       ((and (at? i 60) (at? (fx+ i 1) 33) (at? (fx+ i 2) 45) (at? (fx+ i 3) 45)) (loop (fx+ i 4)))
       ((and (at? i 45) (at? (fx+ i 1) 45) (at? (fx+ i 2) 62)) (loop (fx+ i 3)))
       ((and (at? i 45) (at? (fx+ i 1) 45)) (loop (fx+ i 2)))
       ((at? i 35) (loop (fx+ i 1)))
       (else (put! b (octet s i)) (loop (fx+ i 1)))))))

(def (t-replace-comments (s : :string))
  (if (not (index-of s 47))
    s
    (t-replace-comments* s)))

(def (t-replace-comments* (s :- :string))
  (let ((n (string-length s)) (b (new-builder (string-length s))))
    (def (at? i c) (and (fx< i n) (fx= (octet s i) c)))
    (let loop ((i 0) (in? #f))
      (cond
       ((fx>= i n) (when in? (put! b 32)) (built b))
       ((not in?)
        (if (and (at? i 47) (at? (fx+ i 1) 42))
          (loop (fx+ i 2) #t)
          (begin (put! b (octet s i)) (loop (fx+ i 1) #f))))
       ((and (at? i 42) (at? (fx+ i 1) 47)) (put! b 32) (loop (fx+ i 2) #f))
       (else (loop (fx+ i 1) #t))))))

;; As Coraza's: the text with a NUL after it, which the end of a comment can copy
(def (t-remove-comments (s : :string))
  (let* ((n (string-length s))
         (input (string-append s (string #\nul)))
         (b (new-builder n)))
    (def (at? i c) (and (fx< i n) (fx= (octet input i) c)))
    (let loop ((i 0) (in? #f))
      (cond
       ((fx>= i n) (when in? (put! b 32)) (built b))
       ((not in?)
        (cond
         ((and (at? i 47) (at? (fx+ i 1) 42)) (loop (fx+ i 2) #t))
         ((and (at? i 60) (fx< (fx+ i 3) n) (at? (fx+ i 1) 33) (at? (fx+ i 2) 45) (at? (fx+ i 3) 45))
          (loop (fx+ i 4) #t))
         ;; Coraza writes a space here, past the end of what it returns
         ((and (at? i 45) (at? (fx+ i 1) 45)) (built b))
         ((at? i 35) (built b))
         (else (put! b (octet input i)) (loop (fx+ i 1) #f))))
       ((and (at? i 42) (at? (fx+ i 1) 47))
        (put! b (octet input (fx+ i 2)))
        (loop (fx+ i 3) #f))
       ((and (at? i 45) (fx< (fx+ i 2) n) (at? (fx+ i 1) 45) (at? (fx+ i 2) 62))
        (put! b (octet input (fx+ i 3)))
        (loop (fx+ i 4) #f))
       (else (loop (fx+ i 1) #t))))))

(def (escape-byte (c :- :fixnum))
  (case c
    ((97) 7) ((98) 8) ((102) 12) ((110) 10) ((114) 13) ((116) 9) ((118) 11)
    (else #f)))

(def (odigit? (c :- :fixnum)) (fx<= 48 c 55))

(def (t-escape-seq-decode (s : :string))
  (if (not (index-of s 92))
    s
    (let ((n (string-length s)) (b (new-builder (string-length s))))
      (let loop ((i 0))
        (cond
         ((fx>= i n) (built b))
         ((and (fx= (octet s i) 92) (fx< (fx+ i 1) n))
          (let (c (octet s (fx+ i 1)))
            (cond
             ((or (escape-byte c) (and (one-of? c 92 63 39 34) c))
              => (lambda (x) (put! b x) (loop (fx+ i 2))))
             ((and (one-of? c 120 88) (fx< (fx+ i 3) n)
                   (hex-digit? (octet s (fx+ i 2))) (hex-digit? (octet s (fx+ i 3))))
              (put! b (x2c s (fx+ i 2)))
              (loop (fx+ i 4)))
             ((odigit? c)
              (let digits ((j 2))
                (if (and (fx< j 4) (fx< (fx+ i j) n) (odigit? (octet s (fx+ i j))))
                  (digits (fx+ j 1))
                  (begin
                    (put! b (fxand 255 (string->number (substring s (fx+ i 1) (fx+ i j)) 8)))
                    (loop (fx+ i j))))))
             (else (put! b c) (loop (fx+ i 2))))))
         (else (put! b (octet s i)) (loop (fx+ i 1))))))))

(def (js-extended-length (s :- :string) (pos :- :fixnum))
  (let ((n (string-length s)))
    (let loop ((j 0))
      (if (and (fx< j 6) (fx< (fx+ pos j) n) (hex-digit? (octet s (fx+ pos j))))
        (loop (fx+ j 1))
        (if (or (fx= j 0) (fx>= (fx+ pos j) n) (not (fx= (octet s (fx+ pos j)) 125)))
          0
          j)))))

(def (t-js-decode (s : :string))
  (if (not (index-of s 92))
    s
    (let ((n (string-length s)) (b (new-builder (string-length s))))
      (def (at? i c) (and (fx< i n) (fx= (octet s i) c)))
      (def (hex? i) (and (fx< i n) (hex-digit? (octet s i))))
      (let loop ((i 0))
        (cond
         ((fx>= i n) (built b))
         ((not (fx= (octet s i) 92)) (put! b (octet s i)) (loop (fx+ i 1)))
         (else
          (let (ext (if (and (fx< (fx+ i 2) n) (at? (fx+ i 1) 117) (at? (fx+ i 2) 123))
                      (js-extended-length s (fx+ i 3))
                      0))
            (cond
             ((fx> ext 0)
              (let* ((code (let digits ((k 0) (code 0))
                             (if (fx< k ext)
                               (digits (fx+ k 1) (fxior (fxarithmetic-shift-left code 4)
                                                       (x1c (octet s (fx+ i 3 k)))))
                               code)))
                     (low (fxand code 255)))
                (put! b (if (fx<= #xFF01 code #xFF5E) (fxand 255 (fx+ low #x20)) low))
                (loop (fx+ i ext 4))))
             ((and (fx< (fx+ i 5) n) (at? (fx+ i 1) 117)
                   (hex? (fx+ i 2)) (hex? (fx+ i 3)) (hex? (fx+ i 4)) (hex? (fx+ i 5)))
              (let (low (x2c s (fx+ i 4)))
                (put! b (if (and (fx> low 0) (fx< low #x5F)
                                 (one-of? (octet s (fx+ i 2)) 102 70)
                                 (one-of? (octet s (fx+ i 3)) 102 70))
                          (fx+ low #x20)
                          low))
                (loop (fx+ i 6))))
             ((and (fx< (fx+ i 3) n) (at? (fx+ i 1) 120) (hex? (fx+ i 2)) (hex? (fx+ i 3)))
              (put! b (x2c s (fx+ i 2)))
              (loop (fx+ i 4)))
             ((and (fx< (fx+ i 1) n) (odigit? (octet s (fx+ i 1))))
              (let* ((j (let count ((j 0))
                          (if (and (fx< (fx+ i 1 j) n) (fx< j 3))
                            (let (j (fx+ j 1))
                              (if (or (fx>= (fx+ i 1 j) n) (not (odigit? (octet s (fx+ i 1 j)))))
                                j
                                (count j)))
                            j)))
                     (j (if (and (fx= j 3) (fx> (octet s (fx+ i 1)) 51)) 2 j)))
                (put! b (fxand 255 (string->number (substring s (fx+ i 1) (fx+ i 1 j)) 8)))
                (loop (fx+ i 1 j))))
             ((fx< (fx+ i 1) n)
              (let (c (octet s (fx+ i 1)))
                (put! b (or (escape-byte c) c))
                (loop (fx+ i 2))))
             (else
              (put-range! b s i n)
              (built b))))))))))

(def (css-space? (c :- :fixnum))
  (one-of? c 32 12 10 9 13 11))

(def (t-css-decode (s : :string))
  (if (not (index-of s 92))
    s
    (let ((n (string-length s)) (b (new-builder (string-length s))))
      (let loop ((i 0))
        (cond
         ((fx>= i n) (built b))
         ((not (fx= (octet s i) 92)) (put! b (octet s i)) (loop (fx+ i 1)))
         ((not (fx< (fx+ i 1) n)) (loop (fx+ i 1)))
         (else
          (let* ((i (fx+ i 1))
                 (j (let count ((j 0))
                      (if (and (fx< j 6) (fx< (fx+ i j) n) (hex-digit? (octet s (fx+ i j))))
                        (count (fx+ j 1))
                        j))))
            (cond
             ((fx> j 0)
              (let* ((code (let digits ((k 0) (code 0))
                             (if (fx< k j)
                               (digits (fx+ k 1) (fxior (fxarithmetic-shift-left code 4)
                                                       (x1c (octet s (fx+ i k)))))
                               code)))
                     (code (if (fx= code 0) #xFFFD code))
                     (code (if (fx<= #xFF01 code #xFF5E) (fx- code #xFEE0) code)))
                (put-rune! b code)
                (loop (fx+ i j (if (and (fx< (fx+ i j) n) (css-space? (octet s (fx+ i j)))) 1 0)))))
             ((fx= (octet s i) 10) (loop (fx+ i 1)))
             (else (put! b (octet s i)) (loop (fx+ i 1)))))))))))

;; Go's path.Clean
(def (clean-path (path :- :string))
  (let ((n (string-length path)))
    (if (fx= n 0)
      "."
      (let* ((rooted? (fx= (octet path 0) 47))
             (out (new-builder n)))
        (when rooted? (put! out 47))
        (let loop ((r 0) (dotdot (if rooted? 1 0)))
          (def (at? i c) (and (fx< i n) (fx= (octet path i) c)))
          (def (end-or-slash? i) (or (fx= i n) (at? i 47)))
          (cond
           ((fx>= r n)
            (if (fx= (builder-size out) 0) "." (built out)))
           ((at? r 47) (loop (fx+ r 1) dotdot))
           ((and (at? r 46) (end-or-slash? (fx+ r 1))) (loop (fx+ r 1) dotdot))
           ((and (at? r 46) (at? (fx+ r 1) 46) (end-or-slash? (fx+ r 2)))
            (cond
             ((fx> (builder-size out) dotdot)
              (set! (builder-size out) (fx- (builder-size out) 1))
              (let back ()
                (when (and (fx> (builder-size out) dotdot)
                           (not (fx= (char->integer (string-ref (builder-text out) (builder-size out))) 47)))
                  (set! (builder-size out) (fx- (builder-size out) 1))
                  (back)))
              (loop (fx+ r 2) dotdot))
             ((not rooted?)
              (when (fx> (builder-size out) 0) (put! out 47))
              (put! out 46) (put! out 46)
              (loop (fx+ r 2) (builder-size out)))
             (else (loop (fx+ r 2) dotdot))))
           (else
            (when (if rooted? (not (fx= (builder-size out) 1)) (not (fx= (builder-size out) 0)))
              (put! out 47))
            (let copy ((r r))
              (if (and (fx< r n) (not (at? r 47)))
                (begin (put! out (octet path r)) (copy (fx+ r 1)))
                (loop r dotdot))))))))))

;; s up to `end` is what Go's path.Clean leaves as it is: no empty segment (// or a / at the
;; end), no ".", and ".." only at the start of a path that isn't rooted
(def (clean-path? (s :- :string) (end :- :fixnum)) => :boolean
  (and (fx> end 0)
       (let (rooted? (fx= (octet s 0) 47))
         (or (and rooted? (fx= end 1))
             (let loop ((i (if rooted? 1 0)) (dots-only? (not rooted?)))
               (let* ((j (let scan ((j i))
                           (if (or (fx= j end) (fx= (octet s j) 47)) j (scan (fx+ j 1)))))
                      (len (fx- j i)))
                 (cond
                  ((fx= len 0) #f)
                  ((and (fx= len 1) (fx= (octet s i) 46)) #f)
                  ((and (fx= len 2) (fx= (octet s i) 46) (fx= (octet s (fx+ i 1)) 46))
                   (and dots-only? (or (fx= j end) (loop (fx+ j 1) #t))))
                  ((fx= j end) #t)
                  (else (loop (fx+ j 1) #f)))))))))

(def (t-normalize-path (s : :string))
  (let (n (string-length s))
    (cond
     ((fx< n 1) s)
     ((and (fx> n 1) (clean-path? s (if (fx= (octet s (fx- n 1)) 47) (fx- n 1) n))) s)
     (else
      (let (clean (clean-path s))
        (cond
         ((string=? clean ".") "")
         ((fx= (octet s (fx- n 1)) 47) (string-append clean "/"))
         (else clean)))))))

(def (all-dots? (s :- :string))
  (let loop ((i 0))
    (or (fx= i (string-length s)) (and (fx= (octet s i) 46) (loop (fx+ i 1))))))

(def (split-slashes (s :- :string))
  (let loop ((i 0) (start 0) (parts []))
    (cond
     ((fx= i (string-length s)) (reverse (cons (substring s start i) parts)))
     ((fx= (octet s i) 47) (loop (fx+ i 1) (fx+ i 1) (cons (substring s start i) parts)))
     (else (loop (fx+ i 1) start parts)))))

(def (strip-windows-ads (data :- :string))
  (if (not (index-of data 58)) data (strip-windows-ads* data)))

(def (strip-windows-ads* (data :- :string))
  (let* ((drive? (and (fx>= (string-length data) 2) (fx= (octet data 1) 58)
                      (char-alphabetic? (string-ref data 0)) (fx< (octet data 0) 128)))
         (prefix (if drive? (substring data 0 2) ""))
         (data (if drive? (substring data 2 (string-length data)) data))
         (slash? (and (fx> (string-length data) 0) (fx= (octet data (fx- (string-length data) 1)) 47)))
         (data (if slash? (substring data 0 (fx- (string-length data) 1)) data))
         (last (let loop ((i (fx- (string-length data) 1)))
                 (cond ((fx< i 0) #f) ((fx= (octet data i) 47) i) (else (loop (fx- i 1))))))
         (data (if last
                 (let (colon (index-of data 58 (fx+ last 1)))
                   (if colon (substring data 0 colon) data))
                 (let (colon (index-of data 58))
                   (if colon (substring data 0 colon) data)))))
    (string-append prefix data (if slash? "/" ""))))

(def (trim-dots-spaces (seg :- :string))
  (let loop ((end (string-length seg)))
    (if (and (fx> end 0) (one-of? (octet seg (fx- end 1)) 46 32))
      (loop (fx- end 1))
      (substring seg 0 end))))

;; a segment, not all dots, ends with a dot or a space
(def (trailing-dot-or-space? (s :- :string)) => :boolean
  (let (n (string-length s))
    (let loop ((i 0) (start 0) (dots? #t))
      (def (ends?) (and (fx> i start) (not dots?) (one-of? (octet s (fx- i 1)) 46 32)))
      (cond
       ((fx= i n) (ends?))
       ((fx= (octet s i) 47) (or (ends?) (loop (fx+ i 1) (fx+ i 1) #t)))
       (else (loop (fx+ i 1) start (and dots? (fx= (octet s i) 46))))))))

(def (strip-windows-trailing (data :- :string))
  (let (segments (split-slashes data))
    (if (not (trailing-dot-or-space? data))
      data
      (let loop ((segments segments) (out []))
        (if (null? segments)
          (string-join-slash (reverse out))
          (let (seg (car segments))
            (if (all-dots? seg)
              (loop (cdr segments) (cons seg out))
              (let (trimmed (trim-dots-spaces seg))
                (if (fx= (string-length trimmed) 0)
                  (loop (cdr segments) out)
                  (loop (cdr segments) (cons trimmed out)))))))))))

;; not (apply string-append ...): a request can hold more segments than a procedure takes arguments
(def (string-join-slash (parts :- :list))
  => :string
  (if (null? parts)
    ""
    (let* ((n (let size ((parts (cdr parts)) (n (string-length (:- (car parts) :string))))
                (if (null? parts)
                  n
                  (size (cdr parts) (fx+ n 1 (string-length (:- (car parts) :string)))))))
           (out (make-string n #\/)))
      (let copy ((parts parts) (i 0))
        (if (null? parts)
          out
          (let (part (:- (car parts) :string))
            (string-copy! out i part)
            (copy (cdr parts) (fx+ i (string-length part) 1))))))))

(def (t-normalize-path-win (s : :string))
  (if (fx< (string-length s) 1)
    s
    (strip-windows-trailing
     (strip-windows-ads
      (t-normalize-path (forward-slashes s))))))

(def (forward-slashes (s :- :string)) => :string
  (if (not (index-of s 92))
    s
    (let (out (string-copy s))
      (let loop ((i 0))
        (when (fx< i (string-length out))
          (when (fx= (octet out i) 92) (string-set! out i #\/))
          (loop (fx+ i 1))))
      out)))

(def base64-table
  (let (table (make-vector 256 127))
    (let loop ((i 0))
      (when (fx< i 64)
        (vector-set! table
                     (char->integer
                      (string-ref "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/" i))
                     i)
        (loop (fx+ i 1))))
    (vector-set! table 61 64)
    table))

(def (base64-decode (s :- :string) ext?)
  (let ((n (string-length s)) (b (new-builder (string-length s))))
    (let loop ((i 0) (k 0) (x 0))
      (def (finish)
        (case k
          ((2) (put! b (fxand 255 (fxarithmetic-shift-right (fxarithmetic-shift-left x 12) 16))))
          ((3) (let (x (fxarithmetic-shift-left x 6))
                 (put! b (fxand 255 (fxarithmetic-shift-right x 16)))
                 (put! b (fxand 255 (fxarithmetic-shift-right x 8))))))
        (built b))
      (if (fx>= i n)
        (finish)
        (let (c (octet s i))
          (cond
           ((and ext? (or (unicode-space? c) (fx= c 46))) (loop (fx+ i 1) k x))
           ((or (fx= c 13) (fx= c 10)) (loop (fx+ i 1) k x))
           ((or (fx= c 61) (fx= c 32)) (finish))
           (else
            (let* ((c (if ext? (case c ((45) 43) ((95) 47) (else c)) c))
                   (d (if (fx<= c 127) (vector-ref base64-table c) 127)))
              (cond
               ((fx= d 127) (if ext? (loop (fx+ i 1) k x) (finish)))
               (else
                (let ((x (fxior (fxarithmetic-shift-left x 6) (fxand d 63))) (k (fx+ k 1)))
                  (if (fx= k 4)
                    (begin
                      (put! b (fxand 255 (fxarithmetic-shift-right x 16)))
                      (put! b (fxand 255 (fxarithmetic-shift-right x 8)))
                      (put! b (fxand 255 x))
                      (loop (fx+ i 1) 0 0))
                    (loop (fx+ i 1) k x)))))))))))))

(def (t-base64-decode (s : :string)) (if (fx= (string-length s) 0) s (base64-decode s #f)))
(def (t-base64-decode-ext (s : :string)) (if (fx= (string-length s) 0) s (base64-decode s #t)))

(def (t-base64-encode (s : :string))
  (let* ((n (string-length s))
         (alphabet "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/")
         (b (new-builder (fx* 2 n))))
    (def (sextet x shift) (char->integer (string-ref alphabet (fxand 63 (fxarithmetic-shift-right x shift)))))
    (let loop ((i 0))
      (let (left (fx- n i))
        (cond
         ((fx>= left 3)
          (let (x (fxior (fxarithmetic-shift-left (octet s i) 16)
                         (fxarithmetic-shift-left (octet s (fx+ i 1)) 8)
                         (octet s (fx+ i 2))))
            (put! b (sextet x 18)) (put! b (sextet x 12)) (put! b (sextet x 6)) (put! b (sextet x 0))
            (loop (fx+ i 3))))
         ((fx= left 2)
          (let (x (fxior (fxarithmetic-shift-left (octet s i) 16) (fxarithmetic-shift-left (octet s (fx+ i 1)) 8)))
            (put! b (sextet x 18)) (put! b (sextet x 12)) (put! b (sextet x 6)) (put! b 61)
            (built b)))
         ((fx= left 1)
          (let (x (fxarithmetic-shift-left (octet s i) 16))
            (put! b (sextet x 18)) (put! b (sextet x 12)) (put! b 61) (put! b 61)
            (built b)))
         (else (built b)))))))

(def (octets-u8vector (s :- :string))
  (let* ((n (string-length s)) (v (make-u8vector n)))
    (let loop ((i 0))
      (when (fx< i n) (u8vector-set! v i (octet s i)) (loop (fx+ i 1))))
    v))

(def (u8vector-octets (v :- :u8vector))
  (let* ((n (u8vector-length v)) (s (make-string n)))
    (let loop ((i 0))
      (when (fx< i n) (string-set! s i (integer->char (u8vector-ref v i))) (loop (fx+ i 1))))
    s))

(def (t-sha1 (s : :string)) (u8vector-octets (sha1 (octets-u8vector s))))
(def (t-md5 (s : :string)) (u8vector-octets (md5 (octets-u8vector s))))

;;; HTML entities, as golang.org/x/net/html's UnescapeString (v0.64.0, what Coraza links)
(def html-replacements
  #(#x20AC #x0081 #x201A #x0192 #x201E #x2026 #x2020 #x2021 #x02C6 #x2030 #x0160 #x2039 #x0152
    #x008D #x017D #x008F #x0090 #x2018 #x2019 #x201C #x201D #x2022 #x2013 #x2014 #x02DC #x2122
    #x0161 #x203A #x0153 #x009D #x017E #x0178))

(def (alnum-octet? (c :- :fixnum))
  (or (fx<= 97 c 122) (fx<= 65 c 90) (fx<= 48 c 57)))

;; one entity at `src` (an &): what it reads as goes to `b`; the position after it
(def (unescape-entity (b :- builder) (s :- :string) (src :- :fixnum))
  (let* ((n (fx- (string-length s) src))
         (at (lambda (k) (octet s (fx+ src k)))))
    (cond
     ((fx<= n 1) (put! b 38) (fx+ src 1))
     ((fx= (at 1) 35)
      (if (fx<= n 2)
        (begin (put! b 38) (fx+ src 1))
        (let* ((hex? (one-of? (at 2) 120 88))
               (i0 (if hex? 3 2)))
          (let loop ((i i0) (x 0))
            (let (d (if (fx< i n)
                      (let (c (at i)) (if hex? (hex-value c) (if (fx<= 48 c 57) (fx- c 48) -1)))
                      -1))
              (cond
               ((fx>= d 0)
                (loop (fx+ i 1) (if (fx<= x #x10FFFF) (fx+ (fx* x (if hex? 16 10)) d) x)))
               ((fx= i i0) (put! b 38) (fx+ src 1))
               (else
                (let ((end (if (and (fx< i n) (fx= (at i) 59)) (fx+ i 1) i))
                      (x (cond
                          ((fx<= #x80 x #x9F) (vector-ref html-replacements (fx- x #x80)))
                          ((or (fx= x 0) (fx<= #xD800 x #xDFFF) (fx> x #x10FFFF)) #xFFFD)
                          (else x))))
                  (put-rune! b x)
                  (fx+ src end)))))))))
     (else
      (let* ((i (let loop ((i 1))
                  (if (fx>= i n)
                    i
                    (let (c (at i))
                      (cond ((alnum-octet? c) (loop (fx+ i 1)))
                            ((fx= c 59) (fx+ i 1))
                            (else i))))))
             (name (substring s (fx+ src 1) (fx+ src i))))
        (def (copy-raw) (put-range! b s src (fx+ src i)) (fx+ src i))
        (if (fx= (string-length name) 0)
          (copy-raw)
          (let (x (html-entity name))
            (cond
             ((fixnum? x) (put-rune! b x) (fx+ src i))
             ((pair? x) (put-rune! b (car x)) (put-rune! b (cdr x)) (fx+ src i))
             (else
              (let loop ((j (fxmin (fx- (string-length name) 1) html-entity-longest-without-semicolon)))
                (if (fx<= j 1)
                  (copy-raw)
                  (let (x (html-entity (substring name 0 j)))
                    (if (fixnum? x)
                      (begin (put-rune! b x) (fx+ src j 1))
                      (loop (fx- j 1)))))))))))))))

(def (t-html-entity-decode (s : :string))
  (let (first (index-of s 38))
    (if (not first)
      s
      (let ((n (string-length s)) (b (new-builder (string-length s))))
        (put-range! b s 0 first)
        (let loop ((src first))
          (cond
           ((fx>= src n) (built b))
           ((fx= (octet s src) 38) (loop (unescape-entity b s src)))
           (else (put! b (octet s src)) (loop (fx+ src 1)))))))))

;;; By name, as Coraza registers them
(def transformations
  (let (table (make-hash-table-string))
    (for-each
     (lambda (entry) (hash-put! table (string-downcase (car entry)) (cdr entry)))
     [["base64Decode" . t-base64-decode]
      ["base64DecodeExt" . t-base64-decode-ext]
      ["base64Encode" . t-base64-encode]
      ["cmdLine" . t-cmd-line]
      ["compressWhitespace" . t-compress-whitespace]
      ["cssDecode" . t-css-decode]
      ["escapeSeqDecode" . t-escape-seq-decode]
      ["hexDecode" . t-hex-decode]
      ["hexEncode" . t-hex-encode]
      ["htmlEntityDecode" . t-html-entity-decode]
      ["jsDecode" . t-js-decode]
      ["length" . t-length]
      ["lowercase" . t-lowercase]
      ["md5" . t-md5]
      ["none" . t-none]
      ["normalisePath" . t-normalize-path]
      ["normalisePathWin" . t-normalize-path-win]
      ["normalizePath" . t-normalize-path]
      ["normalizePathWin" . t-normalize-path-win]
      ["removeComments" . t-remove-comments]
      ["removeCommentsChar" . t-remove-comments-char]
      ["removeNulls" . t-remove-nulls]
      ["removeWhitespace" . t-remove-whitespace]
      ["replaceComments" . t-replace-comments]
      ["replaceNulls" . t-replace-nulls]
      ["sha1" . t-sha1]
      ["uppercase" . t-uppercase]
      ["urlDecode" . t-url-decode]
      ["urlDecodeUni" . t-url-decode-uni]
      ["urlEncode" . t-url-encode]
      ["utf8toUnicode" . t-utf8-to-unicode]
      ["trim" . t-trim]
      ["trimLeft" . t-trim-left]
      ["trimRight" . t-trim-right]])
    table))
