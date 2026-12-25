# Characters and Strings

<!-- Made by doc/gambit-doc.ss. Don't edit it: edit the text in src/gerbil/runtime/gambit, and run that again. -->

Characters and strings, beyond what standard Scheme has.

These primitives are available in the Gerbil prelude. See the [Gambit reference](../gambit.md) for related topics.

## Characters

### char? char->integer integer->char

```scheme def
(char? obj)
(char->integer char)
(integer->char n)
```

`char?` tells whether *obj* is a character. The other two convert between a character and its Unicode code point.

```scheme
> (char->integer #\A)
65
> (integer->char 955)
#\λ
```

### char-alphabetic? char-numeric? char-whitespace? char-upper-case? char-lower-case?

```scheme def
(char-alphabetic? char)
(char-numeric? char)
(char-whitespace? char)
(char-upper-case? char)
(char-lower-case? char)
```

Tests of the kind of a character, by its Unicode properties.

```scheme
> (map char-alphabetic? '(#\a #\1 #\é))
(#t #f #t)
```

### char-upcase char-downcase char-foldcase

```scheme def
(char-upcase char)
(char-downcase char)
(char-foldcase char)
```

These return the character in upper case or in lower case, or folded for a comparison that ignores the case. A
character without another case is returned as it is.

```scheme
> (char-upcase #\a)
#\A
```

### digit-value

```scheme def
(digit-value char)
```

Returns the value of a decimal digit, or `#f` if *char* isn't one.

```scheme
> (digit-value #\7)
7
> (digit-value #\a)
#f
```

## Strings

A string is a sequence of characters, with indices from 0. *start* is inclusive and *end* is exclusive; they default to
the start and the end of the string. Literal strings must not be changed. Strings are compared with
[`string=?`](#extensions-to-string-procedures) and the like. More procedures are in
[Strings](../gerbil/runtime/strings.md).

### string? make-string string

```scheme def
(string? obj)
(make-string k [char])
(string obj ...)
```

`string?` tells whether *obj* is a string. `make-string` returns a new string of *k* characters, all equal to *char* if
it is given. `string` returns a new string of the characters given; it takes other objects too, which it adds as
`display` shows them.

```scheme
> (make-string 3 #\-)
"---"
> (string #\a #\b)
"ab"
```

### string-length string-ref string-set!

```scheme def
(string-length string)
(string-ref string k)
(string-set! string k char)
```

`string-length` returns the number of characters, `string-ref` the character at the index *k*, and `string-set!`
changes that character.

```scheme
> (string-length "Gerbil")
6
> (string-ref "Gerbil" 0)
#\G
```

### string-append substring string-copy

```scheme def
(string-append string ...)
(substring string start end)
(string-copy string [start [end]])
```

These return new strings: the strings one after the other, or a part of a string.

```scheme
> (string-append "foo" "-" "bar")
"foo-bar"
> (substring "Gerbil" 1 3)
"er"
> (string-copy "Gerbil" 3)
"bil"
```

### string-copy! string-fill!

```scheme def
(string-copy! to at from [start [end]])
(string-fill! string char [start [end]])
```

`string-copy!` copies the characters of *from* into *to*, from the index *at*. The two can be the same string.
`string-fill!` sets the characters to *char*.

```scheme
> (let (s (make-string 5 #\.)) (string-copy! s 1 "abc") s)
".abc."
```

### string-upcase string-downcase string-foldcase

```scheme def
(string-upcase string)
(string-downcase string)
(string-foldcase string)
```

These return the string in upper case or in lower case, or folded for a comparison that ignores the case.

```scheme
> (string-upcase "Gerbil")
"GERBIL"
```

### string-map string-for-each

```scheme def
(string-map proc string1 string2 ...)
(string-for-each proc string1 string2 ...)
```

`string-map` returns a string of the characters that *proc* returns for those of the string. `string-for-each` calls
*proc* for each character in order, for its effects. With more strings, *proc* takes a character of each, and they stop
at the end of the shortest one.

```scheme
> (string-map char-upcase "abc")
"ABC"
```

### string->list list->string string->vector vector->string

```scheme def
(string->list string [start [end]])
(list->string list)
(string->vector string [start [end]])
(vector->string vector [start [end]])
```

Conversions between a string and a list or a vector of characters.

```scheme
> (string->list "abc")
(#\a #\b #\c)
> (list->string '(#\a #\b))
"ab"
```

### string->utf8 utf8->string

```scheme def
(string->utf8 string [start [end]])
(utf8->string u8vector [start [end]])
```

Conversions between a string and its UTF-8 encoding in an u8vector.

```scheme
> (string->utf8 "é")
#u8(195 169)
> (utf8->string #u8(97 98))
"ab"
```

## Extensions to character procedures

### char->integer integer->char

```scheme def
(char->integer char)
(integer->char n)
```

The procedure `char->integer` returns the Unicode encoding of
the character *char*.

The procedure `integer->char` returns the character whose
Unicode encoding is the exact integer *n*.

For example:

```scheme
> (char->integer #\!)
33
> (integer->char 65)
#\A
> (integer->char (char->integer #\u1234))
#\ሴ
> (integer->char #xd800)
*** ERROR IN (console)@4.1 -- (Argument 1) Out of range
(integer->char 55296)
```

### char=? char\<? char>? …

```scheme def
(char=? char1 ...)
(char<? char1 ...)
(char>? char1 ...)
(char<=? char1 ...)
(char>=? char1 ...)
(char-ci=? char1 ...)
(char-ci<? char1 ...)
(char-ci>? char1 ...)
(char-ci<=? char1 ...)
(char-ci>=? char1 ...)
```

These procedures take any number of arguments including no argument.
This is useful to test if the elements of a list are sorted in a
particular order.  For example, testing that the list of characters
`lst` is sorted in nondecreasing order can be done with the call
`(apply char<? lst)`.

## Extensions to string procedures

### string=? string\<? string>? …

```scheme def
(string=? string1 ...)
(string<? string1 ...)
(string>? string1 ...)
(string<=? string1 ...)
(string>=? string1 ...)
(string-ci=? string1 ...)
(string-ci<? string1 ...)
(string-ci>? string1 ...)
(string-ci<=? string1 ...)
(string-ci>=? string1 ...)
```

These procedures take any number of arguments including no argument.
This is useful to test if the elements of a list are sorted in a
particular order.  For example, testing that the list of strings
`lst` is sorted in nondecreasing order can be done with the call
`(apply string<? lst)`.

## Parts of strings

### string-set

```scheme def
(string-set string k char)
```

The procedure `string-set` returns a new copy of the string
*string* with the character at index *k* replaced with
*char*.

For example:

```scheme
> (define s1 (string #\a #\b #\c #\d))
> (define s2 (string-set s1 2 #\.))
> s2
"ab.d"
> (eq? s1 s2)
#f
```

### string-swap!

```scheme def
(string-swap! string i j)
```

The procedure `string-swap!` swaps the characters at index *i*
and index *j* of the string *string*.

For example:

```scheme
> (define s1 (string #\a #\b #\c #\d #\e))
> s1
"abcde"
> (string-swap! s1 0 4)
> s1
"ebcda"
```

### string-prefix-length string-prefix-length-ci

```scheme def
(string-prefix-length s1 s2 [start1 [end1 [start2 [end2]]]])
(string-prefix-length-ci s1 s2 [start1 [end1 [start2 [end2]]]])
```

The procedures `string-prefix-length` and
`string-prefix-length-ci` return an exact nonnegative integer
indicating the length of the longest substring of the strings *s1*
and *s2* at the start of those strings that are `string=?`
(for `string-prefix-length`) or `string-ci=?` (for
`string-prefix-length-ci`).  The optional exact nonnegative
integer parameters *start1*, *end1*, *start2*, and
*end2* delimit the sections of the strings *s1* and *s2*
that are considered.  The parameters *start1* and *start2*
default to 0, and the parameters *end1* and *end2* default to
the length of the strings *s1* and *s2* respectively.

For example:

```scheme
> (string-prefix-length "abracadabra" "abrac123")
5
> (string-prefix-length "abracadabra" "abrac123" 7)
4
> (string-prefix-length "abracadabra" "AbRaC123")
0
> (string-prefix-length-ci "abracadabra" "AbRaC123")
5
```

### string-suffix-length string-suffix-length-ci

```scheme def
(string-suffix-length s1 s2 [start1 [end1 [start2 [end2]]]])
(string-suffix-length-ci s1 s2 [start1 [end1 [start2 [end2]]]])
```

The procedures `string-suffix-length` and
`string-suffix-length-ci` return an exact nonnegative integer
indicating the length of the longest substring of the strings *s1*
and *s2* at the end of those strings that are `string=?` (for
`string-suffix-length`) or `string-ci=?` (for
`string-suffix-length-ci`).  The optional exact nonnegative
integer parameters *start1*, *end1*, *start2*, and
*end2* delimit the sections of the strings *s1* and *s2*
that are considered.  The parameters *start1* and *start2*
default to 0, and the parameters *end1* and *end2* default to
the length of the strings *s1* and *s2* respectively.

For example:

```scheme
> (string-suffix-length "abracadabra" "123dabra")
5
> (string-suffix-length "abracadabra" "123dAbRa" 1 4)
1
> (string-suffix-length-ci "abracadabra" "123dAbRa" 1 4)
3
```

### string-prefix? string-prefix-ci?

```scheme def
(string-prefix? s1 s2 [start1 [end1 [start2 [end2]]]])
(string-prefix-ci? s1 s2 [start1 [end1 [start2 [end2]]]])
```

The procedures `string-prefix?` and `string-prefix-ci?`
return a boolean indicating whether the string *s1* is a substring
at the start of string *s2* when compared with `string=?`
(for `string-prefix?`) or `string-ci=?` (for
`string-prefix-ci?`).  The optional exact nonnegative integer
parameters *start1*, *end1*, *start2*, and *end2*
delimit the sections of the strings *s1* and *s2* that are
considered.  The parameters *start1* and *start2* default to
0, and the parameters *end1* and *end2* default to the length
of the strings *s1* and *s2* respectively.

For example:

```scheme
> (string-prefix? "ab" "abracadabra")
#t
> (string-prefix? "ab" "Abracadabra")
#f
> (string-prefix? "ab" "Abracadabra" 0 2 7)
#t
> (string-prefix-ci? "ab" "ABracadabra")
#t
```

### string-suffix? string-suffix-ci?

```scheme def
(string-suffix? s1 s2 [start1 [end1 [start2 [end2]]]])
(string-suffix-ci? s1 s2 [start1 [end1 [start2 [end2]]]])
```

The procedures `string-suffix?` and `string-suffix-ci?`
return a boolean indicating whether the string *s1* is a substring
at the end of string *s2* when compared with `string=?`
(for `string-suffix?`) or `string-ci=?` (for
`string-suffix-ci?`).  The optional exact nonnegative integer
parameters *start1*, *end1*, *start2*, and *end2*
delimit the sections of the strings *s1* and *s2* that are
considered.  The parameters *start1* and *start2* default to
0, and the parameters *end1* and *end2* default to the length
of the strings *s1* and *s2* respectively.

For example:

```scheme
> (string-suffix? "ra" "abracadabra")
#t
> (string-suffix? "ra" "abracadabrA")
#f
> (string-suffix? "ra" "abracadabrA" 0 2 0 4)
#t
> (string-suffix-ci? "ra" "abracadabrA")
#t
```

### string-contains string-contains-ci

```scheme def
(string-contains s1 s2 [start1 [end1 [start2 [end2]]]])
(string-contains-ci s1 s2 [start1 [end1 [start2 [end2]]]])
```

The procedures `string-contains` and `string-contains-ci`
look for the first substring of the string *s1* (in a left to
right traversal) that is equal to the string *s1* according to
`string=?`  (for `string-contains`) or `string-ci=?`
(for `string-contains-ci`).  The result is `#f` when the
string *s2* is not found in *s1*, otherwise the result is an
exact nonnegative integer indicating the index in *s1* where the
first occurrence of *s2* is found.  The optional exact nonnegative
integer parameters *start1*, *end1*, *start2*, and
*end2* delimit the sections of the strings *s1* and *s2*
that are considered.  The parameters *start1* and *start2*
default to 0, and the parameters *end1* and *end2* default to
the length of the strings *s1* and *s2* respectively.

For example:

```scheme
> (string-contains "abracadabra" "ra")
2
> (string-contains "abracadabra" "ra" 3)
9
> (string-contains "abracadabra" "Ra")
#f
> (string-contains-ci "abracadabra" "Ra")
2
```

### string-concatenate

```scheme def
(string-concatenate lst [separator])
```

This procedure returns a newly allocated string which is the
concatenation of all the strings in the list *lst*. If the
optional string *separator* argument is specified, it will be
added between all the elements of *lst*.  Without the
*separator* argument the result is the same as `(apply string-append lst)`.

For example:

```scheme
> (define s "abc")
> (string-concatenate (list s s s))
"abcabcabc"
> (string-concatenate (list s s s) ",")
"abc,abc,abc"
```

### substring-fill!

```scheme def
(substring-fill! string start end fill)
```

This procedure is like `string-fill!`, but fills a selected part
of the given string. It sets the elements of the string *string*,
beginning with index *start* (inclusive) and ending with index
*end* (exclusive) to *fill*.  The value returned is
unspecified.

For example:

```scheme
> (define s (string #\a #\b #\c #\d #\e #\f))
> (substring-fill! s 3 5 #\x)
> s
"abcxxf"
```

### substring-move!

```scheme def
(substring-move! src-string src-start src-end dst-string dst-start)
```

This procedure replaces part of the contents of string
*dst-string* with part of the contents of string
*src-string*. It copies elements from *src-string*, beginning
with index *src-start* (inclusive) and ending with index
*src-end* (exclusive) to *dst-string* beginning with index
*dst-start* (inclusive).  The value returned is unspecified.

For example:

```scheme
> (define s1 "123456")
> (define s2 (string #\a #\b #\c #\d #\e #\f))
> (substring-move! s1 3 5 s2 1)
> s2
"a45def"
```

### string-shrink!

```scheme def
(string-shrink! string k)
```

This procedure shortens the string *string* so that its new size
is *k*.  The value returned is unspecified.

For example:

```scheme
> (define s (string #\a #\b #\c #\d #\e #\f))
> s
"abcdef"
> (string-shrink! s 3)
> s
"abc"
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
