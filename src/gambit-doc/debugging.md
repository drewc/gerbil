# Debugging and Compiling

<!-- Made by doc/gambit-doc.ss. Don't edit it: edit the text in src/gerbil/runtime/gambit, and run that again. -->

Tracing, printing, the REPL, and the compiler of the host.

These primitives are available in the Gerbil prelude. See the [Gambit reference](../gambit.md) for related topics.

## Procedures related to debugging

### help help-browser

```scheme def
(help [subject])
(help-browser [new-value])
```

The `help` procedure displays the section of the Gambit manual
with the definition of the procedure or special form *subject*,
which must be a procedure or symbol.  For example the call `(help gensym)` will show the section documenting the `gensym` procedure
and the call `(help 'time)` will show the section documenting the
`time` special form.  When the *subject* is absent, the
documentation of the `help` procedure is shown. The `help`
procedure returns the void object.

The parameter object `help-browser` is bound to a string naming
the external program that is used by the `help` procedure to view
the documentation.  Initially it is bound to the empty string.  In
normal circumstances when `help-browser` is bound to an empty
string the `help` procedure runs the script
`~~bin/gambdoc.bat` which searches for a suitable web browser
to open the documentation in HTML format.  Unless the system was built
with the command `configure --enable-help-browser=...`, the
text-only browser `lynx` (see [http://lynx.isc.org/](http://lynx.isc.org/)) will
be used by default if it is available.  We highly recommend that you
install this browser if you are interested in viewing the
documentation within the console in which the REPL is running.  You
can exit `lynx` conveniently by typing an end of file (usually
`^D`).

For example:

```scheme nocheck
> (help-browser "firefox") ; use firefox instead of lynx
> (help 'gensym)
> (help gensym) ; OK because gensym is a procedure
> (help 'time)
> (help time) ; not OK because time is a special form
*** ERROR IN (console)@5.7 -- Macro name can't be used as a variable: time
>
```

### apropos

```scheme def
(apropos [substring [port]])
```

The `apropos` procedure writes to the port *port* a report of
all the global variables whose name contains *substring*, a string
or symbol.  If *substring* is not specified the report contains
all the global variables.  If it is not specified, *port* defaults
to the interaction channel (i.e. the output will appear at the REPL).
The `apropos` procedure returns the void object.

The global variables are grouped into namespaces.  The empty
namespace, if it is relevant, is last.  This reduces the likelihood it
will scroll off the screen if there are several global variables in
other namespaces, which are typically less interesting.

Note that with the `apropos` procedure it is possible to reveal
the existence of procedures of the runtime system and modules that are
not intended to be called by user code.  These procedures often avoid
type checking their arguments or must be called in a specific context,
so calling them incorrectly may crash the system.  On the other hand
it also allows discovering the existence of certain functionalities
that may have gone unnoticed.

For example:

```scheme nocheck
> (apropos "cons")
"##" namespace:
  10^-constants, cons, cons*, cons*-aux, console-port,
  constant-expression-value, constant-expression?,
  cprc-quasi-cons, deconstruct-call,
  define-type-construct-constant, degen-quasi-cons,
  gen-quasi-cons, quasi-cons, stdio/console-repl-channel,
  void-constant?, xcons
empty namespace:
  cons, cons*, console-port, xcons
> (import (srfi 69))
> (apropos "table?")
"##" namespace:
  gc-hash-table?, mutable?, readtable?, table?
"srfi/69#" namespace:
  hash-table?
empty namespace:
  readtable?, table?
> (apropos "srfi/69#")
"srfi/69#" namespace:
  ||, alist->hash-table, hash, hash-by-identity,
  hash-table->alist, hash-table-copy, hash-table-delete!,
  hash-table-equivalence-function, hash-table-exists?,
  hash-table-fold, hash-table-hash-function,
  hash-table-keys, hash-table-merge!, hash-table-ref,
  hash-table-ref/default, hash-table-set!, hash-table-size,
  hash-table-update!, hash-table-update!/default,
  hash-table-values, hash-table-walk, hash-table?,
  make-hash-table, string-ci-hash, string-hash
```

### repl-result-history-ref repl-result-history-max-length-set!

```scheme def
(repl-result-history-ref i)
(repl-result-history-max-length-set! n)
```

The REPL keeps a history of the last few results printed by the
REPL. The call `(repl-result-history-ref i)` returns the
*i*th previous result (the last for *i*=0, the next to last
for *i*=1, etc).  By default the REPL result history remembers up
to 3 results.  The maximal length of the history can be set to *n*
between 0 and 10 by a call to
`(repl-result-history-max-length-set! n)`.

For convenience the reader defines an abbreviation for calling
`repl-result-history-ref`.  Tokens formed by a sequence of one or
more hash signs, such as `#`, `##`, etc, are
expanded by the reader into the list `(repl-result-history-ref i)`, where *i* is the number of hash signs minus 1.  In
other words, `#` will return the last result printed by
the REPL, `##` will return the next to last, etc.

For example:

```scheme nocheck
> (map (lambda (x) (* x x)) '(1 2 3))
(1 4 9)
> (reverse #)
(9 4 1)
> (append # ##)
(9 4 1 1 4 9)
> 1
1
> 1
1
> (+ # ##)
2
> (+ # ##)
3
> (+ # ##)
5
> ####
*** ERROR IN (console)@9.1 -- (Argument 1) Out of range
(repl-result-history-ref 3)
1>
```

### trace untrace

```scheme def
(trace proc ...)
(untrace proc ...)
```

The `trace` procedure starts tracing calls to the specified
procedures.  When a traced procedure is called, a line containing the
procedure and its arguments is displayed (using the procedure call
expression syntax).  The line is indented with a sequence of vertical
bars which indicate the nesting depth of the procedure's continuation.
After the vertical bars is a greater-than sign which indicates that
the evaluation of the call is starting.

When a traced procedure returns a result, it is displayed with the same
indentation as the call but without the greater-than sign.  This makes
it easy to match calls and results (the result of a given call is the
value at the same indentation as the greater-than sign).  If a traced
procedure P1 performs a tail call to a traced procedure P2, then P2 will
use the same indentation as P1.  This makes it easy to spot tail calls.
The special handling for tail calls is needed to preserve the space
complexity of the program (i.e. tail calls are implemented as required
by Scheme even when they involve traced procedures).

The `untrace` procedure stops tracing calls to the specified
procedures.  When no argument is passed to the `trace`
procedure, the list of procedures currently being traced is returned.
The void object is returned by the `trace` procedure when it is
passed one or more arguments.  When no argument is passed to the
`untrace` procedure stops all tracing and returns the void
object.  A compiled procedure may be traced but only if it is bound to
a global variable.

For example:

```scheme nocheck
> (define (fact n) (if (< n 2) 1 (* n (fact (- n 1)))))
> (trace fact)
> (fact 5)
| > (fact 5)
| | > (fact 4)
| | | > (fact 3)
| | | | > (fact 2)
| | | | | > (fact 1)
| | | | | 1
| | | | 2
| | | 6
| | 24
| 120
120
> (trace -)
*** WARNING -- Rebinding global variable "-" to an interpreted procedure
> (define (fact-iter n r) (if (< n 2) r (fact-iter (- n 1) (* n r))))
> (trace fact-iter)
> (fact-iter 5 1)
| > (fact-iter 5 1)
| | > (- 5 1)
| | 4
| > (fact-iter 4 5)
| | > (- 4 1)
| | 3
| > (fact-iter 3 20)
| | > (- 3 1)
| | 2
| > (fact-iter 2 60)
| | > (- 2 1)
| | 1
| > (fact-iter 1 120)
| 120
120
> (trace)
(#<procedure #2 fact-iter> #<procedure #3 -> #<procedure #4 fact>)
> (untrace)
> (fact 5)
120
```

### step step-level-set!

```scheme def
(step)
(step-level-set! level)
```

The `step` procedure enables single-stepping mode.  After the call
to `step` the computation will stop just before the interpreter
executes the next evaluation step (as defined by
`step-level-set!`).  A nested REPL is then started.  Note that
because single-stepping is stopped by the REPL whenever the prompt is
displayed it is pointless to enter `(step)` by itself.  On the
other hand entering `(begin (step) expr)` will evaluate
*expr* in single-stepping mode.

The procedure `step-level-set!` sets the stepping level which
determines the granularity of the evaluation steps when single-stepping
is enabled.  The stepping level *level* must be an exact integer in
the range 0 to 7.  At a level of 0, the interpreter ignores
single-stepping mode.  At higher levels the interpreter stops the
computation just before it performs the following operations, depending
on the stepping level:

1. procedure call
2. `delay` special form and operations at lower levels
3. `lambda` special form and operations at lower levels
4. `define` special form and operations at lower levels
5. `set!` special form and operations at lower levels
6. variable reference and operations at lower levels
7. constant reference and operations at lower levels

The default stepping level is 7.

For example:

```scheme nocheck
> (define (fact n) (if (< n 2) 1 (* n (fact (- n 1)))))
> (step-level-set! 1)
> (begin (step) (fact 5))
*** STOPPED IN (console)@3.15
1> ,s
| > (fact 5)
*** STOPPED IN fact, (console)@1.22
1> ,s
| | > (< n 2)
| | #f
*** STOPPED IN fact, (console)@1.43
1> ,s
| | > (- n 1)
| | 4
*** STOPPED IN fact, (console)@1.37
1> ,s
| | > (fact (- n 1))
*** STOPPED IN fact, (console)@1.22
1> ,s
| | | > (< n 2)
| | | #f
*** STOPPED IN fact, (console)@1.43
1> ,s
| | | > (- n 1)
| | | 3
*** STOPPED IN fact, (console)@1.37
1> ,l
| | | > (fact (- n 1))
*** STOPPED IN fact, (console)@1.22
1> ,l
| | > (* n (fact (- n 1)))
| | 24
*** STOPPED IN fact, (console)@1.32
1> ,l
| > (* n (fact (- n 1)))
| 120
120
```

### break unbreak

```scheme def
(break proc ...)
(unbreak proc ...)
```

The `break` procedure places a breakpoint on each of the
specified procedures.  When a procedure is called that has a
breakpoint, the interpreter will enable single-stepping mode (as if
`step` had been called).  This typically causes the computation
to stop soon inside the procedure if the stepping level is high
enough.

The `unbreak` procedure removes the breakpoints on the specified
procedures.  With no argument, `break` returns the list of
procedures currently containing breakpoints.  The void object is
returned by `break` if it is passed one or more arguments.  With
no argument `unbreak` removes all the breakpoints and returns the
void object.  A breakpoint can be placed on a compiled procedure but
only if it is bound to a global variable.

For example:

```scheme nocheck
> (define (double x) (+ x x))
> (define (triple y) (- (double (double y)) y))
> (define (f z) (* (triple z) 10))
> (break double)
> (break -)
*** WARNING -- Rebinding global variable "-" to an interpreted procedure
> (f 5)
*** STOPPED IN double, (console)@1.21
1> ,b
[0] double                    (console)@1:21          +
[1] triple                    (console)@2:31          (double y)
[2] f                         (console)@3:18          (triple z)
[3] (interaction)             (console)@6:1           (f 5)
1> ,e
x = 5
1> ,c
*** STOPPED IN double, (console)@1.21
1> ,c
*** STOPPED IN f, (console)@3.29
1> ,c
150
> (break)
(#<procedure #3 -> #<procedure #4 double>)
> (unbreak)
> (f 5)
150
```

### generate-proper-tail-calls

```scheme def
(generate-proper-tail-calls [new-value])
```

\[Note: this procedure is DEPRECATED and will be removed
in a future version of Gambit.  Use the `proper-tail-calls`
declaration instead.\]

The parameter object `generate-proper-tail-calls` is bound to a
boolean value controlling how the interpreter handles tail calls.
When it is bound to `#f` the interpreter will treat tail calls
like nontail calls, that is a new continuation will be created for the
call.  This setting is useful for debugging, because when a primitive
signals an error the location information will point to the call site
of the primitive even if this primitive was called with a tail call.
The initial value of this parameter object is `#t`, which means
that a tail call will reuse the continuation of the calling function.

This parameter object only affects code that is subsequently processed
by `load` or `eval`, or entered at the REPL.

For example:

```scheme nocheck
> (generate-proper-tail-calls)
#t
> (let loop ((i 1)) (if (< i 10) (loop (* i 2)) oops))
*** ERROR IN #<procedure #2>, (console)@2.47 -- Unbound variable: oops
1> ,b
[0] #<procedure #2>           (console)@2:47          oops
[1] (interaction)             (console)@2:1           ((letrec ((loop (lambda...
1> ,t
> (generate-proper-tail-calls #f)
> (let loop ((i 1)) (if (< i 10) (loop (* i 2)) oops))
*** ERROR IN #<procedure #3>, (console)@6.47 -- Unbound variable: oops
1> ,b
[0] #<procedure #3>           (console)@6:47          oops
[1] #<procedure #3>           (console)@6:32          (loop (* i 2))
[2] #<procedure #3>           (console)@6:32          (loop (* i 2))
[3] #<procedure #3>           (console)@6:32          (loop (* i 2))
[4] #<procedure #3>           (console)@6:32          (loop (* i 2))
[5] (interaction)             (console)@6:1           ((letrec ((loop (lambda...

```

### repl-backtrace-detail-level

```scheme def
(repl-backtrace-detail-level [level])
```

The parameter object `repl-backtrace-detail-level` is bound to an
exact integer that controls the amount of backtrace detail that is
displayed when an exception is caught by the REPL.  At a *level*
of 0, no backtrace is displayed.  At a *level* of 1, a backtrace
is displayed with no environment information.  At a *level* of 2,
a backtrace with the lexical environment is displayed.  At a
*level* of 3, a backtrace with the lexical and dynamic
environments is displayed.  At a *level* of 4, 5, or 6, the same
format is used as a *level* of 1, 2, or 3 respectively but the
backtrace includes frames that are normally hidden.  The initial value
of the parameter object `repl-backtrace-detail-level` is 0 unless
overridden by the runtime options
(see `-:dbLEVEL`).

### repl-highlight-source-level

```scheme def
(repl-highlight-source-level [level])
```

The parameter object `repl-highlight-source-level` is bound to an
exact integer that controls when to pinpoint source code locations
by displaying the relevant part of the source code with the location
highlighted.  At a *level* of 0, no source highlighting is used.
At a *level* of 1, source highlighting is done when an exception
is caught by the REPL, but it is not used in the frames of a backtrace.
At a *level* of 2, source highlighting is done in all situations.
The initial value of the parameter object `repl-highlight-source-level`
is 1 unless overridden by the runtime options (see `-:dhLEVEL`).

### pretty-print

```scheme def
(pretty-print obj [port])
```

This procedure pretty-prints *obj* on the port *port*.  If it
is not specified, *port* defaults to the current output-port.

For example:

```scheme nocheck
> (pretty-print
    (let* ((x '(1 2 3 4)) (y (list x x x))) (list y y y)))
(((1 2 3 4) (1 2 3 4) (1 2 3 4))
 ((1 2 3 4) (1 2 3 4) (1 2 3 4))
 ((1 2 3 4) (1 2 3 4) (1 2 3 4)))
```

### pp

```scheme def
(pp obj [port])
```

This procedure pretty-prints *obj* on the port *port*.  When
*obj* is a procedure created by the interpreter or a procedure
created by code compiled with the declaration
`debug-source`, the procedure's source code is
displayed.  If it is not specified, *port* defaults to the
interaction channel (i.e. the output will appear at the REPL).

For example:

```scheme nocheck
> (define (f g) (+ (time (g 100)) (time (g 1000))))
> (pp f)
(lambda (g)
  (+ (##time (lambda () (g 100)) '(g 100))
     (##time (lambda () (g 1000)) '(g 1000))))
```

### gc-report-set!

```scheme def
(gc-report-set! report?)
```

This procedure controls the generation of reports during garbage
collections.  If the argument is true, a brief report of memory usage
is generated after every garbage collection.  It contains: the time
taken for this garbage collection, the amount of memory allocated in
megabytes since the program was started, the size of the heap in
megabytes, the heap memory in megabytes occupied by live data, the
proportion of the heap occupied by live data, and the number of bytes
occupied by movable and nonmovable objects.

## Procedures specific to compiler

The Gambit Scheme compiler features the following procedures that
are not available in the Gambit Scheme interpreter.

### compile-file-to-target

```scheme def
(compile-file-to-target file [options: options] [output: output] [expression: expression])
```

The *file* parameter must be a string.  If *expression* is not
specified, *file* must name an existing file containing Scheme
source code.  The extension can be omitted from *file* when the
Scheme file has a `.scm`, `.sld` or `.six` extension.
By default, this procedure compiles the source file into a file
containing C code.  A different target language can be selected in the
*options*.  The generated file is named after *file* with the
extension replaced with `.c` or `.js`, as appropriate for
the target selected.  The name of the generated file can also be
specified directly with the *output* parameter.  If *output*
is a string naming a directory then the generated file is created in
that directory.  Otherwise the name of the generated file is
*output*.

Compilation options are specified through the *options* parameter
which must be an association list.  Any combination of the following
options can be used: `target`, `verbose`, `report`, `expansion`,
`gvm`, `debug`, `module-ref`, and `linker-name`.

When *expression* is specified, the *file* parameter is not
open or read.  Instead, *expression* is used as though it was the
content of the file.  This makes it possible to compile source code
without having to create a file to contain the code.  Note that
*file* is used in error messages and to determine the output file
name if *output* is not specified.

When the compilation is successful, `compile-file-to-target` returns
the name of the file generated.  When there is a compilation error,
`#f` is returned.

```sh
$ cat h.scm
(display "hello") (newline)
$ gsc
Gambit v4.9.8-138-ge566b3d7

> (compile-file-to-target "h")
"/Users/feeley/gambit/doc/h.c"
```

### compile-file

```scheme def
(compile-file file [options: options] [output: output] [base: base] [expression: expression] [cc-options: cc-options] [ld-options-prelude: ld-options-prelude] [ld-options: ld-options])
```

The *file*, *options*, *output*, and *expression* parameters have the
same meaning as for the `compile-file-to-target` procedure, except that
*file* may be a Scheme source file or a
file possibly generated by the Gambit Scheme compiler (for example
with the `compile-file-to-target` procedure).  The
*cc-options* parameter is a string containing the options to pass
to the C compiler and the *ld-options-prelude* and
*ld-options* parameters are strings containing the options to pass
to the C linker (the options in *ld-options-prelude* are passed to
the C linker before the input file and the options in *ld-options*
are passed after).

The `compile-file` procedure compiles the source file *file*
into an object file, which is either a file dynamically loadable using
the `load` procedure, or a C linkable object file destined to be
linked with the C linker (for example to create a standalone
executable program).  The presence of the
`obj` option in *options* will cause the creation of a C
linkable object file and therefore the options
*ld-options-prelude* and *ld-options* are ignored, otherwise a
dynamically loadable file is created.  In both cases, if *file* is
a Scheme source file, the compiler first compiles *file* to a C
file which is created in the same directory as *file* regardless
of the *output* parameter.  Then the C file is compiled with the C
compiler.

When the compilation is successful, `compile-file` returns the
name of the object file generated.  When there is a compilation error,
`#f` is returned.

The name of the object file can be specified with the *output*
parameter.  If *output* is a string naming a directory then the
object file is created in that directory.  Otherwise the name of the
object file is *output*.

In the case of a dynamically loadable object file, by default the
object file is named after *file* with the extension replaced with
`.on`, where *n* is a positive integer that acts as a
version number.  The next available version number is generated
automatically by `compile-file`.

When dynamically loaded object files are loaded using the `load`
procedure, the `.on` extension can be specified (to select
a particular version) or omitted (to load the file with a
`.on` extension with the highest *n* consecutively from
1).  When the `.on` extension is not specified and older
versions are no longer needed, all versions must be deleted and the
compilation must be repeated (this is necessary because the file name,
including the extension, is used to name some of the exported symbols
of the object file).

Note that dynamically loadable object files can only be generated on
host operating systems that support dynamic loading.

```sh
$ cat h.scm
(display "hello") (newline)
$ gsc
Gambit v4.9.8-138-ge566b3d7

> (compile-file "h")
"/Users/feeley/gambit/doc/h.o1"
> (load "h")
hello
"/Users/feeley/gambit/doc/h.o1"
> (compile-file-to-target "h" output: "h.o99.c")
"/Users/feeley/gambit/doc/h.o99.c"
> (compile-file "h.o99.c")
"/Users/feeley/gambit/doc/h.o99"
> (load "h.o99")
hello
"/Users/feeley/gambit/doc/h.o99"
> (compile-file-to-target "h")
"/Users/feeley/gambit/doc/h.c"
> (compile-file "h.c" options: '(obj))
"/Users/feeley/gambit/doc/h.o"
```

### link-incremental

```scheme def
(link-incremental module-list [output: output] [linker-name: linker-name] [base: base] [warnings?: warnings?])
```

The first parameter must be a non empty list of strings naming Scheme
modules to link (the file extension may be omitted).  An incremental
link file is generated for the modules specified in *module-list*.
By default the link file generated is named
`last_.ext`, where *last* is the name of the last
module, without the file extension, and *ext* is the appropriate
extension for the target.  The name of the generated link file can be
specified with the *output* parameter.  If *output* is a
string naming a directory then the link file is created in that
directory.  Otherwise the name of the link file is *output*.

The base link file is specified by the *base* parameter, which
must be a string.  By default the base link file is the Gambit runtime
library link file `~~lib/_gambit` (with extension appropriate for
the target).  However, when *base* is supplied it is the name of
the base link file (the file extension may be omitted).

The *warnings?* parameter controls whether warnings are
generated for undefined references.

The following example shows how to build the executable program
`hello` which contains the two Scheme modules `h.scm` and
`w.six`.

```sh
$ uname -srmp
Darwin 8.1.0 Power Macintosh powerpc
$ cat h.scm
(display "hello") (newline)
$ cat w.six
display("world"); newline();
$ gsc
Gambit v4.9.8-138-ge566b3d7

> (compile-file-to-target "h")
"/Users/feeley/gambit/doc/h.c"
> (compile-file-to-target "w")
"/Users/feeley/gambit/doc/w.c"
> (link-incremental '("h" "w") output: "hello.c")
"/Users/feeley/gambit/doc/hello_.c"
> ,q
$ gsc -obj h.c w.c hello.c
h.c:
w.c:
hello.c:
$ gcc h.o w.o hello.o -lgambit -o hello
$ ./hello
hello
world
```

### link-flat

```scheme def
(link-flat module-list [output: output] [linker-name: linker-name] [warnings?: warnings?])
```

The first parameter must be a non empty list of strings naming Scheme
modules to link (the file extension may be omitted).  The first string
must be the name of a Scheme module or the name of a link file and the
remaining strings must name Scheme modules.  A flat link file is
generated for the modules specified in *module-list*.  By default
the link file generated is named `last_.ext`, where
*last* is the name of the last module, without the file extension,
and *ext* is the appropriate extension for the target.  The name
of the generated link file can be specified with the *output*
parameter.  If *output* is a string naming a directory then the
link file is created in that directory.  Otherwise the name of the
link file is *output*.  If a dynamically loadable object file is
produced from the link file `output`, then the name of the
dynamically loadable object file must be `output` stripped
of its file extension.

The *warnings?* parameter controls whether warnings are
generated for undefined references.

The following example shows how to build the dynamically loadable object
file `lib.o1` which contains the two Scheme modules
`m6.scm` and `m7.scm`.

```sh
$ uname -srmp
Darwin 8.1.0 Power Macintosh powerpc
$ cat m6.scm
(define (f x) (g (* x x)))
$ cat m7.scm
(define (g y) (+ n y))
$ gsc
Gambit v4.9.8-138-ge566b3d7

> (compile-file-to-target "m6")
"/Users/feeley/gambit/doc/m6.c"
> (compile-file-to-target "m7")
"/Users/feeley/gambit/doc/m7.c"
> (link-flat '("m6" "m7") output: "lib.o1.c")
*** WARNING -- "*" is not defined,
***            referenced in: ("m6.c")
*** WARNING -- "+" is not defined,
***            referenced in: ("m7.c")
*** WARNING -- "n" is not defined,
***            referenced in: ("m7.c")
"/Users/feeley/gambit/doc/lib.o1.c"
> ,q
$ gcc -bundle -D___DYNAMIC m6.c m7.c lib.o1.c -o lib.o1
$ gsc
Gambit v4.9.8-138-ge566b3d7

> (load "lib")
*** WARNING -- Variable "n" used in module "m7" is undefined
"/Users/feeley/gambit/doc/lib.o1"
> (define n 10)
> (f 5)
35
> ,q
```

The warnings indicate that there are no definitions (`define`s or
`set!`s) of the variables `*`, `+` and `n` in the
modules contained in the library.  Before the library is used, these
variables will have to be bound; either implicitly (by the runtime
library) or explicitly.

## Loading

### load

```scheme def
(load path)
```

The `load` procedure's *path* argument, a string, specifies
the location in the file system of a file to load.  Loading a file
executes the code contained in the file, which is either source code
or compiled code (a dynamically loadable *object file* created by
the Gambit Scheme compiler, see the procedure `compile-file`).
When *path* has no extension the `load` procedure first
attempts to load the file with no extension as a Scheme source file.
If that file doesn't exist it will search for both a source file and
an object file.  The object file's path is obtained by adding to
*path* a `.on` extension with the highest consecutive
version number starting with 1.  The source file's path is obtained by
adding to *path* the file extensions `.sld`, `.scm` and
`.six` (the first found is the source file).  If both a source
file and an object file exist, then the one with the latest
modification time is loaded.  Otherwise the file that is found is
loaded.  When *path* has an extension, the `load` procedure
will only attempt to load the file with that specific extension.
After executing the code contained in the file, the `load`
procedure returns the path of the file that was loaded.

When a source code file is loaded its extension is used to determine
how it is parsed, unless the file's first line is a special script
line (see [Scheme scripts](loading.md#scheme-scripts)).  When the extension is different from
`.six` the content of the file is parsed using the normal Scheme
prefix syntax.  When the extension is `.six` the content of the
file is parsed using the Scheme infix syntax extension (see
[Scheme infix syntax extension](syntax.md#scheme-infix-syntax-extension)).

Due to operating system limitations, loading a given `.on`
object file more than once in the same process is not supported.  It
is possible however to recompile the source code file to create a new
`.om` object file with *m* > *n* and load that
object file.

For example:

```sh
$ cat my-mod.scm
(define (double x) (* x 2))
(display "my-mod has finished loading!!!\n")
$ gsi
Gambit v4.9.8-138-ge566b3d7

> (load "my-mod")
my-mod has finished loading!!!
"/Users/feeley/gambit/doc/my-mod.scm"
> (double 21)
42
> (load "my-mod.scm")
my-mod has finished loading!!!
"/Users/feeley/gambit/doc/my-mod.scm"
> ,q
$ gsc my-mod
$ gsi
Gambit v4.9.8-138-ge566b3d7

> (load "my-mod")
my-mod has finished loading!!!
"/Users/feeley/gambit/doc/my-mod.o1"
> (double 21)
42
> (load "my-mod")
*** ERROR IN (console)@3.1 -- Can't load a given object file more than once
(load "my-mod")
1>
```

Note that any macro definition in the loaded file is local to the file
and is not visible from the REPL or other files that loaded this file.
The `include` form can be used to access the macros defined in
another file.

## Installing Modules

When a module is imported, the processing of the `import` form
must locate and read the source code of the module at macro expansion
time to determine which names are exported and to what they are
mapped.  The list of module search directories (`~~lib` followed
by `~~userlib` by default) is searched to find the module's
source code.  At execution time the same search algorithm is used to
locate and load the module, either in source code form or compiled
form.  The `~~lib` directory is where the system's builtin
modules are put when Gambit is installed.  The `~~userlib`
directory is a convenient place where other modules can be installed
by the user because locating them does not require extending the list
of module search directories.

### module-search-order-reset! module-search-order-add!

```scheme def
(module-search-order-reset!)
(module-search-order-add! dir)
```

The list of module search directories can be modified using the
procedures `module-search-order-reset!` and
`module-search-order-add!` that respectively clear the list and
extend the list with the directory *dir* which must be a
string. The list can also be extended by using the
`-:search=`*DIR* runtime option or by a command line argument
to `gsi` and `gsc` that ends with a path separator or a
`.` (see [##demand-module and ##supply-module forms](loading.md#demand-module-and-supply-module-forms)).

For example:

```sh
$ cat foobar.sld
(define-library (foobar)
  (import (scheme write))
  (begin (display "foobar library has executed\n")))
$ gsi
Gambit v4.9.8-138-ge566b3d7

> (import (foobar))
*** ERROR IN (stdin)@1.9 -- Cannot find library (foobar)
> (module-search-order-add! ".")
> (import (foobar))
foobar library has executed
> ,q
$ gsi -:search=. foobar
foobar library has executed
$ gsi . foobar
foobar library has executed
```

### module-whitelist-reset! module-whitelist-add!

```scheme def
(module-whitelist-reset!)
(module-whitelist-add! source)
```

When modules are installed it is done at the granularity of a
*package*, which is defined as a `git` repository possibly
containing more than one module.  For example, if the hosted module
`github.com/gambit/hello/demo` needs to be installed it is all of
the code at `github.com/gambit/hello` that is installed (this
includes the three modules `github.com/gambit/hello`,
`github.com/gambit/hello/demo`, and
`github.com/gambit/hello/test`).

For convenience the runtime system will automatically install in the
`~~userlib` directory any hosted module that is from a trusted
source.  The whitelist of trusted sources, which initially contains
only `github.com/gambit`, can be modified using the procedures
`module-whitelist-reset!` and `module-whitelist-add!` that
respectively clear the list and extend the list with the source
*source* which must be a string, symbol or list specifying a hosted module reference. The list can also be extended
with the `-:whitelist=`*SOURCE* runtime option.

For example:

```sh
$ gsi github.com/gambit/hello/demo  # auto-install of github.com/gambit/hello package
People customarily greet each other when they meet.
In English you can say: hello Bob, nice to see you!
In French you can say: bonjour Bob, je suis enchanté!
Demo source code: /Users/feeley/.gambit_userlib/github.com/gambit/hello/@/demo.scm
$ gsi github.com/feeley/roman/demo  # no auto-install because not on whitelist
*** ERROR IN ##main -- No such file or directory
(load "github.com/feeley/roman/demo")
$ gsi -:whitelist=github.com/feeley github.com/feeley/roman/demo
1 is I in roman numerals
2 is II in roman numerals
4 is IV in roman numerals
8 is VIII in roman numerals
16 is XVI in roman numerals
32 is XXXII in roman numerals
64 is LXIV in roman numerals
$ gsi github.com/feeley/roman/demo   # OK because module is now installed
1 is I in roman numerals
2 is II in roman numerals
4 is IV in roman numerals
8 is VIII in roman numerals
16 is XVI in roman numerals
32 is XXXII in roman numerals
64 is LXIV in roman numerals
$ gsi github.com/feeley/roman/test   # the test module was also installed
*** all tests passed out of a total of 19 tests
```

The use of the runtime option `-:whitelist` (with no `=`*SOURCE*)
will disable the automatic installation of modules, even from
`github.com/gambit`.  For example:

```sh
$ gsi -:whitelist github.com/gambit/hello/demo
*** ERROR IN ##main -- No such file or directory
(load "github.com/gambit/hello/demo")
```

A manual management of packages is nevertheless possible with the
`gsi` package management operations.  These are invoked with the
command line options `-install`, `-uninstall`, and
`-update` which respectively install, uninstall and update
packages.  The package management operations accept a list of
packages.  Packages are installed in `~~userlib` which is mapped
to `~/.gambit_userlib` by default.  An optional
`-dir dir` option can be used to install the package in
some other directory.

For example:

```sh
$ gsi -install github.com/feeley/roman
installing github.com/feeley/roman to /Users/feeley/.gambit_userlib/
$ gsi github.com/feeley/roman/demo
1 is I in roman numerals
2 is II in roman numerals
4 is IV in roman numerals
8 is VIII in roman numerals
16 is XVI in roman numerals
32 is XXXII in roman numerals
64 is LXIV in roman numerals
$ gsi -uninstall github.com/feeley/roman
uninstalling github.com/feeley/roman from /Users/feeley/.gambit_userlib/
$ gsi -install -dir ~/mylibs github.com/feeley/roman
installing github.com/feeley/roman to /Users/feeley/mylibs
$ gsi ~/mylibs/ github.com/feeley/roman/demo
1 is I in roman numerals
2 is II in roman numerals
4 is IV in roman numerals
8 is VIII in roman numerals
16 is XVI in roman numerals
32 is XXXII in roman numerals
64 is LXIV in roman numerals
```

Local `git` repositories can also be installed manually with the
package management operations using a path to the local repository.
This can be useful during the development phase before a library
becomes hosted.

For example:

```sh
$ mkdir some
$ mkdir some/dir
$ mkdir some/dir/mylib
$ cd some/dir/mylib
$ cat > mylib.sld
(define-library (mylib)
  (import (scheme write))
  (begin (display "mylib library has executed\n")))
$ git init
Initialized empty Git repository in /Users/feeley/doc/some/dir/mylib/.git/
$ git add mylib.sld
$ git commit -m "first commit"
[master (root-commit) c3f6aff] first commit
 1 file changed, 3 insertions(+)
 create mode 100644 mylib.sld
$ cd ../../..
$ gsi some/dir/ mylib   # execution of mylib without installation
mylib library has executed
$ gsi -install some/dir/mylib
installing some/dir/mylib to /Users/feeley/.gambit_userlib/
$ gsi mylib   # execution of mylib after installation
mylib library has executed
```

## Showing exceptions and environments

### display-exception display-exception-in-context

```scheme def
(display-exception exc [port])
(display-exception-in-context exc cont [port])
```

These show the message for an exception, as the REPL does. *port* defaults to the current error port. `display-exception-in-context` also shows where it happened, from
the continuation *cont*.

### display-procedure-environment display-continuation-environment display-continuation-dynamic-environment

```scheme def
(display-procedure-environment proc [port])
(display-continuation-environment cont [port])
(display-continuation-dynamic-environment cont [port])
```

These show the variables that a procedure or a continuation has access to, with their values, or the parameters of the dynamic
environment of a continuation. They need the environments in the code, which interpreted code has.

## Interrupts

### current-user-interrupt-handler default-user-interrupt-handler defer-user-interrupts

```scheme def
(current-user-interrupt-handler [handler])
(default-user-interrupt-handler)
(defer-user-interrupts)
```

`current-user-interrupt-handler` is a parameter: the procedure without parameters that is called for a user interrupt, such as
when `Ctrl-C` is pressed. `default-user-interrupt-handler` is the one that starts a nested REPL. `defer-user-interrupts` only
remembers the interrupt; when another handler is set, that one is called for it.

### poll-point

```scheme def
(poll-point)
```

Handles the interrupts that are pending, such as those that switch threads. The compiler puts these points into the code by
itself, unless it is told not to.

### dead-end

```scheme def
(dead-end)
```

Never returns: it loops without end.

### main

```scheme def
(main arg ...)
```

The procedure that a script of the host calls with its arguments, which does nothing and returns 0 unless the script defines
it. A program in Gerbil defines and exports its own `main`.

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
