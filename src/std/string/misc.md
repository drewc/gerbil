# String utilities

## Overview

Split text at a prefix or line ending, trim unwanted characters and
substitute characters or substrings. The line-ending helpers distinguish
LF, CR and CRLF.

When reading lines from several platforms, decide whether to retain the
terminator before trimming whitespace. A blank line and a line containing
spaces may have different meanings in a text format.

```scheme
(import :std/string/misc)
```

### SRFI-13 compatibility

The range operations below follow [SRFI 13](https://srfi.schemers.org/srfi-13/srfi-13.html).
A `CharCriterion` is a character or a predicate on characters. The range
includes `start` and excludes `end`. A `/shared` result may be one of the
input strings, so copy it before making independent edits.

::: tip Examples:
```scheme
> (string-index-right "a/b/c" #\/)
3
> (string-compare "abc" "abd" (cut list 'less <>) (cut list 'same <>) (cut list 'more <>))
(less 2)
> (if (string= "xabcx" "abc" 1 4) 'same 'different)
same
> (string-prefix-length "abcd" "abxy")
2
> (string-reverse "hello")
"olleh"
> (string-every char-alphabetic? "abc")
#t
> (string-concatenate-reverse ["c" "b" "a"] "!")
"abc!"
> (string-fold cons [] "abc")
(#\c #\b #\a)
> (string-filter char-alphabetic? "a1b2c3")
"abc"
> (string-delete #\- "2019-05-01")
"20190501"
```
:::

## Migration notes

In v0.19 this moved from `:std/misc/string`; `str` and `str-format` are gone
(use `:std/format`).

## Exports

| Binding | Purpose |
| --- | --- |
| [`+cr+`](#cr-crlf-lf), [`+crlf+`](#cr-crlf-lf), [`+lf+`](#cr-crlf-lf) | Select a line ending. |
| [`as-string<?`](#as-string) | Order values by their printed strings. |
| [`random-string`](#random-string) | Generate a random string. |
| [`random-word-char`](#random-word-char) | Generate one word character. |
| [`string-any`](#string-any) | Find the first true result. |
| [`string-append/shared`](#string-appendshared) | Join string arguments. |
| [`string-ci<`](#string-ci-comparisons), [`string-ci<=`](#string-ci-comparisons), [`string-ci<>`](#string-ci-comparisons), [`string-ci=`](#string-ci-comparisons), [`string-ci>`](#string-ci-comparisons), [`string-ci>=`](#string-ci-comparisons) | Compare ranges ignoring case. |
| [`string-compare`](#string-compare), [`string-compare-ci`](#string-compare) | Dispatch on the order of two ranges. |
| [`string-concatenate`](#string-concatenate), [`string-concatenate/shared`](#string-concatenate) | Join a list of strings. |
| [`string-concatenate-reverse`](#string-concatenate-reverse), [`string-concatenate-reverse/shared`](#string-concatenate-reverse) | Join pieces accumulated in reverse order. |
| [`string-delete`](#string-delete) | Remove matching characters. |
| [`string-drop`](#string-drop-string-drop-right), [`string-drop-right`](#string-drop-string-drop-right) | Drop characters from either end. |
| [`string-every`](#string-every) | Test all characters in a range. |
| [`string-filter`](#string-filter) | Keep matching characters. |
| [`string-fold`](#string-fold) | Accumulate a result from left to right. |
| [`string-index-right`](#string-index-right) | Find the last matching character. |
| [`string-null?`](#string-null) | Test for an empty string. |
| [`string-prefix-length`](#string-prefix-length), [`string-prefix-length-ci`](#string-prefix-length) | Measure a common prefix. |
| [`string-reverse`](#string-reverse), [`string-reverse!`](#string-reverse) | Reverse a range. |
| [`string-split-eol`](#string-split-eol) | Split off a line ending. |
| [`string-split-prefix`](#string-split-prefix) | Split off a prefix. |
| [`string-split-suffix`](#string-split-suffix) | Split off a suffix. |
| [`string-subst`](#string-subst) | Substitute text. |
| [`string-substitute-char`](#string-substitute-char) | Replace a character. |
| [`string-substitute-char-if`](#string-substitute-char-if) | Replace matching characters. |
| [`string-suffix-length`](#string-suffix-length), [`string-suffix-length-ci`](#string-suffix-length) | Measure a common suffix. |
| [`string-trim`](#string-trim) | Trim both ends. |
| [`string-trim-eol`](#string-trim-eol) | Trim a line ending. |
| [`string-trim-prefix`](#string-trim-prefix) | Trim the beginning. |
| [`string-trim-suffix`](#string-trim-suffix) | Trim the end. |
| [`string-whitespace?`](#string-whitespace) | Test for whitespace. |
| [`string<`](#string-comparisons), [`string<=`](#string-comparisons), [`string<>`](#string-comparisons), [`string=`](#string-comparisons), [`string>`](#string-comparisons), [`string>=`](#string-comparisons) | Compare ranges with case significant. |
| [`substring/shared`](#substringshared) | Select a range. |

## Reference

### Constants

#### +cr+, +crlf+, +lf+

```scheme def
(define +cr+   "\r")
(define +lf+   "\n")
(define +crlf+ "\r\n")
```

Global line ending convenience definitions.

### Procedures

#### as-string<?

```scheme def
(def (as-string<? x y)
  => :boolean)
```

`as-string<?` takes two values that can be converted to strings via `as-string`
and returns true if once converted the first is `string<?` to the second.

::: tip Examples:
```scheme
> (as-string<? '(foo: 1 bar) #(f #\o "o1" baz))
#t
> (as-string<? 'foo "foo")
#f
```
:::

#### random-string

```scheme def
(def (random-string (len : :fixnum := 10))
  => :string)
```

- `len` — optional, length of the output string

`random-string` returns a string consisting of regex word-boundary
characters (`[a-zA-Z0-9_]`). Throws an error if `len` is not a fixnum.

::: tip Examples:
```scheme nocheck
> (random-string)
"5CfMyYd2Ob"

> (random-string 0)
""
```
:::

#### random-word-char

```scheme def
(def (random-word-char)
  => :char)
```

Returns a random character among `[a-zA-Z0-9_]`.

::: tip Examples:
```scheme nocheck
> (random-word-char)
#\B
```
:::

#### string-any

```scheme def
(def (string-any (criterion : CharCriterion)
                 (s         : :string)
                 (start     :~ (in-range-inclusive? 0 (string-length s)) :- :fixnum := 0)
                 (end       :~ (in-range-inclusive? 0 (string-length s)) :- :fixnum := (string-length s)))
  => :t)
```

Scan the selected characters from left to right and return the first true result
of the criterion, or `#f` when none match.

#### string-append/shared

```scheme def
(def (string-append/shared . strings)
  => :string)
```

Return the concatenation of the arguments in order. With a single nonempty
argument the result can share its storage.

#### string-ci< and related comparisons {#string-ci-comparisons}

```scheme def
(def (string-ci< (s1 : :string) (s2 : :string)
                 (start1 : :fixnum := 0) (end1 : :fixnum := (string-length s1))
                 (start2 : :fixnum := 0) (end2 : :fixnum := (string-length s2))))
(def (string-ci<= (s1 : :string) (s2 : :string)
                  (start1 : :fixnum := 0) (end1 : :fixnum := (string-length s1))
                  (start2 : :fixnum := 0) (end2 : :fixnum := (string-length s2))))
(def (string-ci<> (s1 : :string) (s2 : :string)
                  (start1 : :fixnum := 0) (end1 : :fixnum := (string-length s1))
                  (start2 : :fixnum := 0) (end2 : :fixnum := (string-length s2))))
(def (string-ci= (s1 : :string) (s2 : :string)
                 (start1 : :fixnum := 0) (end1 : :fixnum := (string-length s1))
                 (start2 : :fixnum := 0) (end2 : :fixnum := (string-length s2))))
(def (string-ci> (s1 : :string) (s2 : :string)
                 (start1 : :fixnum := 0) (end1 : :fixnum := (string-length s1))
                 (start2 : :fixnum := 0) (end2 : :fixnum := (string-length s2))))
(def (string-ci>= (s1 : :string) (s2 : :string)
                  (start1 : :fixnum := 0) (end1 : :fixnum := (string-length s1))
                  (start2 : :fixnum := 0) (end2 : :fixnum := (string-length s2))))
```

Test the indicated relation on the two ranges, ignoring case. Use the result
as a truth value. Use `string-compare-ci` to obtain the exact mismatch index.

#### string-compare

```scheme def
(def {L E G} (string-compare (s1     : :string)
                             (s2     : :string)
                             (proc<  : (Fn (:fixnum) L))
                             (proc=  : (Fn (:fixnum) E))
                             (proc>  : (Fn (:fixnum) G))
                             (start1 : :fixnum := 0)
                             (end1   : :fixnum := (string-length s1))
                             (start2 : :fixnum := 0)
                             (end2   : :fixnum := (string-length s2)))
  => (:- (U L E G)))
(def {L E G} (string-compare-ci (s1     : :string)
                                (s2     : :string)
                                (proc<  : (Fn (:fixnum) L))
                                (proc=  : (Fn (:fixnum) E))
                                (proc>  : (Fn (:fixnum) G))
                                (start1 : :fixnum := 0)
                                (end1   : :fixnum := (string-length s1))
                                (start2 : :fixnum := 0)
                                (end2   : :fixnum := (string-length s2)))
  => (:- (U L E G)))
```

Call `proc<`, `proc=` or `proc>` according to the order of the ranges and
return its result. The selected procedure receives the mismatch index in
`s1`, or `end1` on equality. The `-ci` variant ignores case.

#### string-concatenate

```scheme def
(def (string-concatenate (strings : (List :string)))
  => :string)
(def (string-concatenate/shared (strings : (List :string)))
  => :string)
```

Join the strings in list order. The `/shared` variant may reuse a nonempty
input when all the other strings are empty.

#### string-concatenate-reverse

```scheme def
(def (string-concatenate-reverse (string-list : (List :string))
                                 (final       : :string := "")
                                 (end         : :fixnum := (string-length final)))
  => :string)
(def (string-concatenate-reverse/shared (string-list : (List :string))
                                        (final       : :string := "")
                                        (end         : :fixnum := (string-length final)))
  => (:- :string))
```

Concatenate the list in reverse order, then append the first `end` characters
of `final`. The characters within each piece keep their original order.

#### string-delete

```scheme def
(def (string-delete (criterion : CharCriterion)
                    (s         : :string)
                    (start     : :fixnum := 0)
                    (end       : :fixnum := (string-length s)))
  => :string)
```

Return the selected range with each character matching `criterion` removed.

#### string-drop, string-drop-right

```scheme def
(def (string-drop (s : :string) (count : :fixnum))
  => :string)
(def (string-drop-right (s : :string) (count : :fixnum))
  => :string)
```

- `count` — fixnum, number of characters to drop

Returns *str* without its first (respectively last) *n* characters.

::: tip Examples:
```scheme
> (string-drop "hello" 2)
"llo"
> (string-drop-right "hello" 2)
"hel"
```
:::

#### string-every

```scheme def
(def (string-every (criterion : CharCriterion)
                   (s         : :string)
                   (start     :~ (in-range-inclusive? 0 (string-length s)) :- :fixnum := 0)
                   (end       :~ (in-range-inclusive? 0 (string-length s)) :- :fixnum := (string-length s)))
  => :boolean)
```

Return `#f` at the first failure. An empty range satisfies every criterion.

#### string-filter

```scheme def
(def (string-filter (criterion : CharCriterion)
                    (s         : :string)
                    (start     : :fixnum := 0)
                    (end       : :fixnum := (string-length s)))
  => :string)
```

Return the characters matching `criterion` in their original order.

#### string-fold

```scheme def
(def {R I} (string-fold (kons  : (Fn (:char (U I R)) R))
                        (knil  : I)
                        (s     : :string)
                        (start : :fixnum := 0)
                        (end   : :fixnum := (string-length s)))
  => (:- (U I R)))
```

Start with `knil`. For each character, call `kons` with that character and
the previous result. Return `knil` for an empty range.

#### string-index-right

```scheme def
(def (string-index-right (str       : :string)
                         (criterion : CharCriterion)
                         (start     : :fixnum := 0)
                         (end       :? :fixnum := #f))
  => (Maybe :fixnum))
```

Search from the right and return the index in `str` or `#f` if no character
matches. An `end` of `#f` selects the end of the string.

#### string-null?

```scheme def
(def (string-null? (s : :string))
  => :boolean)
```

Return `#t` when `s` has length zero.

#### string-prefix-length

```scheme def
(def (string-prefix-length (s1     : :string)
                           (s2     : :string)
                           (start1 : :fixnum := 0)
                           (end1   : :fixnum := (string-length s1))
                           (start2 : :fixnum := 0)
                           (end2   : :fixnum := (string-length s2))))
(def (string-prefix-length-ci (s1     : :string)
                              (s2     : :string)
                              (start1 : :fixnum := 0)
                              (end1   : :fixnum := (string-length s1))
                              (start2 : :fixnum := 0)
                              (end2   : :fixnum := (string-length s2))))
```

Count matching characters from the start of the two ranges. The `-ci`
variant ignores case.

#### string-reverse

```scheme def
(def (string-reverse (s     : :string)
                     (start : :fixnum := 0)
                     (end   : :fixnum := (string-length s)))
  => :string)
(def (string-reverse! (s     : :string)
                      (start : :fixnum := 0)
                      (end   : :fixnum := (string-length s)))
  => :void)
```

Return a new string containing the reversed range. `string-reverse!`
reverses that range in place and leaves the rest of `s` unchanged.

#### string-split-eol

```scheme def
(def (string-split-eol (string : :string))
  => (Values :string :string))
```

- `string` — string to split

Analog to `string-trim-eol`, but splits one single end-of-line marker off of
*str*, which is then also returned as a second value.

::: tip Examples:
```scheme
> (string-split-eol "foo\r\n")
"foo"
"\r\n"
> (equal? +lf+ (values-ref (string-split-eol "foo\n") 1))
#t
```
:::

#### string-split-prefix

```scheme def
(def (string-split-prefix (prefix : :string)
                          (string : :string))
  => (Values :string :string))
```

- `prefix` — string prefix to split after
- `string` — string to search in for prefix

Split *str* based on given string prefix *prefix*, returning both the string part
after the prefix as well as the prefix itself, or both the whole string and `""`
in case *prefix* isn't found in *str*.

`string-split-prefix` is similar to `string-trim-prefix`, but also returns the
prefix as a second value.

::: tip Examples:
```scheme
> (string-split-prefix "123" "123abcdef")
"abcdef"    ; suffix/rest
"123"       ; prefix

> (string-split-prefix "123" "no-numbers-here")
"no-numbers-here"
""

> (for-each (lambda (brw)
              (let-values (((name year) (string-split-prefix (substring brw 0 4) brw)))
                (displayln "initial release of " name " was " year)))
            ["2002firefox" "2003safari" "2008chrome" "2015edge"])
initial release of firefox was 2002
initial release of safari was 2003
initial release of chrome was 2008
initial release of edge was 2015
```
:::

#### string-split-suffix

```scheme def
(def (string-split-suffix (suffix : :string)
                          (string : :string))
  => (Values :string :string))
```

- `suffix` — string suffix to split before
- `string` — string to search in for suffix

Analog to `string-split-prefix`, but splits *str* based on a given string suffix
*suffix* instead.

`string-split-suffix` is similar to `string-trim-suffix`, but also returns the
suffix as a second value.

::: tip Examples:
```scheme
> (string-split-suffix ".scm" "secret.scm")
"secret"    ; prefix/rest
".scm"      ; suffix

> (string-split-suffix ".scm" "secret.lisp")
"secret.lisp"
""
```
:::

#### string-subst

```scheme def
(def (string-subst (str : :string) (old : :string) (new : :string) count: (count :? :fixnum := #f))
  => :string)
```

- `str` — string to perform changes on, won't be modified
- `old` — string, what to remove
- `new` — string, what to insert instead
- `count` — number of substitutions, optional keyword param

Substitutes/replaces string *old* with string *new* inside of *str*. *str*
itself will not be modified. The procedure expects *count* to be a valid number
(a fixnum to be precise) or `#f`, indicating the number of substitutions to
perform, otherwise an error is signaled.

- `count #f`: no limit, the default
- `count > 0`: limit replacements
- `count <= 0`: return input

An empty *old* matches between every two characters.

::: tip Examples:
```scheme
> (string-subst "aabbaaaaabb" "aa" "cc")
"ccbbccccabb"    ; single a remains, only replacing pairs

> (string-subst "subst;some;of;these;semicolons" ";" "#" count: 2)
"subst#some#of;these;semicolons"

> (string-subst "abc" "" "_")
"_a_b_c_"
```
:::

#### string-substitute-char

```scheme def
(def {K} (string-substitute-char (string              : :string)
                                 (newchar             : :char)
                                 (oldchar             : :char)
                                 test: (test          :? (Fn (:char K) :t) := #f)
                                 test-not: (test-not  :? (Fn (:char K) :t) := #f)
                                 key: (key            :? (Fn (:char) K) := #f)
                                 start: (start        :? :fixnum := #f)
                                 end: (end            :? :fixnum := #f)
                                 from-end: (from-end? : :boolean := #f)
                                 count: (count        :? :fixnum := #f)
                                 in-place: (in-place? : :boolean := #f))
  => :string)
```

Substitutes/replaces in *string* the characters matching the *oldchar*
with the character *newchar*.

A character *char* matches if `(test oldchar (key char))`, where:
  - for *key*, `#f` designates the `identity` function
  - if `test` is `#f` and `test-not` isn't, then the test is
    `(lambda (x y) (not (test-not x y)))`
  - if both `test` and `test-not` are `#f`, then the test is `eqv?`.

Only substitute characters in the substring
defined by the *start* index (included, defaults to `0`) and
the *end* index (excluded, defaults to the length of the string).

The replacement starts *from-end* if specified as true,
which only matters if *count* is specified, in which case,
that *count* is a maximum limit on the number of replacements to be done.

If *in-place* is true then the string itself is modified,
otherwise a modified copy is made.

::: tip Examples:
```scheme
> (string-substitute-char "banana" #\o #\a)
"bonono"
> (string-substitute-char "banana" #\o #\a start: 3)
"banono"
> (string-substitute-char "banana" #\o #\a end: 5)
"bonona"
> (string-substitute-char "banana" #\o #\a start: 1 end: 5)
"bonona"
> (string-substitute-char "banana" #\o #\a count: 2)
"bonona"
> (string-substitute-char "banana" #\o #\a count: 2 from-end: #t)
"banono"
> (string-substitute-char "banana" #\o #\c test: char>?)
"oonono"
> (string-substitute-char "banana" #\o #\a test-not: equal?)
"oaoaoa"
> (string-substitute-char "banana" #\o #\A key: char-upcase)
"bonono"
```
:::

#### string-substitute-char-if

```scheme def
(def (string-substitute-char-if (string              : :string)
                                (newchar             : :char)
                                (predicate           : (Fn (:char) :t))
                                start: (start        :? :fixnum := #f)
                                end: (end            :? :fixnum := #f)
                                from-end: (from-end? : :boolean := #f)
                                count: (count        :? :fixnum := #f)
                                in-place: (in-place? : :boolean := #f))
  => :string)
```

Substitutes/replaces in *string* the characters matching the *predicate*
with the character *newchar*.

Only substitute characters in the substring
defined by the *start* index (included, defaults to `0`) and
the *end* index (excluded, defaults to the length of the string).

The replacement starts *from-end* if specified as true,
which only matters if *count* is specified, in which case,
that *count* is a maximum limit on the number of replacements to be done.

If *in-place* is true then the string itself is modified,
otherwise a modified copy is made.

::: tip Examples:
```scheme
> (string-substitute-char-if "banana" #\o (cut eqv? #\a <>))
"bonono"
> (string-substitute-char-if "banana" #\o (cut eqv? #\a <>) start: 3)
"banono"
> (string-substitute-char-if "banana" #\o (cut eqv? #\a <>) end: 5)
"bonona"
> (string-substitute-char-if "banana" #\o (cut eqv? #\a <>)start: 1 end: 5)
"bonona"
> (string-substitute-char-if "banana" #\o (cut eqv? #\a <>) count: 2)
"bonona"
> (string-substitute-char-if "banana" #\o (cut eqv? #\a <>) count: 2 from-end: #t)
"banono"
> (string-substitute-char-if "banana" #\o (cut char>? #\c <>))
"oonono"
> (string-substitute-char-if "banana" #\o (lambda (x) (not (equal? x #\a))))
"oaoaoa"
> (string-substitute-char-if "banana" #\o (lambda (x) (equal? (char-upcase x) #\A)))
"bonono"
```
:::

#### string-suffix-length

```scheme def
(def (string-suffix-length (s1     : :string)
                           (s2     : :string)
                           (start1 : :fixnum := 0)
                           (end1   : :fixnum := (string-length s1))
                           (start2 : :fixnum := 0)
                           (end2   : :fixnum := (string-length s2))))
(def (string-suffix-length-ci (s1     : :string)
                              (s2     : :string)
                              (start1 : :fixnum := 0)
                              (end1   : :fixnum := (string-length s1))
                              (start2 : :fixnum := 0)
                              (end2   : :fixnum := (string-length s2))))
```

Count matching characters from the end of the two ranges. The `-ci`
variant ignores case.

#### string-trim

```scheme def
(def (string-trim (str : :string))
  => :string)
```

- `str` — string to trim

Returns *str* without leading and trailing whitespace, as per
`char-whitespace?`.

::: tip Examples:
```scheme
> (string-trim "  hello world \n")
"hello world"
> (string-trim "   ")
""
```
:::

#### string-trim-eol

```scheme def
(def (string-trim-eol (string : :string))
  => :string)
```

- `string` — string to trim

Trims any single end-of-line marker `CR`, `LF` or `CRLF` at the end of *str*.

Note: `string-trim-eol` removes only one end-of-line marker, like the shell
does with the output of `$(...)` or Perl's `chomp`.

::: tip Examples:
```scheme
> (string-trim-eol "foo\r")
"foo"      ; equivalent to (string-trim-suffix +cr+ "foo\r")

> (string-trim-eol "foo\n\n")
"foo\n"    ; only a single end-of-line marker is removed
```
:::

#### string-trim-prefix

```scheme def
(def (string-trim-prefix (prefix : :string)
                         (string : :string))
  => :string)
```

- `prefix` — string prefix to trim
- `string` — string to search in for prefix

If *str* starts with the given string prefix *prefix*, then `string-trim-prefix`
returns the rest of *str* without *prefix*. If *prefix* isn't a valid prefix of
*str*, return the entire string *str* instead.

::: tip Examples:
```scheme
> (string-trim-prefix "date:" "date:2019-05-01")
"2019-05-01"

> (string-trim-prefix "$" "100")
"100"

> (map (cut string-trim-prefix ":std/string/" <>)
       [":std/string/misc" ":std/string/path" ":std/string/uuid"])
("misc" "path" "uuid")
```
:::

#### string-trim-suffix

```scheme def
(def (string-trim-suffix (suffix : :string)
                         (string : :string))
  => :string)
```

- `suffix` — string suffix to trim
- `string` — string to search in for suffix

Analog to `string-trim-prefix`, but returns the beginning of *str* without the
string ending *suffix*.

::: tip Examples:
```scheme
> (string-trim-suffix ".ss" "strings.ss")
"strings"

> (map (cut string-trim-suffix ".txt" <>)
       ["README.txt" "LICENSE.txt" "CREDITS.txt"])
("README" "LICENSE" "CREDITS")
```
:::

#### string-whitespace?

```scheme def
(def (string-whitespace? (s : :string))
  => :boolean)
```

- `s` — string to check for whitespace characters

Returns true when the string *s* consists only of whitespace characters.

| character string | name            |
|:-----------------|:----------------|
| ` `              | space           |
| `\n`             | line feed       |
| `\t`             | horizontal tab  |
| `\r`             | carriage return |
| `\f`             | form feed       |
| `\v`             | vertical tab    |

::: tip Examples:
```scheme
> (string-whitespace? "")
#t

> (string-whitespace? "\n \t")
#t
```
:::

#### string< and related comparisons {#string-comparisons}

```scheme def
(def (string< (s1 : :string) (s2 : :string)
              (start1 : :fixnum := 0) (end1 : :fixnum := (string-length s1))
              (start2 : :fixnum := 0) (end2 : :fixnum := (string-length s2))))
(def (string<= (s1 : :string) (s2 : :string)
               (start1 : :fixnum := 0) (end1 : :fixnum := (string-length s1))
               (start2 : :fixnum := 0) (end2 : :fixnum := (string-length s2))))
(def (string<> (s1 : :string) (s2 : :string)
               (start1 : :fixnum := 0) (end1 : :fixnum := (string-length s1))
               (start2 : :fixnum := 0) (end2 : :fixnum := (string-length s2))))
(def (string= (s1 : :string) (s2 : :string)
              (start1 : :fixnum := 0) (end1 : :fixnum := (string-length s1))
              (start2 : :fixnum := 0) (end2 : :fixnum := (string-length s2))))
(def (string> (s1 : :string) (s2 : :string)
              (start1 : :fixnum := 0) (end1 : :fixnum := (string-length s1))
              (start2 : :fixnum := 0) (end2 : :fixnum := (string-length s2))))
(def (string>= (s1 : :string) (s2 : :string)
               (start1 : :fixnum := 0) (end1 : :fixnum := (string-length s1))
               (start2 : :fixnum := 0) (end2 : :fixnum := (string-length s2))))
```

Test the indicated relation on the ranges. A successful comparison can
return a mismatch index or `#t`. A failed comparison returns `#f`.

#### substring/shared

```scheme def
(def (substring/shared (s     : :string)
                       (start : :fixnum)
                       (end   : :fixnum := (string-length s)))
  => :string)
```

Return the substring from `start` to `end`. Selecting the entire string
returns `s` itself.
