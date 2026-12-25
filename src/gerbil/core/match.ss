;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil core prelude: pattern matching
;;;
prelude: :<root>
package: gerbil/core

(import "runtime" "sugar" "mop"
        (phi: +1 "runtime" "expander" "sugar" "mop" "macro-object")
        (phi: +2 "runtime"))
(import QuasiquoteRuntime (phi: +1 QuasiquoteExpander))
(export #t
        (phi: +1 match-macro match-macro::t
                make-match-macro match-macro?
                syntax-local-match-macro?
                match-pattern?))

;; The public macros at the end bind each input expression once. At expansion
;; time we parse each pattern, collect its variables, then generate tests with
;; explicit success and failure continuations. The compiler can use the @match
;; annotations to optimize that control flow.
(begin-syntax

  ;; A match macro has a pattern interpretation in addition to its ordinary
  ;; expression expansion. Only bindings of this class receive the match:
  ;; request from the parser.
  (defclass (match-macro macro-object) ()
    id: gerbil/core#match-macro::t)

  (def (syntax-local-match-macro? stx)
    (and (identifier? stx)
         (match-macro? (syntax-local-value stx false))))

  ;; Keep identifiers and expressions as syntax in the tagged tree. The
  ;; generator needs their original bindings when it emits predicates, accessors
  ;; and the variables introduced by the pattern.
  ;; private
  (def (parse-match-pattern stx (match-stx #f))
    (def (parse1 hd)
      (syntax-case hd (? and or not
                         cons cons* @list
                         values vector box
                         quote
                         quasiquote qq-quote qq-list qq-list* qq-append append
                         eq? eqv? equal?
                         apply)
        ;; gated match
        ((? test . body)
         (syntax-case #'body (=>)
           (()
            [?: #'test])
           ((pat)
            [?: #'test (parse1 #'pat)])
           ((=> pat)
            [?: #'test =>: (parse1 #'pat)])
           ((:: proc => pat)
            [?: #'test :: #'proc =>: (parse1 #'pat)])
           (_ (parse-error hd))))
        ;; algebraic
        ((and . body)
         (stx-list? #'body)
         (syntax-case #'body ()
           ((pat)
            (parse1 #'pat))
           (_ [and: (stx-map parse1 #'body) ...])))
        ((or . body)
         (stx-list? #'body)
         (syntax-case #'body()
           ((pat)
            (parse1 #'pat))
           (_ [or: (stx-map parse1 #'body) ...])))
        ((not pat)
         [not: (parse1 #'pat)])
        ;; conses
        ((cons hd tl)
         [cons: (parse1 #'hd) (parse1 #'tl)])
        ((cons* hd tl . rest)
         (if (stx-null? #'rest)
           [cons: (parse1 #'hd) (parse1 #'tl)]
           [cons: (parse1 #'hd) (parse1 #'(cons* tl . rest))]))
        ((@list . body)
         (parse-list #'body))
        ((qq-list* x y . r)
         (parse1 #'(cons* x y . r)))
        ((qq-list . body)
         (parse-list #'body))
        ((qq-append . r)
         (parse1 #'(append . r)))
        ((append x)
         (parse1 #'x))
        ((append '() . r)
         (parse1 #'(append . r)))
        ((append (@list) . r)
         (parse1 #'(append . r)))
        ((append (list x ...) . r)
         (parse1 #'(cons* x ... (append . r))))
        ((append (@list x ...) . r)
         (parse1 #'(cons* x ... (append . r))))
        ((append (qq-list x ...) . r)
         (parse1 #'(cons* x ... (append . r))))
        ((append (cons x y) . r)
         (parse1 #'(cons x (append y . r))))
        ((append (cons* x ... y) . r)
         (parse1 #'(cons* x ... (append y . r))))
        ((append (qq-list* x ... y) . r)
         (parse1 #'(cons* x ... (append y . r))))
        ;; append when there is only one non-constant-length pattern, at the beginning
        ((append x ... '())
         (parse1 #'(append x ...)))
        ((append x ... (@list))
         (parse1 #'(append x ...)))
        ;; TODO: infrastructure to match a list from the end
        ;; boxes
        ((box pat)
         [box: (parse1 #'pat)])
        (#&pat
         [box: (parse1 #'pat)])
        ;; vectors
        ((values pat)
         (parse1 #'pat))
        ((values . body)
         [values: (parse-vector #'body)])
        ((vector . body)
         [vector: (parse-vector #'body)])
        (#(body ...)
         [vector: (parse-vector #'(body ...))])
        ((struct-id . body)
         (syntax-local-class-type-info? #'struct-id !class-type-struct?)
         [struct: (syntax-local-value #'struct-id)
                  (parse-vector #'body)])
        ((class-id . body)
         (syntax-local-class-type-info? #'class-id)
         [class: (syntax-local-value #'class-id)
                 (parse-class-body #'body)])
        ;; equality
        ((eql e)
         (and (identifier? #'eql)
              (or (free-identifier=? #'eql #'eq?)
                  (free-identifier=? #'eql #'eqv?)
                  (free-identifier=? #'eql #'equal?)))
         [?: #'(cut eql <> e)])
        ;; quotes
        ((quote datum)
         [datum: (stx-e #'datum)])
        ((quasiquote qp)
         (parse1 (quasiquote-expand #'qp)))
        ;; quasiquote-expand quotes the constant parts of a template
        ((qq-quote datum)
         [datum: (stx-e #'datum)])
        ((quote datum)
         [datum: (stx-e #'datum)])
        ;; applicative destructuring
        ((apply getf pat)
         [apply: #'getf (parse1 #'pat)])
        ;; user expansion
        ((match-id . _)
         (syntax-local-match-macro? #'match-id)
         (parse1
          (core-apply-expander (syntax-local-e #'match-id)
                               (stx-wrap-source
                                (cons match: hd)
                                (or (stx-source hd)
                                    (stx-source stx))))))
        ;; terminals
        (us (underscore? #'us)
            [any:])
        (id (and (identifier? #'id)
                 (not (ellipsis? #'id)))
            [var: #'id])
        (datum (stx-datum? #'datum)
               [datum: (stx-e #'datum)])
        (_ (parse-error hd))))

    ;; Each ordinary element consumes a pair. An ellipsis records both the
    ;; repeated pattern and the pattern for the remaining tail.
    (def (parse-list body)
      (syntax-case body ()
        ((:: tl)
         (parse1 #'tl))
        ((hd dots . rest)
         (ellipsis? #'dots)
         [splice: (parse1 #'hd) (parse-list #'rest)])
        ((hd . rest)
         (not (ellipsis? #'hd))
         [cons: (parse1 #'hd) (parse-list #'rest)])
        (_
         (cond
          ((stx-null? body)
           [null:])
          ((not (stx-pair? body))
           (parse1 body))
          (else
           (parse-error body))))))

    ;; A fixed sequence can use direct indexed reads. Reuse the list matcher for
    ;; patterns that need to split the sequence.
    (def (parse-vector body)
      (if (simple-vector? body)
        [simple: (stx-map parse1 body)]
        [list: (parse-list body)]))

    (def (simple-vector? body)
      (syntax-case body ()
        ((hd . rest)
         (and (not (ellipsis? #'hd))
              (simple-vector? #'rest)))
        (_ (stx-null? body))))

    (def (parse-class-body body)
      (let recur ((rest body))
        (syntax-case rest ()
          ((key pat . rest)
           (stx-keyword? #'key)
           (cons* #'key (parse1 #'pat) (recur #'rest)))
          (_ (if (stx-null? rest) []
                 (parse-error rest))))))

    (def (parse-error hd)
      (apply raise-syntax-error
        #f "bad syntax; illegal pattern"
        (if match-stx
          [match-stx stx hd]
          [stx hd])))

    (parse1 stx))

  ;; The shorthand in with needs to distinguish a single pattern binding from a
  ;; group of bindings. Only a syntax error means the candidate failed to parse.
  (def (match-pattern? stx)
    (call/cc
      (lambda (E)
        (with-exception-handler
         (let (E! (current-exception-handler))
           (lambda (e)
             (if (syntax-error? e)
               (E #f)
               (E! e))))
         (lambda () (parse-match-pattern stx) #t)))))

  ;; Collect the formals of the success continuation. For a repeated subpattern
  ;; this also determines which values the loop must accumulate.
  (def (match-pattern-vars ptree)
    (def (loop ptree vars K)
      (syntax-case ptree ()
        ((?: _ . body)
         (syntax-case #'body ()
           ((pat)
            (loop #'pat vars K))
           ((=>: pat)
            (loop #'pat vars K))
           ((:: _ =>: pat)
            (loop #'pat vars K))
           (_ (K vars))))
        ((key . body)
         (or (stx-eq? and: #'key)
             (stx-eq? or: #'key))
         (syntax-case #'body ()
           ((hd . rest)
            (loop #'hd vars (cut loop #'(key . rest) <> K)))
           (_ (K vars))))
        ((not: pat)
         (loop #'pat vars K))
        ((cons: hd tl)
         (loop #'hd vars (cut loop #'tl <> K)))
        ((splice: hd rest)
         (loop #'hd vars (cut loop #'rest <> K)))
        ((box: pat)
         (loop #'pat vars K))
        ((key body)
         (or (stx-eq? values: #'key)
             (stx-eq? vector: #'key))
         (loop-vector #'body vars K))
        ((struct: _ body)
         (loop-vector #'body vars K))
        ((class: _ body)
         (loop-class-list #'body vars K))
        ((apply: getf pat)
         (loop #'pat vars K))
        ((var: id)
         (if (find (cut bound-identifier=? <> #'id) vars)
           (K vars)
           (K (cons #'id vars))))
        (_ (K vars))))

    (def (loop-vector body vars K)
      (syntax-case body ()
        ((simple: body)
         (loop-list #'body vars K))
        ((list: body)
         (loop #'body vars K))))

    (def (loop-list rest vars K)
      (syntax-case rest ()
        ((hd . rest)
         (loop #'hd vars (cut loop-list #'rest <> K)))
        (_ (K vars))))

    (def (loop-class-list rest vars K)
      (syntax-case rest ()
        ((_ pat . rest)
         (loop #'pat vars (cut loop-class-list #'rest <> K)))
        (_ (K vars))))

    (loop ptree [] values))

  ;; K and E are pieces of generated code. For example, (? pred pat) tests pred
  ;; and matches pat against the original target. With (? pred => pat) we bind
  ;; the result once and match that value on success. Both use E on failure.
  (def (generate-match1 stx tgt ptree K E)
    (def (generate1 tgt ptree K E)
      (with-syntax ((target tgt))
        (syntax-case ptree ()
          ((?: hd . rest)
           (syntax-case #'rest ()
             (()
              ['if #'(? hd target) K E])
             ((pat)
              ['if #'(? hd target)
                (generate1 tgt #'pat K E)
                E])
             ((=>: pat)
              (with-syntax (($tgt (genident 'e)))
                ['let #'(($tgt (hd target)))
                  ['if #'$tgt
                    (generate1 #'$tgt #'pat K E)
                    E]]))
             ((:: proc =>: pat)
              (with-syntax (($tgt (genident 'e)))
                ['if #'(? hd target)
                  ['let #'(($tgt (proc target)))
                    (generate1 #'$tgt #'pat K E)]
                  E]))))
          ((and: . rest)
           (syntax-case #'rest ()
             ((hd . rest)
              (generate1 tgt #'hd
                         (generate1 tgt #'(and: . rest) K E)
                         E))
             (_ K)))
          ((or: . rest)
           (syntax-case #'rest ()
             ((hd . rest)
              (generate1 tgt #'hd K
                         (generate1 tgt #'(or: . rest) K E)))
             (_ E)))
          ((not: pat)
           (generate1 tgt #'pat E K))
          ((cons: hd tl)
           (with-syntax (($hd (genident 'hd))
                         ($tl (genident 'tl)))
             ['if #'(pair? target)
               (let ((hd-pat (stx-e #'hd))
                     (tl-pat (stx-e #'tl)))
                 (cond
                  ((and (equal? hd-pat '(any:))
                        (equal? tl-pat '(any:)))
                   K)
                  ((equal? tl-pat '(any:))
                   ['let #'(($hd (##car target)))
                     (generate1 #'$hd #'hd K E)])
                  ((equal? hd-pat '(any:))
                   ['let #'(($tl (##cdr target)))
                     (generate1 #'$tl #'tl K E)])
                  (else
                   ['let #'(($hd (##car target))
                            ($tl (##cdr target)))
                     (generate1 #'$hd #'hd
                                (generate1 #'$tl #'tl K E)
                                E)])))
               E]))
          ((null:)
           ['if #'(null? target) K E])
          ((splice: hd rest)
           (generate-splice tgt #'hd #'rest K E))
          ((box: pat)
           (with-syntax (($tgt (genident 'e)))
             ['if #'(box? target)
               ['let #'(($tgt (##unbox target)))
                 (generate1 #'$tgt #'pat K E)]
               E]))
          ((values: body)
           (syntax-case #'body ()
             ((simple: body)
              (with-syntax ((len (stx-length #'body)))
                ['if #'(##fx= (values-count target) len)
                  (generate-simple-vector tgt #'body 0 '##values-ref K E)
                  E]))
             ((list: body)
              (generate-list-vector tgt #'body 'values->list K E))))
          ((vector: body)
           (syntax-case #'body ()
             ((simple: body)
              (with-syntax ((len (stx-length #'body)))
                ['if #'(vector? target)
                  ['if #'(##fx= (##vector-length target) len)
                    (generate-simple-vector tgt #'body 0 '##vector-ref K E)
                    E]
                  E]))
             ((list: body)
              ['if #'(vector? target)
                (generate-list-vector tgt #'body 'vector->list K E)
                E])))
          ((struct: info body)
           (generate-struct (stx-e #'info) tgt #'body K E))
          ((class: info body)
           (generate-class (stx-e #'info) tgt #'body K E))
          ((datum: datum)
           (with-syntax ((eql (let (e (stx-e #'datum))
                                (cond
                                 ((or (symbol? e)
                                      (keyword? e)
                                      (immediate? e))
                                  '##eq?)
                                 ((number? e) 'eqv?)
                                 (else 'equal?)))))
             ['if #'(eql target (quote datum)) K E]))
          ((apply: getf pat)
           (with-syntax (($tgt (genident 'e)))
             ['let #'(($tgt (getf target)))
               (generate1 #'$tgt #'pat K E)]))
          ((var: id)
           ['let #'((id target)) K])
          ((any:) K))))

    ;; Accumulate each variable in reverse order. On the first mismatch, pass
    ;; the still unconsumed suffix to the rest of the pattern and reverse the
    ;; accumulators once. The failing element may match the next pattern.
    (def (generate-splice tgt hd rest K E)
      (with-syntax* (((var ...)
                      (match-pattern-vars hd))
                     ((var-r ...)
                      (gentemps #'(var ...)))
                     ((init ...)
                      (make-list (stx-length #'(var ...)) #'[]))
                     (target tgt)
                     ($splice-rest (genident 'splice-rest))
                     ($loop        (genident 'splice-loop))
                     ($loop-try    (genident 'splice-try))
                     ($hd          (genident 'hd))
                     ($rest        (genident 'rest))
                     (splice-rest-body
                      (generate1 #'$rest rest K E))
                     (loop-K
                      #'($loop (##cdr $rest) (cons var var-r) ...))
                     (loop-E
                      #'($splice-rest $rest (reverse var-r) ...))
                     (loop-try-body
                      (generate1 #'$hd hd #'loop-K #'loop-E)))
        #'(letrec (($splice-rest
                    (lambda ($rest var ...) splice-rest-body))
                   ($loop-try
                    (lambda ($hd $rest var-r ...) loop-try-body))
                   ($loop
                    (lambda ($rest var-r ...)
                      (if (pair? $rest)
                        ($loop-try (##car $rest) $rest var-r ...)
                        loop-E))))
            ($loop target init ...))))

    ;; The surrounding shape test justifies the unchecked reads. Each successful
    ;; subpattern continues with the next offset.
    (def (generate-simple-vector tgt body start ref K E)
      (let recur ((rest body) (off start))
        (syntax-case rest ()
          ((hd . rest)
           (with-syntax (($tgt (genident 'e))
                         (target tgt)
                         (k off)
                         (ref ref))
             ['let #'(($tgt (ref target k)))
               (generate1 #'$tgt #'hd
                          (recur #'rest (fx1+ off))
                          E)]))
          (_ K))))

    ;; Convert once for the list matcher. struct->list puts the descriptor
    ;; before the fields, so skip that first element.
    (def (generate-list-vector tgt body ->list K E)
      (with-syntax* (($tgt (genident 'e))
                     (target tgt)
                     (target->list
                      (case ->list
                        ((values->list)
                         #'(values->list target))
                        ((vector->list)
                         #'(##vector->list target))
                        ((struct->list)
                         #'(##cdr (struct->list target)))
                        (else
                         (raise-syntax-error #f "Unexpected list conversion" stx ->list)))))
        ['let #'(($tgt target->list))
          (generate1 #'$tgt body K E)]))

    ;; The predicate guards all field reads. A positional pattern can stop after
    ;; a prefix of the fields.
    (def (generate-struct info tgt body K E)
      (syntax-case body ()
        ((simple: body)
         (let ((fields (struct-field-accessors info)))
           ['if [(!class-type-predicate info) tgt]
             (generate-simple-struct-body info tgt #'body K E)
             E]))
        ((list: body)
         ['if [(!class-type-predicate info) tgt]
           (generate-list-vector tgt #'body 'struct->list K E)
           E])))

    (def (generate-simple-struct-body info tgt body K E)
      (let recur ((rest body) (fields (struct-field-accessors info)))
        (syntax-case rest ()
          ((hd . rest)
           (if (null? fields)
             (raise-syntax-error #f "too many parts for struct" stx info (!class-type-name info))
             (let (($tgt (genident 'e))
                   (getf (car fields)))
               ['let [[$tgt [getf tgt]]]
                 (generate1 $tgt #'hd
                            (recur #'rest (cdr fields))
                            E)])))
          (_ K))))

    ;; Enumerate the inherited fields first, in the order used to construct the
    ;; structure. Resolve the unchecked accessors while expanding the pattern.
    (def (struct-field-accessors info)
      (let recur ((next [info]))
        (if (null? next)
          []
          (let (ti (car next))
            (append (recur (map syntax-local-value (!class-type-super ti)))
                    (map (lambda (slot)
                           (or (agetq slot (!class-type-unchecked-accessors ti))
                               (raise-syntax-error #f "no accessor for struct slot" stx info slot)))
                         (!class-type-slots ti)))))))

    ;; A class pattern selects fields by keyword. Resolve only the requested
    ;; slots and diagnose an unknown name at the pattern.
    (def (generate-class info tgt body K E)
      ['if [(!class-type-predicate info) tgt]
        (generate-class-body info tgt body K E)
        E])

    (def (generate-class-body info tgt body K E)
      (let recur ((rest body))
        (syntax-case rest ()
          ((key pat . rest)
           (cond
            ((agetq (string->symbol (keyword->string (stx-e #'key)))
                      (!class-type-unchecked-accessors info))
             => (lambda (getf)
                  (let ($tgt (genident 'e))
                    ['let [[$tgt [getf tgt]]]
                      (generate1 $tgt #'pat
                                 (recur #'rest)
                                 E)])))
            (else
             (raise-syntax-error #f "no slot accessor" stx info #'key))))
          (_ K))))

    (generate1 tgt ptree K E))

  ;; match* is the common clause generator. Check the pattern count against the
  ;; number of inputs and collect clauses in reverse order so each clause can
  ;; refer to its successor.
  (def (generate-match* stx tgt-lst clauses)
    (def (parse-body hd-len)
      (let lp ((rest clauses) (r []))
        (syntax-case rest ()
          ((hd . rest)
           (syntax-case #'hd (else)
             ((else . body)
              (and (stx-list? #'body)
                   (not (stx-null? #'body)))
              (if (stx-null? #'rest)
                (cons [(genident 'else) #f
                       (stx-wrap-source
                        #'(begin . body)
                        (or (stx-source #'hd)
                            (stx-source stx)))]
                      r)
                (raise-syntax-error #f
                  "bad syntax; misplaced else" stx #'hd)))
             ((hd-pat . body)
              (and (stx-list? #'hd-pat)
                   (fx= (stx-length #'hd-pat) hd-len)
                   (stx-list? #'body)
                   (not (stx-null? #'body)))
              (lp #'rest
                  (cons [(genident 'try-match)
                         (stx-map (cut parse-match-pattern <> stx) #'hd-pat)
                         (stx-wrap-source
                          #'(begin . body)
                          (or (stx-source #'hd)
                              (stx-source stx)))]
                        r)))
             (_ (raise-syntax-error #f "bad syntax; illegal match clause"
                                    stx #'hd))))
          (_ r))))

    ;; Keep the inputs and original patterns for the final diagnostic. @abort
    ;; tells the compiler that exhausting the alternatives cannot return a value
    ;; to the enclosing expression.
    (def (generate-body body)
      (with-syntax* (($E (genident 'E))
                     ((target ...)
                      tgt-lst)
                     ((fail-diagnostic ...)
                      (stx-map stx-car clauses))
                     (fail
                      (syntax/loc stx
                        (lambda ()
                          (error "No clause matching" target ... 'fail-diagnostic ...)
                          ;; make a frame for the stack trace
                          (void))))
                     (body
                      (generate-clauses body #'(begin-annotation (@abort) ($E))))
                     (match-expr
                      (syntax/loc stx
                        (let (($E fail))
                          body))))
        #'(begin-annotation @match match-expr)))

    ;; Bind each remaining alternative once as a failure continuation. Several
    ;; tests in the preceding pattern may branch to the same alternative.
    (def (generate-clauses rest E)
      (syntax-case rest ()
        ((hd)
         (syntax-case #'hd ()
           ((_ clause body)
            ['begin-annotation '@match-body
              (if (stx-e #'clause)
                (generate1 #'clause #'body E)
                #'body)])))
        ((hd . rest)
         (syntax-case #'hd ()
           ((try clause body)
            (if (stx-e #'clause)
              (with-syntax ((body (generate1 #'clause #'body E))
                            (rest-body (generate-clauses #'rest #'(try))))
                #'(let ((try (lambda () body)))
                    rest-body))
              (with-syntax ((rest-body (generate-clauses #'rest #'(try))))
                #'(let ((try (begin-annotation @match-else (lambda () body))))
                    rest-body))))))
        (_ ['begin-annotation '@match-body E])))

    ;; A clause succeeds only after every target matches. Pass the bound
    ;; variables to a single copy of the user's body.
    (def (generate1 clause body E)
      (with-syntax (($K (genident 'K))
                    ((var ...)
                     (apply append (map match-pattern-vars clause))))
        (check-duplicate-identifiers #'(var ...) stx)
        (with-syntax*
            ((dispatch
              (let recur ((rest clause) (rest-targets tgt-lst))
                (syntax-case rest ()
                  ((ptree . rest)
                   (syntax-case rest-targets ()
                     ((target . rest-targets)
                      (generate-match1 stx #'target #'ptree
                                       (recur #'rest #'rest-targets)
                                       E))))
                  (_ #'($K var ...)))))
             (body body)
             (kont
              (syntax/loc stx
                (lambda (var ...) body))))
          (syntax/loc stx
            (let ($K kont)
              dispatch)))))

    (generate-body (parse-body (stx-length tgt-lst))))

  ;; Give each ordinary match clause a one-element pattern list. Preserve the
  ;; special position of else.
  (def (generate-match stx tgt clauses)
    (def (reclause clause)
      (syntax-case clause (else)
        ((else . _) clause)
        ((hd . body)
         (syntax/loc #'clause
           ((hd) . body)))
        (_ (raise-syntax-error #f
             "bad syntax; illegal match clause" stx clause))))

    (generate-match* stx [tgt] (stx-map reclause clauses))))

;; The <> form makes a unary procedure. The <...> form matches a list of all
;; arguments. An ordinary match saves its input before trying any alternatives.
(defsyntax (match stx)
  (syntax-case stx (<> <...>)
    ((_ <> . clauses)
     (stx-list? #'clauses)
     (with-syntax* (($e (genident 'e))
                    (body
                     (syntax/loc stx
                       (match $e . clauses))))
       #'(lambda ($e) body)))
    ((_ <...> . clauses)
     (stx-list? #'clauses)
     (with-syntax* (($args (genident 'args))
                    (body
                     (syntax/loc stx
                       (match $args . clauses))))
       #'(lambda $args body)))
    ((_ e . clauses)
     (stx-list? #'clauses)
     (with-syntax* (($e (genident #'e))
                    (body (generate-match stx #'$e #'clauses)))
       #'(let (($e e))
           body)))))

(defsyntax (match* stx)
  (syntax-case stx ()
    ((_ (e ...) . clauses)
     (stx-list? #'clauses)
     (with-syntax* ((($e ...)
                     (gentemps #'(e ...)))
                    (body
                     (generate-match* stx #'($e ...) #'clauses)))
       #'(let (($e e) ...)
           body)))))

;; with is a single-clause match*. Nesting with forms for with* brings each
;; pattern's variables into scope for subsequent initializers.
(defrules with ()
  ((_ () body ...)
   (let () body ...))
  ((recur (hd expr) body ...)
   (match-pattern? #'hd)
   (recur ((hd expr)) body ...))
  ((_ ((hd expr) ...) body ...)
   (match* (expr ...) ((hd ...) body ...))))

(defrules with* ()
  ((recur ((hd e) . rest) body ...)
   (with ((hd e))
     (recur rest body ...)))
  ((_ () body ...)
   (let () body ...)))

;; Expand compound predicates with short-circuit evaluation. In the procedure
;; forms, => passes the test result to K and :: can pass the original object or
;; a projection of it.
(defrules ? (and or not =>)
  ((recur (and pred ...) obj)
   (and (recur pred obj) ...))
  ((recur (or pred ...) obj)
   (or (recur pred obj) ...))
  ((recur (not pred) obj)
   (not (recur pred obj)))
  ((_ pred obj)
   (pred obj))
  ((recur pred)
   (lambda ($obj) (recur pred $obj)))
  ((recur pred => K)
   (lambda ($obj)
     (alet ($val (recur pred $obj))
       (K $val))))
  ((recur pred :: K)
   (lambda ($obj)
     (and (recur pred $obj)
          (K $obj))))
  ((recur pred :: proc => K)
   (lambda ($obj)
     (and (recur pred $obj)
          (K (proc $obj))))))

;; The parser adds match: to request the pattern transformer. Strip that marker
;; before applying it so both transformers see the source form as written.
(defrules defsyntax-for-match ()
  ((_ id match-e macro-e)
   (identifier? #'id)
   (defsyntax id
     (make-match-macro
      macro:
      (let (($match-e match-e)
            ($macro-e macro-e))
        (lambda ($stx)
          (syntax-case $stx ()
            ((match: . body)
             (core-apply-expander $match-e
                                  (stx-wrap-source #'body (stx-source $stx))))
            (_ (core-apply-expander $macro-e $stx))))))))
  ((recur id match-e)
   (recur id match-e
          (lambda ($stx)
            (raise-syntax-error #f "bad syntax; no macro definition for defsyntax-for-match" $stx)))))

(defrules defrules-for-match ()
  ((_ id . body)
   (defsyntax-for-match id
     (syntax-rules . body))))
