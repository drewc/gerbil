# Vector

Map, fold and filter vectors, or traverse only the part between two
indices. Use the indexed variants when the result depends on position.
The `/index` functions are those of
[SRFI 43](https://srfi.schemers.org/srfi-43/srfi-43.html),
renamed: they pass the index to their function argument as well as the elements.

For a block of samples embedded in a larger vector, pass the bounds to the
traversal. An indexed operation lets you report the position of a bad sample
while keeping the original vector intact.

```scheme
(import :std/vector/vector)
```

## Migration notes

Replace the old `:std/misc/vector` import with `:std/vector/vector`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`cons->vector`](#cons-vector) | Prepend an element. |
| [`maybe-subvector`](#maybe-subvector) | Select a subvector. |
| [`subvector->list`](#subvector-list) | Convert a range to a list. |
| [`subvector-for-each`](#subvector-for-each) | Visit a range. |
| [`subvector-for-each/index`](#subvector-for-eachindex) | Visit a range with indices. |
| [`subvector-reverse-for-each`](#subvector-reverse-for-each) | Traverse a range in reverse. |
| [`subvector-reverse-for-each/index`](#subvector-reverse-for-eachindex) | Traverse backwards with indices. |
| [`vector-count/index`](#vector-countindex) | Count matches by index. |
| [`vector-filter`](#vector-filter) | Keep matching elements. |
| [`vector-fold-right/index`](#vector-fold-rightindex) | Fold from the right with indices. |
| [`vector-fold/index`](#vector-foldindex) | Fold from the left with indices. |
| [`vector-for-each/index`](#vector-for-eachindex) | Visit with indices. |
| [`vector-least-index`](#vector-least-index) | Find the first matching index. |
| [`vector-map!/index`](#vector-mapindex) | Map in place with indices. |
| [`vector-map/index`](#vector-mapindex-1) | Map with indices. |

## Reference

### Procedures

#### cons->vector

```scheme def
(def (cons->vector (x : :pair)))
```

Returns a vector of the car and cdr of `pair`; signals an error if it is not a pair.

::: tip Examples:
```scheme
> (cons->vector '(a . b))
#(a b)
```
:::

#### maybe-subvector

```scheme def
(def {T} (maybe-subvector (vector : (Vector T))
                          (start  : :fixnum := 0)
                          (end    :? :fixnum := #f))
  => (:- (Vector T)))
```

Copy a vector if necessary: return the same if no change in start and end requested.
(This is unlike `subvector` that always generates a fresh vector.)

::: tip Examples:
```scheme
> (maybe-subvector #(1 3 5 7) 2)
#(5 7)
> (def foo #(a b c))
> (eq? foo (maybe-subvector foo 0 3))
#t
```
:::

The `subvector-` iterators below apply `function` to the elements of `vector`
(and, for the `/index` variants, to the index first) from `start` (inclusive)
to `end` (exclusive, `#f` for the length), left to right or right to left.
The examples use `with-list-builder` from `:std/list/list-builder`.

#### subvector->list

```scheme def
(def {T} (subvector->list (vector : (Vector T))
                          start: (start : :fixnum := 0)
                          end: (end :? :fixnum := #f))
  => (:- (List T)))
```

Returns the elements of `vector` from `start` to `end` as a list.

::: tip Examples:
```scheme
> (subvector->list #(a b c d e f g h) start: 5)
(f g h)
```
:::

#### subvector-for-each

```scheme def
(def {T} (subvector-for-each (function : (Fn (T) :t))
                             (vector   : (Vector T))
                             start: (start : :fixnum := 0)
                             end: (end :? :fixnum := #f))
  => :void)
```

Apply the procedure to each element from `start` up to but excluding `end`,
discarding its results.

::: tip Examples:
```scheme
> (import :std/list/list-builder)
> (with-list-builder (c)
   (subvector-for-each
    c #(a b c d e f g h) start: 2 end: 5))
(c d e)
```
:::

#### subvector-for-each/index

```scheme def
(def {T} (subvector-for-each/index (function : (Fn (:fixnum T) :t))
                                   (vector   : (Vector T))
                                   start: (start : :fixnum := 0)
                                   end: (end :? :fixnum := #f))
  => :void)
```

Visit the selected range in increasing order, passing the original vector index
followed by the element.

::: tip Examples:
```scheme
> (with-list-builder (c)
   (subvector-for-each/index
    (lambda (x y) (c [x y])) #(a b c d e f g h) start: 5))
((5 f) (6 g) (7 h))
```
:::

#### subvector-reverse-for-each

```scheme def
(def {T} (subvector-reverse-for-each (function : (Fn (T) :t))
                                     (vector   : (Vector T))
                                     start: (start : :fixnum := 0)
                                     end: (end :? :fixnum := #f))
  => :void)
```

Visit elements from the position before `end` down through `start`, discarding the
procedure's results.

::: tip Examples:
```scheme
> (with-list-builder (c)
   (subvector-reverse-for-each c #(a b c d e f g h) start: 2 end: 5))
(e d c)
```
:::

#### subvector-reverse-for-each/index

```scheme def
(def {T} (subvector-reverse-for-each/index (function : (Fn (:fixnum T) :t))
                                           (vector   : (Vector T))
                                           start: (start : :fixnum := 0)
                                           end: (end :? :fixnum := #f))
  => :void)
```

Visit the range in reverse, passing each original index and its element. The index
is relative to the whole vector.

::: tip Examples:
```scheme
> (with-list-builder (c)
   (subvector-reverse-for-each/index
    (lambda (x y) (c [x y])) #(a b c d e f g h) start: 5))
((7 h) (6 g) (5 f))
```
:::

#### vector-count/index

```scheme def
(def {A T ...} (vector-count/index (pred?   : (Fn (:fixnum A T ...) :t))
                                   (vec     : (Vector A))
                                   (vectors :^ (Vector T)) ...)
  => (:- :fixnum))
```

`predicate?` is applied element-wise to the index and the elements of `vector ...`,
and a count is tallied of the number of elements for which
a true value is produced by `predicate?`.  This count is returned.
There must be a least one `vector` argument.

This is `vector-count` from SRFI 43.

::: tip Examples:
```scheme
> (vector-count/index = #(0 5 2 7))
2
```
:::

#### vector-filter

```scheme def
(def {T} (vector-filter (pred? : (Fn (T) :t))
                        (v     : (Vector T))
                        start: (start : :fixnum := 0)
                        end: (end :? :fixnum := #f))
  => (:- (Vector T)))
```

Filter entries of a vector `v` to those that satisfy the predicate `pred?`
and having indexes between the optional `start` (inclusive, defaults to `0`)
and an end (exclusive, defaults to `#f` which designates the vector length).
Return a fresh vector with the filtered entries.

::: tip Examples:
```scheme
> (vector-filter odd? #(1 2 3 4 5 6 7 8 9) start: 1 end: 7)
#(3 5 7)
```
:::

#### vector-fold-right/index

```scheme def
(def {R I A T ...} (vector-fold-right/index (kons    : (Fn (:fixnum (U I R) A T ...) R))
                                            (knil    : I)
                                            (vec     : (Vector A))
                                            (vectors :^ (Vector T)) ...)
  => (:- (U I R)))
```

The fundamental vector recursor.
Iterates in parallel across `vector ...` right to left,
applying `kons` to the elements and the current state value;
the state value becomes what `kons` returns at each next iteration.
`knil` is the initial state value.
There must be a least one `vector` argument.
```
(vector-fold-right kons knil (vector e_1 e_2 ... e_n))
  <=>
(kons (... (kons (kons knil e_n) e_n-1) ... e_2) e_1)
```

This is `vector-fold-right` from SRFI 43.

::: tip Examples:
```scheme
> (vector-fold-right/index (lambda (i acc x) (cons [i x] acc)) [] #(a b c))
((0 a) (1 b) (2 c))
```
:::

#### vector-fold/index

```scheme def
(def {R I A T ...} (vector-fold/index (kons    : (Fn (:fixnum (U I R) A T ...) R))
                                      (knil    : I)
                                      (vec     : (Vector A))
                                      (vectors :^ (Vector T)) ...)
  => (:- (U I R)))
```

The fundamental vector iterator.
`kons` is iterated over each index in all of the vectors in parallel,
stopping at the end of the shortest;
`kons` is applied to an argument list of
`(list i state (vector-ref vector i) ...)`,
where `state` is the current state value —
the state value begins with `knil` and becomes
whatever `kons` returned at the respective iteration —,
and `i` is the current index in the iteration.
The iteration is strictly left-to-right.
There must be a least one `vector` argument.

```
(vector-fold kons knil (vector e_1 e_2 ... e_n))
  <=>
(kons (... (kons (kons knil e_1) e_2) ... e_n-1) e_n)
```

This is `vector-fold` from SRFI 43.

::: tip Examples:
```scheme
> (vector-fold/index (lambda (i acc x) (cons [i x] acc)) [] #(a b c))
((2 c) (1 b) (0 a))
```
:::

#### vector-for-each/index

```scheme def
(def {A T ...} (vector-for-each/index (f       : (Fn (:fixnum A T ...) :t))
                                      (vec     : (Vector A))
                                      (vectors :^ (Vector T)) ...)
  => :void)
```

Simple vector iterator: applies `f` to each index in the range `[0, length)`,
where `length` is the length of the smallest vector argument passed, and
the respective elements of each vector argument at that index.
In contrast with `vector-map/index`,
`f` is reliably applied to each subsequent elements,
starting at index 0 from left to right, in the vectors.
The function is called for side-effects, and the value returned is unspecified.
There must be a least one `vector` argument.

This is `vector-for-each` from SRFI 43.

::: tip Examples:
```scheme
> (vector-for-each/index (lambda (i x) (displayln i " " x)) #(a b))
0 a
1 b
```
:::

#### vector-least-index

```scheme def
(def {T} (vector-least-index (pred?  : (Fn (T) :t))
                             (vector : (Vector T))
                             start: (start : :fixnum := 0)
                             end: (end :? :fixnum := #f)))
```

Given a predicate `pred` on the elements of given `vector`, that is “increasing”,
i.e. if true for a given element, true on all subsequent elements, and optionally
a `start` (inclusive, defaults to `0`) and an end (exclusive, defaults to `#f`
which designates the vector length), return the least index of a vector element
in the interval [start, end) that satisfies the predicate, or the end if none does.

::: tip Examples:
```scheme
> (vector-least-index (cut < <> 10) #(35 21 16 11 10 9 7 4 1))
5
> (vector-least-index true #(35 21 16 11 10 9 7 4 1))
0
> (vector-least-index false #(35 21 16 11 10 9 7 4 1))
9
```
:::

#### vector-map!/index

```scheme def
(def {A T ...} (vector-map!/index (f       : (Fn (:fixnum A T ...) A))
                                  (vec     : (Vector A))
                                  (vectors :^ (Vector T)) ...)
  => :void)
```

Similar to `vector-map/index`, but
rather than mapping the new elements into a new vector,
the new mapped elements are destructively inserted into the first `vector`.
Again, the dynamic order of application of `f` is unspecified,
so it is dangerous for `f` to manipulate the first `vector`.
There must be a least one `vector` argument.

This is `vector-map!` from SRFI 43.

::: tip Examples:
```scheme
> (def v (vector 1 2 3))
> (vector-map!/index + v)
> v
#(1 3 5)
```
:::

#### vector-map/index

```scheme def
(def {R A T ...} (vector-map/index (f       : (Fn (:fixnum A T ...) R))
                                   (vec     : (Vector A))
                                   (vectors :^ (Vector T)) ...)
  => (:- (Vector R)))
```

Constructs a new vector of the shortest length of the `vector` arguments.
Each element at index `i` of the new-vector is mapped
from the old `vector`s by `(f i (vector-ref vec i) ...)`.
The dynamic order of application of `f` is unspecified.
There must be a least one `vector` argument.

This is `vector-map` from SRFI 43.

::: tip Examples:
```scheme
> (vector-map/index (lambda (i x) (* i x)) #(10 20 30))
#(0 20 60)
> (vector-map/index list #(a b c) #(1 2))
#((0 a 1) (1 b 2))
```
:::
