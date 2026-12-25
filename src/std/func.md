# Functional utilities

Combine procedures into a pipeline or build a predicate from simpler
tests. The composition variants differ in evaluation order and in how
they pass multiple results to the next procedure.

Suppose one stage splits a value into two results and the next takes two
arguments. `compose/values` connects those stages directly, saving a temporary
pair and the corresponding unpacking step.

```scheme
(import :std/func)
```

## Migration notes

Replace the old `:std/misc/func` import with `:std/func`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`@compose`](#compose), [`@compose1`](#compose), [`@compose/values`](#compose), [`@rcompose`](#compose), [`@rcompose1`](#compose), [`@rcompose/values`](#compose) | Expand a composition inline. |
| [`always`](#always) | Produce a procedure for repeated use. |
| [`any-of`](#any-of) | Test for any match. |
| [`compose`](#compose-1) | Compose procedures. |
| [`compose/values`](#composevalues) | Pass multiple values between stages. |
| [`compose1`](#compose1) | Compose unary procedures. |
| [`every-of`](#every-of) | Test every condition. |
| [`pred-and`](#pred-and) | Combine tests by conjunction. |
| [`pred-any-of`](#pred-any-of) | Build an any-match predicate. |
| [`pred-every-of`](#pred-every-of) | Build an all-match predicate. |
| [`pred-limit`](#pred-limit) | Limit a predicate. |
| [`pred-or`](#pred-or) | Combine tests by disjunction. |
| [`pred-sequence`](#pred-sequence) | Follow a sequence of tests. |
| [`rcompose`](#rcompose) | Compose in reverse order. |
| [`rcompose/values`](#rcomposevalues) | Pass multiple values in reverse order. |
| [`rcompose1`](#rcompose1) | Compose unary procedures from left to right. |
| [`repeat`](#repeat) | Repeat a computation. |

## Reference

### Macros

#### @compose

```scheme def
(@compose f ...)
(@compose1 f ...)
(@compose/values f ...)
(@rcompose f ...)
(@rcompose1 f ...)
(@rcompose/values f ...)
```

Expand the composition into nested calls. `@compose` runs the rightmost
procedure first and `@rcompose` starts on the left. The `1` variants take
one argument. The `/values` variants pass all results of one call to the
next. With no procedures the expansion is `identity`, or `values` for the
multiple-value forms.

### Procedures

#### always

```scheme def
(def (always v-or-fn . args))
```

Return a thunk. If `v-or-fn` is a procedure, the thunk applies it to `args`
on each call. Otherwise the thunk returns `v-or-fn`.

::: tip Examples:
```scheme
> (def fn (always 5))
> (list (fn) (fn) (fn))
(5 5 5)
```
```scheme nocheck
> (def fn (always random-integer 10))
> [(fn) (fn) (fn)]
(4 3 8)
```
:::

#### any-of

```scheme def
(def (any-of preds v test: (test equal?)))
```

- `preds` — list of predicates or values
- `v` — value to compare with predicates
- `test` — optional, if preds contains a value, test is used for comparison

`any-of` returns `#t` if one predicate matches. If `preds` contains a
non-predicate, it is transformed into one using `equal?` as test if not
overridden by the `test:` keyword.

::: tip Examples:
```scheme
> (any-of [number? symbol?] 'a)
#t

> (any-of [] 1)
#f

> (any-of ['a 'b] 'b test: eq?)
#t
```
:::

#### compose

```scheme def
(def* compose
  (())
  ((f))
  ((f1 f2))
  ((f1 f2 . rest)))
```

Like `compose1`, but the composed function accepts multiple arguments.

Note: If you are composing unary functions, use `compose1`, as it avoids allocation
from capturing arguments for apply.

#### compose/values

```scheme def
(def* compose/values
  (())
  ((f))
  ((f1 f2))
  ((f1 f2 . rest)))
```

Like `compose`, but the composed function accepts multiple arguments and all functions
can return multiple values, which are then applied as arguments to the next function in
the sequence.

#### compose1

```scheme def
(def* compose1
  (())
  ((f))
  ((f1 f2))
  ((f1 f2 . rest)))
```

Composes a sequence of unary functions; per the mathematical function composition
the value flows right-to-left.

::: tip Examples:
```scheme
> ((compose1 car cdr) [1 2 3])
2
> ((rcompose1 cdr car) [1 2 3])
2
> ((compose - +) 1 2 3)
-6
```
:::

#### every-of

```scheme def
(def (every-of preds v test: (test equal?)))
```

- `preds` — list of predicates or values
- `v` — value to compare with predicates
- `test` — optional, if preds contains a value, test is used for comparison

`every-of` returns `#t` if all predicates match. If `preds` contains a
non-predicate, it is transformed into one using `equal?` as test if not
overridden by the `test:` keyword.

::: tip Examples:
```scheme
> (every-of [number? fixnum?] 2)
#t

> (every-of [] 1)
#t

> (every-of [number? 10] 10 test: =)
#t
```
:::

#### pred-and

```scheme def
(def (pred-and pred))
```

`pred-and` returns `#t` when every `pred` invocation returned a truethy value.

::: tip Examples:
```scheme
> (let (fn (pred-and number?))
    (fn 10)
    (fn 20))
#t
```
:::

#### pred-any-of

```scheme def
(def (pred-any-of preds test: (test equal?)))
```

- `preds` — list of predicates or values
- `test` — optional, if preds contains a value, test is used for comparison

`pred-any-of` returns a predicate which returns `#t` if one predicate matches.
If preds contains a non-predicate, it is transformed into one using `equal?`
as test if not overridden by the `test:` keyword.

::: tip Examples:
```scheme
> (filter (pred-any-of [number? fixnum? "b"]) [1 'a 2.0 "b" 30])
(1 2. "b" 30)

> (def files ["xkcd_lisp.jpg" "notes.txt" "logo.png"])

> (filter (compose1 (pred-any-of [".jpg" ".jpeg" ".png"]) path-extension) files)
("xkcd_lisp.jpg" "logo.png")
```
:::

#### pred-every-of

```scheme def
(def (pred-every-of preds test: (test equal?)))
```

- `preds` — list of predicates or values
- `test` — optional, if preds contains a value, test is used for comparison

`pred-every-of` returns a predicate which returns `#t` if all predicates match.
If preds contains a non-predicate, it is transformed into one using `equal?`
as test if not overridden by the `test:` keyword.

::: tip Examples:
```scheme
> (filter (pred-every-of [number? fixnum?]) [1 'a 2.0 "b" 30])
(1 30)
```
:::

#### pred-limit

```scheme def
(def (pred-limit pred limit))
```

- `limit` — number of times pred is allowed to return a truthy value

`pred-limit` returns a predicate which returns a truthy value only `limit` times,
if `limit` is not false.

::: tip Examples:
```scheme
> (filter (pred-limit even? 1) [1 2 3 4 5 6])
(2)

(def (myfilter pred list (limit #f))
  (filter (pred-limit pred limit) list))

> (myfilter even? [1 2 3 4 5 6])
(2 4 6)

> (myfilter even? [1 2 3 4 5 6] 2)
(2 4)

> (myfilter even? [1 2 3 4 5 6] 0)
()
```
:::

#### pred-or

```scheme def
(def (pred-or pred))
```

`pred-or` returns `#t` when any `pred` invocation returned a truethy value.

::: tip Examples:
```scheme
> (let (fn (pred-or number?))
    (fn 'a)
    (fn 20)
    (fn "b"))
#t
```
:::

#### pred-sequence

```scheme def
(def (pred-sequence list (limit #f)))
```

- `list` — proper or circular list
- `limit` — optional, return #t only limit times

`pred-sequence` returns a predicate which returns `#t` on the last element
of a matching sequence. The list elements are compared using `equal?`.
`#t` is returned `limit` times, if `limit` is not `#f`.

::: tip Examples:
```scheme
> (count (pred-sequence [#\a #\b]) (string->list "ab_ab"))
2

> (let (fn (pred-sequence [1 2]))
    [(fn 0) (fn 1) (fn 2)])
(#f #f #t)
```
:::

#### rcompose

```scheme def
(def* rcompose
  (())
  ((f))
  ((f1 f2))
  ((f1 f2 . rest)))
```

Like `compose`, but the values flow left-to-right.

#### rcompose/values

```scheme def
(def* rcompose/values
  (())
  ((f))
  ((f1 f2))
  ((f1 f2 . rest)))
```

Like `compose/values`, but the values flow left-to-right.

#### rcompose1

```scheme def
(def* rcompose1
  (())
  ((f))
  ((f1 f2))
  ((f1 f2 . rest)))
```

Like `compose1`, but the value flows left-to-right.

#### repeat

```scheme def
(def (repeat v-or-fn n-times . args))
```

Return a list of `n-times` copies of `v-or-fn`. If it is a procedure, apply
it to `args` once per element and collect the results. The count must be a fixnum.

::: tip Examples:
```scheme
> (repeat 2 5)
(2 2 2 2 2)

> (repeat (lambda () 10) 3)
(10 10 10)
```
```scheme nocheck
> (repeat random-integer 3 10)
(8 3 5)
```
:::
