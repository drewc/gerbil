;;; -*- Gerbil -*-
;;; © vyzo
;;; json reader
(import :std/error
        :std/io
        :std/io/bio/api
        (only-in :std/io/bio/macros __input-buffer __if-input-buffer)
        :std/list/walist
        :std/encoding/hex
        (only-in :std/text/parser/char-set
                 char-strict-whitespace?
                 codepoint-high-surrogate?
                 codepoint-low-surrogate?
                 codepoint-surrogate?
                 codepoint-surrogate-pair?
                 surrogates->char)
        ./env)
(export parse-json
        raise-invalid-json-token
        read-json-hash
        read-json-walist/string
        read-json-walist/symbol
        read-json-hash/symbol
        read-json-hash/string
        read-json-list
        read-json-string
        read-json-number)
(declare (not safe))

;;; error helper
(defrule (raise-invalid-json-token where reader char)
  (if (eof-object? char)
    (raise-premature-end-of-input where "Incomplete JSON; EOF reached" reader)
    (raise-io-error where "Invalid JSON token" reader char)))

(defrule (json-space? byte)
  (case byte
    ((32 9 10 13) #t)
    (else #f)))

;; Skip whitespace and consume the next token's first character in one pass.
(def (read-json-token (reader : BufferedReader) input) => (U :char :eof)
  (let next ()
    (def (read-char*)
      (let (char (reader.read-char-utf8))
        (if (char-strict-whitespace? char) (next) char)))
    (__if-input-buffer reader input (buf start end advance!)
      (let loop ((i start))
        (if (fx< i end)
          (let (byte (##u8vector-ref buf i))
            (cond
             ;; Consume indentation in groups of four, even when a delimiter
             ;; cuts through the run. Short and mixed runs use the byte path.
             ((and (fx= byte 32) (fx<= i (##fx- end 4))
                   (fx= 32 (##u8vector-ref buf (##fx+ i 1))
                           (##u8vector-ref buf (##fx+ i 2))
                           (##u8vector-ref buf (##fx+ i 3))))
              (loop (##fx+ i 4)))
             ((json-space? byte) (loop (fx+ i 1)))
             ((fx< byte 128)
              (advance! (fx+ i 1))
              (integer->char byte))
             (else
              (advance! i)
              (read-char*))))
          (begin
            (advance! end)
            (read-char*))))
      (read-char*))))

;;; main dispatch (exported)

;; Select the buffer once per public call. Recursive readers keep the
;; original stream for refills, limits and error reporting.
(def (parse-json (reader : BufferedReader) (opt : JSONReadOptions))
  (parse-json* reader (__input-buffer reader) opt))

(def (parse-json* (reader :- BufferedReader) input (opt :- JSONReadOptions)) => :t
  (parse-json-token reader input opt (read-json-token reader input)))

(def (parse-json-token (reader : BufferedReader)
                       input
                       (opt    : JSONReadOptions)
                       (char   : (U :char :eof))) => :t
  (if (eof-object? char)
    #!eof
    (case char
      ((#\{) (read-json-hash* reader input opt))
      ((#\[) (read-json-list* reader input opt))
      ((#\") (read-json-string* reader input))
      ((#\t) (read-json-true reader))
      ((#\f) (read-json-false reader))
      ((#\n) (read-json-null reader))
      ((#\- #\0 #\1 #\2 #\3 #\4 #\5 #\6 #\7 #\8 #\9)
       (read-json-number* char reader input))
      (else
       (raise-invalid-json-token parse-json reader char)))))

;;; hash/object reading

(defrule (def-object-reader (name impl reader input opt) => type body ...)
  (begin
    (def (name (reader : BufferedReader) (opt : JSONReadOptions)) => type
      (impl reader (__input-buffer reader) opt))
    (def (impl (reader :- BufferedReader) input (opt :- JSONReadOptions)) => type
      body ...)))

(def (read-json-hash (reader : BufferedReader) (opt : JSONReadOptions))
  (read-json-hash* reader (__input-buffer reader) opt))

(def (read-json-hash* (reader :- BufferedReader) input (opt :- JSONReadOptions)) => :t
  (if opt.key-as-symbol
    (if opt.object-as-hash
      (read-json-hash/symbol* reader input opt)
      (read-json-walist/symbol* reader input opt))
    (if opt.object-as-hash
      (read-json-hash/string* reader input opt)
      (read-json-walist/string* reader input opt))))

;; Expand the member loop separately for each representation and policy.
;; The default loop only reads the key and value and stores the pair.
(defrule (read-members where reader input opt read-key (key value) check store)
  (let lp ()
    (alet (key (read-key reader input))
      check
      (let (value (parse-json* reader input opt))
        store)
      (let (sep (read-json-token reader input))
        (case sep
          ((#\,) (lp))
          ((#\}) (void))
          (else (raise-invalid-json-token where reader sep)))))))

(defrule (reject-duplicate! where table key)
  (when (hash-key? table key)
    (raise-io-error where "Duplicate hash key in JSON input" key)))

;; Preserve every member in source order. Only strict readers need a
;; separate table to remember which names occurred in this object.
(defrule (def-walist-reader name impl read-key type wrap make-seen)
  (def-object-reader (name impl reader input opt) => type
    (let (lst [])
      (if opt.reject-duplicates
        (let (seen (make-seen))
          (read-members name reader input opt read-key (key value)
            (reject-duplicate! name seen key)
            (begin
              (seen.set! key #t)
              (set! lst (cons (cons key value) lst)))))
        (read-members name reader input opt read-key (key value)
          (void)
          (set! lst (cons (cons key value) lst))))
      (wrap (reverse! lst)))))

(def-walist-reader read-json-walist/string read-json-walist/string* read-json-hash-key/string
  WAList __walist make-hash-table-string)
(def-walist-reader read-json-walist/symbol read-json-walist/symbol* read-json-hash-key/symbol
  WAListq __walistq make-hash-table-eq)

;; Hash tables already track membership. An unconditional set! leaves the
;; last value for each name, including when an earlier value was false.
(defrule (def-hash-reader name impl read-key make-table)
  (def-object-reader (name impl reader input opt) => HashTable
    (let (obj (make-table))
      (if opt.reject-duplicates
        (read-members name reader input opt read-key (key value)
          (reject-duplicate! name obj key)
          (obj.set! key value))
        (read-members name reader input opt read-key (key value)
          (void)
          (obj.set! key value)))
      obj)))

(def-hash-reader read-json-hash/symbol read-json-hash/symbol* read-json-hash-key/symbol make-hash-table-eq)
(def-hash-reader read-json-hash/string read-json-hash/string* read-json-hash-key/string make-hash-table)

;;; hash key reading helpers

(def (read-json-hash-key/string (reader : BufferedReader) input)
  ;; returns #f for empty object (}), string key otherwise
  (let (char (read-json-token reader input))
    (case char
      ((#\")
       (let (key (read-json-string* reader input))
         (let (colon (read-json-token reader input))
           (unless (eqv? colon #\:)
             (raise-invalid-json-token read-json-hash-key/string reader colon))
           key)))
      ((#\}) #f)
      (else (raise-invalid-json-token read-json-hash-key/string reader char)))))

(def (read-json-hash-key/symbol (reader : BufferedReader) input)
  (alet (key (read-json-hash-key/string reader input))
    (string->symbol key)))

;;; list/array reading

(def (read-json-list (reader : BufferedReader) (opt : JSONReadOptions))
  (read-json-list* reader (__input-buffer reader) opt))

(def (read-json-list* (reader :- BufferedReader) input (opt :- JSONReadOptions)) => :t
  (def (finish lst)
    (let (items (reverse! lst))
      (if opt.array-as-vector (list->vector items) items)))
  (let lp ((items []))
    (let (char (read-json-token reader input))
      (cond
       ((eqv? char #\]) (finish items))
       ((eof-object? char)
        (raise-invalid-json-token read-json-list reader char))
       (else
        (let* ((obj (parse-json-token reader input opt char))
               (items (cons obj items))
               (sep (read-json-token reader input)))
          (case sep
            ((#\,) (lp items))
            ((#\]) (finish items))
            (else (raise-invalid-json-token read-json-list reader sep)))))))))

;;; string reading

;;; NB: JSON RFC 8259 and I-JSON RFC 7493 say strings MUST be UTF-8
;;; (though RFC 8259 allows an exception for JSON used as "part of a closed ecosystem"),
;;; but also say \uXXXX codes are UTF-16 — WTAF?
;;; (RFC 7493 also explicitly forbids surrogate code points outside
;;; a valid high- then low- surrogate pair.)
;;; We throw an error on invalid \u escape sequences, including invalid UTF-16 surrogate sequences.

(def (read-json-string (reader : BufferedReader)) => :string
  (read-json-string* reader (__input-buffer reader)))

(def (read-json-string* (reader :- BufferedReader) input) => :string
  ;; Object keys and most short strings fit in the current buffer. Leave
  ;; the cursor untouched on a miss so the stream decoder handles escapes,
  ;; incomplete characters and malformed UTF-8 exactly as for other readers.
  (__if-input-buffer reader input (buf start end advance!)
    (let scan ((i start))
      (if (fx< i end)
        (let (byte (##u8vector-ref buf i))
          (cond
           ((fx= byte #x22)
            (let (str (utf8->string buf start i))
              (advance! (fx+ i 1))
              str))
           ((or (fx= byte #x5c) (fx>= byte 128))
            (read-json-string/stream reader))
           (else (scan (fx+ i 1)))))
        (read-json-string/stream reader)))
    (read-json-string/stream reader)))

(def (read-json-string/stream (reader : BufferedReader)) => :string
  (def (read-escape-char) => :char
    (:-
     (let (char (reader.read-char-utf8))
       (case char
         ((#\" #\\ #\/) char)
         ((#\n) #\newline)
         ((#\r) #\return)
         ((#\t) #\tab)
         ((#\b) #\backspace)
         ((#\f) #\page)
         ((#\u) (read-escape-unicode))
         (else
          (raise-invalid-json-token read-escape-char reader char))))
     :char))

  (def (read-escape-unicode) => :char
    (:-
     (let ((codepoint (read-escape-hex)))
       (cond
        ((not (codepoint-surrogate? codepoint))
         (integer->char codepoint))
        ((codepoint-low-surrogate? codepoint) ;; low surrogate forbidden in first position
         (raise-invalid-json-token read-escape-unicode reader codepoint))
        ((codepoint-high-surrogate? codepoint) ;; high surrogate, must be followed by low surrogate
         (defrule (expect x)
           (let (char (reader.read-char-utf8))
             (unless (eqv? char x)
               (raise-invalid-json-token read-escape-unicode reader char))))
         (expect #\\)
         (expect #\u)
         (let ((hi codepoint) (lo (read-escape-hex)))
           (unless (codepoint-surrogate-pair? hi lo)
             (raise-invalid-json-token read-escape-unicode reader lo))
           (surrogates->char hi lo)))))
     :char))

  ;; read 16-bit big-endian hex integer
  (def (read-escape-hex) => :fixnum
    ;; read 4 hex digits, accumulate MSB-first
    (let* ((h1 (read-hex)) (h2 (read-hex)) (h3 (read-hex)) (h4 (read-hex)))
      (fx+ (fxarithmetic-shift-left h1 12)
           (fxarithmetic-shift-left h2 8)
           (fxarithmetic-shift-left h3 4)
           h4)))

  (def (read-hex) => :fixnum
    (let* ((char (reader.read-char-utf8))
           (digit (unhex* char)))
      (if digit
        (:- digit :fixnum)
        (raise-invalid-json-token hex-value reader char))))

  (let (root [#f])
    (let lp ((tl root))
      (let (char (reader.read-char-utf8))
        (case char
          ((#\")
           (list->string (cdr root)))
          ((#\\)
           (let* ((char (read-escape-char))
                  (tl* [char]))
             (set! (cdr tl) tl*)
             (lp tl*)))
          (else
           (if (eof-object? char)
             (raise-invalid-json-token read-json-string reader char)
             (let (tl* [char])
               (set! (cdr tl) tl*)
               (lp tl*)))))))))

;;; number reading

(cond-expand
 (,(compilation-target? C)
  (import :std/ffi)
  (C-ffi-macrology)
  (C-include "<math.h>" "<stdlib.h>")
  ;; strtod needs a terminator. Never read or overwrite the delimiter,
  ;; which can also be the end of a delimited reader's window.
  (C-declare #<<END-C
static double json_decimal(int first, ___SCMOBJ buf, size_t start, size_t len)
{
  char token[64], *end;
  int decimal = 0;
  if (len > sizeof(token) - 2 || (first != '-' && (first < '0' || first > '9')))
    return NAN;
  token[0] = first;
  for (size_t i = 0; i < len; ++i) {
    char c = U8_DATA(buf)[start + i];
    if (c == '.' || c == 'e' || c == 'E') decimal = 1;
    else if (c != '-' && c != '+' && (c < '0' || c > '9')) return NAN;
    token[i + 1] = c;
  }
  if (!decimal) return NAN; /* keep large integers exact */
  token[len + 1] = 0;
  double n = strtod(token, &end);
  return end == token + len + 1 ? n : NAN;
}
END-C
  )
  (def-C-lambda parse-decimal (int scheme-object size_t size_t) double "json_decimal")))

(def (read-json-number first-char (reader : BufferedReader))
  (read-json-number* first-char reader (__input-buffer reader)))

(def (read-json-number* first-char (reader :- BufferedReader) input)
  ;; The caller has consumed first-char. Keep the delimiter for the
  ;; enclosing parser and only commit once the whole token is available.
  (def (parse str)
    (or (string->number str)
        (raise-io-error read-json-number "Invalid JSON number" reader str)))
  (def (parse-buffer buf start end)
    (cond-expand
     (,(compilation-target? C)
      (let (n (parse-decimal (char->integer first-char) buf start (fx- end start)))
        (if (##flfinite? n) n (parse-string buf start end))))
     (else (parse-string buf start end))))
  (def (parse-string buf start end)
    (let (str (make-string (fx+ 1 (fx- end start))))
      (string-set! str 0 first-char)
      (let copy ((i start) (j 1))
        (if (fx< i end)
          (begin
            (string-set! str j (integer->char (##u8vector-ref buf i)))
            (copy (fx+ i 1) (fx+ j 1)))
          (parse str)))))
  (def (stream)
    (let (chars [first-char])
      (let lp ((tl chars))
        (let (char (reader.peek-char-utf8))
          (if (or (eof-object? char)
                  (memv char '(#\] #\} #\,))
                  (char-strict-whitespace? char))
            (parse (list->string chars))
            (let (tl* [(reader.read-char-utf8)])
              (set! (cdr tl) tl*)
              (lp tl*)))))))
  (__if-input-buffer reader input (buf start end advance!)
    (let* ((negative? (eqv? first-char #\-))
           (first (char->integer first-char)))
      ;; n is the magnitude while the token is a small decimal integer.
      ;; Defer decimals and overflow until the complete token is available.
      (let scan ((i start)
                 (n (if negative? 0 (and (fx<= 48 first 57) (fx- first 48)))))
        (if (fx< i end)
          (let (byte (##u8vector-ref buf i))
            (cond
             ((fx<= 48 byte 57)
              (scan (fx+ i 1)
                    (and n (alet (x (##fx*? n 10))
                             (##fx+? x (fx- byte 48))))))
             ((or (json-space? byte) (fx= byte 44) (fx= byte 93) (fx= byte 125))
              (advance! i)
              (if (and n (or (not negative?) (fx> i start)))
                (if negative? (fx- 0 n) n)
                (parse-buffer buf start i)))
             ((fx< byte 128) (scan (fx+ i 1) #f))
             (else (stream))))
          (stream))))
    (stream)))

;;; true / false / null

(def (read-json-true (reader : BufferedReader))
  (skip-chars '(#\r #\u #\e) reader)
  #t)

(def (read-json-false (reader : BufferedReader))
  (skip-chars '(#\a #\l #\s #\e) reader)
  #f)

(def (read-json-null (reader : BufferedReader))
  (skip-chars '(#\u #\l #\l) reader)
  #!void)

(def (skip-chars chars (reader : BufferedReader))
  (let lp ((rest chars))
    (match rest
      ([char . rest]
       (let (next (reader.read-char-utf8))
         (unless (eqv? next char)
           (raise-invalid-json-token skip-chars reader next)))
       (lp rest))
      (else (void)))))
