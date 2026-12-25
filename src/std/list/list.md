# List utilities

Group adjacent elements, drop a prefix, flatten nested lists or remove
duplicates. These operations complement the list procedures in the
prelude.

The SRFI-1 procedures used in the examples (`iota`, `circular-list`, `take`, ...)
are in the prelude.

When a transformation can emit zero or more results for each input, use
`append-map`. For instance, a directory walk can turn each directory into a
list of files and concatenate the results in traversal order.

```scheme
(import :std/list/list)
```

## Migration notes

Replace the old `:std/misc/list` import with `:std/list/list`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`keyword-when`](#keyword-when) | Conditionally include a keyword. |
| [`pop!`](#pop) | Pop a list variable. |
| [`push!`](#push) | Push onto a list variable. |
| [`when-list-or-empty`](#when-list-or-empty) | Choose a list or the empty list. |
| [`when/list`](#whenlist) | Conditionally produce a list. |
| [`append-map`](#append-map) | Map and concatenate. |
| [`append1`](#append1) | Append a final element. |
| [`butlast`](#butlast) | Omit the last element. |
| [`delete-duplicates/hash`](#delete-duplicateshash) | Deduplicate using a hash table. |
| [`drop-until`](#drop-until) | Drop elements up to a match. |
| [`drop-while`](#drop-while) | Drop a matching prefix. |
| [`duplicates`](#duplicates) | Find repeated elements. |
| [`every-consecutive?`](#every-consecutive) | Check adjacent elements. |
| [`first-and-only`](#first-and-only) | Extract a singleton. |
| [`flatten`](#flatten) | Flatten nested lists. |
| [`flatten1`](#flatten1) | Flatten one level. |
| [`for-each!`](#for-each) | Visit elements for effect. |
| [`group-consecutive`](#group-consecutive) | Group adjacent elements. |
| [`group-n-consecutive`](#group-n-consecutive) | Group elements by count. |
| [`group-same`](#group-same) | Group matching elements. |
| [`length=?`](#length), [`length<?`](#length), [`length<=?`](#length), [`length>?`](#length), [`length>=?`](#length) | Compare two list lengths. |
| [`length=n?`](#lengthn), [`length<n?`](#lengthn), [`length<=n?`](#lengthn), [`length>n?`](#lengthn), [`length>=n?`](#lengthn) | Compare a length with an integer. |
| [`listify`](#listify) | Coerce a value to a list. |
| [`map-in-order`](#map-in-order) | Map in input order. |
| [`map/car`](#mapcar) | Map over first elements. |
| [`rassoc`](#rassoc) | Search by value. |
| [`reduce`](#reduce-reduce-right), [`reduce-right`](#reduce-reduce-right) | Reduce from either end. |
| [`separate-keyword-arguments`](#separate-keyword-arguments) | Separate keyword and positional arguments. |
| [`slice`](#slice) | Select a slice. |
| [`slice!`](#slice-1) | Cut out a slice in place. |
| [`slice-right`](#slice-right) | Slice from the right. |
| [`slice-right!`](#slice-right-1) | Cut from the right in place. |
| [`snoc`](#snoc) | Append an element. |
| [`split`](#split) | Split a list. |
| [`take-until`](#take-until-take-until), [`take-until!`](#take-until-take-until) | Take a prefix up to a match. |
| [`take-while`](#take-while-take-while), [`take-while!`](#take-while-take-while) | Take a matching prefix. |
| [`unique`](#unique-unique), [`unique!`](#unique-unique) | Remove duplicates. |

For incremental construction see [list builders](list-builder.md).

## Reference

### Macros

#### keyword-when

```scheme def
(keyword-when keyword cond)
(keyword-when keyword cond value)
```

`keyword-when` always returns a list: when the `cond` is true, the list
`[keyword value]` is returned, otherwise the empty list `[]`.
If `value` is not specified, the non-false value returned by `cond` is used
(but `cond` is only evaluated once, in case it has side-effects).
`keyword` doesn't actually have to be a keyword.

::: tip Examples:
```scheme
> (keyword-when mykw: #t 42)
(mykw: 42)
> (keyword-when mykw: #f 42)
()
> (keyword-when mykw: "true")
(mykw: "true")
> (keyword-when mykw: #f)
()
> (keyword-when mykw: #f (error "foo"))
()
> (keyword-when "not a keyword" #t 42)
("not a keyword" 42)
```
:::

#### pop!

```scheme def
(pop! lst)
```

Macro that checks whether the *lst* is a cons cell, if so returns
the car of that cons cell, and sets *lst* to the cdr of that cons cell,
otherwise returns `#f`.

::: tip Examples:
```scheme
> (def lst [])
> (pop! lst)
#f
> (push! 10 lst)
> (push! 20 lst)
> (pop! lst)
20
> (pop! lst)
10
> (pop! lst)
#f
```
:::

#### push!

```scheme def
(push! elem lst)
```

Macro that conses *elem* onto *lst* and `set!`s *lst* accordingly.
*lst* needs to be bound beforehand or it signals an error.
It's unspecified what `push!` returns otherwise.
Note that the argument order is element first and list second,
as is traditional with the original Lisp `PUSH` macro.

::: tip Examples:
```scheme
> (def lst [])
> (push! 10 lst)
> (push! 20 lst)
> (push! 30 lst)
> lst
(30 20 10)

> (def pair [#\b . #\a])
> (push! #\c pair)
> pair
(#\c #\b . #\a)

> (push! 1 [2 3])
error    ; uses set! internally, requires valid binding
```
:::

#### when-list-or-empty

```scheme def
(when-list-or-empty lst body rest ...)
```

Macro which expands to *body* expressions only if *lst* is a non-empty list,
otherwise an empty list is returned.

::: tip Examples:
```scheme
> (let (nums [1 2 3])
    (when-list-or-empty nums
      (cdr nums)))
(2 3)

> (when-list-or-empty []
    (cons "never" "expanded"))
()
```
:::

#### when/list

```scheme def
(when/list cond lst rest ...)
```

`when/list` is like `when` but returns `[]` instead of `(void)` when the condition is false.
It is meant to be used when a list is expected, for instance, a list of options or keyword arguments,
that are only defined when some feature is enabled or other condition is true.

::: tip Examples:
```scheme
> (when/list #t [mykw: 42])
(mykw: 42)
> (when/list #f [mykw: 42])
()
> (when/list #f (error "foo"))
()
```
:::

### Procedures

#### append-map

```scheme def
(def (append-map proc lst))
```

Maps the unary *proc* over *lst* and appends the resulting lists, as in SRFI-1
(but with a single list argument).

::: tip Examples:
```scheme
> (append-map (lambda (x) [x x]) [1 2 3])
(1 1 2 2 3 3)
```
:::

#### append1

```scheme def
(def (append1 l x))
```

Return a copy of `l` with `x` as its last element. When `x` is a list it
remains a single element. The first argument must be a proper list.
[`snoc`](#snoc) takes the same arguments in reverse order.

::: tip Examples:
```scheme
> (append [1 2 3] 4)
(1 2 3 . 4)

> (append1 [1 2 3] 4)
(1 2 3 4)

> (append [1 2 3] [4 5 6])
(1 2 3 4 5 6)

> (append1 [1 2 3] [4 5 6])
(1 2 3 (4 5 6))

> (append1 "raise" "error")
error    ; expects a list as first argument
```
:::

#### butlast

```scheme def
(def (butlast lst))
```

- `lst` — proper list

`butlast` returns a copy of the proper list `lst`, except the last element.
When `lst` is empty, `lst` is returned as it is.

::: tip Examples:
```scheme
> (butlast [1 2 3])
(1 2)

> (butlast [])
()
```
:::

#### delete-duplicates/hash

```scheme def
(def (delete-duplicates/hash
      l table: (h (make-hash-table)) key: (key identity) from-end?: (from-end? #f)))
```

- `l` — list from which to delete elements
- `h` — a hash-table with suitable test function and initial elements to detect duplicates
- `key` — optional unary procedure that extracts a comparison key
- `from-end?` — optional boolean to delete from the end rather than from the start

`delete-duplicates/hash` returns a copy of the list
from which duplicates are removed,
using an algorithm in `O(n)` backed by the optional hash-table `table`.

If no `table` is specified, the default is to create a new one that uses
the `equal?` predicate. By overriding this default, the user may select
a different equality predicate, pre-fill a number of already seen entries to
remove, and/or keep a set of entries seen for later use or reuse.

The `key` function, which defaults to `identity`, specifies
which part of each element must be seen only once.
The `from-end?:` flag if true specifies that latter elements will be deleted,
instead or earlier elements (if the flag is false, the default).
Thus, for instance, keyword arguments `key: car from-end?: #t` can be used
to remove redundant entries in an `alist`.

It runs in `O(n)`, in exchange for which it only works
for the builtin equality predicates `equal?`, `eqv?`, `eq?`.

::: tip Examples:
```scheme
> (delete-duplicates/hash '(a b c d a e f c))
(b d a e f c)
> (delete-duplicates/hash '(a b c d a e f c) from-end?: #t)
(a b c d e f)
> (delete-duplicates/hash '(a b c d a e f c) table: (hash (a #f)))
(b d e f c)
> (delete-duplicates/hash '((a 1) (b 2) (c 3) (a 4) (d 5) (c 6))
                          from-end?: #t key: car)
((a 1) (b 2) (c 3) (d 5))
```
:::

#### drop-until

```scheme def
(def (drop-until pred list))
```

- `list` — proper or circular list

`drop-until` returns a list with all elements from the point on `pred` returns `#t`.

::: tip Examples:
```scheme
> (drop-until number? ['a [] "hi" 1 'c])
(1 c)
```
:::

#### drop-while

```scheme def
(def (drop-while pred lst))
```

Drops the longest prefix of *lst* whose elements all satisfy *pred*, as in SRFI-1.

::: tip Examples:
```scheme
> (drop-while odd? [1 3 4 5])
(4 5)
```
:::

#### duplicates

```scheme def
(def (duplicates list (test equal?) key: (key #f)))
```

- `list` — proper list
- `test` — test procedure which takes two arguments, defaults to equal?
- `key` — optional unary procedure that extracts a comparison key

`duplicates` returns a cons cells `(item . count)` for every element
that occurs more than once in `lst`. If `key:` is not `#f`
the unary procedure is applied to every element before comparison.

::: tip Examples:
```scheme
> (duplicates ['a 1 'a])
((a . 2))

> (duplicates [1 2 3])
()

> (duplicates '((a . 10) (b . 10)) key: cdr)
((10 . 2))
```
:::

#### every-consecutive?

```scheme def
(def (every-consecutive? f l))
```

returns a boolean that is true if any two consecutive terms in the list satisfy the predicate.
In particular, if the predicate is a partial order predicate (respectively a strict partial
order predicate), then the list is totally ordered (respectively strictly totally ordered)
according to the predicate.

::: tip Examples:
```scheme
> (every-consecutive? <= [1 2 2 3 10 100])
#t

> (every-consecutive? < [5 1 8 9])
#f
```
:::

#### first-and-only

```scheme def
(def (first-and-only x))
```

returns the first and only value of a singleton list,
or raises an error if the argument wasn't a singleton list.

::: tip Examples:
```scheme
> (first-and-only '(42))
42

> (first-and-only '())
error    ; contract violation: single element list
```
:::

#### flatten

```scheme def
(def (flatten l))
```

- `l` — nested list of lists

Flatten a `tree` into a list. The argument `tree` can be a list of lists,
where pairs are branching nodes and the empty list is an empty tree, and
the elements that are neither pairs nor empty lists are values to be accumulated
left to right into a list, that is returned.

::: tip Examples:
```scheme
> (flatten [1 [2 3] [[4 5]]])
(1 2 3 4 5)

> (flatten [1 [] [2 [3 [] 4] 5]])
(1 2 3 4 5)  ; ignores empty sublists

> (flatten '((a 1 . b) (2 c . 3) d . 4))
(a 1 b 2 c 3 d 4) ; improper list terminators are tree elements like others
```
:::

#### flatten1

```scheme def
(def (flatten1 list-of-lists))
```

Remove one level of nesting. Each proper sublist contributes its elements,
an empty sublist contributes nothing, and an atom contributes itself.
A dotted sublist raises an error.

::: tip Examples:
```scheme
> (flatten1 [1 [2 3] [[4 5]]])
(1 2 3 (4 5))

> (flatten1 [1 [] [2 [3 [] 4] 5]])
(1 2 (3 () 4) 5)

> (map (cut iota <>) [1 2 3 4])
((0) (0 1) (0 1 2) (0 1 2 3))
> (flatten (map (cut iota <>) [1 2 3 4]))
(0 0 1 0 1 2 0 1 2 3)

> (flatten1 '((a . 1) (b . 2) (c . 3)))
error    ; expects proper non-dotted list-of-lists
```
:::

#### for-each!

```scheme def
(def (for-each! list fun))
```

Call `fun` on each element of `list` in order, discarding the results.
Traversal stops at the first non-pair, so a dotted tail is skipped.

::: tip Examples:
```scheme
> (def exprs [[2 + 0] [2 - 0] [0 * 2] [2 / 0] [0 / 2]])

> (for-each (match <>
              ([x (eq? /) (? zero? y)]
               (displayln "div by zero!"))
              ([x op y]
               (displayln (op x y))))
            exprs)
2
2
0
div by zero!
0

> (for-each! exprs
    (match <>
      ([x (eq? /) (? zero? y)]
       (displayln "div by zero!"))
      ([x op y]
       (displayln (op x y)))))
2
2
0
div by zero!
0

> (for-each displayln '(1 2 . 3))
error    ; list expected

> (for-each! '(1 2 . 3) displayln)
1
2        ; dotted list ending not included
```
:::

#### group-consecutive

```scheme def
(def (group-consecutive l (test equal?)))
```

- `l` — proper list
- `test` — optional, binary predicate

group consecutive elements of the list `lst` into a list-of-lists
wherein elements that satisfy the predicate with the previous element
are put in the same list, but those that don't are put in the next list.

::: tip Examples:
```scheme
> (group-consecutive [1 2 2 3 1 1])
((1) (2 2) (3) (1 1))

> (group-consecutive (list-sort < [1 2 2 3 1 1]) eqv?)
((1 1 1) (2 2) (3))

> (group-consecutive [1 2 3 2 2 3 4 0 3 5] <)
((1 2 3) (2) (2 3 4) (0 3 5))
```
:::

#### group-n-consecutive

```scheme def
(def (group-n-consecutive n list))
```

- `n` — a positive integer

group elements of the list `lst` into clusters of `n` elements, resulting
in a a list-of-lists that when concatenated return a list equal to `lst`.
each element of the result list is a non-empty list, and the last element
and that element only may have fewer than `n` elements, if `n` does not
divide the length of the original list.
If `lst` is an improper list, the last element of the result will be an
improper list with the same terminator.

::: tip Examples:
```scheme
> (group-n-consecutive 2 [1 2 2 3 1 1])
((1 2) (2 3) (1 1))

> (group-n-consecutive 1 [1 2 3 4 5 6])
((1) (2) (3) (4) (5) (6))

> (group-n-consecutive 2 [1 2 3 4 5 6])
((1 2) (3 4) (5 6))

> (group-n-consecutive 2 [1 2 3 4 5 6 7])
((1 2) (3 4) (5 6) (7))

> (group-n-consecutive 3 [1 2 3 4 5 6 . 7])
((1 2 3) (4 5 6 . 7))
```
:::

#### group-same

```scheme def
(def (group-same l key: (key identity) table: (t (make-hash-table))))
```

- `key` — 1-argument function (default: identity)
- `t` — a hash-table, hash-table-eq or hash-table-eqv (defaults: empty hash-table)

group elements of the list `lst` that are have the same `key` value
(default: that are the same), using the provided table to store the similar ones,
with "same" meaning equal according to the table's equality predicate
(which is `equal?` by default, but the user may provide a different hash-table).
If the user provides a hash-table, it will be populated with the list of elements
for each key, reversed.
The elements in the resulting list appear in the order that
their first element appear in the original list,
and are each lists containing elements with the same key
in the same order as their appear in the original list.

::: tip Examples:
```scheme
> (group-same [1 2 2 3 1])
((1 1) (2 2) (3))

> (group-same '("abc" "b" "c" "ef" "gh" "ijk") key: string-length)
(("abc" "ijk") ("b" "c") ("ef" "gh"))
```
:::

#### length=?

```scheme def
(def (length=? x y))
(def (length<? x y))
(def (length<=? x y))
(def (length>? x y))
(def (length>=? x y))
```

Compare the lengths of `x` and `y` and return a boolean.

| function           | less efficient variant       |
|:-------------------|:-----------------------------|
| `(length=?  x y)`  | `(=  (length x) (length y))` |
| `(length<?  x y)`  | `(<  (length x) (length y))` |
| `(length<=? x y)`  | `(<= (length x) (length y))` |
| `(length>?  x y)`  | `(>  (length x) (length y))` |
| `(length>=? x y)`  | `(>= (length x) (length y))` |

Traversal stops as soon as either list runs out. One list can be circular.
If both are circular, the comparison never terminates.

::: tip Examples:
```scheme
> (def small (iota 10))   ; => (0 1 ... 9)
> (def large (iota 100))  ; => (0 1 ... 99)

> (length=? small large)
#f    ; comparison stops as soon as small runs out of elements

> (length<? large (circular-list 1 2 3))
#t    ; circular list never runs out of elements

> (length>=? (circular-list 0 1) [])
#t
```
:::

#### length=n?

```scheme def
(def (length=n? x n))
(def (length<n? x n))
(def (length<=n? x n))
(def (length>n? x n))
(def (length>=n? x n))
```

Compare the length of `x` with `n` and return a boolean.

| function            | less efficient variant |
|:--------------------|:-----------------------|
| `(length=n?  x n)`  | `(=  (length x) n)`    |
| `(length<n?  x n)`  | `(<  (length x) n)`    |
| `(length<=n? x n)`  | `(<= (length x) n)`    |
| `(length>n?  x n)`  | `(>  (length x) n)`    |
| `(length>=n? x n)`  | `(>= (length x) n)`    |

For a nonnegative fixnum `n`, the comparison follows at most `n` links.
This also works on a circular list.

::: tip Examples:
```scheme
> (length=n? [#\a #\b #\c] 3)
#t

> (length>=n? (circular-list 0 1) 5)
#t

> (length<n? (circular-list 1 2 3) 10000)
#f    ; circular list never runs out of elements
```
:::

#### listify

```scheme def
(def (listify x))
```

- `x` — expression that is returned if a list, or else [] is returned

`listify` always returns a list: when the argument `x` is a list, it is returned,
otherwise return the empty list `[]`.

::: tip Examples:
```scheme
> (listify 42)
()
> (listify [])
()
> (listify ["proper" "list"])
("proper" "list")
> (listify ["improper" . "list"])
("improper" . "list")
```
:::

#### map-in-order

```scheme def
(def map-in-order map)
```

The same as `map`, which already applies *f* left to right.

#### map/car

```scheme def
(def (map/car f x))
```

- `f` — function acting on the car of the pair

returns a new pair where the first element (car) has been transformed by the function `f`.

::: tip Examples:
```scheme
> (map/car (cut * 10 <>) (cons 3 4))
(30 . 4)
```
:::

#### rassoc

```scheme def
(def (rassoc x alist (cmpf eqv?)))
```

- `x` — element to search for in alist
- `alist` — association list
- `cmpf` — comparison predicate, optional

`rassoc` is similar to `assoc`, but instead of comparing *elem* with the first
element of each pair in *alist* the optional predicate *pred* (which defaults to
`eqv?`) will compare with the pair's second element.

Returns the first pair in *alist* whose `cdr` satisfies the predicate *pred*, or `#f`
otherwise.

::: tip Examples:
```scheme
> (rassoc 2 '((a . 1) (b . 2) (c . 2) (d . 1)))
(b . 2)

> (rassoc "a" '((1 . "a") (2 . "b")))
#f       ; eqv? is used by default

> (rassoc "a" '((1 . "a") (2 . "b")) string=?)
(1 . "a")

> (rassoc '(5 6) '((a 1 2) (b 3 4) (c 5 6)) equal?)
(c 5 6)  ; equivalent to '(c . (5 6))
```
:::

#### reduce, reduce-right

```scheme def
(def (reduce (f : :procedure)
             ridentity
             (lis : List)))
(def (reduce-right (f : :procedure)
                   ridentity
                   (lis : List)))
```

SRFI-1 `reduce` and `reduce-right`: fold *f* over the elements of *lst*,
left to right or right to left, starting with the first (resp. last) element.
*ridentity* is returned only when *lst* is empty.

::: tip Examples:
```scheme
> (reduce + 0 [1 2 3 4])
10
> (reduce list '() [1 2 3 4])
(4 (3 (2 1)))
> (reduce-right list '() [1 2 3 4])
(1 (2 (3 4)))
> (reduce + 0 [])
0
```
:::

#### separate-keyword-arguments

```scheme def
(def (separate-keyword-arguments args (positionals-only? #f)))
```

Given a list of arguments passed to a function, return two values,
the first one the list of positional arguments, in order, in the first list,
the second one the plist of keyword arguments with each provided keyword
followed by the corresponding argument value.

If `positionals-only` is false (the default), then the `#!key` and `#!rest` markers
are kept into the list in the first value, so the list can be used in a call to `apply`
to another function to keep passing those values, without the keyword arguments
(or with the keyword arguments prepended in front).

If `positionals-only` is true, then the `#!key` and `#!rest` markers
are filtered off so the first value is ready to be matched positionally
against a list of variables of the same length (and/or with a rest argument).

::: tip Examples:
```scheme
> (separate-keyword-arguments '(x a: 1 y b: 2 c: 3 z))
(x y z)
(a: 1 b: 2 c: 3)

> (separate-keyword-arguments '(x a: 1 y #!key b: 2 c: 3 z #!rest t d: 4) #t)
(x y b: 2 z t d: 4)
(a: 1 c: 3)

> (separate-keyword-arguments '(x a: 1 y #!key b: 2 c: 3 z #!rest t d: 4) #f)
(x y #!key b: 2 z #!rest t d: 4)
(a: 1 c: 3)
```
:::

#### slice

```scheme def
(def (slice lst start (limit #f)))
```

- `lst` — proper list
- `start` — start index
- `limit` — number of items to take from lst

Returns a list from `lst`, starting from the left at `start`,
containing `limit` elements.

::: tip Examples:
```scheme
> (slice [1 2 3 4] 2)
(3 4)

> (slice [1 2 3 4] 2 1)
(3)
```
:::

#### slice!

```scheme def
(def (slice! lst start (limit #f)))
```

- `lst` — proper list
- `start` — start index
- `limit` — number of items to take from lst

Returns a sublist by potentially updating the input list `lst`.
Starting from the left at `start`, containing `limit` elements.

::: tip Examples:
```scheme
> (def lst [1 2 3 4 5])
> (slice! lst 2 2)
(3 4)
```
:::

#### slice-right

```scheme def
(def (slice-right lst start (limit #f)))
```

- `lst` — proper list
- `start` — start index from the right of lst
- `limit` — number of items to take from lst

Returns a list from `lst`, starting from the right at `start`,
containing `limit` elements.

::: tip Examples:
```scheme
> (slice-right [1 2 3 4] 2)
(1 2)

> (slice-right [1 2 3 4] 2 1)
(2)
```
:::

#### slice-right!

```scheme def
(def (slice-right! lst start (limit #f)))
```

- `lst` — proper list
- `start` — start index from the right of lst
- `limit` — number of items to take from lst

Returns a sublist by potentially updating the input list `lst`.
Starting from the right at `start`, containing `limit` elements.

::: tip Examples:
```scheme
> (def lst [1 2 3 4 5])
> (slice-right! lst 2 2)
(2 3)
```
:::

#### snoc

```scheme def
(def (snoc x l))
```

- `x` — element to append to `l`
- `l` — proper list

`snoc` is similar to `cons`, but appends *elem* at the end of *lst* instead of
putting it at the front.

Different from `cons`: `snoc` will signal an error when *lst* is not a proper
list. `cons`, in contrast, constructs a pair out of these two input values.

::: tip Examples:
```scheme
> (cons 4 [1 2 3])
(4 1 2 3)

> (snoc 4 [1 2 3])
(1 2 3 4)

> (cons 1 2)
(1 . 2)

> (snoc 1 2)
error    ; expects a list as second argument

> (snoc '(a b c) '())
((a b c))
```
:::

#### split

```scheme def
(def (split lst stop (limit #f)))
```

- `lst` — proper list
- `stop` — value or unary procedure
- `limit` — optional, split the list only limit times

split the list `lst` into a list-of-lists using the value or
unary procedure `stop`. If limit is set, split the list only limit times.

::: tip Examples:
```scheme
> (split '(1 2 "hi" 3 4) string?)
((1 2) (3 4))

> (split [1 2 0 3 4 0 5 6] 0 1)
((1 2) (3 4 0 5 6))

> (split [] number?)
()
```
:::

#### take-until, take-until!

```scheme def
(def (take-until  pred list))
(def (take-until! pred list))
```

- `list` — proper list

`take-until` returns a list with all elements before `pred` returns `#t`.
`take-until!` is the linear-update variant of `take-until`.

::: tip Examples:
```scheme
> (take-until number? ['a "hi" 1 'c])
(a "hi")
> (take-until number? ['a 'b])
(a b)
```
:::

#### take-while, take-while!

```scheme def
(def (take-while pred lst))
(def (take-while! pred lst))
```

The longest prefix of *lst* whose elements all satisfy *pred*, as in SRFI-1.
`take-while!` may modify *lst*.

::: tip Examples:
```scheme
> (take-while odd? [1 3 4 5])
(1 3)
> (take-while odd? [2 3])
()
```
:::

#### unique, unique!

```scheme def
(def (unique lst (same? equal?)))
(def (unique! lst (same? equal?)))
```

- `lst` — proper list
- `same?` — binary predicate for elements that are the same

`unique` returns the elements of *lst* without duplicates: it keeps the first
of the elements that are the same, in order, like SRFI-1's `delete-duplicates`.
With the default `equal?` it takes O(n) time with a hash table; with another
*same?*, O(n²). `unique!` is the same procedure.

::: tip Examples:
```scheme
> (unique [1 2 1 3 2 4])
(1 2 3 4)
> (unique ["a" "B" "A" "b"] string-ci=?)
("a" "B")
```
:::
