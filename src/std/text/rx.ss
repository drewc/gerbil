;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Regular expressions that never backtrack
;;;
;;; Thompson automaton with lazy deterministic transitions for predicates and
;;; a Pike VM for captures. Both machines step by Unicode scalar in text mode
;;; and by byte in binary mode. Positions are always byte offsets.
(import :std/error)
(export compile-rx rx? rx-source rx-groups rx-match? rx-match rx-search
        rx-match-octets? rx-match-octets rx-state-count)

;;; Syntax tree
;; ['set bits ranges negated?]   direct membership up to 255, ranges above
;; ['cat node ...]       ['alt node ...]
;; ['rep node min max greedy?]   max #f: no limit
;; ['group n node]       the nth capturing group, 0 the whole match
;; ['assert kind]        kind: 'bot 'eot 'bol 'eol 'word 'not-word
;; ['empty]

(def caseless-flag 1)
(def dotall-flag 2)
(def multiline-flag 4)
;; the pattern's characters are bytes, as Go's binaryregexp: no UTF-8
(def bytes-flag 8)

(def (flag? flags flag) (fx= (fxand flags flag) flag))

(def (make-set) (make-u8vector 256 0))

(def (set-add! (set : :u8vector) (lo : :fixnum) (hi : :fixnum))
  (let loop ((b lo))
    (when (fx<= b hi)
      (u8vector-set! set b 1)
      (loop (fx+ b 1)))))

(def (set-has? (set : :u8vector) (b : :fixnum))
  (fx= (u8vector-ref set b) 1))

(def (set-union! (set : :u8vector) (other : :u8vector))
  (let loop ((b 0))
    (when (fx< b 256)
      (when (set-has? other b) (u8vector-set! set b 1))
      (loop (fx+ b 1)))))

;; the other case of each ASCII letter in the set; with `latin1?`, of Latin-1's letters too
(def (set-fold-case! (set : :u8vector) (latin1? #f))
  (def (fold! lo hi)
    (let loop ((b lo))
      (when (fx<= b hi)
        (when (and (not (fx= b #xD7))
                   (or (set-has? set b) (set-has? set (fx+ b 32))))
          (u8vector-set! set b 1)
          (u8vector-set! set (fx+ b 32) 1))
        (loop (fx+ b 1)))))
  (fold! 65 90)
  (when latin1? (fold! #xC0 #xDE)))

;; Keep the common case a table lookup. Negation is folded into the table
;; for the first 256 codes, and applied after range membership for the rest.
(defstruct class
  ((set      :- :u8vector)
   (ranges   :- (List (Pair :fixnum :fixnum)))
   (negated? :- :boolean))
  final: #t)

(def (class-node (c : class) flags)
  (let (set c.set)
    (when (flag? flags caseless-flag)
      (set-fold-case! set (flag? flags bytes-flag)))
    (when c.negated?
      (let loop ((i 0))
        (when (fx< i 256)
          (u8vector-set! set i (fx- 1 (u8vector-ref set i)))
          (loop (fx+ i 1)))))
    ['set set c.ranges c.negated?]))

(def (char-node (code : :fixnum) flags)
  (let (set (make-set))
    (cond
     ((fx< code 256)
      (set-add! set code code)
      (class-node (make-class set [] #f) flags))
     ((flag? flags bytes-flag)
      (raise-bad-argument compile-rx "a byte, up to 255" code))
     (else ['set set [(cons code code)] #f]))))

(def (ascii-class ranges negated?)
  (let (set (make-set))
    (for-each (lambda (r) (set-add! set (car r) (cdr r))) ranges)
    (make-class set [] negated?)))

(def digit-ranges '((48 . 57)))
(def word-ranges '((48 . 57) (65 . 90) (97 . 122) (95 . 95)))
(def space-ranges '((9 . 10) (12 . 13) (32 . 32)))

(def posix-classes
  '(("alnum" (48 . 57) (65 . 90) (97 . 122))
    ("alpha" (65 . 90) (97 . 122))
    ("ascii" (0 . 127))
    ("blank" (9 . 9) (32 . 32))
    ("cntrl" (0 . 31) (127 . 127))
    ("digit" (48 . 57))
    ("graph" (33 . 126))
    ("lower" (97 . 122))
    ("print" (32 . 126))
    ("punct" (33 . 47) (58 . 64) (91 . 96) (123 . 126))
    ("space" (9 . 13) (32 . 32))
    ("upper" (65 . 90))
    ("word" (48 . 57) (65 . 90) (97 . 122) (95 . 95))
    ("xdigit" (48 . 57) (65 . 70) (97 . 102))))

;;; Parser
(def (parse-rx (str : :string) (flags : :fixnum))
  (def size (string-length str))
  (def i 0)
  (def groups 0)
  (def bytes? (flag? flags bytes-flag))
  (def (fail what)
    (raise-bad-argument compile-rx what str i))
  (def (peek (k 0))
    (let (j (fx+ i k))
      (and (fx< j size) (string-ref str j))))
  (def (next!)
    (unless (fx< i size) (fail "more pattern"))
    (let (c (string-ref str i))
      (set! i (fx+ i 1))
      c))
  (def (eat? c)
    (and (eqv? (peek) c) (begin (set! i (fx+ i 1)) #t)))
  (def (expect! c)
    (unless (eat? c) (fail (string #\" c #\"))))

  (def (hex-value!)
    (if (eat? #\{)
      (let loop ((n 0))
        (when (fx> n #x10ffff) (fail "a Unicode code point"))
        (if (eat? #\})
          n
          (loop (fx+ (fx* n 16) (hex-digit! (next!))))))
      (let* ((a (hex-digit! (next!))) (b (hex-digit! (next!))))
        (fx+ (fx* a 16) b))))
  (def (hex-digit! c)
    (or (string->number (string c) 16) (fail "a hexadecimal digit")))

  (def (octal-value! first)
    (let loop ((n (fx- (char->integer first) 48)) (k 1))
      (let (c (peek))
        (if (and (fx< k 3) c (char<=? #\0 c #\7))
          (begin (next!) (loop (fx+ (fx* n 8) (fx- (char->integer c) 48)) (fx+ k 1)))
          n))))

  ;; after a backslash: a character code, a class or an assertion, as [kind value]
  (def (escape!)
    (let (c (next!))
      (case c
        ((#\d) ['class (ascii-class digit-ranges #f)])
        ((#\D) ['class (ascii-class digit-ranges #t)])
        ((#\w) ['class (ascii-class word-ranges #f)])
        ((#\W) ['class (ascii-class word-ranges #t)])
        ((#\s) ['class (ascii-class space-ranges #f)])
        ((#\S) ['class (ascii-class space-ranges #t)])
        ((#\b) ['assert 'word])
        ((#\B) ['assert 'not-word])
        ((#\A) ['assert 'bot])
        ((#\z #\Z) ['assert 'eot])
        ((#\n) ['char 10])
        ((#\r) ['char 13])
        ((#\t) ['char 9])
        ((#\f) ['char 12])
        ((#\v) ['char 11])
        ((#\a) ['char 7])
        ((#\e) ['char 27])
        ((#\x) ['char (hex-value!)])
        ((#\0) ['char (octal-value! c)])
        ;; one digit is a backreference, which RE2 doesn't have
        ((#\1 #\2 #\3 #\4 #\5 #\6 #\7)
         (let (d (peek))
           (unless (and d (char<=? #\0 d #\7)) (fail "no backreference"))
           ['char (octal-value! c)]))
        ((#\Q) ['quote (quoted!)])
        (else
         (if (or (char-alphabetic? c) (char-numeric? c))
           (fail (string-append "a known escape, not \\" (string c)))
           ['char (char->integer c)])))))

  ;; \Q...\E: the characters up to \E or the end
  (def (quoted!)
    (let loop ((chars []))
      (cond
       ((fx>= i size) (reverse chars))
       ((and (eqv? (peek) #\\) (eqv? (peek 1) #\E)) (set! i (fx+ i 2)) (reverse chars))
       (else (loop (cons (char->integer (next!)) chars))))))

  ;; a character of a class: its code, or a class for \d and the like
  (def (class-member!)
    (let (c (next!))
      (if (eqv? c #\\)
        (with ([kind value] (escape!))
          (case kind
            ((char) value)
            ((class) value)
            ((assert) (if (eq? value 'word) 8 (fail "a class member")))
            (else (fail "a class member"))))
        (char->integer c))))

  (def (class!)
    (let* ((negated? (eat? #\^))
           (set (make-set))
           (ranges []))
      (def (add-range! lo hi)
        (when (fx> lo hi) (fail "a range in order"))
        (when (and bytes? (fx> hi 255)) (fail "a byte, up to \\xff"))
        (when (fx< lo 256) (set-add! set lo (fxmin hi 255)))
        (when (fx>= hi 256)
          (set! ranges (cons (cons (fxmax 256 lo) hi) ranges))))
      ;; Embedded classes are ASCII shorthands or their complements.
      (def (add-class! (c : class))
        (if c.negated?
          (let loop ((b 0))
            (if (fx< b 256)
              (begin
                (unless (set-has? c.set b) (u8vector-set! set b 1))
                (loop (fx+ b 1)))
              (unless bytes? (add-range! 256 #x10ffff))))
          (set-union! set c.set)))
      (let loop ((first? #t))
        (cond
         ((and (not first?) (eat? #\])) (make-class set ranges negated?))
         ((and (eqv? (peek) #\[) (eqv? (peek 1) #\:))
          (let* ((end (or (string-index-from str #\] i) (fail "\":]\"")))
                 (name (substring str (fx+ i 2) (fx- end 1)))
                 (negate? (and (fx> (string-length name) 0) (eqv? (string-ref name 0) #\^)))
                 (name (if negate? (substring name 1 (string-length name)) name))
                 (ranges (or (assoc name posix-classes) (fail "a POSIX class"))))
            (set! i (fx+ end 1))
            (add-class! (ascii-class (cdr ranges) negate?))
            (loop #f)))
         (else
          (let (lo (class-member!))
            (cond
             ((class? lo) (add-class! lo))
             ((and (eqv? (peek) #\-) (peek 1) (not (eqv? (peek 1) #\])))
              (next!)
              (let (hi (class-member!))
                (if (class? hi) (fail "a range's end") (add-range! lo hi))))
             (else (add-range! lo lo)))
            (loop #f)))))))

  (def (string-index-from str c start)
    (let loop ((j start))
      (cond ((fx>= j size) #f)
            ((and (eqv? (string-ref str j) c) (fx> j (fx+ start 2))) j)
            (else (loop (fx+ j 1))))))

  ;; {n}, {n,} or {n,m}: [min max], or #f and nothing read if it isn't one
  (def (counted!)
    (let ((start i))
      (def (number!)
        (let loop ((n #f))
          (let (c (peek))
            (if (and c (char-numeric? c))
              (begin (next!) (loop (fx+ (fx* (or n 0) 10) (fx- (char->integer c) 48))))
              n))))
      (next!)
      (let* ((lo (number!))
             (comma? (eat? #\,))
             (hi (if comma? (number!) lo)))
        (if (and lo (eat? #\}))
          [lo hi]
          (begin (set! i start) #f)))))

  (def (quantified! node)
    (let loop ((node node))
      (let* ((c (peek))
             (bounds (case c
                       ((#\*) (next!) [0 #f])
                       ((#\+) (next!) [1 #f])
                       ((#\?) (next!) [0 1])
                       ((#\{) (counted!))
                       (else #f))))
        (if bounds
          (with ([lo hi] bounds)
            (when (and hi (fx> lo hi)) (fail "a count in order"))
            (when (fx> (or hi lo) 1000) (fail "a count up to 1000"))
            ;; lazy takes as little as it can; possessive is greedy here, nothing backtracks
            (let (greedy? (not (eat? #\?)))
              (when greedy? (eat? #\+))
              (loop ['rep node lo hi greedy?])))
          node))))

  ;; (?flags) or (?flags:...): the flags, and #t if a group follows
  (def (group-flags! flags)
    (let loop ((flags flags) (on? #t))
      (let (c (next!))
        (def (with-flag f)
          (loop (if on? (fxior flags f) (fxand flags (fxnot f))) on?))
        (case c
          ((#\i) (with-flag caseless-flag))
          ((#\s) (with-flag dotall-flag))
          ((#\m) (with-flag multiline-flag))
          ((#\U) (loop flags on?))
          ((#\-) (loop flags #f))
          ((#\)) (values flags #f))
          ((#\:) (values flags #t))
          (else (fail "a group RE2 knows"))))))

  (def (group! flags)
    (cond
     ((eat? #\?)
      (cond
       ((or (eqv? (peek) #\<) (and (eqv? (peek) #\P) (eqv? (peek 1) #\<)))
        (when (eqv? (peek) #\P) (next!))
        (next!)
        (when (memv (peek) '(#\= #\!)) (fail "a group RE2 knows: no lookbehind"))
        (let loop () (unless (eqv? (next!) #\>) (loop)))
        (capture! flags))
       (else
        (let-values (((inner group?) (group-flags! flags)))
          (if group?
            (begin0 (alternation! inner) (expect! #\)))
            ['flags inner])))))
     (else (capture! flags))))

  (def (capture! flags)
    (set! groups (fx+ groups 1))
    (let (n groups)
      (begin0 ['group n (alternation! flags)] (expect! #\)))))

  (def (atom! flags)
    (let (c (next!))
      (case c
        ((#\() (group! flags))
        ((#\[) (class-node (class!) flags))
        ((#\.)
         (class-node (ascii-class (if (flag? flags dotall-flag) '() '((10 . 10))) #t)
                     (fxand flags bytes-flag)))
        ((#\^) ['assert (if (fx= (fxand flags multiline-flag) 0) 'bot 'bol)])
        ((#\$) ['assert (if (fx= (fxand flags multiline-flag) 0) 'eot 'eol)])
        ((#\\)
         (with ([kind value] (escape!))
           (case kind
             ((char) (char-node value flags))
             ((class) (class-node value flags))
             ((assert) ['assert value])
             ((quote) (cons 'cat (map (cut char-node <> flags) value))))))
        ((#\* #\+ #\?) (fail "something to repeat"))
        (else (char-node (char->integer c) flags)))))

  (def (sequence! flags)
    (let loop ((nodes []) (flags flags))
      (let (c (peek))
        (if (or (not c) (eqv? c #\|) (eqv? c #\)))
          (values (cons 'cat (reverse nodes)) flags)
          (let (node (atom! flags))
            (if (eq? (car node) 'flags)
              (loop nodes (cadr node))
              (loop (cons (quantified! node) nodes) flags)))))))

  (def (alternation! flags)
    (let loop ((branches []) (flags flags))
      (let-values (((node flags) (sequence! flags)))
        (if (eat? #\|)
          (loop (cons node branches) flags)
          (cons 'alt (reverse (cons node branches)))))))

  (let (tree (alternation! flags))
    (when (fx< i size) (fail "a balanced \")\""))
    (values tree groups)))

;;; Automaton: a vector of instructions
;; #(set bits next ranges negated?) #(split a b) #(assert kind next) #(save slot next) #(match)
;; A split prefers a: what a match with groups takes first.
(def max-instructions 100000)

(def (compile-nfa tree)
  (def code [])
  (def count 0)
  (def (emit! instruction)
    (set! code (cons instruction code))
    (set! count (fx+ count 1))
    (when (fx> count max-instructions)
      (raise-bad-argument compile-rx "a smaller pattern" count))
    (fx- count 1))
  ;; the entry of `node`, which goes on to `next`
  (def (compile node next)
    (case (car node)
      ((set) (emit! (vector 'set (cadr node) next (caddr node) (cadddr node))))
      ((cat) (let loop ((nodes (reverse (cdr node))) (next next))
               (if (null? nodes) next (loop (cdr nodes) (compile (car nodes) next)))))
      ((alt) (let (entries (map (cut compile <> next) (cdr node)))
               (let fold ((rest (reverse entries)) (acc #f))
                 (cond ((null? rest) acc)
                       ((not acc) (fold (cdr rest) (car rest)))
                       (else (fold (cdr rest) (emit! (vector 'split (car rest) acc))))))))
      ((assert) (emit! (vector 'assert (cadr node) next)))
      ((empty) next)
      ((group) (with (['group n x] node)
                 (let* ((close (emit! (vector 'save (fx+ (fx* 2 n) 1) next)))
                        (body (compile x close)))
                   (emit! (vector 'save (fx* 2 n) body)))))
      ((rep) (with (['rep x lo hi greedy?] node) (compile-repeat x lo hi greedy? next)))))
  (def (choice greedy? more done)
    (if greedy? (vector 'split more done) (vector 'split done more)))
  (def (compile-repeat x lo hi greedy? next)
    (let (tail
          (if hi
            (let loop ((k (fx- hi lo)) (tail next))
              (if (fx= k 0)
                tail
                (loop (fx- k 1) (emit! (choice greedy? (compile x tail) next)))))
            (let* ((split (choice greedy? #f next))
                   (pc (emit! split)))
              (vector-set! split (if greedy? 1 2) (compile x pc))
              pc)))
      (let loop ((k lo) (tail tail))
        (if (fx= k 0) tail (loop (fx- k 1) (compile x tail))))))
  (let* ((done (emit! (vector 'match)))
         (start (compile ['group 0 tree] done)))
    (values (list->vector (reverse code)) start)))

;; Code points above 255 only occur in text mode.
(def (in-ranges? ranges (code : :fixnum))
  => :boolean
  (let loop ((rest ranges))
    (and (pair? rest)
         (let (r (car rest))
           (or (fx<= (car r) code (cdr r)) (loop (cdr rest)))))))

(defrule (accepts? ins b)
  (if (fx< b 256)
    (set-has? (:- (vector-ref ins 1) :u8vector) b)
    (not (eq? (in-ranges? (vector-ref ins 3) b) (vector-ref ins 4)))))

;;; Deterministic states, made on demand
;; `pcs` the instructions the state is at (sets, matches and asserts still to be decided),
;; `before` the kind of byte before it: 0 none, 1 newline, 2 word, 3 other.
;; `next` caches a state or #t for a match, with #f for a miss. In text
;; mode the upper half is free for (code . result) pairs. A collision
;; replaces one pair and the reader always checks its full code point.
(defstruct dstate
  ((pcs    :- (List :fixnum))
   (before :- :fixnum)
   (next   :- :vector)
   (end    :- :t))
  final: #t)

(defstruct rx
  ((source   :- :string)
   (binary?  :- :boolean)
   (code     :- :vector)
   (start    :- :fixnum)
   (groups   :- :fixnum)
   (states   :- HashTable)
   (initial  :- :t)
   (captures :- :t)
   (mutex    :- :mutex)
   ;; closure's marks, one per instruction, and the current one; used under the mutex
   (marks    :- :vector)
   (mark     :- :fixnum))
  final: #t)

(def max-states 10000)

(def (byte-kind (b : :fixnum))
  (cond ((fx= b 10) 1)
        ((or (fx<= 48 b 57) (fx<= 65 b 90) (fx<= 97 b 122) (fx= b 95)) 2)
        (else 3)))

;; does an assertion hold between a byte of kind `before` and `after` (a byte, or #f at the end)
(def (assert-holds? kind (before : :fixnum) after)
  (case kind
    ((bot) (fx= before 0))
    ((eot) (not after))
    ((bol) (fx<= before 1))
    ((eol) (or (not after) (fx= after 10)))
    ((word) (not (eq? (fx= before 2) (and after (fx= (byte-kind after) 2)))))
    ((not-word) (eq? (fx= before 2) (and after (fx= (byte-kind after) 2))))
    (else #f)))

;; The instructions reached from `pcs` without reading: splits are followed, and asserts too if
;; `decide?`, between `before` and `after`. A sorted list. Called under the mutex.
(def (closure (re :- rx) (pcs :- (List :fixnum)) decide? (before :- :fixnum) after)
  => (:- (List :fixnum))
  (let* ((code re.code)
         (marks re.marks)
         (mark (fx+ re.mark 1))
         (out []))
    (set! re.mark mark)
    (let visit ((pcs pcs :- (List :fixnum)))
      (when (pair? pcs)
        (let (pc (:- (car pcs) :fixnum))
          (unless (fx= (:- (##vector-ref marks pc) :fixnum) mark)
            (##vector-set! marks pc mark)
            (let (ins (:- (vector-ref code pc) :vector))
              (case (vector-ref ins 0)
                ((split) (visit [(vector-ref ins 1) (vector-ref ins 2)]))
                ((save) (visit [(vector-ref ins 2)]))
                ((assert)
                 (if decide?
                   (when (assert-holds? (vector-ref ins 1) before after)
                     (visit [(vector-ref ins 2)]))
                   (set! out (cons pc out))))
                (else (set! out (cons pc out))))))
          (visit (cdr pcs)))))
    (sort-fixnums out)))

(def (sort-fixnums lst)
  (def (merge a b)
    (cond ((null? a) b)
          ((null? b) a)
          ((fx< (car b) (car a)) (cons (car b) (merge a (cdr b))))
          (else (cons (car a) (merge (cdr a) b)))))
  (let split ((lst lst))
    (if (or (null? lst) (null? (cdr lst)))
      lst
      (let loop ((rest lst) (a []) (b []))
        (if (null? rest)
          (merge (split a) (split b))
          (loop (cdr rest) (cons (car rest) b) a))))))

(def (has-op? (code :- :vector) (pcs :- (List :fixnum)) op)
  => :boolean
  (let loop ((pcs pcs :- (List :fixnum)))
    => :boolean
    (and (pair? pcs)
         (or (eq? (vector-ref (:- (vector-ref code (car pcs)) :vector) 0) op)
             (loop (cdr pcs))))))

(def (has-match? (code :- :vector) (pcs :- (List :fixnum)))
  => :boolean
  (has-op? code pcs 'match))

(def (has-assert? (code :- :vector) (pcs :- (List :fixnum)))
  => :boolean
  (has-op? code pcs 'assert))

(def (cache-state! (re :- rx) key state)
  (let (states re.states)
    (when (fx>= (states.length) max-states)
      (states.clear!)
      (set! re.initial #f)
      (set! re.captures #f))
    (states.set! key state)
    state))

;; the state for `pcs` after a byte of kind `before`, made if it's new; #t if it matches.
;; Called under the mutex.
(def (intern-state! (re :- rx) (pcs :- (List :fixnum)) (before :- :fixnum))
  (let ((code re.code))
    (if (has-match? code pcs)
      #t
      (let* ((before (if (has-assert? code pcs) before 3))
             (key (cons before pcs))
             (states re.states))
        (or (states.ref key #f)
            (cache-state! re key (make-dstate pcs before (make-vector 256 #f) 'unknown)))))))

(def (initial-state (re :- rx))
  (or re.initial
      (with-lock re.mutex
        (lambda ()
          (or re.initial
              (let (state (intern-state! re (closure re [re.start] #f 0 #f) 0))
                (set! re.initial state)
                state))))))

(defrule (wide-index code) (fxior #x80 (fxand code #x7f)))

;; the state after `state` reads `b`, or #t for a match
(def (step! (re :- rx) (state :- dstate) (b :- :fixnum))
  (with-lock re.mutex
    (lambda ()
      (def (remember! next)
        (if (or (fx< b 128) re.binary?)
          (vector-set! state.next b next)
          (vector-set! state.next (wide-index b) (cons b next)))
        next)
      (let* ((code re.code)
             (here (closure re state.pcs #t state.before b)))
        (if (has-match? code here)
          (remember! #t)
          (let* ((moved (let loop ((pcs here :- (List :fixnum)) (out [] :- (List :fixnum)))
                          => (:- (List :fixnum))
                          (if (null? pcs)
                            out
                            (let (ins (:- (vector-ref code (car pcs)) :vector))
                              (loop (cdr pcs)
                                    (if (and (eq? (vector-ref ins 0) 'set)
                                             (accepts? ins b))
                                      (cons (vector-ref ins 2) out)
                                      out))))))
                 (pcs (closure re (cons re.start moved) #f 0 #f)))
            (remember! (intern-state! re pcs (byte-kind b)))))))))

(def (end-match? (re :- rx) (state :- dstate))
  => :boolean
  (let (end state.end)
    (if (eq? end 'unknown)
      (with-lock re.mutex
        (lambda ()
          (let (end (has-match? re.code (closure re state.pcs #t state.before #f)))
            (set! state.end end)
            end)))
      (:- end :boolean))))

;;; Interface
;; Options: `caseless:`, `dotall:` (`.` matches a newline), `multiline:` (`^` and `$` at each
;; line); a pattern may set them too, as (?i), (?s) and (?m), for all or part of it. `bytes:` reads
;; the pattern's characters as bytes (up to \xff), with no UTF-8: `.` and classes take one byte,
;; and caseless folds Latin-1's letters too, as Go's binaryregexp.
(def (compile-rx (pattern : :string)
                 caseless: (caseless? #f)
                 dotall: (dotall? #f)
                 multiline: (multiline? #f)
                 bytes: (bytes? #f))
  => rx
  (let (flags (fxior (if caseless? caseless-flag 0)
                     (if dotall? dotall-flag 0)
                     (if multiline? multiline-flag 0)
                     (if bytes? bytes-flag 0)))
    (let*-values (((tree groups) (parse-rx pattern flags))
                  ((code start) (compile-nfa tree)))
      (make-rx pattern (and bytes? #t) code start groups (make-hash-table) #f #f (make-mutex 'rx)
               (make-vector (vector-length code) 0) 0))))

;; Decode only on the non-ASCII path. An ill-formed byte represents one
;; replacement character and consumes exactly one byte. Both machines must
;; start threads, test assertions and record captures at the same boundaries.
(defrules define-decoder ()
  ((_ name type ref)
   (def (name (s :- type) (i :- :fixnum) (end :- :fixnum) (first :- :fixnum))
     (def (invalid) (values #xfffd (fx+ i 1)))
     (def (decode width initial minimum)
       (let (stop (fx+ i width))
         (if (fx> stop end)
           (invalid)
           (let loop ((j (fx+ i 1)) (n initial))
             (if (fx= j stop)
               (if (or (fx< n minimum) (fx<= #xd800 n #xdfff) (fx> n #x10ffff))
                 (invalid)
                 (values n stop))
               (let (b (ref s j))
                 (if (fx<= #x80 b #xbf)
                   (loop (fx+ j 1) (fx+ (fx* n 64) (fx- b #x80)))
                   (invalid))))))))
     (cond
      ((fx< first #xc2) (invalid))
      ((fx< first #xe0) (decode 2 (fxand first #x1f) #x80))
      ((fx< first #xf0) (decode 3 (fxand first #x0f) #x800))
      ((fx< first #xf5) (decode 4 (fxand first 7) #x10000))
      (else (invalid))))))

;; ASCII and byte-mode transitions are a direct table lookup. Keep the
;; decoder and its multiple values off that path.
(defrules define-search ()
  ((_ name type ref decode)
   (def (name (re :- rx) (subject :- type) (start :- :fixnum) (end :- :fixnum))
     => :boolean
     (let ((state (initial-state re)) (binary? re.binary?))
       (or (eq? state #t)
           (let loop ((state (:- state dstate) :- dstate) (i start :- :fixnum))
             => :boolean
             (if (fx= i end)
               (end-match? re state)
               (let (b (ref subject i))
                 (if (or (fx< b 128) binary?)
                   ;; b is a byte and next has 256 entries
                   (let (next (or (##vector-ref state.next b) (step! re state b)))
                     (or (eq? next #t) (loop (:- next dstate) (fx+ i 1))))
                   (let-values (((code j) (decode subject i end b)))
                     (let* ((entry (vector-ref state.next (wide-index code)))
                            (next (if (and entry (eq? code (car entry)))
                                    (cdr entry)
                                    (step! re state code))))
                       (or (eq? next #t) (loop (:- next dstate) j)))))))))))))

;; the searches' own: their callers check `start` and `end` against the subject
(defrules unchecked-octet-ref ()
  ((_ s i) (fxand 255 (##char->integer (##string-ref s i)))))
(defrules unchecked-u8vector-ref ()
  ((_ v i) (##u8vector-ref v i)))

(define-decoder decode-bytes :u8vector unchecked-u8vector-ref)
(define-decoder decode-octets :string unchecked-octet-ref)
(define-search search-bytes :u8vector unchecked-u8vector-ref decode-bytes)
(define-search search-octets :string unchecked-octet-ref decode-octets)

(def (check-range who start end size)
  (unless (and (fx<= 0 start) (fx<= start end) (fx<= end size))
    (raise-bad-argument who "start and end within the subject" start end)))

;; a subject's bytes: a u8vector as it is, a string as its UTF-8
(def (subject-bytes who subject)
  => :u8vector
  (cond
   ((u8vector? subject) subject)
   ((string? subject) (string->utf8 subject))
   (else (raise-bad-argument who "a string or a u8vector" subject))))

;; #t if the pattern matches anywhere in the subject between `start` and `end`
(def (rx-match? (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => :boolean
  (let* ((bytes (subject-bytes rx-match? subject))
         (end (or end (u8vector-length bytes))))
    (check-range rx-match? start end (u8vector-length bytes))
    (search-bytes re bytes start end)))

;; As rx-match?, for an octet string: a string whose characters are bytes (codes up to 255)
(def (rx-match-octets? (re : rx) (subject : :string) (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => :boolean
  (let (end (or end (string-length subject)))
    (check-range rx-match-octets? start end (string-length subject))
    (search-octets re subject start end)))

;; how many states the pattern has made so far
(def (rx-state-count (re : rx))
  => :fixnum
  (let (states re.states) (states.length)))

;;; Groups: a Pike machine, run once the automaton has found a match
;; The leftmost match, and in it the groups Perl would choose: a vector of the start and end of
;; the match and of each group, #f for a group that took no part. #f without a match.
(def (rx-match (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => (Maybe :vector)
  (let* ((bytes (subject-bytes rx-match subject))
         (end (or end (u8vector-length bytes))))
    (and (rx-match? re bytes start end)
         (pike-bytes re bytes start end))))

;; As rx-match, for an octet string
(def (rx-match-octets (re : rx) (subject : :string) (start : :fixnum := 0) (end : (Maybe :fixnum) := #f))
  => (Maybe :vector)
  (let (end (or end (string-length subject)))
    (and (rx-match-octets? re subject start end)
         (pike-octets re subject start end))))

;; Match units and result representation are independent. Byte patterns
;; may split a character, so they default to byte vectors even on strings.
(def (capture-text part)
  (with-catch
   (lambda (e)
     (if (invalid-utf8-encoding-exception? e)
       (raise-bad-argument rx-search "UTF-8 captures for bytes: #f" part)
       (raise e)))
   (lambda () (utf8->string part))))

;; A group that took no part contributes #f. A failed search returns #f.
(def (rx-search (re : rx) subject (start : :fixnum := 0) (end : (Maybe :fixnum) := #f)
                bytes: (raw? (or (rx-binary? re) (u8vector? subject))))
  => (:- (Maybe (List :t)))
  (let* ((bytes (subject-bytes rx-search subject))
         (positions (rx-match re bytes start end))
         ;; For ASCII subjects byte offsets already index the original string.
         (ascii? (and (not raw?) (string? subject)
                      (fx= (string-length subject) (u8vector-length bytes))))
         ;; A whole text subject cannot have a partial character in a capture.
         (text? (and (string? subject) (not re.binary?) (fxzero? start) (not end))))
    (and positions
         (let loop ((i (fx- (vector-length positions) 2)) (out []))
           (if (fx< i 0)
             out
             (let* ((from (vector-ref positions i))
                    (to (vector-ref positions (fx+ i 1)))
                    (part (and from
                               (if ascii?
                                 (substring subject from to)
                                 (let (part (subu8vector bytes from to))
                                   (cond (raw? part)
                                         (text? (utf8->string part))
                                         (else (capture-text part))))))))
               (loop (fx- i 2) (cons part out))))))))

;; Memoize one step of the ordered Pike machine. A state names the active
;; instructions in priority order, never their subject-specific captures.
;; Each move (source . saves) takes a thread's captures and sets the listed
;; slots to the current byte position. Source #f starts a fresh thread.
(defstruct capture-state
  ((pcs     :- (List :fixnum))
   (before  :- :fixnum)
   (search? :- :boolean)
   (next    :- :vector))
  final: #t)

(defstruct capture-step
  ((moves  :- :t)                  ; #f for an identity transfer
   (winner :- :t)                  ; the winning move, if any
   (next   :- (Maybe capture-state)))
  final: #t)

;; Share the state budget with the predicate, but keep the keys distinct.
;; The last transition in a capture state is for end of input.
(def (capture-state! (re :- rx) pcs before search?)
  (let ((key (cons 'capture (cons before (cons search? pcs))))
        (states re.states))
    (or (states.ref key #f)
        (cache-state! re key (make-capture-state pcs before search? (make-vector 257 #f))))))

(def (initial-captures (re :- rx))
  (or re.captures
      (with-lock re.mutex
        (lambda ()
          (or re.captures
              (let (state (capture-state! re [] 0 #t))
                (set! re.captures state)
                state))))))

;; Visit each instruction once, keeping the first path to it. A match
;; cuts off lower priorities and further starts. Higher-priority threads
;; already queued can still improve it, as in a greedy repetition.
(def (capture-step! (re :- rx) (state :- capture-state) b)
  (with-lock re.mutex
    (lambda ()
      (let* ((code re.code)
             (marks re.marks)
             (mark (fx+ re.mark 1))
             (pcs [])
             (moves [])
             (identity? #t)
             (count 0))
        (def (visit pc source saves)
          (and (not (eq? (vector-ref marks pc) mark))
               (let (ins (vector-ref code pc) :- :vector)
                 (vector-set! marks pc mark)
                 (case (vector-ref ins 0)
                   ((split)
                    (or (visit (vector-ref ins 1) source saves)
                        (visit (vector-ref ins 2) source saves)))
                   ((save)
                    (visit (vector-ref ins 2) source (cons (vector-ref ins 1) saves)))
                   ((assert)
                    (and (assert-holds? (vector-ref ins 1) state.before b)
                         (visit (vector-ref ins 2) source saves)))
                   ((set)
                    (when (and b (accepts? ins b))
                      (unless (and (eq? count source) (null? saves))
                        (set! identity? #f))
                      (set! count (fx+ count 1))
                      (set! pcs (cons (vector-ref ins 2) pcs))
                      (set! moves (cons (cons source saves) moves)))
                    #f)
                   (else (cons source saves))))))
        (set! re.mark mark)
        (let* ((winner (let loop ((rest state.pcs) (k 0))
                         (if (pair? rest)
                           (or (visit (car rest) k []) (loop (cdr rest) (fx+ k 1)))
                           (and state.search? (visit re.start #f [])))))
               (search? (and state.search? (not winner)))
               (next (and b (or search? (pair? pcs))
                          (capture-state! re (reverse pcs) (byte-kind b) search?)))
               (step (make-capture-step (and (not identity?) (list->vector (reverse moves))) winner next)))
          (cond
           ((not b) (vector-set! state.next 256 step))
           ((or (fx< b 128) re.binary?) (vector-set! state.next b step))
           (else (vector-set! state.next (wide-index b) (cons b step))))
          step)))))

;; Only changed threads need a private copy. Plain transitions through
;; literals and character runs usually leave the entire queue untouched.
(def (move-captures (current :- :vector) move (i :- :fixnum) (slots :- :fixnum))
  (let (source (car move))
    (save-captures (and source (vector-ref current source)) (cdr move) i slots)))

(def (save-captures caps saves (i :- :fixnum) (slots :- :fixnum))
  (if (null? saves)
    caps
    (let (out (if caps (vector-copy caps) (make-vector slots #f)))
      (let loop ((rest saves))
        (when (pair? rest)
          (vector-set! out (car rest) i)
          (loop (cdr rest))))
      out)))

(defrules define-pike ()
  ((_ name type ref decode)
   (def (name (re :- rx) (bytes :- type) (start :- :fixnum) (end :- :fixnum))
     (let ((slots (fx* 2 (fx+ re.groups 1)))
           (binary? re.binary?))
       (let loop ((i start :- :fixnum)
                  (state (initial-captures re) :- capture-state)
                  (current #() :- :vector)
                  (next #() :- :vector)
                  (best #f) (pending #f) (at start))
         (def (advance (step :- capture-step) j)
           (let* ((winner step.winner)
                  ;; A greedy loop may replace the winner on every byte.
                  ;; Keep its source and apply its saves only once, at the end.
                  (best (if winner (and (car winner) (vector-ref current (car winner))) best))
                  (pending (or winner pending))
                  (at (if winner i at))
                  (dest step.next)
                  (moves step.moves))
             (cond
              ((not dest)
               (and pending (save-captures best (cdr pending) at slots)))
              ((not moves) (loop j dest current next best pending at))
              (else
               ;; Size the queues by simultaneous threads, not program length.
               (let* ((moves moves :- :vector)
                      (n (vector-length moves))
                      (next (if (fx< (vector-length next) n) (make-vector n) next)))
                 (let fill ((k 0))
                   (when (fx< k n)
                     (vector-set! next k (move-captures current (vector-ref moves k) i slots))
                     (fill (fx+ k 1))))
                 (loop j dest next current best pending at))))))
         (if (fx= i end)
           (advance (or (##vector-ref state.next 256) (capture-step! re state #f)) i)
           (let (b (ref bytes i))
             (if (or (fx< b 128) binary?)
               (advance (or (##vector-ref state.next b) (capture-step! re state b)) (fx+ i 1))
               (let-values (((code j) (decode bytes i end b)))
                 (let (entry (vector-ref state.next (wide-index code)))
                   (advance (if (and entry (eq? code (car entry)))
                              (cdr entry)
                              (capture-step! re state code))
                            j)))))))))))

(define-pike pike-bytes :u8vector unchecked-u8vector-ref decode-bytes)
(define-pike pike-octets :string unchecked-octet-ref decode-octets)
