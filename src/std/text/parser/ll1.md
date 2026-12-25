# LL(1) Parser

With this module, you can use parser combinators to create LL(1) parsers
working over a `BufferedReader` input.
Use `ll1` to parse a complete input or `ll1/lines` to parse it line by line.

```scheme
(import :std/text/parser/ll1)
```

Beware that the 1 in LL(1) means that these parsers only use at most
one character of look-ahead from the reader, allowing them to work on raw ports.
However, this limitation means that if an alternative in a `ll1-or` fails
further than at the start, the next alternative will start
from where the previous one failed, and not from the point at which the `ll1-or` started.
This may be a reason to prefer `ll1-case` over `ll1-or` —
or to prefer a more advanced kind of parser if this is not enough.

## Exports

| Binding | Purpose |
| --- | --- |
| [`ll1-begin`](#ll1-begin) | Keep the last result. |
| [`ll1-begin0`](#ll1-begin0) | Keep the first result. |
| [`ll1-case`](#ll1-case) | Dispatch on lookahead. |
| [`ll1-result`](#ll1-result) | Return an expression as a parser result. |
| [`eolf?`](#eolf) | Test for line or input end. |
| [`ll1`](#ll1) | Run a parser and require EOF. |
| [`ll1*`](#ll1-1) | Combine parsed values. |
| [`ll1-bind`](#ll1-bind) | Pass a result to the next parser. |
| [`ll1-char`](#ll1-char) | Match a character. |
| [`ll1-char*`](#ll1-char-1) | Read zero or more matching characters. |
| [`ll1-char+`](#ll1-char-2) | Read one or more matching characters. |
| [`ll1-char?`](#ll1-char-3) | Optionally consume a character. |
| [`ll1-empty`](#ll1-empty) | Succeed without consuming input. |
| [`ll1-eof`](#ll1-eof) | Require end of input. |
| [`ll1-eol`](#ll1-eol) | Read a line ending. |
| [`ll1-eolf`](#ll1-eolf) | Read a line ending or EOF. |
| [`ll1-eolf?`](#ll1-eolf-1) | Check the line boundary. |
| [`ll1-line`](#ll1-line) | Parse a line. |
| [`ll1-lines`](#ll1-lines) | Parse successive lines. |
| [`ll1-list`](#ll1-list) | Collect parsed values. |
| [`ll1-n-chars`](#ll1-n-chars) | Read a fixed number of characters. |
| [`ll1-n-digits`](#ll1-n-digits) | Read a fixed number of digits. |
| [`ll1-n-times`](#ll1-n-times) | Parse exactly n items. |
| [`ll1-or`](#ll1-or) | Try alternatives. |
| [`ll1-or/list`](#ll1-orlist) | Try a list of alternatives. |
| [`ll1-peek`](#ll1-peek) | Inspect the next character. |
| [`ll1-pure`](#ll1-pure) | Return a constant value. |
| [`ll1-repeated`](#ll1-repeated) | Repeat to a terminator. |
| [`ll1-separated`](#ll1-separated) | Parse separated items. |
| [`ll1-sint`](#ll1-sint) | Parse a signed integer. |
| [`ll1-skip-char*`](#ll1-skip-char) | Skip matching characters. |
| [`ll1-skip-space*`](#ll1-skip-space) | Skip whitespace. |
| [`ll1-skip-space-to-eof`](#ll1-skip-space-to-eof) | Allow only trailing whitespace. |
| [`ll1-string`](#ll1-string) | Match a string. |
| [`ll1-to-eof`](#ll1-to-eof) | Require complete consumption. |
| [`ll1-uint`](#ll1-uint) | Parse an unsigned integer. |
| [`ll1/lines`](#ll1lines) | Parse input one line at a time. |
| [`peekable-eof?`](#peekable-eof) | Check for end of input. |
| [`peeker`](#peeker) | Build a character test. |

## Reference

### Macros

#### ll1-begin

```scheme def
(ll1-begin parsers ... last-parser)
```

Run the parsers in order and return the last parser’s result.

#### ll1-begin0

```scheme def
(ll1-begin0 first-parser parsers ...)
```

Run the parsers in order and return the first parser’s result.

#### ll1-case

```scheme def
(ll1-case (spec body ...) ... (else e ...))
(ll1-case (spec body ...) ...)
```

The `ll1-case` macro creates a LL(1) parser that
peeks at one character (of eof-object), then tries
each function specified by `spec` as per `peeker` on that character in order.
If one `spec` succeeds, it executes the `body ...` associated with that `spec`;
if that `body` starts with `=>` it is a function that takes the result of the peeker.
The body returns a function that in turn is called with the reader.
If no `spec` succeeds, the body of the `else` clause is used;
if no `else` clause is specified, a `parse-error` is raised.

::: tip Examples:
```scheme
> (import :std/text/parser/char-set)
> (ll1
   (ll1-repeated
    (ll1-case (#\r (ll1-string "red"))
              ("\r\n" ll1-eol)
              (char-strict-whitespace? ll1-skip-space*)
              (char-ascii-digit ll1-uint)) ll1-eof)
   "\nred3   45\r\nred")
("\n" "red" 3 #!void 45 "\r\n" "red")
```
:::

Note how in the example above, the `#\newline` and `#\return` characters
are accepted by both the `"\r\n"` spec and the `char-strict-whitespace?` spec,
but the first one wins and causes `ll1-eol` to be called, returning the eol found.

#### ll1-result

```scheme def
(ll1-result result)
```

Macro that evaluates to a parser that always returns the `result`
without consuming any input.

### Procedures

#### eolf?

```scheme def
(def (eolf? c))
```

Return true if the argument is one of the character `#\newline`,
the character `#\return` or the eof-object `#!eof`.

::: tip Examples:
```scheme
> (andmap eolf? '(#\newline #\return #!eof))
#t
> (ormap eolf? '(#\a #\b 1 "foo"))
#f
```
:::

#### ll1

```scheme def
(def (ll1 parser reader (description reader) (where 'll1)))
```

`(ll1 parser input [description [where]])` adapts the input with `with-buffered-reader`. A string supplies text, a u8vector supplies bytes and a list supplies file settings. The parser must consume the entire input. A failure raises a parse error.

```scheme
(ll1 ll1-uint "123")    ; => 123
```

#### ll1*

```scheme def
(def (ll1* f . elements))
```

Return a parser that runs each of the parsers in `elements` in sequence on
the same reader, then applies `f` to their results and returns its value.
A failure in any element propagates and `f` is not called.

```scheme
(ll1 (ll1* + ll1-uint (ll1-begin (ll1-char #\+) ll1-uint)) "12+30")  ; => 42
```

#### ll1-bind

```scheme def
(def (ll1-bind processed processor))
```

Given a parser `Ma` that returns a value of type `a`,
and a unary function `aMb` that takes a value of type `a`
and returns a value of type `b`,
returns a parser that first runs `Ma`, then takes its return value,
calls `aMb` with it, runs the parser returned,
and returns the value of that parser.

NB: `ll1-bind` and `ll1-pure` give LL(1) parsers a monad structure.

#### ll1-char

```scheme def
(def (ll1-char spec))
```

Return a parser that succeeds if the next character (or eof-object) is recognized
by the `peeker` for the `spec`, and otherwise fails.
The character is read, and its value returned.

::: tip Examples:
```scheme
> (ll1 (ll1-char #\x) "x")
#\x
```
:::

#### ll1-char*

```scheme def
(def (ll1-char* spec))
```

Return a parser that always succeeds.
It consumes as many characters recognized by the `peeker` for the `spec`
as there are in the reader, and returns a string of them.

::: tip Examples:
```scheme
> (ll1 (ll1-char* "ban") "banana")
"banana"
```
:::

#### ll1-char+

```scheme def
(def (ll1-char+ spec))
```

Return a parser that consumes as many characters recognized
by the `peeker` for the `spec` as there are in the reader,
and returns a string of them. If the next character is not recognized,
raise a `parse-error`.

::: tip Examples:
```scheme
> (ll1 (ll1-char+ "ban") "banana")
"banana"
```
:::

#### ll1-char?

```scheme def
(def (ll1-char? spec))
```

Return a parser that always succeeds.
If the next character (or eof-object) is recognized by the `peeker` for the `spec`,
then consume and return it. Otherwise, return `#f`.

::: tip Examples:
```scheme
> (ll1 (ll1-list (ll1-char? #\b) (ll1-char? #\o) (ll1-char? #\a)) "ba")
(#\b #f #\a)
```
:::

#### ll1-empty

```scheme def
(def (ll1-empty reader))
```

Succeed without consuming any input and return void.

#### ll1-eof

```scheme def
(def ll1-eof (ll1-peek eof-object?))
```

A parser that succeeds when the reader is at eof.

#### ll1-eol

```scheme def
(ll1-eol reader)
```

A parser that succeeds when the reader is before an eol.
Consumes the eol and returns it: `"\n"`, `"\r"` or `"\r\n"`.

#### ll1-eolf

```scheme def
(def (ll1-eolf reader))
```

Consume a line ending and return `"\n"`, `"\r"` or `"\r\n"`. At the end of input return `#!eof`.

#### ll1-eolf?

```scheme def
(def ll1-eolf? (ll1-peek eolf?))
```

A parser that succeeds when the reader is at eof or before an eol.
Does not consume the eol.

#### ll1-line

```scheme def
(def (ll1-line reader))
```

Read a line as a string, leaving the line ending for the next parser.

#### ll1-lines

```scheme def
(def (ll1-lines reader (parse-line ll1-line)))
```

Run `parse-line` once per line, consume each line ending and return the results in order. Use `(cut ll1-lines <> parse-line)` to build a parser with a custom line reader.

#### ll1-list

```scheme def
(def (ll1-list . elements))
```

A parser that runs each of the parsers in `elements` in sequence,
and collects their results into a list.

#### ll1-n-chars

```scheme def
(def (ll1-n-chars n spec))
```

Parser that reads `n` chars that satisfy the `peeker` `spec`
and returns them as a string.

#### ll1-n-digits

```scheme def
(def (ll1-n-digits n (base 10)))
```

Parser that reads `n` digits in specified `base` (defaults to 10),
and returns them as a number.

#### ll1-n-times

```scheme def
(def ((ll1-n-times n element) reader))
```

A parser that runs the `element` parser exactly `n` times
and collects the results into a list.

#### ll1-or

```scheme def
(def (ll1-or . alternatives))
```

A parser that tries each of the `parsers` in sequence. If one fails, tries the next one.
Beware that if any parser fails after the first character,
the next parser will be run from where it failed, not from the start.

For better behavior, use a different kind of parsers than LL(1).
For safer behavior within LL(1), use `ll1-case`.

#### ll1-or/list

```scheme def
(def ((ll1-or/list list-of-parsers) reader))
```

A parser that tries each of the parsers in the `list-of-parsers` in sequence.
If one fails, tries the next one.
Beware that if any parser fails after the first character,
the next parser will be run from where it failed, not from the start.

For better behavior, use a different kind of parsers than LL(1).
For safer behavior within LL(1), use `ll1-case`.

#### ll1-peek

```scheme def
(def (ll1-peek spec))
```

Return a parser that succeeds if the next character (or eof-object) is recognized
by the `peeker` for the `spec`, and otherwise fails.
The character is *not* read, but its value is returned.

::: tip Examples:
```scheme
> (ll1 (ll1-begin0 (ll1-peek "abc") (ll1-char* char?)) "banana")
#\b
```
:::

#### ll1-pure

```scheme def
(def (ll1-pure value))
```

Function that returns to a parser that always returns the `result`
without consuming any input.

#### ll1-repeated

```scheme def
(def (ll1-repeated element terminator (rhead '())))
```

A parser that repeatedly tries to run the `element` parser,
unless the `terminator` parser succeeds.
In the end, return the list of results from the element parser, in order,
prepended by the reverse of the list `rhead` (defaults to the empty list `'()`).

#### ll1-separated

```scheme def
(def (ll1-separated element separator terminator (rhead '())))
```

A parser that repeatedly tries to run the `element` parser
with the `separator` parser in between two runs of the `element` parser,
until `terminator` parser succeeds.
In the end, return the list of results from the `element` parser, in order,
prepended by the reverse of the list `rhead` (defaults to the empty list `'()`).
Empty lists are accepted.

#### ll1-sint

```scheme def
(def (ll1-sint reader (base 10)))
```

Read an integer with an optional sign. The base defaults to 10. Use `(cut ll1-sint <> base)` to build a parser for another base.

#### ll1-skip-char*

```scheme def
(def (ll1-skip-char* spec))
```

Return a parser that always succeeds.
It consumes as many characters recognized by the `peeker` for the `spec`
as there are in the reader, and returns `(void)`.

::: tip Examples:
```scheme
> (list (ll1 (ll1-skip-char* "ban") "banana"))
(#!void)
```
:::

#### ll1-skip-space*

```scheme def
(def ll1-skip-space* (ll1-skip-char* char-strict-whitespace?))
```

Return a parser that always succeeds.
It consumes as many space characters (as per `char-strict-whitespace?`)
as there are in the reader, and returns `(void)`.

::: tip Examples:
```scheme
> (list (ll1 ll1-skip-space* "    "))
(#!void)
```
:::

#### ll1-skip-space-to-eof

```scheme def
(def ll1-skip-space-to-eof (ll1-to-eof ll1-skip-space*))
```

A parser that skips over any remaining space until EOF.

#### ll1-string

```scheme def
(def (ll1-string string))
```

Return a parser that succeeds if the input contains string,
consuming it, and returning it. If some character in the stream
is not the next character in the string, raise a `parse-error`.

::: tip Examples:
```scheme
> (ll1 (ll1-string "banana") "banana")
"banana"
```
:::

#### ll1-to-eof

```scheme def
(def (ll1-to-eof parse))
```

A parser that parses results as per `parser` then fails if the EOF hasn't been reached.

#### ll1-uint

```scheme def
(def (ll1-uint reader (base 10)))
```

Read an unsigned integer. The base defaults to 10. Use `(cut ll1-uint <> base)` to build a parser for another base.

#### ll1/lines

```scheme def
(def (ll1/lines parse-line file (description file) (where 'll1/lines)))
```

`(ll1/lines parser input [description [where]])` collects one result per line. The line parser leaves the terminator for `ll1-lines`.

#### peekable-eof?

```scheme def
(def (peekable-eof? reader))
```

Return true if the reader has reached the end of its data stream.

#### peeker

```scheme def
(def (peeker spec))
```

Find a suitable procedure to recognize a character input (from `peek-char`),
based on specification `spec`:

  - If `spec` is a procedure, it designates itself.
  - If `spec` is a character or the EOF object, it designates the function
    that recognizes exactly this character.
  - If `spec` is a string, it designates the function that recognizes
    the elements of the string.
  - If `spec` is a hash-table, it designates the function that recognizes
    the keys of the table, returning the respective value.
  - If `spec` is a list, each element is a specification as above, and
    the function designated is one that recognizes any of the characters
    recognized by one of these elements, tried in order.
