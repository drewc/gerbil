# Formatting

## Overview

`:std/format` formats values to strings and ports. The directives start with `%`, as in C's
`printf`; they are not the `~` of SRFI 48, which earlier versions of Gerbil used.

```scheme
(import :std/format)
```

```scheme
> (format "%a and %s" "text" "text")
"text and \"text\""
> (format "%5d|%-5d|%05d|%+d" 42 42 42 42)
"   42|42   |00042|+42"
```

A format string that is a literal is checked when the code is expanded: a wrong directive, or a
number of arguments that doesn't match, is a syntax error. Any other is checked when it runs, and
raises a `ContractViolation`.

```scheme
> (format "%a and %a" 1)
*** ERROR -- Syntax Error: missing argument for format specifier
> (format "~a" 1)
*** ERROR -- Syntax Error: unused format string arguments
```

### Directives

A directive is `%`, then flags, a width and a precision if there are any, and then what it is.

| | Argument | Writes |
|---|---|---|
| `%a` | any | as `display` does |
| `%s` | any | as `write` does |
| `%q` | any | the debug form, which shows more of objects |
| `%d` | integer | in decimal |
| `%x` `%X` | integer | in hexadecimal, with lower or upper case digits |
| `%o` | integer | in octal |
| `%b` | integer | in binary |
| `%f` `%F` | real | in fixed point |
| `%e` `%E` | real | with an exponent |
| `%g` `%G` | real | `%f` or `%e`, whichever is shorter |
| `%%` | none | `%` |

#### Flags, width and precision

| | Means |
|---|---|
| `-` | align to the left in the width |
| `0` | fill the width with zeros |
| `+` | write the sign of positive numbers too |
| space | a space where the sign of a positive number would be |
| `#` | the prefix of the base: `#x`, `#o`, `#b` |
| a number | the width: the least number of characters |
| `.` and a number | the precision: the digits after the point |

```scheme
> (format "%x %X %#x %o %b" 255 255 255 8 5)
"ff FF #xff 10 101"
> (format "%.2f|%8.3f|%e|%g" 3.14159 2.5 12345.678 0.0001)
"3.14|   2.500|1.234568e+04|0.0001"
```

#### Escapes

A format string has the escapes of string literals, such as `\n` and `\t`. `\xHH` and `\XHH` are
the character with that hexadecimal code, and `\U` is followed by four hexadecimal digits.

```scheme
> (format "100%%\tTAB\x41;")
"100%\tTABA"
```

## Migration notes {#from-the--of-srfi-48}

Replace the old SRFI 48 directives with their Gerbil equivalents.

| SRFI 48 | Now |
|---|---|
| `~a` `~A` | `%a` |
| `~s` `~S` | `%s` |
| `~n` `~%` | `\n` |
| `~~` | `~`, as it is |
| `~f` | `%f`, with a precision for the digits: `%.2f` |
| `~x` `~o` `~b` | `%x` `%o` `%b` |
| `~r` | `%q` |

## Exports

| Binding | Purpose |
| --- | --- |
| [`format`](#format) | Format a string. |
| [`printf`](#printf-eprintf-fprintf), [`eprintf`](#printf-eprintf-fprintf), [`fprintf`](#printf-eprintf-fprintf) | Write formatted output to a port. |

## Reference

### Macros

#### format

```scheme def
(format fmt arg ...)
```

The arguments, formatted by `fmt`.

#### printf eprintf fprintf

```scheme def
(printf fmt arg ...)
(eprintf fmt arg ...)
(fprintf port fmt arg ...)
```

The same, written to `(current-output-port)`, to `(current-error-port)`, or to `port`.
