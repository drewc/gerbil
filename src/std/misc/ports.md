# Port utilities

Read a port to the end as text, lines or bytes, or collect output
produced by a procedure. Use [standard I/O](../io.md) when working
with a `Reader` or `Writer` directly.

Use the line-oriented operations for records separated by line endings. Read
the entire text when separators are part of the data, or choose bytes when the
input has no character encoding.

```scheme
(import :std/misc/ports)
```

## Migration notes

In v0.19 `copy-port`, `read-file-string`, `read-file-u8vector` and
`write-file-string` are no longer exported by this module.
`read-file-string`, `read-file-u8vector` and `write-file-string` are Gambit
primitives, available in the prelude without an import; `write-file-string`
no longer appends a newline. `copy-port` is gone; `io-copy!` in `:std/io`
copies from a `Reader` to a `Writer`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`with-input`](#with-input) | Select the current input. |
| [`with-output`](#with-output) | Select the current output. |
| [`call-with-input`](#call-with-input) | Call a procedure with an input port. |
| [`call-with-output`](#call-with-output) | Call a procedure with an output port. |
| [`char-port-eof?`](#char-port-eof) | Test for end of input. |
| [`force-current-outputs`](#force-current-outputs) | Flush pending output. |
| [`output-contents`](#output-contents) | Extract buffered output. |
| [`read-all-as-lines`](#read-all-as-lines) | Collect text lines. |
| [`read-all-as-string`](#read-all-as-string) | Read text to EOF. |
| [`read-all-as-u8vector`](#read-all-as-u8vector) | Read bytes to EOF. |
| [`read-file-lines`](#read-file-lines) | Read lines from a file. |
| [`read-password`](#read-password) | Read a password. |
| [`write-file-lines`](#write-file-lines) | Write lines to a file. |
| [`writeln`](#writeln) | Write a value and a newline. |

## Reference

### Macros

#### with-input

```scheme def
(with-input (i input-spec) body ...)
(with-input (i) body ...)
```

`with-input` is a simple macro that wraps around `call-with-input`.
Interestingly, when its first argument is a list of one symbol, that symbol is used as both
input value for an `input-spec` as per `call-with-input` in the outer scope,
and as input binding for a resolved port in the inner scope,
allowing for seamless resolution of an `input-spec` designator around the inner scope.

::: tip Examples:
```scheme
;; same example as above using with-input
(def (parse-my-struct i)
  (with-input (i)
    (let* ((a (parse-a-field i))
           (b (parse-b-field i)))
      (make-my-struct a b))))

> (with-input (i "(a b) c") (read i))
(a b)
```
:::

#### with-output

```scheme def
(with-output (o output-spec) body ...)
(with-output (o) body ...)
```

`with-output` is a simple macro that wraps around `call-with-output`.
Interestingly, when its first argument is a list of one symbol, that symbol is used as both
input value for an `output-spec` as per `call-with-output` in the outer scope,
and as output binding for a resolved port in the inner scope,
allowing for seamless resolution of an `output-spec` designator around the inner scope.

::: tip Examples:
```scheme
;; same example as above using with-output
(def (pp-pair p (o #f))
  (with-output (o)
    (display "(" o)
    (write (car p) o)
    (display " . " o)
    (write (cdr p) o)
    (display ")" o)))

> (with-output (o #f) (writeln '(a 1 "foo") o))
"(a 1 \"foo\")\n"
```
:::

### Procedures

#### call-with-input

```scheme def
(def (call-with-input i f))
```

`call-with-input` creates an input port as designated by `input-spec`, then
calls the function `f` with that port as argument.

The `input-spec` is interpreted as follows:
- a port designates itself;
- the true value `#t` designates the `(current-input-port)`;
- a string designates a port to be open by passing it to `call-with-input-string`;
- a u8vector designates a port to be open by passing it to `call-with-input-u8vector`;
- a list designates the settings to pass to `call-with-input-file`;
- other values are invalid (a future version of Gerbil might accept additional values).

The result returned is that of the call to function `f`.

::: tip Examples:
```scheme
> (call-with-input "1 2" read)
1
> (call-with-input #u8(104 105) read-line)
"hi"
```
:::

`call-with-input` is a good helper for higher-order functions that themselves consume or wrap
the consumption of a character stream, and whose input is as a complete string or file as it is
a stream passed as part of larger parsing effort (with a port as an argument in the latter case).

::: tip Examples:
```scheme
;; parser for a datastructure
(def (parse-my-struct i)
  (call-with-input i
    (lambda (port)
      (let* ((a (parse-a-field port))
             (b (parse-b-field port)))
        (make-my-struct a b)))))
```
:::

#### call-with-output

```scheme def
(def (call-with-output o f))
```

`call-with-output` creates an output port as designated by `output-spec`, then
output content to it as designated by `content-spec`.

The `output-spec` is interpreted as follows:
- a port designates itself;
- the false value `#f` designates a fresh string output port,
  and the result returned is the final string content of the port;
- the true value `#t` designates the `(current-output-port)`;
- a string designates a pathname to be open using `call-with-output-file`;
- a list designates a list of settings to pass to `call-with-output-file`,
  such as `[path: "/tmp/foo" append: #t]`;
- other values are invalid (a future version of Gerbil might accept additional values).

The content is handled as per `output-contents`: a string is displayed, a byte array is written,
a procedure is called with the port as argument.

The result returned depends on the specified output:
typically, it's the result of the procedure passed as content
(or void if a string or byte array is passed as content);
but if the `output-spec` was false, a string containing the accumulated output is returned.

`output-contents` is notably useful as a helper within a function that
makes a port available to a consumer, e.g. by creating a port, using it once or several times
by calling output-contents, then closing it, such as `call-with-output`.

`call-with-output` is a good helper for higher-order functions that themselves produce or wrap
text content, and whose output is as often used standalone or transcluded as part of other functions
(with a port as an argument in the latter case).

::: tip Examples:
```scheme
;; printer for a pair p, with optional output-spec o
(def (pp-pair p (o #f))
  (call-with-output o
    (lambda (port)
      (display "(" port)
      (write (car p) port)
      (display " . " port)
      (write (cdr p) port)
      (display ")" port))))

> (pp-pair '(1 . "two"))
"(1 . \"two\")"
> (pp-pair '(1 . "two") #t)
(1 . "two")
> (call-with-output #f "hello")
"hello"
```
:::

#### char-port-eof?

```scheme def
(def (char-port-eof? in))
```

`char-port-eof?` is function that given a `port` that is an input-port for characters,
returns `#t` if that port is at the end of file, or else `#f`.

::: tip Examples:
```scheme
> (call-with-input-string "a" (lambda (port) (let* ((x (char-port-eof? port))
                                               (y (read-char port))
                                               (z (char-port-eof? port)))
                                          [x y z])))
(#f #\a #t)
```
:::

#### force-current-outputs

```scheme def
(def (force-current-outputs))
```

Force the `current-output-port` and the `current-error-port`.
Useful before you drop to a REPL, debugger or interactive prompt, or before you `exit` the program.

::: tip Examples:
```scheme
(force-current-outputs)
```
:::

#### output-contents

```scheme def
(def (output-contents contents (port (current-output-port))))
```

- `contents` — a string, byte array or procedure
- `port` — an output port -- optional, defaults to (current-output-port)

Write the contents into the port: If it's a string, `display` it;
if it's a u8vector, use `write-u8vector`; if it's a procedure, call it with the port as argument;
otherwise, throw an error. A u8vector needs a byte port, such as a file port:
writing one to a string port fails.

`output-contents` is notably useful as a helper within a function that
makes a port available to a consumer, e.g. by creating a port, using it once or several times
by calling output-contents, then closing it, such as `call-with-output`.

::: tip Examples:
```scheme
(def (create-foo contents)
  (call-with-output-file "/tmp/foo" (cut output-contents contents <>)))

> (call-with-output #f (cut output-contents "hi" <>))
"hi"
```
:::

#### read-all-as-lines

```scheme def
(def (read-all-as-lines
      port
      separator: (separator #\newline)
      include-separator?: (include-separator? #f)))
```

- `port` — input port to read from
- `separator` — character to consider line ending
- `include-separator?` — truth value, whether to include separator char in results

Reads all the contents of port *in* as a list of strings. The optional separator
related keyword parameters specify what is considered a line ending and whether
to include these separator characters in the line strings. Signals an error when
*in* can't be read.

::: tip Examples:
```scheme
> (call-with-input-string "a\nb\n" read-all-as-lines)
("a" "b")

> (with-input-from-string "aa:bb:cc:dd::ff"
    (lambda () (read-all-as-lines (current-input-port) separator: #\:)))
("aa" "bb" "cc" "dd" "" "ff")
```
:::

#### read-all-as-string

```scheme def
(def (read-all-as-string port))
```

- `port` — input port to read from

Reads all the contents of port *in*, returning a single string including all
newline characters, or `""` at end of file. Signals an error when *in* can't be read.

::: tip Examples:
```scheme
> (call-with-input-string "line one\nline two\n" read-all-as-string)
"line one\nline two\n"
```
:::

#### read-all-as-u8vector

```scheme def
(def (read-all-as-u8vector port (bufsize 8192)))
```

- `port` — input port to read from
- `bufsize` — buffer size, defaults to 8192 bytes

Reads all the contents of port *in*, returning a single u8vector. Signals
an error when *in* can't be read.

::: tip Examples:
```scheme nocheck
> (call-with-input-u8vector #u8(1 2 3) read-all-as-u8vector)
#u8(1 2 3)
> (u8vector-length (call-with-input-file "~/testing/nums.txt" read-all-as-u8vector))
10
```
:::

#### read-file-lines

```scheme def
(def read-file-lines read-file-string-list)
(read-file-lines path-or-settings)
```

Reads all lines of the file at *path* as a list of strings. Signals an error
when *path* can't be read. This is Gambit's `read-file-string-list`; see
[Filesystem devices](../../gambit-doc/ports.md#filesystem-devices) for the settings.

::: tip Examples:
```scheme nocheck
$ cat ~/testing/nums.txt    ; unix-like command-line
1
2
3
4
5

> (read-file-lines "~/testing/nums.txt")
("1" "2" "3" "4" "5")
> (map string->number (read-file-lines "~/testing/nums.txt"))
(1 2 3 4 5)

;; Advent of code 2018, problem 01a: Sum a file of around 1000 exact integer values.
$ head -n5 ~/dev/aoc18/01/input.txt
+12
-13
+17
+17
-10

> (apply + (map string->number (read-file-lines "~/dev/aoc18/01/input.txt")))
508
```
:::

#### read-password

```scheme def
(def (read-password (input (current-input-port)) (output (current-output-port))
                    prompt: (prompt "Password: ")))
```

Display *prompt* (unless it is `#f`) on *output*, then read a line from the
terminal *input* without echoing it, showing `*` for each character typed.
When `TERM` is `dumb` (as in Emacs), the line is read with echo turned off
instead.

::: tip Examples:
```scheme nocheck
> (def pass (read-password))
Password: ******
```
:::

#### write-file-lines

```scheme def
(def write-file-lines write-file-string-list)
(write-file-lines path-or-settings lines)
```

Write every entry of the list to the file, each followed by a newline.
This is Gambit's `write-file-string-list`; see
[Filesystem devices](../../gambit-doc/ports.md#filesystem-devices) for the settings.

::: tip Examples:
```scheme
(write-file-lines "/tmp/foo.txt" ["foo" "bar"])

$ cat /tmp/foo.txt    ; unix-like command-line
foo
bar

;; append with port settings
(write-file-lines [path: "/tmp/foo.txt" append: #t] ["baz"])
```
:::

#### writeln

```scheme def
(def (writeln x (port (current-output-port))))
```

Display a string representation of the Scheme `object` as per `write`, then display a line ending as
per `newline`, using the optional `port` which defaults to `(current-output-port)`, then force the output.

::: tip Examples:
```scheme
> (writeln ['a 1 "foo"]) ;; response is written, return value is (void), unwritten
(a 1 "foo")
> (with-output (o #f) (writeln '(a 1 "foo") o))
"(a 1 \"foo\")\n"
```
:::
