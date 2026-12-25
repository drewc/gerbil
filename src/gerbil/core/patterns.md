# Pattern matching

A pattern describes a test and a set of lexical bindings. In a clause,
the bindings are available in the body after the entire pattern succeeds.
Use a wildcard for data that the body never inspects.

### match

```scheme
(def (describe item)
  (match item
    (['point x y] (list 'coordinates x y))
    ([head . tail] (list 'head head))
    ((? string? s) (string-length s))
    (_ #f)))

(describe ['point 3 4])             ; (coordinates 3 4)
(describe "Gerbil")                 ; 6
```

`(match expr (pattern body ...) ...)` evaluates its subject once. The
first matching clause wins. A bare identifier binds the subject, so
quote a symbol to match its value. Use `_` or a final `else` clause for
a catch-all. Without one a failed match raises an exception.

| Pattern | Meaning |
| --- | --- |
| `_`, `id` | Ignore the value or bind it |
| `'datum`, literal | Match a constant |
| `(eq? e)`, `(eqv? e)`, `(equal? e)` | Compare with an evaluated expression |
| `(cons a b)`, `[a . b]` | Match the car and cdr |
| `[a b]`, `(cons* a b rest)` | Match an exact list or a chain with a specified tail |
| `(vector p ...)`, `#(p ...)` | Match positions in a vector of that length |
| `(box p)`, `#&p` | Match the contents of a box |
| `(values p ...)` | Destructure the values tuple |
| `(Struct p ...)` | Match fields in structure order |
| `(Class (slot p) ...)` | Match selected named slots |
| `(and p ...)`, `(or p ...)`, `(not p)` | Conjunction, alternative or negation |
| `(apply proc p)` | Apply a projection and match its result |
| `(? test p)` | Require the test to succeed and match the original value |

A quasiquoted pattern matches literal structure with subpatterns at the
unquoted positions. ``(foo ,x ,@rest)`` binds `rest` to the remaining
elements; `,@` is only supported at the end of a list. With alternatives, bind the same names along each
successful path. Keep tests and projections free of side effects so their
order doesn't become part of the program.

`(match <> clauses ...)` produces a one-argument procedure.
`(match <...> clauses ...)` matches the whole argument list.

### match* {#match-star}

`(match* (expr ...) ((pattern ...) body ...) ...)` evaluates the subjects
in parallel scope and matches them together. Each clause must describe
the same number of subjects.

```scheme
(def (same-head? xs ys)
  (match* (xs ys)
    (([a . _] [b . _]) (equal? a b))
    ((_ _) #f)))

(same-head? [3 4] [3 5])            ; #t
```

### with and with*

Use `(with (pattern expr) body ...)` when a mismatch is an error.
`(with ((pattern expr) ...) body ...)` decomposes several independent
expressions. `with*` makes bindings available in later expressions.

```scheme def
(with* (([x . rest] [10 20 30])
        ([y z] rest))
  (+ x y z))                        ; 60
```

### Predicate patterns {#predicate}

`(? pred)` tests a value. In a pattern, `(? pred => p)` matches the
successful test result against `p`. Use `(? pred :: proc => p)` to apply
a projection to the original input after the test succeeds.

Outside a pattern, `(? pred x)` applies a predicate and `(? pred)` builds
a unary procedure. Predicates can be composed using `and`, `or` and `not`.
In `(? pred => k)` the continuation receives the test result.
In `(? pred :: k)` it receives the input. In `(? pred :: proc => k)`
it receives the projection.

```scheme
(def positive-integer? (? (and integer? positive?)))
(positive-integer? 2)               ; #t
(match "42"
  ((? string->number => n) (+ 1 n))
  (_ #f))                           ; 43
```

### defsyntax-for-match and defrules-for-match

`(defsyntax-for-match name match-transformer expression-transformer)`
associates two interpretations with one identifier. The match transformer
receives the original pattern syntax and returns a pattern. Omitting the
second transformer makes an ordinary expression use a syntax error.
`defrules-for-match` supplies a `syntax-rules` transformer for the pattern.

```scheme def
(defrules-for-match singleton ()
  ((_ item) [item]))

(match [7]
  ((singleton n) n)
  (_ #f))                           ; 7
```
