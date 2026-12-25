# Ports

<!-- Made by doc/gambit-doc.ss. Don't edit it: edit the text in src/gerbil/runtime/gambit, and run that again. -->

Input and output with ports: of objects, characters and bytes; files, processes, sockets, strings and vectors.

These primitives are available in the Gerbil prelude. See the [Gambit reference](../gambit.md) for related topics.

## I/O and ports

### Unidirectional and bidirectional ports

Unidirectional ports allow communication between a producer of
information and a consumer.  An input-port's producer is typically a
resource managed by the operating system (such as a file, a process or
a network connection) and the consumer is the Scheme program.  The
roles are reversed for an output-port.

Associated with each port are settings that affect I/O operations on
that port (encoding of characters to bytes, end-of-line encoding, type
of buffering, etc).  Port settings are specified when the port is
created.  Some port settings can be changed after a port is created.

Bidirectional ports, also called input-output-ports, allow
communication in both directions.  They are best viewed as an object
that groups two separate unidirectional ports (one in each direction).
Each direction has its own port settings and can be closed
independently from the other direction.

### Port classes

The four classes of ports listed below form an inheritance hierarchy.
Operations possible for a certain class of port are also possible for
the subclasses.  Only device-ports are connected to a device managed
by the operating system.  For instance it is possible to create ports
that behave as a FIFO where the Scheme program is both the producer
and consumer of information (possibly one thread is the producer and
another thread is the consumer).

1. An *object-port* (or simply a port) provides operations to read
   and write Scheme data (i.e. any Scheme object) to/from the port.  It
   also provides operations to force output to occur, to change the way
   threads block on the port, and to close the port.  Note that the class
   of objects for which write/read invariance is guaranteed depends on
   the particular class of port.
2. A *character-port* provides all the operations of an object-port,
   and also operations to read and write individual characters to/from
   the port.  When a Scheme object is written to a character-port, it is
   converted into the sequence of characters that corresponds to its
   external-representation.  When reading a Scheme object, an inverse
   conversion occurs.  Note that some Scheme objects do not have an
   external textual representation that can be read back.
3. A *byte-port* provides all the operations of a character-port, and
   also operations to read and write individual bytes to/from the port.
   When a character is written to a byte-port, some encoding of that
   character into a sequence of bytes will occur (for example,
   `#\newline` will be encoded as the 2 bytes CR-LF when using
   ISO-8859-1 character encoding and `cr-lf` end-of-line encoding, and
   a non-ASCII character will generate more than 1 byte when using UTF-8
   character encoding).  When reading a character, a similar decoding
   occurs.
4. A *device-port* provides all the operations of a byte-port, and
   also operations to control the operating system managed device (file,
   network connection, terminal, etc) that is connected to the port.

### Port settings

Some port settings are only valid for specific port classes whereas
some others are valid for all ports.  Port settings are specified when
a port is created.  The settings that are not specified will default
to some reasonable values.  Keyword objects are used to name the
settings to be set.  As a simple example, a device-port connected to
the file `"foo"` can be created using the call

```scheme
(open-input-file "foo")
```

This will use default settings for the character encoding, buffering,
etc.  When a specific character encoding is desired, such as UTF-16BE,
the port can be opened using the call

```scheme
(open-input-file (list path: "foo" char-encoding: 'UTF-16BE))
```

Here the argument of the procedure `open-input-file` has been
replaced by a *port settings list* which specifies the value of
each port setting that should not be set to the default value.  Note
that some port settings have no useful default and it is therefore
required to specify a value for them, such as the `path:` in the
case of the file opening procedures.  All port creation procedures
(i.e. named `open-...`) take a single argument that can either
be a port settings list or a value of a type that depends on the kind
of port being created (a path string for files, an IP port number for
socket servers, etc).

### Object-ports

#### Object-port settings

The following is a list of port settings that are valid for all types
of ports.

- `direction:` ( `input` | `output` | `input-output` )

  This setting controls the direction of the port.  The symbol
  `input` indicates a unidirectional input-port, the symbol
  `output` indicates a unidirectional output-port, and the symbol
  `input-output` indicates a bidirectional port.  The default
  value of this setting depends on the port creation procedure.
- `buffering:` ( `#f` | `#t` | `line` )

  This setting controls the buffering of the port.  To set each
  direction separately the keywords `input-buffering:` and
  `output-buffering:` must be used instead of `buffering:`.
  The value `#f` selects unbuffered I/O, the value `#t`
  selects fully buffered I/O, and the symbol `line` selects line
  buffered I/O (the output buffer is drained when a `#\newline`
  character is written).  Line buffered I/O only applies to
  character-ports.  The default value of this setting is operating
  system dependent except consoles which are unbuffered.

#### Object-port operations

##### input-port? output-port? port?

```scheme def
(input-port? obj)
(output-port? obj)
(port? obj)
```

The procedure `input-port?` returns `#t` when *obj* is a
unidirectional input-port or a bidirectional port and `#f`
otherwise.

The procedure `output-port?` returns `#t` when *obj* is a
unidirectional output-port or a bidirectional port and `#f`
otherwise.

The procedure `port?` returns `#t` when *obj* is a port
(either unidirectional or bidirectional) and `#f` otherwise.

For example:

```scheme
> (input-port? (current-input-port))
#t
> (call-with-input-string "some text" output-port?)
#f
> (port? (current-output-port))
#t
```

##### read

```scheme def
(read [port])
```

This procedure reads and returns the next Scheme datum from the
input-port *port*.  The end-of-file object is returned when the
end of the stream is reached.  If it is not specified, *port*
defaults to the current input-port.

For example:

```scheme
> (call-with-input-string "some text" read)
some
> (call-with-input-string "" read)
#!eof
```

##### read-all

```scheme def
(read-all [port [reader]])
```

This procedure repeatedly calls the procedure *reader* with
*port* as the sole argument and accumulates a list of each value
returned up to the end-of-file object.  The procedure `read-all`
returns the accumulated list without the end-of-file object.  If it is
not specified, *port* defaults to the current input-port.  If it
is not specified, *reader* defaults to the procedure `read`.

For example:

```scheme
> (call-with-input-string "3,2,1\ngo!" read-all)
(3 ,2 ,1 go!)
> (call-with-input-string "3,2,1\ngo!"
                          (lambda (p) (read-all p read-char)))
(#\3 #\, #\2 #\, #\1 #\newline #\g #\o #\!)
> (call-with-input-string "3,2,1\ngo!"
                          (lambda (p) (read-all p read-line)))
("3,2,1" "go!")
```

##### write

```scheme def
(write obj [port])
```

This procedure writes the Scheme datum *obj* to the output-port
*port* and the value returned is unspecified.  If it is not
specified, *port* defaults to the current output-port.

For example:

```scheme
> (write (list 'compare (list 'quote '@x) 'and (list 'unquote '@x))) 
(compare '@x and , @x)>
```

##### newline

```scheme def
(newline [port])
```

This procedure writes an “object separator” to the output-port
*port* and the value returned is unspecified.  The separator
ensures that the next Scheme datum written with the `write`
procedure will not be confused with the latest datum that was written.
On character-ports this is done by writing the character
`#\newline`.  On ports where successive objects are implicitly
distinct (such as “vector ports”) this procedure does nothing.

Regardless of the class of a port *p* and assuming that the
external textual representation of the object *x* is readable, the
expression `(begin (write x p) (newline p))`
will write to *p* a representation of *x* that can be read
back with the procedure `read`.  If it is not specified,
*port* defaults to the current output-port.

For example:

```scheme
> (begin (write 123) (newline) (write 456) (newline))
123
456
```

##### force-output

```scheme def
(force-output [port [level]])
```

The procedure `force-output` causes the data that was written to
the output-port *port* to be moved closer to its destination
according to *level*, an exact integer in the range 0 to 2.  If
*port* is not specified, the current output-port is used.  If
*level* is not specified, it defaults to 0.  Values of *level*
above 0 are equivalent to *level* = 0 except for device ports as
explained below.

When *level* is 0, the output buffers of *port* which are
managed in the Scheme process are drained (i.e.  the output operation
that was delayed due to buffering is actually performed).  In the case
of a device port the data is passed to the operating system and it
becomes its responsibility to transmit the data to the device.  The
operating system may implement its own buffering approach which delays
the transmission of the data to the device.

When *level* is 1, in addition to the operations for *level* =
0 and if the operating system supports the functionality, the
operating system is requested to transmit the data to the device.  On
UNIX this corresponds to a `fsync` system call.

When *level* is 2, in addition to the operations for *level* =
1 and if the operating system supports the functionality, the
operating system is requested to wait until the device reports that
the data was saved by the device (e.g. actually written to disk in the
case of a file).  This operation can take a long time on some
operating systems.  On macOS this corresponds to a `fcntl`
system call with operation `F_FULLFSYNC`.

For example:

```scheme nocheck
> (define p (open-tcp-client "www.iro.umontreal.ca:80"))
> (display "GET /\n" p)
> (force-output p)
> (read-line p)
"<!DOCTYPE HTML PUBLIC \"-//W3C//DTD HTML 4.01 Transitional//EN\""
```

##### close-input-port close-output-port close-port

```scheme def
(close-input-port port)
(close-output-port port)
(close-port port)
```

The *port* argument of these procedures must be a unidirectional
or a bidirectional port.  For all three procedures the value returned
is unspecified.

The procedure `close-input-port` closes the input-port side of
*port*, which must not be a unidirectional output-port.

The procedure `close-output-port` closes the output-port side of
*port*, which must not be a unidirectional input-port.  The ouput
buffers are drained before *port* is closed.

The procedure `close-port` closes all sides of the *port*.
Unless *port* is a unidirectional input-port, the output buffers
are drained before *port* is closed.

For example:

```scheme nocheck
> (define p (open-tcp-client "www.iro.umontreal.ca:80"))
> (display "GET /\n" p)
> (close-output-port p)
> (read-line p)
"<!DOCTYPE HTML PUBLIC \"-//W3C//DTD HTML 4.01 Transitional//EN\""
```

##### input-port-timeout-set! output-port-timeout-set!

```scheme def
(input-port-timeout-set! port timeout [thunk])
(output-port-timeout-set! port timeout [thunk])
```

When a thread tries to perform an I/O operation on a port, the
requested operation may not be immediately possible and the thread
must wait.  For example, the thread may be trying to read a line of
text from the console and the user has not typed anything yet, or the
thread may be trying to write to a network connection faster than the
network can handle.  In such situations the thread normally blocks
until the operation becomes possible.

It is sometimes necessary to guarantee that the thread will not block
too long.  For this purpose, to each input-port and output-port is
attached a *timeout* and *timeout-thunk*.  The timeout
indicates the point in time beyond which the thread should stop
waiting on an input and output operation respectively.  When the
timeout is reached, the thread calls the port's timeout-thunk.  If the
timeout-thunk returns `#f` the thread abandons trying to perform
the operation (in the case of an input operation an end-of-file is
read and in the case of an output operation an exception is raised).
Otherwise, the thread will block again waiting for the operation to
become possible (note that if the port's timeout has not changed the
thread will immediately call the timeout-thunk again).

The procedure `input-port-timeout-set!` sets the timeout of the
input-port *port* to *timeout* and the timeout-thunk to
*thunk*.  The procedure `output-port-timeout-set!` sets the
timeout of the output-port *port* to *timeout* and the
timeout-thunk to *thunk*.  If it is not specified, the *thunk*
defaults to a thunk that returns `#f`.  The *timeout* is
either a time object indicating an absolute point in time, or it is a
real number which indicates the number of seconds relative to the
moment the procedure is called.  For both procedures the value
returned is unspecified.

When a port is created the timeout is set to infinity (`+inf.0`).
This causes the thread to wait as long as needed for the operation to
become possible.  Setting the timeout to a point in the past
(`-inf.0`) will cause the thread to attempt the I/O operation and
never block (i.e. the timeout-thunk is called if the operation is not
immediately possible).

The following example shows how to cause the REPL to terminate
when the user does not enter an expression within the next 60 seconds.

```scheme nocheck
> (input-port-timeout-set! (repl-input-port) 60)
>
*** EOF again to exit
```

### Character-ports

#### Character-port settings

The following is a list of port settings that are valid for
character-ports.

- `readtable:` *readtable*

  This setting determines the readtable attached to the character-port.
  To set each direction separately the keywords `input-readtable:`
  and `output-readtable:` must be used instead of
  `readtable:`.  Readtables control the external textual
  representation of Scheme objects, that is the encoding of Scheme
  objects using characters.  The behavior of the `read` procedure
  depends on the port's input-readtable and the behavior of the
  procedures `write`, `pretty-print`, and related procedures
  is affected by the port's output-readtable.  The default value of this
  setting is the value bound to the parameter object
  `current-readtable`.
- `output-width:` *positive-integer*

  This setting indicates the width of the character output-port in
  number of characters.  This information is used by the pretty-printer.
  The default value of this setting is 80.

#### Character-port operations

##### input-port-line input-port-column output-port-line output-port-column

```scheme def
(input-port-line port)
(input-port-column port)
(output-port-line port)
(output-port-column port)
```

The current character location of a character input-port is the
location of the next character to read.  The current character
location of a character output-port is the location of the next
character to write.  Location is denoted by a line number (the first
line is line 1) and a column number, that is the location on the
current line (the first column is column 1).  The procedures
`input-port-line` and `input-port-column` return the line
location and the column location respectively of the character
input-port *port*.  The procedures `output-port-line` and
`output-port-column` return the line location and the column
location respectively of the character output-port *port*.

For example:

```scheme
> (call-with-output-string
    (lambda (p)
      (display "abc\n123def" p)
      (write (list (output-port-line p) (output-port-column p))
             p)))
"abc\n123def(2 7)"
```

##### output-port-width

```scheme def
(output-port-width port)
```

This procedure returns the width, in characters, of the character
output-port *port*.  The value returned is the port's output-width
setting.

For example:

```scheme
> (output-port-width (repl-output-port))
80
```

##### read-char

```scheme def
(read-char [port])
```

This procedure reads the character input-port *port* and returns
the character at the current character location and advances the
current character location to the next character, unless the
*port* is already at end-of-file in which case `read-char`
returns the end-of-file object.  If it is not specified, *port*
defaults to the current input-port.

For example:

```scheme
> (call-with-input-string
    "some text"
    (lambda (p)
      (let ((a (read-char p))) (list a (read-char p)))))
(#\s #\o)
> (call-with-input-string "" read-char)
#!eof
```

##### peek-char

```scheme def
(peek-char [port])
```

This procedure returns the same result as `read-char` but it does
not advance the current character location of the input-port
*port*.  If it is not specified, *port* defaults to the
current input-port.

For example:

```scheme
> (call-with-input-string
    "some text"
    (lambda (p)
      (let ((a (peek-char p))) (list a (read-char p)))))
(#\s #\s)
> (call-with-input-string "" peek-char)
#!eof
```

##### write-char

```scheme def
(write-char char [port])
```

This procedure writes the character *char* to the character
output-port *port* and advances the current character location of
that output-port.  The value returned is unspecified.  If it is not
specified, *port* defaults to the current output-port.

For example:

```scheme
> (write-char #\=)
=>
```

##### read-line

```scheme def
(read-line [port [separator [include-separator? [max-length]]]])
```

This procedure reads characters from the character input-port
*port* until a specific *separator* or the end-of-file is
encountered and returns a string containing the sequence of characters
read.  If it is specified, *max-length* must be a nonnegative
exact integer and it places an upper limit on the number of characters
that are read.

The *separator* is included at the end of the string only
if it was the last character read and *include-separator?* is not
`#f`.  The *separator* must be a character or `#f` (in
which case all the characters until the end-of-file are read).  If it
is not specified, *port* defaults to the current input-port.  If
it is not specified, *separator* defaults to `#\newline`.  If
it is not specified, *include-separator?* defaults to `#f`.

For example:

```scheme nocheck
> (define (split sep)
    (lambda (str)
      (call-with-input-string
        str
        (lambda (p)
          (read-all p (lambda (p) (read-line p sep)))))))
> ((split #\,) "a,b,c")
("a" "b" "c")
> (map (split #\,)
       (call-with-input-string "1,2,3\n4,5"
                               (lambda (p) (read-all p read-line))))
(("1" "2" "3") ("4" "5"))
> (read-line (current-input-port) #\newline #f 2)1234
"12"
> 34
```

##### read-substring write-substring

```scheme def
(read-substring string start end [port [need]])
(write-substring string start end [port])
```

These procedures support bulk character I/O.  The part of the string
*string* starting at index *start* and ending just before
index *end* is used as a character buffer that will be the target
of `read-substring` or the source of the `write-substring`.
The `read-substring` also accepts a *need* parameter which
must be a nonnegative fixnum.  Up to *end*-*start* characters
will be transferred.  The number of characters transferred, possibly
zero, is returned by these procedures.  Fewer characters will be read
by `read-substring` if an end-of-file is read, or a timeout
occurs before all the requested characters are transferred and the
timeout thunk returns `#f` (see the procedure
`input-port-timeout-set!`), or *need* is specified and at
least that many characters have been read (in other words the
procedure does not block for more characters but may transfer more
characters if they are immediately available).  Fewer characters will
be written by `write-substring` if a timeout occurs before all
the requested characters are transferred and the timeout thunk returns
`#f` (see the procedure `output-port-timeout-set!`).  If it
is not specified, *port* defaults to the current input-port and
current output-port respectively.

For example:

```scheme nocheck
> (define s (make-string 10 #\x))
> (read-substring s 2 5)123456789
3
> 456789
> s
"xx123xxxxx"
> (read-substring s 2 10 (current-input-port) 3)abcd
5
> s
"xxabcd\nxxx"
```

##### input-port-readtable output-port-readtable

```scheme def
(input-port-readtable port)
(output-port-readtable port)
```

These procedures return the readtable attached to the character-port
*port*.  The *port* parameter of `input-port-readtable`
must be an input-port.  The *port* parameter of
`output-port-readtable` must be an output-port.

##### input-port-readtable-set! output-port-readtable-set!

```scheme def
(input-port-readtable-set! port readtable)
(output-port-readtable-set! port readtable)
```

These procedures change the readtable attached to the character-port
*port* to the readtable *readtable*.  The *port* parameter
of `input-port-readtable-set!`  must be an input-port.  The
*port* parameter of `output-port-readtable-set!` must be an
output-port.  The value returned is unspecified.

### Byte-ports

#### Byte-port settings

The following is a list of port settings that are valid for
byte-ports.

- `char-encoding:` *encoding*

  This setting controls the character encoding of the byte-port.  For
  bidirectional byte-ports, the character encoding for input and output
  is set.  To set each direction separately the keywords
  `input-char-encoding:` and `output-char-encoding:` must be
  used instead of `char-encoding:`.  The default value of this
  setting depends on how the runtime system was configured but typically
  UTF-8 is used.  The default can be overridden through various runtime
  options (see [Runtime options](runtime-options.md#runtime-options)), such as `-:file-settings=...`
  and `-:io-settings=...`.  The following encodings are supported:

  - `ISO-8859-1`: ISO-8859-1 character encoding.  Each character is encoded by a single byte.
    Only Unicode characters with a code in the range 0 to 255 are allowed.
  - `ASCII`: ASCII character encoding.  Each character is encoded by a single byte.
    In principle only Unicode characters with a code in the range 0 to 127
    are allowed but most types of ports treat this exactly like `ISO-8859-1`.
  - `UTF-8`: UTF-8 character encoding.  Each character is encoded by a sequence of one
    to four bytes.  The minimum length UTF-8 encoding is used.  If a BOM is
    needed at the beginning of the stream then it must be explicitly
    written.
  - `UTF-16`: UTF-16 character encoding.  Each character is encoded by one or two 16
    bit integers (2 or 4 bytes).  The 16 bit integers may be encoded using
    little-endian encoding or big-endian encoding.  If the port is an
    input-port and the first two bytes read are a BOM (“Byte Order Mark”
    character with hexadecimal code FEFF) then the BOM will be discarded
    and the endianness will be set accordingly, otherwise the endianness
    depends on the operating system and how the Gambit runtime was
    compiled.  If the port is an output-port then a BOM will be output at
    the beginning of the stream and the endianness depends on the
    operating system and how the Gambit runtime was compiled.
  - `UTF-16LE`: UTF-16 character encoding with little-endian endianness.  It is like
    `UTF-16` except the endianness is set to little-endian and there is no
    BOM processing.  If a BOM is needed at the beginning of the stream
    then it must be explicitly written.
  - `UTF-16BE`: UTF-16 character encoding with big-endian endianness.  It is like
    `UTF-16LE` except the endianness is set to big-endian.
  - `UTF / UTF-fallback-ASCII / UTF-fallback-ISO-8859-1 / UTF-fallback-UTF-16 / UTF-fallback-UTF-16LE / UTF-fallback-UTF-16BE`: These encodings combine the UTF-8 and UTF-16 encodings.  When one of
    these character encodings is used for an output port, characters will
    be encoded using the UTF-8 encoding.  The first character, if there is
    one, is prefixed with a UTF-8 BOM (the three byte sequence EF BB BF in
    hexadecimal).  When one of these character encodings is used for an
    input port, the character encoding depends on the first few bytes.  If
    the first bytes of the stream are a UTF-16LE BOM (FF FE in
    hexadecimal), or a UTF-16BE BOM (FE FF in hexadecimal), or a UTF-8 BOM
    (EF BB BF in hexadecimal), then the BOM is discarded and the remaining
    bytes of the stream are decoded using the corresponding character
    encoding.  If a BOM is not present, then the stream is decoded using
    the fallback encoding specified.  The encoding `UTF` is a synonym
    for `UTF-fallback-UTF-8`.  Note that the `UTF` character
    encoding for input will correctly handle streams produced using the
    encodings `UTF`, `UTF-8`, `UTF-16`, `ASCII`, and
    if an explicit BOM is output, the encodings `UTF-16LE`, and
    `UTF-16BE`.
  - `UCS-2`: UCS-2 character encoding.  Each character is encoded by a 16 bit
    integer (2 bytes).  The 16 bit integers may be encoded using
    little-endian encoding or big-endian encoding.  If the port is an
    input-port and the first two bytes read are a BOM (“Byte Order Mark”
    character with hexadecimal code FEFF) then the BOM will be discarded
    and the endianness will be set accordingly, otherwise the endianness
    depends on the operating system and how the Gambit runtime was
    compiled.  If the port is an output-port then a BOM will be output at
    the beginning of the stream and the endianness depends on the
    operating system and how the Gambit runtime was compiled.
  - `UCS-2LE`: UCS-2 character encoding with little-endian endianness.  It is like
    `UCS-2` except the endianness is set to little-endian and there is no
    BOM processing.  If a BOM is needed at the beginning of the stream
    then it must be explicitly written.
  - `UCS-2BE`: UCS-2 character encoding with big-endian endianness.  It is like
    `UCS-2LE` except the endianness is set to big-endian.
  - `UCS-4`: UCS-4 character encoding.  Each character is encoded by a 32 integer
    (4 bytes).  The 32 bit integers may be encoded using little-endian
    encoding or big-endian encoding.  If the port is an input-port and the
    first four bytes read are a BOM (“Byte Order Mark” character with
    hexadecimal code 0000FEFF) then the BOM will be discarded and the
    endianness will be set accordingly, otherwise the endianness depends
    on the operating system and how the Gambit runtime was compiled.  If
    the port is an output-port then a BOM will be output at the beginning
    of the stream and the endianness depends on the operating system and
    how the Gambit runtime was compiled.
  - `UCS-4LE`: UCS-4 character encoding with little-endian endianness.  It is like
    `UCS-4` except the endianness is set to little-endian and there is no
    BOM processing.  If a BOM is needed at the beginning of the stream
    then it must be explicitly written.
  - `UCS-4BE`: UCS-4 character encoding with big-endian endianness.  It is like
    `UCS-4LE` except the endianness is set to big-endian.
- `char-encoding-errors:` ( `#f` | `#t` )

  This setting controls whether illegal character encodings are silently
  replaced with the Unicode character #xfffd (replacement character) or
  raise an error.  To set each direction separately the keywords
  `input-char-encoding-errors:` and
  `output-char-encoding-errors:` must be used instead of
  `char-encoding-errors:`.  The default value of this setting is
  `#t`.
- `eol-encoding:` *encoding*

  This setting controls the end-of-line encoding of the byte-port.  To
  set each direction separately the keywords `input-eol-encoding:`
  and `output-eol-encoding:` must be used instead of
  `eol-encoding:`.  The default value of this setting is operating
  system dependent, but this can be overridden through the runtime
  options (see [Runtime options](runtime-options.md#runtime-options)).  Note that for output-ports the
  end-of-line encoding is applied before the character encoding, and for
  input-ports it is applied after.  The following encodings are
  supported:

  - `lf`: For an output-port, writing a `#\newline` character outputs a
    `#\linefeed` character to the stream (Unicode character code 10).
    For an input-port, a `#\newline` character is read when a
    `#\linefeed` character is encountered on the stream.  Note that
    `#\linefeed` and `#\newline` are two names for the same
    character, so this end-of-line encoding is actually the identity
    function.  Text files created by UNIX applications typically use this
    end-of-line encoding.
  - `cr`: For an output-port, writing a `#\newline` character outputs a
    `#\return` character to the stream (Unicode character code 13).
    For an input-port, a `#\newline` character is read when a
    `#\linefeed` character or a `#\return` character is
    encountered on the stream.  Text files created by Classic Mac OS
    applications typically use this end-of-line encoding.
  - `cr-lf`: For an output-port, writing a `#\newline` character outputs to
    the stream a `#\return` character followed by a `#\linefeed`
    character.  For an input-port, a `#\newline` character is read
    when a `#\linefeed` character or a `#\return` character is
    encountered on the stream.  Moreover, if this character is immediately
    followed by the opposite character (`#\linefeed` followed by
    `#\return` or `#\return` followed by `#\linefeed`) then
    the second character is ignored.  In other words, all four possible
    end-of-line encodings are read as a single `#\newline` character.
    Text files created by DOS and Microsoft Windows applications typically
    use this end-of-line encoding.

#### Byte-port operations

##### read-u8 peek-u8

```scheme def
(read-u8 [port])
(peek-u8 [port])
```

These procedures read the byte input-port *port* and return the
byte at the current byte location unless the *port* is already at
end-of-file in which case the end-of-file object is returned.  If the
end-of-file is not reached then the procedure `read-u8` advances
the current byte location to the next byte.  The procedure
`peek-u8` does not advance the port's current byte location.  If
it is not specified, *port* defaults to the current input-port.

One way to ensure that the port's input character buffer is empty is
to call `peek-u8` strictly before any use of the port in a character
input operation (i.e. a call to the procedures `read`,
`read-char`, `peek-char`, etc).  Alternatively
`input-port-characters-buffered` can be used to get the number of
characters in the port's input character buffer, and to empty the
buffer with calls to `read-char` or `read-substring`.

For example:

```scheme
> (call-with-input-u8vector
    '#u8(11 22 33 44)
    (lambda (p)
      (let ((a (read-u8 p))) (list a (read-u8 p)))))
(11 22)
> (call-with-input-u8vector '#u8() read-u8)
#!eof
> (with-input-from-u8vector '#u8(1 5) (lambda () (+ (peek-u8) (peek-u8))))
2
```

##### write-u8

```scheme def
(write-u8 n [port])
```

This procedure writes the byte *n* to the byte output-port
*port* and advances the current byte location of that output-port.
The value returned is unspecified.  If it is not specified, *port*
defaults to the current output-port.

For example:

```scheme
> (call-with-output-u8vector (lambda (p) (write-u8 33 p)))
#u8(33)
```

##### read-subu8vector write-subu8vector

```scheme def
(read-subu8vector u8vector start end [port [need]])
(write-subu8vector u8vector start end [port])
```

These procedures support bulk byte I/O.  The part of the u8vector
*u8vector* starting at index *start* and ending just before
index *end* is used as a byte buffer that will be the target of
`read-subu8vector` or the source of the `write-subu8vector`.
The `read-subu8vector` also accepts a *need* parameter which
must be a nonnegative fixnum.  Up to *end*-*start* bytes will
be transferred.  The number of bytes transferred, possibly zero, is
returned by these procedures.  Fewer bytes will be read by
`read-subu8vector` if an end-of-file is read, or a timeout occurs
before all the requested bytes are transferred and the timeout thunk
returns `#f` (see the procedure `input-port-timeout-set!`),
or *need* is specified and at least that many bytes have been read
(in other words the procedure does not block for more bytes but may
transfer more bytes if they are immediately available).  Fewer bytes
will be written by `write-subu8vector` if a timeout occurs before
all the requested bytes are transferred and the timeout thunk returns
`#f` (see the procedure `output-port-timeout-set!`).  If it
is not specified, *port* defaults to the current input-port and
current output-port respectively.

The procedure `read-subu8vector` must be called before any use of
the port in a character input operation (i.e. a call to the procedures
`read`, `read-char`, `peek-char`, etc) because
otherwise the character-stream and byte-stream may be out of sync due
to the port buffering.

For example:

```scheme nocheck
> (define v (make-u8vector 10))
> (read-subu8vector v 2 5)123456789
3
> 456789
> v
#u8(0 0 49 50 51 0 0 0 0 0)
> (read-subu8vector v 2 10 (current-input-port) 3)abcd
5
> v
#u8(0 0 97 98 99 100 10 0 0 0)
```

### Device-ports

#### Filesystem devices

##### open-file open-input-file open-output-file …

```scheme def
(open-file path-or-settings)
(open-input-file path-or-settings)
(open-output-file path-or-settings)
(call-with-input-file path-or-settings proc)
(call-with-output-file path-or-settings proc)
(with-input-from-file path-or-settings thunk)
(with-output-to-file path-or-settings thunk)
```

All of these procedures create a port to interface to a byte-stream
device (such as a file, console, serial port, named pipe, etc) whose
name is given by a path of the filesystem.  The `direction:`
setting will default to the value `input` for the procedures
`open-input-file`, `call-with-input-file` and
`with-input-from-file`, to the value `output` for the
procedures `open-output-file`, `call-with-output-file` and
`with-output-to-file`, and to the value `input-output` for
the procedure `open-file`.

The procedures `open-file`, `open-input-file` and
`open-output-file` return the port that is created.  The
procedures `call-with-input-file` and
`call-with-output-file` call the procedure *proc* with the
port as single argument, and then return the value(s) of this call
after closing the port.  The procedures `with-input-from-file`
and `with-output-to-file` dynamically bind the current input-port
and current output-port respectively to the port created for the
duration of a call to the procedure *thunk* with no argument.  The
value(s) of the call to *thunk* are returned after closing the
port.

The first argument of these procedures is either a string denoting a
filesystem path or a list of port settings which must contain a
`path:` setting.  Here are the settings allowed in addition to
the generic settings of byte-ports:

- `path:` *string*

  This setting indicates the location of the file in the filesystem.
  There is no default value for this setting.
- `append:` ( `#f` | `#t` )

  This setting controls whether output will be added to the end of the
  file.  This is useful for writing to log files that might be open by
  more than one process.  The default value of this setting is
  `#f`.
- `create:` ( `#f` | `#t` | `maybe` )

  This setting controls whether the file will be created when it is
  opened.  A setting of `#f` requires that the file exist
  (otherwise an exception is raised).  A setting of `#t` requires
  that the file does not exist (otherwise an exception is raised).  A
  setting of `maybe` will create the file if it does not exist.
  The default value of this setting is `maybe` for output-ports and
  `#f` for input-ports and bidirectional ports.
- `permissions:` *12-bit-exact-integer*

  This setting controls the UNIX permissions that will be attached to
  the file if it is created.  The default value of this setting is
  `#o666`.
- `truncate:` ( `#f` | `#t` )

  This setting controls whether the file will be truncated when it is
  opened.  For input-ports and bidirectional ports, the default value of
  this setting is `#f`.  For output-ports, the default value of
  this setting is `#t` when the `append:` setting is `#f`,
  and `#f` otherwise.

For example:

```scheme
> (with-output-to-file
    (list path: "nofile"
          create: #f)
    (lambda ()
      (display "hello world!\n")))
*** ERROR IN (console)@1.1 -- No such file or directory
(with-output-to-file '(path: "nofile" create: #f) '#<procedure #2>)
```

##### input-port-byte-position output-port-byte-position

```scheme def
(input-port-byte-position port [position [whence]])
(output-port-byte-position port [position [whence]])
```

When called with a single argument these procedures return the byte
position where the next I/O operation would take place in the file
attached to the given *port* (relative to the beginning of the
file).  When called with two or three arguments, the byte position for
subsequent I/O operations on the given *port* is changed to
*position*, which must be an exact integer.  When *whence* is
omitted or is 0, the *position* is relative to the beginning of
the file.  When *whence* is 1, the *position* is relative to
the current byte position of the file.  When *whence* is 2, the
*position* is relative to the end of the file.  The return value
is the new byte position.  On most operating systems the byte position
for reading and writing of a given bidirectional port are the same.

When `input-port-byte-position` is called to change the byte
position of an input-port, all input buffers will be flushed so that
the next byte read will be the one at the given position.

When `output-port-byte-position` is called to change the byte
position of an output-port, there is an implicit call to
`force-output` before the position is changed.

For example:

```scheme
> (define p  ; p is an input-output-port
    (open-file '(path: "test" char-encoding: ISO-8859-1 create: maybe)))
> (list (input-port-byte-position p) (output-port-byte-position p))
(0 0)
> (display "abcdefghij\n" p)
> (list (input-port-byte-position p) (output-port-byte-position p))
(0 0)
> (force-output p)
> (list (input-port-byte-position p) (output-port-byte-position p))
(11 11)
> (input-port-byte-position p 2)
2
> (list (input-port-byte-position p) (output-port-byte-position p))
(2 2)
> (peek-char p)
#\c
> (list (input-port-byte-position p) (output-port-byte-position p))
(11 11)
> (output-port-byte-position p -7 2)
4
> (list (input-port-byte-position p) (output-port-byte-position p))
(4 4)
> (write-char #\! p)
> (list (input-port-byte-position p) (output-port-byte-position p))
(4 4)
> (force-output p)
> (list (input-port-byte-position p) (output-port-byte-position p))
(5 5)
> (input-port-byte-position p 1)
1
> (read p)
bcd!fghij
```

#### Process devices

##### open-process open-input-process open-output-process …

```scheme def
(open-process path-or-settings)
(open-input-process path-or-settings)
(open-output-process path-or-settings)
(call-with-input-process path-or-settings proc)
(call-with-output-process path-or-settings proc)
(with-input-from-process path-or-settings thunk)
(with-output-to-process path-or-settings thunk)
```

All of these procedures start a new operating system process and
create a bidirectional port which allows communication with that
process on its standard input and standard output.  The
`direction:` setting will default to the value `input` for
the procedures `open-input-process`,
`call-with-input-process` and `with-input-from-process`, to
the value `output` for the procedures `open-output-process`,
`call-with-output-process` and `with-output-to-process`, and
to the value `input-output` for the procedure
`open-process`.  If the `direction:` setting is
`input`, the output-port side is closed.  If the
`direction:` setting is `output`, the input-port side is
closed.

The procedures `open-process`, `open-input-process` and
`open-output-process` return the port that is created.  The
procedures `call-with-input-process` and
`call-with-output-process` call the procedure *proc* with the
port as single argument, and then return the value(s) of this call
after closing the port and waiting for the process to terminate.  The
procedures `with-input-from-process` and
`with-output-to-process` dynamically bind the current input-port
and current output-port respectively to the port created for the
duration of a call to the procedure *thunk* with no argument.  The
value(s) of the call to *thunk* are returned after closing the
port and waiting for the process to terminate.

The first argument of this procedure is either a string denoting a
filesystem path of an executable program or a list of port settings
which must contain a `path:` setting.  Here are the settings
allowed in addition to the generic settings of byte-ports:

- `path:` *string*

  This setting indicates the location of the executable program in the
  filesystem.  There is no default value for this setting.
- `arguments:` *list-of-strings*

  This setting indicates the string arguments that are passed to the
  program.  The default value of this setting is the empty list (i.e. no
  arguments).
- `environment:` *list-of-strings*

  This setting indicates the set of environment variable bindings that
  the process receives.  Each element of the list is a string of the
  form “`VAR=VALUE`”, where `VAR` is the
  name of the variable and `VALUE` is its binding.  When
  *list-of-strings* is `#f`, the process inherits the
  environment variable bindings of the Scheme program.  The default
  value of this setting is `#f`.
- `directory:` *dir*

  This setting indicates the current working directory of the process.
  When *dir* is `#f`, the process uses the value of
  `(current-directory)`.  The default value of this setting is
  `#f`.
- `stdin-redirection:` ( `#f` | `#t` )

  This setting indicates how the standard input of the process is
  redirected.  A setting of `#t` will redirect the standard input
  from the process-port (i.e. what is written to the process-port will
  be available on the standard input).  A setting of `#f` will
  leave the standard input as-is, which typically results in input
  coming from the console.  The default value of this setting is
  `#t`.
- `stdout-redirection:` ( `#f` | `#t` )

  This setting indicates how the standard output of the process is
  redirected.  A setting of `#t` will redirect the standard output
  to the process-port (i.e. all output to standard output can be read
  from the process-port).  A setting of `#f` will leave the
  standard output as-is, which typically results in the output going to
  the console.  The default value of this setting is `#t`.
- `stderr-redirection:` ( `#f` | `#t` )

  This setting indicates how the standard error of the process is
  redirected.  A setting of `#t` will redirect the standard error
  to the process-port (i.e. all output to standard error can be read
  from the process-port).  A setting of `#f` will leave the
  standard error as-is, which typically results in error messages being
  output to the console.  The default value of this setting is
  `#f`.
- `pseudo-terminal:` ( `#f` | `#t` )

  This setting applies to UNIX.  It indicates what type of device will
  be bound to the process' standard input and standard output.  A
  setting of `#t` will use a pseudo-terminal device (this is a
  device that behaves like a tty device even though there is no real
  terminal or user directly involved).  A setting of `#f` will use
  a pair of pipes.  The difference is important for programs which
  behave differently when they are used interactively, for example
  shells.  The default value of this setting is `#f`.
- `show-console:` ( `#f` | `#t` )

  This setting applies to Microsoft Windows.  It controls whether the
  process' console window will be hidden or visible.  The default value
  of this setting is `#t` (i.e. show the console window).

For example:

```scheme nocheck
> (with-input-from-process "date" read-line)
"Sun Jun 14 15:06:41 EDT 2009"
> (define p (open-process (list path: "ls"
                                arguments: '("../examples"))))
> (read-line p)
"README"
> (read-line p)
"Xlib-simple"
> (close-port p)
> (define p (open-process "/usr/bin/dc"))
> (display "2 100 ^ p\n" p)
> (force-output p)
> (read-line p)
"1267650600228229401496703205376"
```

##### process-pid

```scheme def
(process-pid process-port)
```

This procedure returns the PID (Process Identifier) of the process of
*process-port*.  The PID is a small exact integer.

For example:

```scheme nocheck
> (let ((p (open-process "sort")))
    (process-pid p))
318
```

##### process-status

```scheme def
(process-status process-port [timeout [timeout-val]])
```

This procedure causes the current thread to wait until the process of
*process-port* terminates (normally or not) or until the timeout
is reached if *timeout* is supplied.  If the timeout is reached,
*process-status* returns *timeout-val* if it is supplied,
otherwise an unterminated-process-exception object is raised.  The
procedure returns the process exit status as encoded by the operating
system.  Typically, if the process exited normally the return value is
the process exit status multiplied by 256.

For example:

```scheme
> (let ((p (open-process "sort")))
    (for-each (lambda (x) (pretty-print x p))
              '(22 11 33))
    (close-output-port p)
    (let ((r (read-all p)))
      (close-input-port p)
      (list (process-status p) r)))
(0 (11 22 33))
```

##### unterminated-process-exception? unterminated-process-exception-procedure unterminated-process-exception-arguments

```scheme def
(unterminated-process-exception? obj)
(unterminated-process-exception-procedure exc)
(unterminated-process-exception-arguments exc)
```

Unterminated-process-exception objects are raised when a call to the
`process-status` procedure reaches its timeout before the target
process terminates and a timeout-value parameter is not specified.
The parameter *exc* must be an unterminated-process-exception
object.

The procedure `unterminated-process-exception?` returns
`#t` when *obj* is an unterminated-process-exception
object and `#f` otherwise.

The procedure `unterminated-process-exception-procedure`
returns the procedure that raised *exc*.

The procedure `unterminated-process-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (unterminated-process-exception? exc)
        (list (unterminated-process-exception-procedure exc)
              (unterminated-process-exception-arguments exc))
        'not-unterminated-process-exception))
> (with-exception-catcher
    handler
    (lambda ()
      (let ((p (open-process "sort")))
        (process-status p 1))))
(#<procedure #2 process-status> (#<input-output-port #3 (process "sort")>))
```

#### Network devices

##### open-tcp-client

```scheme def
(open-tcp-client port-number-or-address-or-settings)
```

This procedure opens a network connection to a socket server and
returns a tcp-client-port (a subtype of device-port) that represents
this connection and allows communication with that server.  The
default value of the `direction:` setting is `input-output`,
i.e. the Scheme program can send information to the server and receive
information from the server.  The sending direction can be
“shutdown” using the `close-output-port` procedure and the
receiving direction can be “shutdown” using the
`close-input-port` procedure.  The `close-port` procedure
closes both directions of the connection.

The parameter of this procedure is an IP port number (16-bit nonnegative
exact integer), a string of the form `"HOST:PORT"` or
a list of port settings.  When the parameter is the number *PORT*
it is handled as if it was the setting `port-number:` *PORT*.
When the parameter is the string `"HOST:PORT"` it is
handled as if it was the setting `address:`
`"HOST:PORT"`.

Here are the settings allowed in addition to the generic settings of
byte-ports:

- `address:` *string-or-ip-address*

  This setting indicates the internet address of the server, and
  possibly the IP port number.  When this parameter is not specified or
  is `""`, the connection requests are sent to the loopback
  interface (with IP address 127.0.0.1).  The parameter can be a string
  denoting a host name, which will be translated to an IP address by the
  `host-info` procedure, or a 4 element u8vector which contains the
  32-bit IPv4 address or an 8 element u16vector which contains the
  128-bit IPv6 address.  A string of the form
  `"HOST:PORT"` is handled as if it was the combination
  of settings `address:` `"HOST"`
  `port-number:` *PORT*.
- `port-number:` *16-bit-exact-integer*

  This setting indicates the IP port number of the server to connect
  to (e.g. 80 for the standard HTTP server, 23 for the standard telnet
  server).  There is no default value for this setting.
- `local-address:` *string-or-ip-address*

  This setting indicates the internet address of the local network interface
  on which connections requests are initiated, and possibly the IP port
  number.  When this parameter is not specified or is `"*"`, the
  connection requests are initiated on any network interface
  (i.e. address INADDR_ANY).  When this parameter is `""`, the
  connection requests are initiated only on the loopback interface (with
  IP address 127.0.0.1).  The parameter can be a string denoting a
  host name, which will be translated to an IP address by the
  `host-info` procedure, or a 4 element u8vector which contains the
  32-bit IPv4 address or an 8 element u16vector which contains the
  128-bit IPv6 address.  A string of the form
  `"INTF:PORT"` is handled as if it was the combination
  of settings `local-address:` `"INTF"`
  `local-port-number:` *PORT*.
- `local-port-number:` *16-bit-exact-integer*

  This setting indicates the IP port number assigned to the socket which
  initiates connection requests.  The special value 0 requests that a
  currently unused port number be assigned to the socket.
  This is the default value for this setting.
- `keep-alive:` ( `#f` | `#t` )

  This setting controls the use of the “keep alive” option on the
  connection.  The “keep alive” option will periodically send control
  packets on otherwise idle network connections to ensure that the
  server host is active and reachable.  The default value of this
  setting is `#f`.
- `coalesce:` ( `#f` | `#t` )

  This setting controls the use of TCP's “Nagle algorithm” which
  reduces the number of small packets by delaying their transmission and
  coalescing them into larger packets.  A setting of `#t` will
  coalesce small packets into larger ones.  A setting of `#f` will
  transmit packets as soon as possible.  The default value of this
  setting is `#t`.  Note that this setting does not affect the
  buffering of the port.
- `tls-context:` ( `#f` | *tls-context* )

  This setting controls the use of TLS encryption.  If provided, the client
  will use this configuration for setting up a TCP connection with TLS
  encryption, otherwise it will use a plain TCP connection as usual.  Please
  note that Gambit must be compiled with TLS support for this option to be
  implemented.  See `make-tls-context` for futher information.  The
  default value of this setting is `#f`.

Below is an example of the client-side code that opens a connection to
an HTTP server on port 8080 of the loopback interface (with IP address
\127.0.0.1).  For the server-side code see the example for the
procedure `open-tcp-server`.

```scheme nocheck
> (define p (open-tcp-client (list port-number: 8080
                                   eol-encoding: 'cr-lf)))
> p
#<input-output-port #2 (tcp-client #u8(127 0 0 1) 8080)>
> (display "GET /\n" p)
> (force-output p)
> (read-line p)
"<HTML>"
```

##### open-tcp-server

```scheme def
(open-tcp-server port-number-or-address-or-settings)
```

This procedure sets up a socket to accept network connection requests
from clients and returns a tcp-server-port from which network
connections to clients are obtained.  Tcp-server-ports are a direct
subtype of object-ports (i.e. they are not character-ports) and are
input-ports.  Reading from a tcp-server-port with the `read`
procedure will block until a network connection request is received
from a client.  The `read` procedure will then return a
tcp-client-port (a subtype of device-port) that represents this
connection and allows communication with that client.  Closing a
tcp-server-port with either the `close-input-port` or
`close-port` procedures will cause the network subsystem to stop
accepting connections on that socket.

The parameter of this procedure is an IP port number (16-bit nonnegative
exact integer), a string of the form `"INTF:PORT"` or
a list of port settings which must contain a `local-port-number:`
setting.  When the parameter is the number *PORT* it is handled as
if it was the setting `local-port-number:` *PORT*.  When the
parameter is the string `"INTF:PORT"` it is handled
as if it was the setting `local-address:`
`"INTF:PORT"`.

Below is a list of the settings allowed in addition to the settings
`keep-alive:` and `coalesce:` allowed by the
`open-tcp-client` procedure and the generic settings of
byte-ports.  The settings which are not listed below apply to the
tcp-client-port that is returned by `read` when a connection is
accepted and have the same meaning as if they were used in a call to
the `open-tcp-client` procedure.

- `local-address:` *string-or-ip-address*

  This setting indicates the internet address of the local network interface
  on which connections requests are accepted, and possibly the IP port
  number.  When this parameter is not specified or is `""`, the
  connection requests are accepted only on the loopback interface (with
  IP address 127.0.0.1).  When this parameter is `"*"`, the
  connection requests are accepted on all network interfaces
  (i.e. address INADDR_ANY).  The parameter can be a string denoting a
  host name, which will be translated to an IP address by the
  `host-info` procedure, or a 4 element u8vector which contains the
  32-bit IPv4 address or an 8 element u16vector which contains the
  128-bit IPv6 address.  A string of the form
  `"INTF:PORT"` is handled as if it was the combination
  of settings `local-address:` `"INTF"`
  `local-port-number:` *PORT*.
- `local-port-number:` *16-bit-exact-integer*

  This setting indicates the IP port number assigned to the socket which
  accepts connection requests from clients.  So called “well-known
  ports”, which are reserved for standard services, have a port number
  below 1024 and can only be assigned to a socket by a process with
  superuser priviledges (e.g. 80 for the HTTP service, 23 for the telnet
  service).  No special priviledges are needed to assign higher
  port numbers to a socket.  The special value 0 requests that a
  currently unused port number be assigned to the socket (the port
  number assigned can be retrieved using the procedure
  `tcp-server-socket-info`).  There is no default value for this
  setting.
- `backlog:` *positive-exact-integer*

  This setting indicates the maximum number of connection requests that
  can be waiting to be accepted by a call to `read` (technically it
  is the value passed as the second argument of the UNIX `listen()`
  function).  The default value of this setting is 128.
- `reuse-address:` ( `#f` | `#t` )

  This setting controls whether it is possible to assign a port number
  that is currently active.  Note that when a server process terminates,
  the socket it was using to accept connection requests does not become
  inactive immediately.  Instead it remains active for a few minutes to
  ensure clean termination of the connections.  A setting of `#f`
  will cause an exception to be raised in that case.  A setting of
  `#t` will allow a port number to be used even if it is active.
  The default value of this setting is `#t`.
- `tls-context:` ( `#f` | *tls-context* )

  This setting controls the use of TLS encryption.  If provided, the server
  will use this configuration for accepting TCP connections with TLS
  encryption, otherwise it will accept plain TCP connections as usual.  Please
  note that Gambit must be compiled with TLS support for this option to be
  implemented.  See `make-tls-context` for futher information.  The
  default value of this setting is `#f`.

Below is an example of the server-side code that accepts connections
on port 8080 of any network interface.  For the client-side code see
the example for the procedure `open-tcp-client`.

```scheme nocheck
> (define s (open-tcp-server (list local-address: "*"
                                   local-port-number: 8080
                                   eol-encoding: 'cr-lf)))
> (define p (read s))  ; blocks until client connects
> p
#<input-output-port #2 (tcp-client 8080)>
> (read-line p)
"GET /"
> (display "<HTML>\n" p)
> (force-output p)
```

##### tcp-service-register! tcp-service-unregister!

```scheme def
(tcp-service-register! port-number-or-address-or-settings thunk [thread-group])
(tcp-service-unregister! port-number-or-address-or-settings)
```

The procedure `tcp-service-register!` sets up a socket to accept
network connection requests from clients and creates a “service”
thread which processes the incoming connections and returns this
thread.  The parameter *port-number-or-address-or-settings* has
the same meaning as for the procedure `open-tcp-server`.

For each connection established the service thread creates a
“handler” thread which executes a call to the procedure *thunk*
with no argument.  The handler thread's current input-port and current
output-port are both set to the tcp-client-port created for the
connection.  There is no need for the *thunk* to close the
tcp-client-port, as this is done by the handler thread when the
*thunk* returns normally.

The procedure `tcp-service-unregister!` terminates the service
thread which was registered by `tcp-service-register!` with the
same network interface and port number (if a service thread is still
registered).  The procedure `tcp-service-register!` implicitly
calls `tcp-service-unregister!` before registering the new
service thread.

```scheme nocheck
> (tcp-service-register!
   8000
   (lambda () (display "hello\n")))
> (define p (open-tcp-client 8000))
> (read-line p)
"hello"
> (tcp-service-unregister! 8000)
```

##### make-tls-context

```scheme def
(make-tls-context [options])
```

This procedure requires Gambit to be compiled with TLS support, which is
currently provided by OpenSSL. The `--enable-openssl` flag of the configure
script will activate it, provided that you have the OpenSSL library and headers
installed. It is strongly recommended that versions above 1.x are used.
On OSX, this means updating the OpenSSL bundled by default. This can be achieved
using Homebrew, but manual installation or any other package manager will do.
Some notes on Windows with MinGW are also relevant here. Once you have a sane
MinGW environment, remember to decompress the OpenSSL tarball with the tar
utility, otherwise links to files won't work during the compilation process. The
recommended build procedure for MinGW is as follows.

Configure OpenSSL on MinGW 32 bits:

```text
perl Configure mingw no-asm --prefix=/usr/local --openssldir=/usr/local/openssl
```

Configure OpenSSL on MinGW 64 bits:

```text
perl Configure mingw64 no-asm --prefix=/usr/local --openssldir=/usr/local/openssl
```

Build and install with the following commands:

```text
make depend
make
make install
```

A TLS context describes the options that will be used for setting up a TLS
connection. If no TLS context is provided to `open-tcp-client` or
`open-tcp-server`, regular TCP connections without encryption will be used
instead. The result of this procedure is a `SSL_CTX` pointer, which can be
further manipulated with custom OpenSSL bindings. The configuration options are:

- `min-version:` *symbol*

  Establish a minimum TLS version for the connection. If the other peer doesn't
  support or agree with it, the connection will fail. Possible options (support
  depends on linked OpenSSL version): `ssl-v2`, `ssl-v3`, `tls-v1`,
  `tls-v1.1`, `tls-v1.2`.
- `options:` *list-of-symbols*

  A list of flags enabling/disabling TLS options. `server-mode` is required
  for using the TLS context with `open-tcp-server`. `use-diffie-hellman`
  enables the Diffie-Hellman key exchange. `use-elliptic-curves` enables
  Elliptic Curves. If no curve name is provided (with `elliptic-curve:`),
  `prime256v1` will be used. `request-client-authentication` is used by
  a server to enable request of authentication to clients.
  `insert-empty-fragments` enables a countermeasure against a SSL 3.0/TLS 1.0
  protocol vulnerability affecting CBC ciphers. If used, the resulting connection
  may not be handled by some broken SSL implementations. This option has no effect
  for connections using other ciphers.
- `certificate:` *path*

  Path to PEM Certificate file. This is a recommended option. If not provided
  OpenSSL will try to use anonymous cipher suites.
- `private-key:` *path*

  Path to PEM Private Key file. If not provided, the Certificate path will be used
  instead.
- `client-ca:` *path*

  Path to PEM file containing Certificate Authorities allowed for client
  authentication. Used only if `request-client-authentication` option is
  enabled.
- `elliptic-curve:` *string*

  Name of the Elliptic Curve to use, according to RFC 4492. Used only if
  `use-elliptic-curves` option is enabled.

TCP Client example with TLS encryption.

```scheme nocheck
(define (https-get host document)
  (let* ((ctx (make-tls-context))
         (conn (open-tcp-client (list address: host
                                      port-number: 443
                                      tls-context: ctx))))
    (print port: conn
           "GET " document " HTTP/1.1\n"
           "Host: " host "\n"
           "Connection: close\n"
           "\n")
    (force-output conn)
    (let ((string (read-line conn #f)))
      (close-port conn)
      string)))

(display (https-get "example.com" "/"))
```

TCP Server example with several options. These are not mandatory, except
for `server-mode`.

```scheme
(define ctx (make-tls-context options: '(server-mode
                                         use-diffie-hellman
                                         use-elliptic-curves)
                              certificate: "server.pem"
                              diffie-hellman-parameters: "dh_param_1024.pem"
                              elliptic-curve: "prime256v1"))

(define s (open-tcp-server (list local-address: "localhost"
                                 local-port-number: 1443
                                 tls-context: ctx)))
(define p (read s))
(display "<HTML></HTML>\n" p)
(force-output p)
```

A practical way of testing TLS options are the `s_server` and
`s_client` commands of the `openssl` tool.

##### open-udp

```scheme def
(open-udp port-number-or-address-or-settings)
```

This procedure opens a socket for doing network communication with the
UDP protocol.  The default value of the `direction:` setting is
`input-output`, i.e. the Scheme program can send information and
receive information on the socket.  The sending direction can be
closed using the `close-output-port` procedure and the receiving
direction can be closed using the `close-input-port` procedure.
The `close-port` procedure closes both directions.

The resulting port designates a UDP socket.  Each call to `read`
and `udp-read-subu8vector` causes the reception of a single
datagram on the designated UDP socket, and each call to `write`
and `udp-write-subu8vector` sends a single datagram.  UDP ports
are a direct subtype of object-ports (i.e. they are not
character-ports) and `read` and `write` transfer u8vectors.
If `read` is called and a timeout occurs before a datagram is
transferred and the timeout thunk returns `#f` (see the procedure
`input-port-timeout-set!`) then the end-of-file object is
returned.

The parameter of this procedure is an IP port number (16-bit nonnegative
exact integer), a string of the form `"HOST:PORT"` or
a list of port settings.  When the parameter is the number *PORT*
it is handled as if it was the setting `local-port-number:` *PORT*.
When the parameter is the string `"HOST:PORT"` it is
handled as if it was the setting `local-address:`
`"HOST:PORT"`.

Here are the settings allowed:

- `direction:` ( `input` | `output` | `input-output` )

  This setting controls the direction of the port.  The symbol
  `input` indicates a unidirectional input-port, the symbol
  `output` indicates a unidirectional output-port, and the symbol
  `input-output` indicates a bidirectional port.  The default
  value of this setting is `input-output`.
- `local-address:` *string-or-ip-address*

  This setting indicates the internet address of the local network
  interface on which the socket is open and possibly the IP port number.
  When this parameter is not specified or is `""`, the socket is
  open on the loopback interface (with IP address 127.0.0.1).
  When this parameter is `"*"` the socket is open on all network
  interfaces (i.e. address INADDR_ANY).  The parameter can be a string
  denoting a host name, which will be translated to an IP address by the
  `host-info` procedure, or a 4 element u8vector which contains the
  32-bit IPv4 address or an 8 element u16vector which contains the
  128-bit IPv6 address.  A string of the form
  `"INTF:PORT"` is handled as if it was the combination
  of settings `local-address:` `"INTF"`
  `local-port-number:` *PORT*.
- `local-port-number:` *16-bit-exact-integer*

  This setting indicates the IP port number assigned to the socket.  The
  special value 0 requests that a currently unused port number be
  assigned to the socket.  This is the default value for this setting.
- `address:` *string-or-ip-address*

  This setting indicates the initial destination internet address of the
  datagrams, and possibly the IP port number.  When this parameter is not
  specified the destination is set to the local address if it is not all
  network interfaces (i.e. `"*"` = address INADDR_ANY).  When this
  parameter is `""` or this parameter is not specified and the
  local address is all network interfaces, the destination is set to the
  loopback interface (with IP address 127.0.0.1).  The parameter can be
  a string denoting a host name, which will be translated to an IP
  address by the `host-info` procedure, or a 4 element u8vector
  which contains the 32-bit IPv4 address or an 8 element u16vector which
  contains the 128-bit IPv6 address.  A string of the form
  `"HOST:PORT"` is handled as if it was the combination
  of settings `address:` `"HOST"` `port-number:`
  *PORT*.
- `port-number:` *16-bit-exact-integer*

  This setting indicates the initial destination IP port number of the
  datagrams.  It defaults to the local port number.

##### udp-destination-set!

```scheme def
(udp-destination-set! address port-number [udp-port])
```

This procedure sets the destination address and port-number for the
next datagram sent on the UDP socket designated by *udp-port*,
obtained with a call to `open-udp`.  If it is not specified,
*udp-port* defaults to the current output-port.

##### udp-read-u8vector udp-write-u8vector udp-read-subu8vector udp-write-subu8vector

```scheme def
(udp-read-u8vector [udp-port])
(udp-write-u8vector u8vector [udp-port])
(udp-read-subu8vector u8vector start end [udp-port])
(udp-write-subu8vector u8vector start end [udp-port])
```

These procedures receive and send datagrams on the UDP socket
designated by *udp-port*, obtained with a call to `open-udp`.
If it is not specified, *udp-port* defaults to the current
input-port for `udp-read-u8vector` and
`udp-read-subu8vector` and to the current output-port for
`udp-write-u8vector` and `udp-write-subu8vector`.

These procedures are similar in function to `read-subu8vector`
and `write-subu8vector`, but because they read or write a group
of bytes at a time rather than a stream of bytes, they are distinct
procedures with slightly different APIs.

The procedure `udp-read-u8vector` receives the next datagram and
returns it in a fresh u8vector.  If a timeout occurs before a datagram
is transferred and the timeout thunk returns `#f` (see the
procedure `input-port-timeout-set!`) then `#f` is returned.

The procedure `udp-write-u8vector` sends as a datagram the
u8vector *u8vector*.

For the procedures `udp-read-subu8vector` and
`udp-write-subu8vector`, the part of the u8vector *u8vector*
starting at index *start* and ending just before index *end*
is used as a byte buffer that will be the target of
`udp-read-subu8vector` or the source of the
`udp-write-subu8vector`.  Up to *end*-*start* bytes will
be transferred.  The number of bytes transferred, possibly zero, is
returned by these procedures, unless a timeout occurs (see below).
Fewer bytes will be read by `udp-read-subu8vector` if the
received datagram's length is less than *end*-*start*.
`udp-write-subu8vector` always transfers *end*-*start*
bytes, but note that this must be less than 65536 bytes, and some
operating systems have a lower limit (for example macOS limits the
number of bytes to 9216 by default).  If a timeout occurs before a
datagram is transferred and the timeout thunk returns `#f` (see
the procedure `input-port-timeout-set!`) then `#f` is
returned by these procedures (this is different from the procedures
`read-subu8vector` and `write-subu8vector` which return 0).

For `udp-write-u8vector` and `udp-write-subu8vector` the
datagram's destination is the address initially supplied when
`open-udp` was called, or the latest address set when
`udp-destination-set!`  was called.

Here is an example of sending a 3 byte datagram to port 5678 of the
loopback interface (with IP address 127.0.0.1):

```scheme nocheck
> (define p (open-udp (list address: '#u8(127 0 0 1) port-number: 5678)))
> (write '#u8(11 22 33) p)
```

An alternative approach is to use `udp-destination-set!`:

```scheme nocheck
> (define p (open-udp))
> (udp-destination-set! '#u8(127 0 0 1) 5678 p)
> (write '#u8(11 22 33) p)
```

Another approach is to use `udp-write-subu8vector`:

```scheme nocheck
> (define p (open-udp))
> (udp-destination-set! '#u8(127 0 0 1) 5678 p)
> (define v '#u8(11 22 33))
> (udp-write-subu8vector v 0 3 p)
3
```

Note that by default the internet address of the local network
interface is the loopback interface, which is not connected to the
internet.  To contact an external socket the address of the local
network interface must be specified, for example `"*"` will
select all interfaces.  The following example shows how to connect to
a Time Protocol server to get the current time:

```scheme nocheck
> (define p (open-udp (list local-address: "*" address: "time.nist.gov:37")))
> (write '#u8() p)
> (read p)
#u8(222 27 158 226)
```

Here is an example of receiving a 3 byte datagram on port 5678 of the
loopback interface:

```scheme nocheck
> (define p (open-udp 5678))
> (read p)
#u8(11 22 33)
```

An alternative approach is to use `udp-read-subu8vector`:

```scheme nocheck
> (define p (open-udp 5678))
> (define v (make-u8vector 10000))
> (udp-read-subu8vector v 0 10000 p)
3
> (subu8vector v 0 3)
#u8(11 22 33)
```

Note that using `udp-read-subu8vector` and
`udp-write-subu8vector` is typically more efficient than
`read` and `write` because it avoids having to construct a
new u8vector for each datagram transferred.

##### udp-local-socket-info udp-source-socket-info

```scheme def
(udp-local-socket-info udp-port)
(udp-source-socket-info udp-port)
```

The procedure `udp-local-socket-info` returns the local
socket-info of the UDP socket designated by *udp-port*.

The procedure `udp-source-socket-info` returns the socket-info of
the source of the latest datagram received on the UDP socket
designated by *udp-port*.  When a datagram hasn't been received
yet, `#f` is returned.

For example:

```scheme nocheck
> (define p (open-udp (list local-address: "*" address: "time.nist.gov:37")))
> (udp-local-socket-info p)
#<socket-info #2 family: INET port-number: 64716 address: #f>
> (udp-source-socket-info p)
#f
> (write '#u8() p)
> (read p)
#u8(222 27 162 109)
> (udp-source-socket-info p)
#<socket-info #3 family: INET port-number: 37 address: #u8(132 163 97 4)>
```

### Directory-ports

#### open-directory

```scheme def
(open-directory path-or-settings)
```

This procedure opens a directory of the filesystem for reading its
entries and returns a directory-port from which the entries can be
enumerated.  Directory-ports are a direct subtype of object-ports
(i.e. they are not character-ports) and are input-ports.  Reading from
a directory-port with the `read` procedure returns the next file
name in the directory as a string.  The end-of-file object is returned
when all the file names have been enumerated.  Another way to get the
list of all files in a directory is the `directory-files`
procedure which returns a list of the files in the directory.  The
advantage of using directory-ports is that it allows iterating over
the files in a directory in constant space, which is interesting when
the number of files in the directory is not known in advance and may
be large.  Note that the order in which the names are returned is
operating-system dependent.

The parameter of this procedure is either a string denoting a
filesystem path to a directory or a list of port settings which must
contain a `path:` setting.  Here are the settings allowed in
addition to the generic settings of object-ports:

- `path:` *string*

  This setting indicates the location of the directory in the filesystem.
  There is no default value for this setting.
- `ignore-hidden:` ( `#f` | `#t` | `dot-and-dot-dot` )

  This setting controls whether hidden-files will be returned.  Under
  UNIX and macOS hidden-files are those that start with a period
  (such as `.`, `..`, and `.profile`).  Under Microsoft
  Windows hidden files are the `.` and `..` entries and the
  files whose “hidden file” attribute is set.  A setting of `#f`
  will enumerate all the files.  A setting of `#t` will only
  enumerate the files that are not hidden.  A setting of
  `dot-and-dot-dot` will enumerate all the files except for the
  `.` and `..` hidden files.  The default value of this
  setting is `#t`.

For example:

```scheme nocheck
> (let ((p (open-directory (list path: "../examples"
                                 ignore-hidden: #f))))
    (let loop ()
      (let ((fn (read p)))
        (if (string? fn)
            (begin
              (pp (path-expand fn))
              (loop)))))
    (close-input-port p))
"/u/feeley/examples/."
"/u/feeley/examples/.."
"/u/feeley/examples/complex"
"/u/feeley/examples/README"
"/u/feeley/examples/simple"
> (define x (open-directory "../examples"))
> (read-all x)
("complex" "README" "simple")
```

### Vector-ports

#### open-vector open-input-vector open-output-vector …

```scheme def
(open-vector [vector-or-settings])
(open-input-vector [vector-or-settings])
(open-output-vector [vector-or-settings])
(call-with-input-vector vector-or-settings proc)
(call-with-output-vector [vector-or-settings] proc)
(with-input-from-vector vector-or-settings thunk)
(with-output-to-vector [vector-or-settings] thunk)
```

Vector-ports represent streams of Scheme objects.  They are a direct
subtype of object-ports (i.e. they are not character-ports).  All of
these procedures create vector-ports that are either unidirectional or
bidirectional.  The `direction:` setting will default to the
value `input` for the procedures `open-input-vector`,
`call-with-input-vector` and `with-input-from-vector`, to
the value `output` for the procedures `open-output-vector`,
`call-with-output-vector` and `with-output-to-vector`, and
to the value `input-output` for the procedure `open-vector`.
Bidirectional vector-ports behave like FIFOs: data written to the port
is added to the end of the stream that is read.  It is only when a
bidirectional vector-port's output-side is closed with a call to the
`close-output-port` procedure that the stream's end is known
(when the stream's end is reached, reading the port returns the
end-of-file object).

The procedures `open-vector`, `open-input-vector` and
`open-output-vector` return the port that is created.  The
procedures `call-with-input-vector` and
`call-with-output-vector` create a vector port, call the
procedure *proc* with the port as single argument and then close
the port.  The procedures `with-input-from-vector` and
`with-output-to-vector` create a vector port, dynamically bind
the current input-port and current output-port respectively to the
port created for the duration of a call to the procedure *thunk*
with no argument, and then close the port.  The procedures
`call-with-input-vector` and `with-input-from-vector` return
the value returned by the procedures *proc* and *thunk*
respectively.  The procedures `call-with-output-vector` and
`with-output-to-vector` return the vector accumulated in the port
(see `get-output-vector`).

The *vector-or-settings* parameter of these procedures is either a
vector of the elements used to initialize the stream or a list of port
settings.  If it is not specified, the parameter of the
`open-vector`, `open-input-vector`,
`open-output-vector`, `with-output-to-vector`, and
`call-with-output-vector` procedures defaults to an empty list of
port settings.  Here are the settings allowed in addition to the
generic settings of object-ports:

- `init:` *vector*

  This setting indicates the initial content of the stream.  The default
  value of this setting is an empty vector.
- `permanent-close:` ( `#f` | `#t` )

  This setting controls whether a call to the procedures
  `close-output-port` will close the output-side of a bidirectional
  vector-port permanently or not.  A permanently closed bidirectional
  vector-port whose end-of-file has been reached on the input-side will
  return the end-of-file object for all subsequent calls to the
  `read` procedure.  A non-permanently closed bidirectional
  vector-port will return to its opened state when its end-of-file is
  read.  The default value of this setting is `#t`.
- `capacity:` ( `#f` | *positive-exact-integer* )

  This setting places a limit on the number of objects stored in the
  port, i.e. objects written to the port but not yet read.  A value of
  `#f` removes the limit.  When the limit is reached threads are
  blocked from writing to the port until enough stored objects are read
  from the port. This is a useful feature in a producer-consumer
  scenario where the producer is faster than the consumer.  The default
  value of this setting is `#f`.

For example:

```scheme
> (define p (open-vector))
> (write 1 p)
> (write 2 p)
> (write 3 p)
> (force-output p)
> (read p)
1
> (read p)
2
> (close-output-port p)
> (read p)
3
> (read p)
#!eof
> (with-output-to-vector (lambda () (write 1) (write 2)))
#(1 2)
```

#### open-vector-pipe

```scheme def
(open-vector-pipe [vector-or-settings1 [vector-or-settings2]])
```

The procedure `open-vector-pipe` creates two vector-ports and
returns these two ports.  The two ports are interrelated as follows:
the first port's output-side is connected to the second port's
input-side and the first port's input-side is connected to the second
port's output-side.  The value *vector-or-settings1* is used to
setup the first vector-port and *vector-or-settings2* is used to
setup the second vector-port.  The same settings as for
`open-vector` are allowed.  The default `direction:` setting
is `input-output` (i.e. a bidirectional port is created).  If it
is not specified *vector-or-settings1* defaults to the empty list.
If it is not specified *vector-or-settings2* defaults to
*vector-or-settings1* but with the `init:` setting set to the
empty vector and with the input and output settings exchanged (e.g. if
the first port is an input-port then the second port is an
output-port, if the first port's input-side is non-buffered then the
second port's output-side is non-buffered).

For example:

```scheme
> (define (server op)
    (receive (c s) (open-vector-pipe)  ; client-side and server-side ports
      (thread-start!
        (make-thread
          (lambda ()
            (let loop ()
              (let ((request (read s)))
                (if (not (eof-object? request))
                    (begin
                      (write (op request) s)
                      (newline s)
                      (force-output s)
                      (loop))))))))
      c))
> (define a (server (lambda (x) (expt 2 x))))
> (define b (server (lambda (x) (expt 10 x))))
> (write 100 a)
> (write 30 b)
> (read a)
1267650600228229401496703205376
> (read b)
1000000000000000000000000000000
```

#### get-output-vector

```scheme def
(get-output-vector vector-port)
```

The procedure `get-output-vector` takes an output vector-port or
a bidirectional vector-port as parameter and removes all the objects
currently on the output-side, returning them in a vector.  The port
remains open and subsequent output to the port and calls to the
procedure `get-output-vector` are possible.

For example:

```scheme
> (define p (open-vector '#(1 2 3)))
> (write 4 p)
> (get-output-vector p)
#(1 2 3 4)
> (write 5 p)
> (write 6 p)
> (get-output-vector p)
#(5 6)
```

### String-ports

#### open-string open-input-string open-output-string …

```scheme def
(open-string [string-or-settings])
(open-input-string [string-or-settings])
(open-output-string [string-or-settings])
(call-with-input-string string-or-settings proc)
(call-with-output-string [string-or-settings] proc)
(with-input-from-string string-or-settings thunk)
(with-output-to-string [string-or-settings] thunk)
(open-string-pipe [string-or-settings1 [string-or-settings2]])
(get-output-string string-port)
```

String-ports represent streams of characters.  They are a direct
subtype of character-ports.  These procedures are the string-port
analog of the procedures specified in the vector-ports section.  Note
that these procedures are a superset of the procedures specified in
the “Basic String Ports SRFI” (SRFI 6).

For example:

```scheme
> (define p (open-string))
> (write 1 p)
> (write 2 p)
> (write 3 p)
> (force-output p)
> (read-char p)
#\1
> (read-char p)
#\2
> (close-output-port p)
> (read-char p)
#\3
> (read-char p)
#!eof
> (with-output-to-string (lambda () (write 1) (write 2)))
"12"
```

#### object->string

```scheme def
(object->string obj [n])
```

This procedure converts the object *obj* to its external
representation and returns it in a string.  The parameter *n*
specifies the maximal width of the resulting string.  If the external
representation is wider than *n*, the resulting string will be
truncated to *n* characters and the last 3 characters will be set
to periods.  Note that the current readtable is used.

For example:

```scheme
> (object->string (expt 2 100))
"1267650600228229401496703205376"
> (object->string (expt 2 100) 30)
"126765060022822940149670320..."
> (object->string (cons car cdr))
"(#<procedure #2 car> . #<procedure #3 cdr>)"
```

### U8vector-ports

#### open-u8vector open-input-u8vector open-output-u8vector …

```scheme def
(open-u8vector [u8vector-or-settings])
(open-input-u8vector [u8vector-or-settings])
(open-output-u8vector [u8vector-or-settings])
(call-with-input-u8vector u8vector-or-settings proc)
(call-with-output-u8vector [u8vector-or-settings] proc)
(with-input-from-u8vector u8vector-or-settings thunk)
(with-output-to-u8vector [u8vector-or-settings] thunk)
(open-u8vector-pipe [u8vector-or-settings1 [u8vector-or-settings2]])
(get-output-u8vector u8vector-port)
```

U8vector-ports represent streams of bytes.  They are a direct subtype
of byte-ports.  These procedures are the u8vector-port analog of the
procedures specified in the vector-ports section.

For example:

```scheme
> (define p (open-u8vector))
> (write 1 p)
> (write 2 p)
> (write 3 p)
> (force-output p)
> (read-u8 p)
49
> (read-u8 p)
50
> (close-output-port p)
> (read-u8 p)
51
> (read-u8 p)
#!eof
> (with-output-to-u8vector (lambda () (write 1) (write 2)))
#u8(49 50)
```

### Other procedures related to I/O

#### current-input-port current-output-port current-error-port current-readtable

```scheme def
(current-input-port [new-value])
(current-output-port [new-value])
(current-error-port [new-value])
(current-readtable [new-value])
```

These procedures are parameter objects which represent respectively:
the current input-port, the current output-port, the current
error-port, and the current readtable.

#### print println

```scheme def
(print [port: port] obj ...)
(println [port: port] obj ...)
```

The `print` procedure writes a representation of each *obj*,
from left to right, to *port*.  When a compound object is
encountered (pair, list, vector, box) the elements of that object are
recursively written without the surrounding tokens (parentheses,
spaces, dots, etc).  Strings, symbols, keywords and characters are
written like the `display` procedure.  If there are more than one
*obj*, the first *obj* must not be a keyword object.  If it is
not specified, *port* defaults to the current output-port.  The
procedure `print` returns an unspecified value.

The `println` procedure does the same thing as the `print`
procedure and then writes an end of line to *port*.

For example:

```scheme
> (println "2*2 is " (* 2 2) " and 2+2 is " (+ 2 2))
2*2 is 4 and 2+2 is 4
> (define x (list "<i>" (list "<tt>" 123 "</tt>") "</i>"))
> (println x)
<i><tt>123</tt></i>
> (define p (open-output-string))
> (print port: p 1 #\2 "345")
> (get-output-string p)
"12345"
```

#### read-file-string read-file-string-list read-file-u8vector

```scheme def
(read-file-string path-or-settings)
(read-file-string-list path-or-settings)
(read-file-u8vector path-or-settings)
```

These procedures open the file designated by *path-or-settings*
and read the whole content.  They respectively return a string (the
characters in the file), a list of strings (the lines in the file),
and a u8vector (the bytes in the file).

The *path-or-settings* parameter is either a string denoting a
filesystem path or a list of port settings which must contain a
`path:` setting.  The same settings as `open-input-file`
are allowed, and the same default settings are used.
The default value of the `char-encoding:`
setting (which is relevant for
`read-file-string` and `read-file-string-list`)
depends on how the runtime system was configured but typically
UTF-8 is used.  The default can be overridden through various runtime
options (see [Runtime options](runtime-options.md#runtime-options)), such as `-:file-settings=...`
and `-:io-settings=...`.

For example:

```scheme
> (with-output-to-file
    "test"
    (lambda () (for-each pretty-print (map square (iota 5)))))
> (read-file-string "test")
"0\n1\n4\n9\n16\n"
> (read-file-string-list "test")
("0" "1" "4" "9" "16")
> (read-file-u8vector "test")
#u8(48 10 49 10 52 10 57 10 49 54 10)
> (utf8->string (read-file-u8vector "test"))
"0\n1\n4\n9\n16\n"
```

#### write-file-string write-file-string-list write-file-u8vector

```scheme def
(write-file-string path-or-settings string)
(write-file-string-list path-or-settings string-list)
(write-file-u8vector path-or-settings u8vector)
```

These procedures open the file designated by *path-or-settings*
and write the data specified by the second parameter.  They
respectively write a string (the characters to write to the file), a
list of strings (the lines to write to the file), and a u8vector (the
bytes to write to the file).  These procedures return the void object.

The *path-or-settings* parameter is either a string denoting a
filesystem path or a list of port settings which must contain a
`path:` setting.  The same settings as `open-output-file`
are allowed, and the same default settings are used.
The default value of the `char-encoding:`
setting (which is relevant for
`write-file-string` and `write-file-string-list`)
depends on how the runtime system was configured but typically
UTF-8 is used.  The default can be overridden through various runtime
options (see [Runtime options](runtime-options.md#runtime-options)), such as `-:file-settings=...`
and `-:io-settings=...`.

For example:

```scheme
> (write-file-string "test" "1\n2\n3\n")
> (read-file-u8vector "test")
#u8(49 10 50 10 51 10)
> (write-file-string-list "test" (list "1" "2" "3"))
> (read-file-u8vector "test")
#u8(49 10 50 10 51 10)
> (write-file-u8vector "test" (u8vector 97 98 99))
> (read-file-string "test")
"abc"
```

## Standard input and output

These are the procedures of standard Scheme that the manual doesn't describe. *port* defaults to the current input-port or the
current output-port.

### display write-simple write-shared write-string

```scheme def
(display obj [port])
(write-simple obj [port])
(write-shared obj [port])
(write-string string [port [start [end]]])
```

`display` shows an object for people: strings and characters are shown as they are. `write-simple` and `write-shared` do what
`write` does, but `write-simple` never uses labels, so it doesn't end for a circular object, and `write-shared` uses labels
for all objects that occur more than once. `write-string` writes the characters of a string, or of a part of it.

```scheme
> (call-with-output-string (lambda (port) (display '("a" #\b) port)))
"(a b)"
> (call-with-output-string (lambda (port) (let (x (list 1)) (write-shared (list x x) port))))
"(#0=(1) #0#)"
```

### read-string char-ready? u8-ready?

```scheme def
(read-string k [port])
(char-ready? [port])
(u8-ready? [port])
```

`read-string` returns a string of the next *k* characters, or of less at the end of the port, or an end-of-file object if
there are none. The others tell whether a character or a byte can be read without waiting.

```scheme
> (call-with-input-string "hello" (lambda (port) (read-string 2 port)))
"he"
```

### read-bytevector read-bytevector! write-bytevector

```scheme def
(read-bytevector k [port])
(read-bytevector! bytevector [port [start [end]]])
(write-bytevector bytevector [port [start [end]]])
```

`read-bytevector` returns the next *k* bytes of a port, or less at its end. `read-bytevector!` reads bytes into *bytevector*
and returns how many there were. Both return an end-of-file object if there are none. `write-bytevector` writes the bytes,
or a part of them.

```scheme
> (read-bytevector 2 (open-input-bytevector #u8(1 2 3)))
#u8(1 2)
```

### eof-object eof-object?

```scheme def
(eof-object)
(eof-object? obj)
```

The end-of-file object, which reading procedures return at the end of a port, and a test for it.

```scheme
> (eof-object? (call-with-input-string "" read))
#t
```

### flush-output-port

```scheme def
(flush-output-port [port])
```

Writes what is still in the buffer of the port. It is the name that `force-output` has in R7RS.

### call-with-port

```scheme def
(call-with-port port proc)
```

Calls *proc* with the port, closes the port when *proc* returns, and returns the values of *proc*.

```scheme
> (call-with-port (open-input-string "42") read)
42
```

### open-binary-input-file open-binary-output-file

```scheme def
(open-binary-input-file path)
(open-binary-output-file path)
```

Open a file to read or write bytes.

### open-input-bytevector open-output-bytevector get-output-bytevector

```scheme def
(open-input-bytevector bytevector)
(open-output-bytevector)
(get-output-bytevector port)
```

A port that reads the bytes of *bytevector*, and a port that collects bytes, which `get-output-bytevector` returns.

```scheme
> (let (port (open-output-bytevector)) (write-u8 7 port) (get-output-bytevector port))
#u8(7)
```

### binary-port? textual-port? input-port-open? output-port-open?

```scheme def
(binary-port? obj)
(textual-port? obj)
(input-port-open? port)
(output-port-open? port)
```

Whether a port can be used for bytes or for characters, and whether it is still open. A port can be both binary and textual.

```scheme
> (textual-port? (open-input-string ""))
#t
```

### with-input-from-port with-output-to-port

```scheme def
(with-input-from-port port thunk)
(with-output-to-port port thunk)
```

Call *thunk* with *port* as the current input-port or output-port.

```scheme
> (call-with-output-string (lambda (port) (with-output-to-port port (lambda () (display "hi")))))
"hi"
```

### transcript-on transcript-off

```scheme def
(transcript-on path)
(transcript-off)
```

Procedures of old Scheme standards that should record a session in a file. They do nothing.

## Buffers, positions and settings

### input-port-bytes-buffered input-port-characters-buffered

```scheme def
(input-port-bytes-buffered port)
(input-port-characters-buffered port)
```

How many bytes or characters are in the buffer of the port, so that they can be read without waiting. A port reads characters
ahead, so read bytes from it only when there are no characters in the buffer.

### input-port-char-position output-port-char-position

```scheme def
(input-port-char-position port)
(output-port-char-position port)
```

The number of characters read from the port or written to it so far.

```scheme
> (call-with-input-string "hello" (lambda (port) (read-char port) (input-port-char-position port)))
1
```

### port-settings-set!

```scheme def
(port-settings-set! port settings)
```

Changes the character encoding, the end-of-line encoding and the buffering of an open port. *settings* is a list such as
`(char-encoding: UTF-8 eol-encoding: lf)`. The other settings can't be changed.

### port-io-exception-handler-set!

```scheme def
(port-io-exception-handler-set! port handler)
```

Sets the procedure that handles exceptions of the operating system for this port.

### open-dummy

```scheme def
(open-dummy)
```

Returns a port that isn't connected to anything.

### open-event-queue

```scheme def
(open-event-queue selector)
```

Returns a port from which the events of the operating system can be read, on systems that have an event queue for programs.
*selector* is an integer that says which events.

## Sockets

### tcp-client-local-socket-info tcp-client-peer-socket-info tcp-client-self-socket-info tcp-server-socket-info

```scheme def
(tcp-client-local-socket-info tcp-client-port)
(tcp-client-self-socket-info tcp-client-port)
(tcp-client-peer-socket-info tcp-client-port)
(tcp-server-socket-info tcp-server-port)
```

The address and the port number of this end of a connection, of its other end, or of a server, as a socket-info object.
`tcp-client-local-socket-info` and `tcp-client-self-socket-info` are the same.

### socket-info? socket-info-address socket-info-family socket-info-port-number

```scheme def
(socket-info? obj)
(socket-info-address socket-info)
(socket-info-family socket-info)
(socket-info-port-number socket-info)
```

The parts of a socket-info object: the IP address as an u8vector or an u16vector, the family, which is `INET` or `INET6`, and the port number.

## Terminals

### tty?

```scheme def
(tty? obj)
```

Whether *obj* is a port connected to a terminal. The procedures below work on such a port only.

```scheme
> (tty? (open-input-string ""))
#f
```

### tty-history tty-history-set! tty-history-max-length-set!

```scheme def
(tty-history tty)
(tty-history-set! tty history)
(tty-history-max-length-set! tty n)
```

The history of the lines typed, as a string, and how many of them to keep.

### tty-mode-set!

```scheme def
(tty-mode-set! tty input-allow-special input-echo input-raw output-raw [speed])
```

Sets the mode of the terminal. All arguments but *speed* are booleans: whether characters such as `Ctrl-C` are special, whether
the terminal shows what is typed, and whether input and output are raw. *speed* is for serial lines.

### tty-type-set! tty-text-attributes-set! tty-paren-balance-duration-set!

```scheme def
(tty-type-set! tty term-type emacs-bindings)
(tty-text-attributes-set! tty input output)
(tty-paren-balance-duration-set! tty duration)
```

`tty-type-set!` sets the type of the terminal, such as `"xterm"`, and whether the line editor has the keys of Emacs.
`tty-text-attributes-set!` sets the attributes of the text that is typed and that is written, such as their color, as integers.
`tty-paren-balance-duration-set!` sets for how many seconds the cursor shows the matching parenthesis.

### console-port repl-input-port repl-output-port repl-error-port

```scheme def
(console-port)
(repl-input-port)
(repl-output-port)
(repl-error-port)
```

The port of the terminal or the console, and the ports that the REPL of the current thread uses.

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
