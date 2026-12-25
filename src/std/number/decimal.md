# Decimal Numbers

The `:std/number/decimal` library provides support for
arbitrary-precision decimal numbers and conversion between them and strings.
This can notably be important for handling financial data without losing precision.

```scheme
(import :std/number/decimal)
```

Decimal numbers are "just" a subset of rational numbers, and so
all arithmetic operations are already implemented by Gerbil Scheme's
underlying generic number arithmetics (itself handled by Gambit Scheme).
The main remaining issue then is parsing and printing,
conversion to and from strings, since going through
regular floating point parsing and printing will drop decimals.

Acknowledgements: The code was written with
inspiration from two Common Lisp libraries,
QUUX (see the [snapshot at QITAB](https://qitab.common-lisp.dev/) and
[wu-decimal](https://git.cons.io/Wukix/wu-decimal),
with its own design and implementation improvements.

## Migration notes

Replace the old `:std/misc/decimal` import with `:std/number/decimal`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`LossOfPrecision`](#lossofprecision-lossofprecision), [`LossOfPrecision?`](#lossofprecision-lossofprecision) | Report precision loss. |
| [`count-significant-digits`](#count-significant-digits) | Count significant digits. |
| [`decimal->digits-exponent`](#decimal-digits-exponent) | Decompose a decimal. |
| [`decimal->string`](#decimal-string) | Format a decimal. |
| [`decimal?`](#decimal) | Recognize a decimal. |
| [`digits-exponent->decimal`](#digits-exponent-decimal) | Reconstruct a decimal. |
| [`find-decimal-multiplier`](#find-decimal-multiplier) | Find a scaling factor. |
| [`ll1-decimal`](#ll1-decimal) | Read a decimal with a parser. |
| [`parse-decimal`](#parse-decimal) | Parse decimal notation. |
| [`power-of-5`](#power-of-5) | Compute a power of five. |
| [`string->decimal`](#string-decimal) | Convert decimal text. |
| [`write-decimal`](#write-decimal) | Write decimal notation. |

## Reference

### Types and templates

#### LossOfPrecision LossOfPrecision?

```scheme def
(deferror-class LossOfPrecision ())
```

An error class and its recognizer predicate, for the sake of handling cases when
printing a decimal number results in loss of precision.

### Procedures

#### count-significant-digits

```scheme def
(def (count-significant-digits (n :~ uint? :- :integer)))
```

Count the number of significant digits to represent the natural integer `n`.

For `0`, return `1`: it takes one digit to display.

::: tip Examples:
```scheme
> (count-significant-digits 1200)
4
> (count-significant-digits 0)
1
```
:::

#### decimal->digits-exponent

```scheme def
(def (decimal->digits-exponent decimal))
```

Given a decimal number `decimal`, return two values:
  - the absolute smallest integer with all its non-zero digits, of same sign as decimal.
  - the exponent `e` such that `decimal` is that integer times `10^e`
    (can be positive, zero or negative).

::: tip Examples:
```scheme
> (decimal->digits-exponent 25/2)
125
-1
> (decimal->digits-exponent 1200)
12
2
```
:::

#### decimal->string

```scheme def
(def (decimal->string number
                      scale: (scale #f) width: (width #f)
                      integral-digits: (integral-digits #f) fractional-digits: (fractional-digits #f)
                      pad: (pad #f) always-decimal?: (always-decimal? #f) always-sign?: (always-sign? #f)
                      decimal-mark: (decimal-mark #\.)
                      precision-loss-behavior: (precision-loss-behavior 'error)))
```

`decimal->string` converts a decimal `number` to a string by
calling `write-decimal` with the same number and options.

::: tip Examples:
```scheme
> (decimal->string 13/10)
"1.3"
> (decimal->string 1/8 integral-digits: 1)
"0.125"
> (decimal->string 5 fractional-digits: 2)
"5.00"
> (decimal->string 42 width: 6 always-sign?: #t)
"   +42"
> (decimal->string 12345/1000 width: 4 precision-loss-behavior: 'round)
"12.3"
> (with-catch LossOfPrecision? (lambda () (decimal->string 12345/1000 width: 4)))
#t
```
:::

#### decimal?

```scheme def
(def (decimal? x))
```

Given any value `x`, return true if that object is a decimal number,
i.e. a rational number that is not a floating-point number.

::: tip Examples:
```scheme
> (decimal? 13/10)
#t
> (decimal? 1.3)
#f
> (decimal? 13/125)
#t
> (decimal? 'foo)
#f
```
:::

#### digits-exponent->decimal

```scheme def
(def (digits-exponent->decimal digits exponent))
```

Given an integer `digits` and an `exponent`, multiply `digits` by 10 to the given power.

::: tip Examples:
```scheme
> (digits-exponent->decimal 125 -1)
25/2
```
:::

#### find-decimal-multiplier

```scheme def
(def (find-decimal-multiplier d))
```

Given a positive integer `d`, the reduced denominator of a decimal number,
thus a number of the form `2**m * 5**n`,
compute `c` such that `c*d = c*(2^m*5^n) = 10^max(m,n)`
and returns the two values `c` and `max(m,n)`,
respectively the multiplier required to make the denominator a power of 10,
and which power of 10 you will thus have reached.

#### ll1-decimal

```scheme def
(def (ll1-decimal
      (reader : BufferedReader)
      sign-allowed?: (sign-allowed? : :boolean := #t)
      decimal-mark: (decimal-mark #\.)
      group-separator: (group-separator_ #f)
      exponent-allowed: (exponent-allowed_ #f)))
```

`ll1-decimal` parses a decimal number from a `BufferedReader`,
with the options specifed via keyword arguments.

The keyword arguments `decimal-mark` and `group-separator` are each a character or false,
and specify optional allowed decimal mark and group separator characters,
to support for different (typically cultural) numerical conventions.
For convenience, `group-separator` can also be `#t`, designating the comma character `#\,`.
These two arguments cannot designate the same character.
If `decimal-mark` is false, then and you can only parse integer numbers before the exponent,
and so can only parse integers if `exponent-allowed` is false (the default),
though you can still use exponents if allowed to denote a fractional number (a weird use case).

The boolean `sign-allowed` controls whether a `+` or `-` sign is accepted or must be omitted.

`exponent-allowed` is a boolean or a string controlling exponent notation.
Exponent notation follows the syntax for Scheme floats,
with the exception that the exponent marker must be `#\e` or `#\E` when `exponent-allowed` is `#t`,
or the exponent marker must be `char=` to some element of `exponent-allowed`
when `exponent-allowed` is a string.
Exponents, when allowed, can always be signed.

It is up to the caller to provide an actual `BufferedReader`
and process any leading or trailing whitespace and check for `#!eof`
before and/or after calling `ll1-decimal`.

`: BufferedReader sign-allowed?:Bool decimal-mark:Char group-separator:(Or Char Bool) exponent-allowed:(or Bool String) -> Decimal`

You may use utilities from `:std/text/parser/ll1` ([LL(1) parser](../text/parser/ll1.md))
to parse decimals as part of something bigger, or just use `string->decimal` below.

#### parse-decimal

```scheme def
(def (parse-decimal reader
                    sign-allowed?: (sign-allowed? #t)
                    decimal-mark: (decimal-mark #\.)
                    group-separator: (group-separator #f)
                    exponent-allowed: (exponent-allowed #f)))
```

`parse-decimal` parses a decimal number on a `input`
with the options specifed via keyword arguments.

The `input` can be a string, an input port, or a `BufferedReader`,
and is cast to a `BufferedReader` with `with-buffered-reader` from
[`:std/io`](../io.md).
`parse-decimal` will then side-effect this reader as it parses,
and finally return the decimal number,
or raise a parse error (from `:std/text/parser/base`).
Input after the number is left unread.

The options are as for `ll1-decimal` below.

::: tip Examples:
```scheme
> (parse-decimal "3.14 rest")
157/50
```
:::

#### power-of-5

```scheme def
(def (power-of-5 n))
```

If `x` is an exact integer that is the `n`th power of 5, return `n`,
otherwise return false.

#### string->decimal

```scheme def
(def (string->decimal s
      sign-allowed?: (sign-allowed? #t)
      decimal-mark: (decimal-mark #\.)
      group-separator: (group-separator #f)
      exponent-allowed: (exponent-allowed #f)
      allow-leading-whitespace?: (allow-leading-whitespace? #f)
      allow-trailing-whitespace?: (allow-trailing-whitespace? #f)
      start: (start 0)
      end: (end_ #f)))
```

Parse a decimal number from given string `s`.

The `start` and `end` arguments specify which slice of the string to use
as an interval `[start, end)` of the string indexes
(if `end` is unspecified or false, it designates the length of the string).

The `sign-allowed?`, `decimal-mark`, `group-separator` and `exponent-allowed`
arguments are as per `parse-decimal`.

The `allow-leading-whitespace?` (respectively `allow-trailing-whitespace?`)
arguments specify whether whitespace is allowed to be parsed and skipped
before (respectively after) the decimal number as part of the string:
  - if the value is `#f` (the default) then no whitespace is allowed
    before or after the decimal;
  - if the value is `#t`, then any of the strict whitespaces
    (space, tab, newline, return) is accepted;
  - if the value is a procedure, then this procedure is assumed to be
    a unary predicate accepting any character or the `#!eof` marker and
    returning true if its argument is a character considered whitespace
    for the purpose of skipping before to parse a decimal
    (include digits and signs in the list at your peril);
    see [:std/text/parser/char-set](../text/parser/char-set.md)
    for other whitespace predicates.

Trailing input that is not part of the number raises a parse error.

::: tip Examples:
```scheme
> (string->decimal "1.30")
13/10
> (string->decimal "-1,234.5" group-separator: #t)
-2469/2
> (string->decimal "  12e-3 " exponent-allowed: #t
                   allow-leading-whitespace?: #t allow-trailing-whitespace?: #t)
3/250
```
:::

#### write-decimal

```scheme def
(def (write-decimal writer
                    number
                    scale: (scale #f)
                    width: (width #f)
                    integral-digits: (integral-digits #f)
                    fractional-digits: (fractional-digits #f)
                    pad: (pad_ #f)
                    always-decimal?: (always-decimal? #f)
                    always-sign?: (always-sign? #f)
                    decimal-mark: (decimal-mark #\.)
                    precision-loss-behavior: (precision-loss-behavior 'error)))
```

Write a decimal `number` to `writer` with the given keyword options.

`writer` is designated as per `with-buffered-writer` from `:std/io`:
`#f` returns a string, `#t` writes to `(current-output-port)`,
or an output port or `BufferedWriter`.

The keyword options are as follow:
  - An integer `scale` (or `#f` meaning `0`, the default), such that
    the number actually printed is the argument `number` notionally multiplied
    by ten to that `scale` (default `#f`).
  - A natural integer `width` within which to fit the number
    or `#f` (the default) for no limitation.
  - A minimum number of `integral-digits` to display
    or `#f` (the default, same as `0`) for no minimum;
    the minimum can notably be 1 to force `#\0` to be printed
    before a decimal point even if there are already fractional digits after.
  - A minimum number of `fractional-digits` to display
    or `#f` (the default, same as `0`) for no minimum;
    the minimum can notably be 1 to force `#\0` to be printed
    after a decimal point even if there are already integral digits before.
  - A character `pad` to print when left-padding for desired width
    or `#f` (the default, same as `#\space`);
  - A boolean `always-decimal?` (defaults to `#f`) for whether
    a decimal mark will always be printed even for integers.
  - A boolean `always-sign?` (defaults to `#f`) for whether
    a sign will always be printed even for positive numbers.
  - A character `decimal-mark` to use as the decimal mark.
  - A symbol `precision-loss-behavior` for the behavior on precision loss,
    one of `error` (the default), `truncate` or `round`,
    in case the digits cannot fit in the space.

Note that even if `precision-loss-behavior` is `truncate` or `round`,
`write-decimal` may throw an error if the integral part of the `number` is
too large to fit within the given width.

Note that the padding is written before the sign.

::: tip Examples:
```scheme
> (write-decimal #f 1234/100)
"12.34"
```
:::
