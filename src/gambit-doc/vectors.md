# Vectors

<!-- Made by doc/gambit-doc.ss. Don't edit it: edit the text in src/gerbil/runtime/gambit, and run that again. -->

Vectors of any objects, and homogeneous vectors, which have numbers of one type.

These primitives are available in the Gerbil prelude. See the [Gambit reference](../gambit.md) for related topics.

## Basic operations

A vector is a sequence of objects, with indices from 0. *start* is inclusive and *end* is exclusive; they default to the
start and the end of the vector. Literal vectors must not be changed.

### vector? make-vector vector

```scheme def
(vector? obj)
(make-vector k [fill])
(vector obj ...)
```

`vector?` tells whether *obj* is a vector. `make-vector` returns a new vector of *k* elements, all of them *fill* if it
is given. `vector` returns a new vector of its arguments.

```scheme
> (make-vector 3 'x)
#(x x x)
> (vector 1 "two")
#(1 "two")
```

### vector-length vector-ref vector-set!

```scheme def
(vector-length vector)
(vector-ref vector k)
(vector-set! vector k obj)
```

`vector-length` returns the number of elements, `vector-ref` the element at the index *k*, and `vector-set!` changes
that element.

```scheme
> (vector-ref #(a b c) 1)
b
> (let (v (vector 1 2 3)) (vector-set! v 0 'x) v)
#(x 2 3)
```

### vector-fill!

```scheme def
(vector-fill! vector fill [start [end]])
```

Sets the elements of the vector to *fill*.

```scheme
> (let (v (vector 1 2 3)) (vector-fill! v 0 1) v)
#(1 0 0)
```

### vector-map vector-for-each

```scheme def
(vector-map proc vector1 vector2 ...)
(vector-for-each proc vector1 vector2 ...)
```

`vector-map` returns a vector of what *proc* returns for the elements. `vector-for-each` calls *proc* for each element in
order, for its effects. With more vectors, *proc* takes an element of each, and they stop at the end of the shortest one.

```scheme
> (vector-map + #(1 2) #(10 20))
#(11 22)
```

### vector->list list->vector

```scheme def
(vector->list vector [start [end]])
(list->vector list)
```

Conversions between a vector and a list.

```scheme
> (vector->list #(a b c) 1)
(b c)
> (list->vector '(1 2))
#(1 2)
```

## Vectors of objects

### subvector

```scheme def
(subvector vector start end)
```

This procedure is the vector analog of the `substring`
procedure.  It returns a newly allocated vector formed from the
elements of the vector *vector* beginning with index *start*
(inclusive) and ending with index *end* (exclusive).

For example:

```scheme
> (subvector '#(a b c d e f) 3 5)
#(d e)
```

### vector-copy

```scheme def
(vector-copy vector [start [end]])
```

This procedure is like the procedure `subvector` except the
parameter *start* defaults to 0 and the parameter *end*
defaults to the length of the vector *vector*.  Note that the
elements are not recursively copied.

For example:

```scheme
> (define v1 '#(a b c d e f))
> (define v2 (vector-copy v1))
> v2
#(a b c d e f)
> (eq? v1 v2)
#f
> (vector-copy v1 3)
#(d e f)
> (vector-copy v1 3 5)
#(d e)
```

### vector-copy!

```scheme def
(vector-copy! dest-vector dest-start vector [start [end]])
```

This procedure mutates the vector *dest-vector*.  It copies the
elements of the vector *vector* beginning with index *start*
(inclusive) and ending with index *end* (exclusive) to the vector
*dest-vector* at index *dest-start*.  The parameters
*start* and *end* default respectively to 0 and the length of
the vector *vector*.  It is an error to copy more elements than
will fit in the tail of the vector *dest-vector* starting at index
*dest-start*.  Note that the elements are not recursively copied.

For example:

```scheme
> (define v1 (vector 10 11 12 13 14 15))
> (define v2 (vector 20 21 22 23))
> (vector-copy! v1 1 v2)
> v1
#(10 20 21 22 23 15)
> (vector-copy! v1 1 v2 3)
> v1
#(10 23 21 22 23 15)
> (vector-copy! v1 1 v2 1 3)
> v1
#(10 21 22 22 23 15)
```

### vector-append

```scheme def
(vector-append vector ...)
```

This procedure is the vector analog of the `string-append`
procedure.  It returns a newly allocated vector whose elements
form the concatenation of the given vectors.

For example:

```scheme
> (define v '#(1 2 3))
> (vector-append v v v)
#(1 2 3 1 2 3 1 2 3)
```

### vector-concatenate

```scheme def
(vector-concatenate lst [separator])
```

This procedure returns a newly allocated vector whose elements form
the concatenation of all the vectors in the list *lst*. If the
optional vector *separator* argument is specified, it will be
added between all the elements of *lst*.  Without the
*separator* argument the result is the same as `(apply vector-append lst)`.

For example:

```scheme
> (define v '#(1 2 3))
> (vector-concatenate (list v v v))
#(1 2 3 1 2 3 1 2 3)
> (vector-concatenate (list v v v) '#(88 99))
#(1 2 3 88 99 1 2 3 88 99 1 2 3)
```

### subvector-fill!

```scheme def
(subvector-fill! vector start end fill)
```

This procedure is like `vector-fill!`, but fills a selected part
of the given vector. It sets the elements of the vector *vector*,
beginning with index *start* (inclusive) and ending with index
*end* (exclusive) to *fill*.  The value returned is
unspecified.

For example:

```scheme
> (define v (vector 'a 'b 'c 'd 'e 'f))
> (subvector-fill! v 3 5 'x)
> v
#(a b c x x f)
```

### subvector-move!

```scheme def
(subvector-move! src-vector src-start src-end dst-vector dst-start)
```

This procedure replaces part of the contents of vector
*dst-vector* with part of the contents of vector
*src-vector*. It copies elements from *src-vector*, beginning
with index *src-start* (inclusive) and ending with index
*src-end* (exclusive) to *dst-vector* beginning with index
*dst-start* (inclusive).  The value returned is unspecified.

For example:

```scheme
> (define v1 '#(1 2 3 4 5 6))
> (define v2 (vector 'a 'b 'c 'd 'e 'f))
> (subvector-move! v1 3 5 v2 1)
> v2
#(a 4 5 d e f)
```

### vector-shrink!

```scheme def
(vector-shrink! vector k)
```

This procedure shortens the vector *vector* so that its new size
is *k*.  The value returned is unspecified.

For example:

```scheme
> (define v (vector 'a 'b 'c 'd 'e 'f))
> v
#(a b c d e f)
> (vector-shrink! v 3)
> v
#(a b c)
```

### vector-cas!

```scheme def
(vector-cas! vector k new-value old-value)
```

The procedure `vector-cas!` performs an atomic compare-and-swap
operation on the element of vector *vector* at index *k*.  If
the element's value is `eq?` to *old-value* then the element
is changed to *new-value*, otherwise the value does not change.
Regardless what happened, the element's value prior to any change is
returned.  It is thus possible to detect a change by an explicit
`eq?`  test of the result.

For example:

```scheme
> (define v (vector 'a))
> (eq? 'foo (vector-cas! v 0 'b 'foo))
#f
> v
#(a)
> (eq? 'a (vector-cas! v 0 'b 'a))
#t
> v
#(b)
```

### vector-inc!

```scheme def
(vector-inc! vector k [step])
```

The procedure `vector-inc!` performs an atomic incrementation
on the element of vector *vector* at index *k*, which must be a
fixnum.  The parameter *step* defaults to 1 and it is the fixnum value
that is added (with wraparound) to the element.  The procedure returns
the value of the element prior to the incrementation.

For example:

```scheme
> (define v (vector 100))
> (vector-inc! v 0)
100
> (vector-inc! v 0)
101
> (vector-inc! v 0 5)
102
> v
#(107)
```

### vector-set

```scheme def
(vector-set vector k obj)
```

The procedure `vector-set` returns a new copy of the vector
*vector* with the element at index *k* replaced with
*obj*.

For example:

```scheme
> (define v1 (vector 10 11 12 13))
> (define v2 (vector-set v1 2 99))
> v2
#(10 11 99 13)
> (eq? v1 v2)
#f
```

### vector-swap!

```scheme def
(vector-swap! vector i j)
```

The procedure `vector-swap!` swaps the elements at index *i*
and index *j* of the vector *vector*.

For example:

```scheme
> (define v1 (vector 0 1 2 3 4))
> v1
#(0 1 2 3 4)
> (vector-swap! v1 0 4)
> v1
#(4 1 2 3 0)
```

### vector-any

```scheme def
(vector-any pred vec1 vec2  ...)
```

The procedure `vector-any` returns the first non-false value that
the predicate *pred* returns when applied to the elements of the vectors
*vec1* *vec2* … in order, beginning with index 0 and
stopping at the length of the shortest
vector argument. It returns `#f` if there is no such non-false value.

For example:

```scheme
> (vector-any = '#(1 2) '#(0 2 4))
#t
> (vector-any number? '#())
#f
> (vector-any (lambda (a b) (and a b)) '#(#f 1 #f 2) '#(1 #f 2 3 5))
3
```

### vector-every

```scheme def
(vector-every pred vec1 vec2  ...)
```

The procedure `vector-every` applies
the predicate *pred* to the elements of the vectors
*vec1* *vec2* … in order, beginning with index 0 and
stopping at the length of the shortest
vector argument. If the result of *pred* is ever `#f`, that is
returned; if the smallest vector is empty, then `#t` is returned;
otherwise, the last value of *pred* is returned.

For example:

```scheme
> (vector-every = '#(1 0) '#(1. 0. 4))
#t
> (vector-every char? '#())
#t
> (vector-every (lambda (a b) (or a b)) '#(#f 1 #f 2) '#(1 #f 2 3 5))
2
> (vector-every = '#(1 2) '#(1. 0. 4))
#f
```

### vector-fold

```scheme def
(vector-fold kons knil vec1 vec2  ...)
```

The procedure *kons* is iterated over each value in all of the vectors,
stopping at the end of the shortest; *kons* is applied as
`(kons state (vector-ref vec1 i) (vector-ref vec2 i) …)`,
where `state` is the current state value—the current state value
begins with *knil*, and becomes whatever *kons* returned on the
previous iteration—and `i` is the current index.
The iteration is strictly increasing in the index `i`, starting at 0.

For example:

```scheme
> (vector-fold (lambda (len str) (max (string-length str) len)) 0 '#("a b c" "ab" "" "cde"))
5
> (vector-fold xcons '() '#(a b c d))
(d c b a)
> (vector-fold (lambda (counter n) (if (even? n) (+ counter 1) counter)) 0 '#(0 1 2 3 4))
3
```

### vector-fold-right

```scheme def
(vector-fold-right kons knil vec1 vec2  ...)
```

Similar to `vector-fold`, but strictly decreasing in the index.

For example:

```scheme
> (vector-fold-right xcons '() '#(a b c d))
(a b c d)
```

### vector-cumulate

```scheme def
(vector-cumulate proc knil vec)
```

Returns a newly allocated vector *new* with the same length as *vec*.
The *i*th element of *new* is set to the result of invoking
*proc* on the *i*-1'st element of *new* and the *i*th
element of *vec*, except that on the first call of *proc* the
first argument is *knil*.  The vector *new* is returned.

For example:

```scheme
>  (vector-cumulate + 0 '#(3 1 4 1 5 9 2 5 6))
#(3 4 8 9 14 23 25 30 36)
```

### vector-unfold

```scheme def
(vector-unfold proc len initial-seed  ...)
```

Returns a new vector of length *len*. `vector-unfold` iterates
across each index *k* between `0` and *len*, applying
*proc* at each iteration to the current index and current seeds,
in that order, to receive *n + 1* values: first, the element
to put in the *k*th slot of the new vector and *n* new seeds
for the next iteration. It is an error for the number of seeds
to vary between iterations.

For example:

```scheme
> (vector-unfold values 0)
#()
>  (vector-unfold (lambda (k i j) (values j j (+ i j))) 10 1 1)
#(1 2 3 5 8 13 21 34 55 89)
>  (vector-unfold values 10)
#(0 1 2 3 4 5 6 7 8 9)
>  (define v '#(0 2 4 6 8))
>  (vector-unfold (lambda (i) (vector-ref v i)) 3)
#(0 2 4)
```

### vector-unfold-right

```scheme def
(vector-unfold-right proc len initial-seed  ...)
```

Like `vector-unfold`, but it uses *proc* to generate elements
from right to left, rather than left to right.  The first index used is
*len*-1.

For example:

```scheme
> (vector-unfold-right (lambda (i x) (values (cons i x) (+ x 1))) 5 0)
#((0 . 4) (1 . 3) (2 . 2) (3 . 1) (4 . 0))
> (define vec '#(0 1 2 3 4))
> (vector-unfold-right (lambda (i x) (values (vector-ref vec x) (+ x 1))) (vector-length vec) 0)
#(4 3 2 1 0)
```

## Homogeneous numeric vectors

Homogeneous vectors are vectors containing raw numbers of the same
type (signed or unsigned exact integers or inexact reals).  There are
10 types of homogeneous vectors:
`s8vector` (vector of exact integers in the range -2^7 to 2^7-1),
`u8vector` (vector of exact integers in the range 0 to 2^8-1),
`s16vector` (vector of exact integers in the range -2^15 to 2^15-1),
`u16vector` (vector of exact integers in the range 0 to 2^16-1),
`s32vector` (vector of exact integers in the range -2^31 to 2^31-1),
`u32vector` (vector of exact integers in the range 0 to 2^32-1),
`s64vector` (vector of exact integers in the range -2^63 to 2^63-1),
`u64vector` (vector of exact integers in the range 0 to 2^64-1),
`f32vector` (vector of 32 bit floating point numbers),
and `f64vector` (vector of 64 bit floating point numbers).

The lexical syntax of homogeneous vectors is specified in
[Homogeneous vector syntax](syntax.md#homogeneous-vector-syntax).

The procedures available for homogeneous vectors, listed below, are
the analog of the normal vector/string procedures for each of the
homogeneous vector types.

### s8vector? make-s8vector s8vector …

```scheme def
(s8vector? obj)
(make-s8vector k [fill])
(s8vector exact-int8 ...)
(s8vector-length s8vector)
(s8vector-ref s8vector k)
(s8vector-set s8vector k exact-int8)
(s8vector-set! s8vector k exact-int8)
(s8vector-swap! s8vector i j)
(s8vector->list s8vector)
(list->s8vector list-of-exact-int8)
(s8vector-fill! s8vector fill [start [end]])
(subs8vector-fill! vector start end fill)
(s8vector-concatenate lst [separator])
(s8vector-copy s8vector [start [end]])
(s8vector-copy! dest-s8vector dest-start s8vector [start [end]])
(s8vector-append s8vector ...)
(subs8vector s8vector start end)
(subs8vector-move! src-s8vector src-start src-end dst-s8vector dst-start)
(s8vector-shrink! s8vector k)
```

Each element is a signed 8-bit integer from -128 through 127. `make-s8vector`
allocates by length and `s8vector` takes the elements directly. `s8vector-set`
returns an updated copy and `s8vector-set!` changes the original.

### u8vector? make-u8vector u8vector …

```scheme def
(u8vector? obj)
(make-u8vector k [fill])
(u8vector exact-int8 ...)
(u8vector-length u8vector)
(u8vector-ref u8vector k)
(u8vector-set u8vector k exact-int8)
(u8vector-set! u8vector k exact-int8)
(u8vector-swap! u8vector i j)
(u8vector->list u8vector)
(list->u8vector list-of-exact-int8)
(u8vector-fill! u8vector fill [start [end]])
(subu8vector-fill! vector start end fill)
(u8vector-concatenate lst [separator])
(u8vector-copy u8vector [start [end]])
(u8vector-copy! dest-u8vector dest-start u8vector [start [end]])
(u8vector-append u8vector ...)
(subu8vector u8vector start end)
(subu8vector-move! src-u8vector src-start src-end dst-u8vector dst-start)
(u8vector-shrink! u8vector k)
```

Each element is a unsigned 8-bit integer from 0 through 255. `make-u8vector`
allocates by length and `u8vector` takes the elements directly. `u8vector-set`
returns an updated copy and `u8vector-set!` changes the original.

### s16vector? make-s16vector s16vector …

```scheme def
(s16vector? obj)
(make-s16vector k [fill])
(s16vector exact-int16 ...)
(s16vector-length s16vector)
(s16vector-ref s16vector k)
(s16vector-set s16vector k exact-int16)
(s16vector-set! s16vector k exact-int16)
(s16vector-swap! s16vector i j)
(s16vector->list s16vector)
(list->s16vector list-of-exact-int16)
(s16vector-fill! s16vector fill [start [end]])
(subs16vector-fill! vector start end fill)
(s16vector-concatenate lst [separator])
(s16vector-copy s16vector [start [end]])
(s16vector-copy! dest-s16vector dest-start s16vector [start [end]])
(s16vector-append s16vector ...)
(subs16vector s16vector start end)
(subs16vector-move! src-s16vector src-start src-end dst-s16vector dst-start)
(s16vector-shrink! s16vector k)
```

Each element is a signed 16-bit integer from -32768 through 32767.
`make-s16vector` allocates by length and `s16vector` takes the elements directly.
`s16vector-set` returns an updated copy and `s16vector-set!` changes the original.

### u16vector? make-u16vector u16vector …

```scheme def
(u16vector? obj)
(make-u16vector k [fill])
(u16vector exact-int16 ...)
(u16vector-length u16vector)
(u16vector-ref u16vector k)
(u16vector-set u16vector k exact-int16)
(u16vector-set! u16vector k exact-int16)
(u16vector-swap! u16vector i j)
(u16vector->list u16vector)
(list->u16vector list-of-exact-int16)
(u16vector-fill! u16vector fill [start [end]])
(subu16vector-fill! vector start end fill)
(u16vector-concatenate lst [separator])
(u16vector-copy u16vector [start [end]])
(u16vector-copy! dest-u16vector dest-start u16vector [start [end]])
(u16vector-append u16vector ...)
(subu16vector u16vector start end)
(subu16vector-move! src-u16vector src-start src-end dst-u16vector dst-start)
(u16vector-shrink! u16vector k)
```

Each element is a unsigned 16-bit integer from 0 through 65535. `make-u16vector`
allocates by length and `u16vector` takes the elements directly. `u16vector-set`
returns an updated copy and `u16vector-set!` changes the original.

### s32vector? make-s32vector s32vector …

```scheme def
(s32vector? obj)
(make-s32vector k [fill])
(s32vector exact-int32 ...)
(s32vector-length s32vector)
(s32vector-ref s32vector k)
(s32vector-set s32vector k exact-int32)
(s32vector-set! s32vector k exact-int32)
(s32vector-swap! s32vector i j)
(s32vector->list s32vector)
(list->s32vector list-of-exact-int32)
(s32vector-fill! s32vector fill [start [end]])
(subs32vector-fill! vector start end fill)
(s32vector-concatenate lst [separator])
(s32vector-copy s32vector [start [end]])
(s32vector-copy! dest-s32vector dest-start s32vector [start [end]])
(s32vector-append s32vector ...)
(subs32vector s32vector start end)
(subs32vector-move! src-s32vector src-start src-end dst-s32vector dst-start)
(s32vector-shrink! s32vector k)
```

Each element is a signed 32-bit integer from -2147483648 through 2147483647.
`make-s32vector` allocates by length and `s32vector` takes the elements directly.
`s32vector-set` returns an updated copy and `s32vector-set!` changes the original.

### u32vector? make-u32vector u32vector …

```scheme def
(u32vector? obj)
(make-u32vector k [fill])
(u32vector exact-int32 ...)
(u32vector-length u32vector)
(u32vector-ref u32vector k)
(u32vector-set u32vector k exact-int32)
(u32vector-set! u32vector k exact-int32)
(u32vector-swap! u32vector i j)
(u32vector->list u32vector)
(list->u32vector list-of-exact-int32)
(u32vector-fill! u32vector fill [start [end]])
(subu32vector-fill! vector start end fill)
(u32vector-concatenate lst [separator])
(u32vector-copy u32vector [start [end]])
(u32vector-copy! dest-u32vector dest-start u32vector [start [end]])
(u32vector-append u32vector ...)
(subu32vector u32vector start end)
(subu32vector-move! src-u32vector src-start src-end dst-u32vector dst-start)
(u32vector-shrink! u32vector k)
```

Each element is a unsigned 32-bit integer from 0 through 4294967295.
`make-u32vector` allocates by length and `u32vector` takes the elements directly.
`u32vector-set` returns an updated copy and `u32vector-set!` changes the original.

### s64vector? make-s64vector s64vector …

```scheme def
(s64vector? obj)
(make-s64vector k [fill])
(s64vector exact-int64 ...)
(s64vector-length s64vector)
(s64vector-ref s64vector k)
(s64vector-set s64vector k exact-int64)
(s64vector-set! s64vector k exact-int64)
(s64vector-swap! s64vector i j)
(s64vector->list s64vector)
(list->s64vector list-of-exact-int64)
(s64vector-fill! s64vector fill [start [end]])
(subs64vector-fill! vector start end fill)
(s64vector-concatenate lst [separator])
(s64vector-copy s64vector [start [end]])
(s64vector-copy! dest-s64vector dest-start s64vector [start [end]])
(s64vector-append s64vector ...)
(subs64vector s64vector start end)
(subs64vector-move! src-s64vector src-start src-end dst-s64vector dst-start)
(s64vector-shrink! s64vector k)
```

Each element is a signed 64-bit integer from -9223372036854775808 through
9223372036854775807. `make-s64vector` allocates by length and `s64vector` takes
the elements directly. `s64vector-set` returns an updated copy and
`s64vector-set!` changes the original.

### u64vector? make-u64vector u64vector …

```scheme def
(u64vector? obj)
(make-u64vector k [fill])
(u64vector exact-int64 ...)
(u64vector-length u64vector)
(u64vector-ref u64vector k)
(u64vector-set u64vector k exact-int64)
(u64vector-set! u64vector k exact-int64)
(u64vector-swap! u64vector i j)
(u64vector->list u64vector)
(list->u64vector list-of-exact-int64)
(u64vector-fill! u64vector fill [start [end]])
(subu64vector-fill! vector start end fill)
(u64vector-concatenate lst [separator])
(u64vector-copy u64vector [start [end]])
(u64vector-copy! dest-u64vector dest-start u64vector [start [end]])
(u64vector-append u64vector ...)
(subu64vector u64vector start end)
(subu64vector-move! src-u64vector src-start src-end dst-u64vector dst-start)
(u64vector-shrink! u64vector k)
```

Each element is a unsigned 64-bit integer from 0 through 18446744073709551615.
`make-u64vector` allocates by length and `u64vector` takes the elements directly.
`u64vector-set` returns an updated copy and `u64vector-set!` changes the original.

### f32vector? make-f32vector f32vector …

```scheme def
(f32vector? obj)
(make-f32vector k [fill])
(f32vector inexact-real ...)
(f32vector-length f32vector)
(f32vector-ref f32vector k)
(f32vector-set f32vector k inexact-real)
(f32vector-set! f32vector k inexact-real)
(f32vector-swap! f32vector i j)
(f32vector->list f32vector)
(list->f32vector list-of-inexact-real)
(f32vector-fill! f32vector fill [start [end]])
(subf32vector-fill! vector start end fill)
(f32vector-concatenate lst [separator])
(f32vector-copy f32vector [start [end]])
(f32vector-copy! dest-f32vector dest-start f32vector [start [end]])
(f32vector-append f32vector ...)
(subf32vector f32vector start end)
(subf32vector-move! src-f32vector src-start src-end dst-f32vector dst-start)
(f32vector-shrink! f32vector k)
```

Each element occupies 32 bits in floating-point representation. `make-f32vector`
allocates by length and `f32vector` takes the elements directly. `f32vector-set`
returns an updated copy and `f32vector-set!` changes the original.

### f64vector? make-f64vector f64vector …

```scheme def
(f64vector? obj)
(make-f64vector k [fill])
(f64vector inexact-real ...)
(f64vector-length f64vector)
(f64vector-ref f64vector k)
(f64vector-set f64vector k inexact-real)
(f64vector-set! f64vector k inexact-real)
(f64vector-swap! f64vector i j)
(f64vector->list f64vector)
(list->f64vector list-of-inexact-real)
(f64vector-fill! f64vector fill [start [end]])
(subf64vector-fill! vector start end fill)
(f64vector-concatenate lst [separator])
(f64vector-copy f64vector [start [end]])
(f64vector-copy! dest-f64vector dest-start f64vector [start [end]])
(f64vector-append f64vector ...)
(subf64vector f64vector start end)
(subf64vector-move! src-f64vector src-start src-end dst-f64vector dst-start)
(f64vector-shrink! f64vector k)
```

Each element occupies 64 bits in floating-point representation. `make-f64vector`
allocates by length and `f64vector` takes the elements directly. `f64vector-set`
returns an updated copy and `f64vector-set!` changes the original.

For example:

```scheme
> (define v (u8vector 10 255 13))
> (u8vector-set! v 2 99)
> v
#u8(10 255 99)
> (u8vector-ref v 1)
255
> (u8vector->list v)
(10 255 99)
> (u8vector-shrink! v 2)
> v
#u8(10 255)
```

### object->u8vector u8vector->object

```scheme def
(object->u8vector obj [encoder])
(u8vector->object u8vector [decoder])
```

The procedure `object->u8vector` returns a u8vector that contains
the sequence of bytes that encodes the object *obj*.  The
procedure `u8vector->object` decodes the sequence of bytes
contained in the u8vector *u8vector*, which was produced by the
procedure `object->u8vector`, and reconstructs an object
structurally equal to the original object.  In other words the
procedures `object->u8vector` and `u8vector->object`
respectively perform serialization and deserialization of Scheme
objects.  Note that some objects are non-serializable (e.g. threads,
wills, some types of ports, and any object containing a
non-serializable object).

The optional *encoder* and *decoder* parameters are single
parameter procedures which default to the identity function.  The
*encoder* procedure is called during serialization.  As the
serializer walks through *obj*, it calls the *encoder*
procedure on each sub-object *X* that is encountered.  The
*encoder* transforms the object *X* into an object *Y*
that will be serialized instead of *X*.  Similarly the
*decoder* procedure is called during deserialization.  When an
object *Y* is encountered, the *decoder* procedure is called
to transform it into the object *X* that is the result of
deserialization.

The *encoder* and *decoder* procedures are useful to customize
the serialized representation of objects.  In particular, it can be
used to define the semantics of serializing objects, such as threads
and ports, that would otherwise not be serializable.  The
*decoder* procedure is typically the inverse of the *encoder*
procedure, i.e. `(decoder (encoder X))` =
`X`.

For example:

```scheme nocheck
> (define (make-adder x) (lambda (y) (+ x y)))
> (define f (make-adder 10))
> (define a (object->u8vector f))
> (define b (u8vector->object a))
> (u8vector-length a)
4406
> (f 5)
15
> (b 5)
15
> (pp b)
(lambda (#0=#:y74) (+ #:x72 #0#))
```

## Bytevectors

A bytevector is what R7RS calls an u8vector: these procedures are the same as those named `u8vector`, and work on the same
objects.

### bytevector? make-bytevector bytevector

```scheme def
(bytevector? obj)
(make-bytevector k [byte])
(bytevector byte ...)
```

`bytevector?` tells whether *obj* is an u8vector. `make-bytevector` returns a new one of *k* bytes, all equal to *byte* if
it is given. `bytevector` returns one of its arguments, which are integers from 0 to 255.

```scheme
> (bytevector 1 2 255)
#u8(1 2 255)
> (bytevector? (u8vector 1))
#t
```

### bytevector-length bytevector-u8-ref bytevector-u8-set!

```scheme def
(bytevector-length bytevector)
(bytevector-u8-ref bytevector k)
(bytevector-u8-set! bytevector k byte)
```

The number of bytes, and access to the byte at the index *k*.

```scheme
> (bytevector-u8-ref #u8(10 20) 1)
20
```

### bytevector-append bytevector-copy bytevector-copy!

```scheme def
(bytevector-append bytevector ...)
(bytevector-copy bytevector [start [end]])
(bytevector-copy! to at from [start [end]])
```

`bytevector-append` and `bytevector-copy` return new bytevectors: all of the bytes one after the other, or a part of
them. `bytevector-copy!` copies the bytes of *from* into *to*, from the index *at*.

```scheme
> (bytevector-append #u8(1) #u8(2 3))
#u8(1 2 3)
> (bytevector-copy #u8(1 2 3) 1)
#u8(2 3)
```

---

This page is made from the manual of [Gambit](https://gambitscheme.org), adapted for Gerbil with additions by the
Gerbil contributors.
Copyright © 1994-2026 Marc Feeley.

Permission is granted to make and distribute verbatim copies of this manual provided the copyright notice and this
permission notice are preserved on all copies.

Permission is granted to copy and distribute modified versions of this manual under the conditions for verbatim
copying, provided that the entire resulting derived work is distributed under the terms of a permission notice
identical to this one.

Permission is granted to copy and distribute translations of this manual into another language, under the above
conditions for modified versions, except that this permission notice may be stated in a translation approved by the
copyright holder.
