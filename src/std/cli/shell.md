# Shell Command Support

Quote a single argument for a Unix shell or construct an environment
assignment. Use these helpers when assembling command text. A procedure
that accepts an argument vector already keeps the arguments separate.

A path with spaces is a useful test. It should arrive at the program as a
single argument, with the original spaces and without literal quote characters
added to the filename.

```scheme
(import :std/cli/shell)
```

## Migration notes

An earlier version of this library used to be available as `:clan/shell`
in gerbil-utils.

## Exports

| Binding | Purpose |
| --- | --- |
| [`->envvar`](#-envvar) | Construct an environment assignment. |
| [`easy-shell-character?`](#easy-shell-character) | Recognize a simple shell character. |
| [`escape-shell-token`](#escape-shell-token) | Quote command arguments. |
| [`needs-shell-escape?`](#needs-shell-escape) | Check whether a word needs quoting. |
| [`write-double-quoted-shell-string-content`](#write-double-quoted-shell-string-content) | Write the escaped body of a double-quoted word. |

## Reference

### Procedures

#### ->envvar

```scheme def
(def (->envvar . args))
```

Given a list of arguments `str`, return a string to be used as
a shell environment variable name following the convention of having
only upper-case ASCII letters and digits and underscores.

The arguments are passed to `as-string` then uppercased, and
any non-empty sequence of characters other than letters and digits
are replaced by a single underscore.

::: tip Examples:
```scheme
> (->envvar "foo")
"FOO"
> (->envvar "bar baz")
"BAR_BAZ"
> (->envvar '("bar " "+!@#$") #(#\@ #\! "#") "baz")
"BAR_BAZ"
```
:::

#### easy-shell-character?

```scheme def
(def (easy-shell-character? x))
```

Returns true if the `character` if a string may contain the character in any position
without that this fact requiring the string to be quoted in any shell.
This include alphanumeric characters and those in `"%+,-./:=@_"`
(not including the double quotes).

All other ASCII characters may require the string to be quoted in some circumstances.
For good measure we also quote strings containing non-ASCII characters.

::: tip Examples:
```scheme
> (string-for-each (lambda (c) (or (easy-shell-character? c) (error "foo")))
    "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789@%+,-./:=@_") ;; no error
> (string-for-each (lambda (c) (or (not (easy-shell-character? c)) (error "foo")))
    "!`~#$^&*()[{]}\\|;'\"<>? \r\n\t\v") ;; no error either
```
:::

#### escape-shell-token

```scheme def
(def (escape-shell-token token))
```

Given a `string`, returns a shell-escaped-string that,
when included in a Unix shell command, will expand into the input `string`.

::: tip Examples:
```scheme
> (map escape-shell-token ["foo?" "~user" "$1" "*.*" "!1" "ab\\cd" "{}" "a;b" "&amp;" "|" "a b  c"])
("\"foo?\"" "\"~user\"" "\"\\$1\"" "\"*.*\"" "\"!1\"" "\"ab\\\\cd\"" "\"{}\"" "\"a;b\"" "\"&amp;\"" "\"|\"" "\"a b  c\"")
> (let (l ["foo" "%-_=+:,./" "1" "..." "abcd" "x=y:z,t.z/u+v_w"])
    (equal? l (map escape-shell-token l)))
#t
```
:::

#### needs-shell-escape?

```scheme def
(def (needs-shell-escape? token))
```

Returns true if the `string` contains any character known or suspected
to sometimes or always require quoting in any Unix shell.

The current implementation only trusts strings where every character
satisfies `easy-shell-character?` to not require quoting.

::: tip Examples:
```scheme
> (andmap needs-shell-escape? ["foo?" "~user" "$1" "*.*" "!1" "ab\\cd" "{}" "a;b" "&amp;" "|" "a b  c"])
#t
> (ormap needs-shell-escape? ["foo" "%-_=+:,./" "1" "..." "abcd" "x=y:z,t.z/u+v_w"])
#f
```
:::

#### write-double-quoted-shell-string-content

```scheme def
(def (write-double-quoted-shell-string-content (writer : BufferedWriter) (string : :string)))
```

Writes `string` to `writer` as the body of a double-quoted shell word.
It puts a backslash before each `"`, `$`, `\` and `` ` `` and writes every
other character as UTF-8. It does not write the surrounding quotes;
[`escape-shell-token`](#escape-shell-token) adds them. It does not flush
`writer`. The result is not meaningful.

```scheme
> (import :std/io)
> (displayln (with-buffered-writer (w #f)
    (write-double-quoted-shell-string-content w "say \"$HOME\" `x` \\")))
say \"\$HOME\" \`x\` \\
```
