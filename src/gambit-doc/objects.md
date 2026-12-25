# Objects, Procedures and Control

<!-- Made by doc/gambit-doc.ss. Don't edit it: edit the text in src/gerbil/runtime/gambit, and run that again. -->

Equality, booleans, symbols, keywords and boxes; procedures, promises, evaluation, continuations and parameters.

These primitives are available in the Gerbil prelude. See the [Gambit reference](../gambit.md) for related topics.

## Comparing objects

### eq? eqv? equal?

```scheme def
(eq? obj1 obj2)
(eqv? obj1 obj2)
(equal? obj1 obj2)
```

`eq?` tells whether both are the same object. `eqv?` is also true for numbers of the same value and exactness.
`equal?` also compares what is in pairs, vectors, strings, boxes and the like. Compare numbers with `eqv?` or `=`, and not `eq?`.

```scheme
> (eq? 'a 'a)
#t
> (eqv? 1.5 1.5)
#t
> (eqv? 1 1.)
#f
> (equal? '(1 "two") (list 1 "two"))
#t
```

## Booleans and symbols

### not boolean? boolean=?

```scheme def
(not obj)
(boolean? obj)
(boolean=? boolean1 boolean2 ...)
```

Only `#f` is false: `not` returns `#t` for it, and `#f` for all other objects. `boolean?` tells whether *obj* is `#t` or
`#f`, and `boolean=?` whether its arguments are the same boolean.

```scheme
> (not '())
#f
> (boolean? #f)
#t
```

### symbol? symbol->string string->symbol symbol=?

```scheme def
(symbol? obj)
(symbol->string symbol)
(string->symbol string)
(symbol=? symbol1 symbol2 ...)
```

`symbol->string` returns the name of a symbol, which must not be changed, and `string->symbol` the symbol of that name.
`symbol=?` tells whether its arguments are the same symbol.

```scheme
> (symbol->string 'gerbil)
"gerbil"
> (string->symbol "Hello world")
|Hello world|
```

## Procedures

### procedure? apply

```scheme def
(procedure? obj)
(apply proc obj ... list)
```

`procedure?` tells whether *obj* is a procedure. `apply` calls *proc* with the objects and then the elements of *list* as
its arguments.

```scheme
> (procedure? car)
#t
> (apply + 1 2 '(3 4))
10
```

### values call-with-values

```scheme def
(values obj ...)
(call-with-values producer consumer)
```

`values` returns all of its arguments, as multiple values. `call-with-values` calls *producer* without arguments, and then
*consumer* with the values that it returned.

```scheme
> (call-with-values (lambda () (values 1 2)) +)
3
```

### dynamic-wind

```scheme def
(dynamic-wind before thunk after)
```

Calls the three procedures in this order, without arguments, and returns the values of *thunk*. It calls *after* also when
control leaves *thunk* in another way, through a continuation or an exception that is caught outside, and *before* when it
comes back in.

```scheme
> (let (trace '())
    (dynamic-wind
      (lambda () (set! trace (cons 'in trace)))
      (lambda () (set! trace (cons 'body trace)))
      (lambda () (set! trace (cons 'out trace))))
    (reverse trace))
(in body out)
```

## Promises

### force promise? touch

```scheme def
(force obj)
(promise? obj)
(touch obj)
```

A promise is what `delay` returns. `force` returns its value, which it computes at the first call only; other objects it
returns as they are. `touch` does what `force` does for a promise. The `make-promise` of Gerbil isn't that of R7RS, as it
takes a procedure: it is in [Control Flow](../gerbil/runtime/control-flow.md).

```scheme
> (force (delay (+ 1 2)))
3
> (force 5)
5
```

## Boxes

### box box? unbox set-box!

```scheme def
(box obj)
(box? obj)
(unbox box)
(set-box! box obj)
```

These procedures implement the *box* data type.  A box is a
cell containing a single mutable field.  The lexical syntax
of a box containing the object *obj* is `#&obj`
(see [Box syntax](syntax.md#box-syntax)).

The procedure `box` returns a new box object whose content is
initialized to *obj*.  The procedure `box?` returns `#t`
if *obj* is a box, and otherwise returns `#f`.  The procedure
`unbox` returns the content of the box *box*.  The procedure
`set-box!` changes the content of the box *box* to *obj*.
The procedure `set-box!` returns an unspecified value.

For example:

```scheme
> (define b (box 0))
> b
#&0
> (define (inc!) (set-box! b (+ (unbox b) 1)))
> (inc!)
> b
#&1
> (unbox b)
1
```

## Keywords and symbols

### keyword? keyword->string string->keyword

```scheme def
(keyword? obj)
(keyword->string keyword)
(string->keyword string)
```

These procedures implement the *keyword* data type.  Keywords are
similar to symbols but are self evaluating and distinct from the
symbol data type.  The lexical syntax of keywords is specified in
[Keyword syntax](syntax.md#keyword-syntax).

The procedure `keyword?` returns `#t` if *obj* is a
keyword, and otherwise returns `#f`.  The procedure
`keyword->string` returns the name of *keyword* as a string.
The procedure `string->keyword` returns the keyword whose name is
*string*.

For example:

```scheme
> (keyword? 'color)
#f
> (keyword? color:)
#t
> (keyword->string color:)
"color"
> (string->keyword "color")
color:
```

### gensym

```scheme def
(gensym [prefix])
```

This procedure returns a new *uninterned symbol*.  Uninterned symbols
are guaranteed to be distinct from the symbols generated by the
procedures `read` and `string->symbol`.  The symbol
*prefix* is the prefix used to generate the new symbol's name.  If
it is not specified, the prefix defaults to `g`.

For example:

```scheme
> (gensym)
#:g0
> (gensym)
#:g1
> (gensym 'star-trek-)
#:star-trek-2
```

### string->uninterned-symbol uninterned-symbol?

```scheme def
(string->uninterned-symbol name [hash])
(uninterned-symbol? obj)
```

The procedure `string->uninterned-symbol` returns a new uninterned
symbol whose name is *name* and hash is *hash*.  The name must
be a string and the hash must be a nonnegative fixnum.

The procedure `uninterned-symbol?` returns `#t` when
*obj* is a symbol that is uninterned and `#f` otherwise.

For example:

```scheme
> (uninterned-symbol? (gensym))
#t
> (string->uninterned-symbol "foo")
#:foo
> (uninterned-symbol? (string->uninterned-symbol "foo"))
#t
> (uninterned-symbol? 'hello)
#f
> (uninterned-symbol? 123)
#f
```

### string->uninterned-keyword uninterned-keyword?

```scheme def
(string->uninterned-keyword name [hash])
(uninterned-keyword? obj)
```

The procedure `string->uninterned-keyword` returns a new uninterned
keyword whose name is *name* and hash is *hash*.  The name must
be a string and the hash must be a nonnegative fixnum.

The procedure `uninterned-keyword?` returns `#t` when
*obj* is a keyword that is uninterned and `#f` otherwise.

For example:

```scheme
> (string->uninterned-keyword "foo")
#:foo:
> (uninterned-keyword? (string->uninterned-keyword "foo"))
#t
> (uninterned-keyword? hello:)
#f
> (uninterned-keyword? 123)
#f
```

## Evaluation

### identity

```scheme def
(identity obj)
```

This procedure returns *obj*.

### void

```scheme def
(void)
```

This procedure returns the void object.  The read-eval-print loop
prints nothing when the result is the void object.

### eval

```scheme def
(eval expr [env])
```

The first parameter is a datum representing an expression.  The
`eval` procedure evaluates this expression in the global
interaction environment and returns the result.  If present, the
second parameter is ignored (it is provided for compatibility with
R5RS).

For example:

```scheme
> (eval '(+ 1 2))
3
> ((eval 'car) '(1 2))
1
> (eval '(define x 5))
> x
5
```

### compilation-target

```scheme def
(compilation-target)
```

This procedure can only be executed during the phase of the Scheme
code's processing (*compilation*) that corresponds to macro
expansion.  Calls to this procedure are typically contained in macro
definitions but they can also be contained in procedures that are
called from a macro definition's body directly or indirectly.

The result returned by the `compilation-target` procedure
gives an indication of the target language of the *compilation*.
This can be used to write macros that depend on the type of *compilation*
and the target language.

When the result is the symbol `T` the macro expansion is in the
context of compiling to the target language `T`, e.g. `C`,
`js`, etc.  When the result is a single element list `(T)`
the macro expansion is for the interpreter which itself was compiled
for the target language `T`, e.g. `(C)`, `(js)`, etc.

For example:

```sh
$ cat ct.scm
(define (level-0)
  (string-append "0: " (object->string (compilation-target))))

(define-macro (test)

  (define (level-1)
    (string-append "1: " (object->string (compilation-target))))

  (define-macro (level-2)
    (string-append "2: " (object->string (compilation-target))))

  `(list ,(level-1) ,(level-2)))

(pp (test))

(pp (level-0)) ;; run time exception
$ gsi ct.scm
("1: (C)" "2: (C)")
*** ERROR IN level-0, "ct.scm"@2.40 -- Not in compilation context
(compilation-target)
$ gsc -target js -exe ct.scm
$ ./ct
("1: js" "2: (C)")
*** ERROR IN level-0 -- Not in compilation context
(compilation-target)
```

Regardless of whether `ct.scm` is being processed by the
interpreter or the compiler, the body of the `level-0` procedure
is not in a compilation context and in the body of the `level-2`
macro the compilation target is `(C)` indicating that the macro
expansion is being done for interpretation.

During the execution of the `level-1` procedure, the
compilation target will correspond to what is processing
`ct.scm` (interpreter or compiler).

Note that the compilation target can also be tested by the
`cond-expand` special form.

## Continuations

### continuation? continuation-capture continuation-graft continuation-return

```scheme def
(continuation? obj)
(continuation-capture proc)
(continuation-graft cont proc obj ...)
(continuation-return cont obj ...)
```

These procedures provide access to internal first-class continuations
which are represented using continuation objects distinct from procedures.

The procedure `continuation?` returns `#t` when *obj* is
a continuation object and `#f` otherwise.

The procedure `continuation-capture` is similar to the
`call/cc` procedure but it represents the continuation with a
continuation object.  The *proc* parameter must be a procedure
accepting a single argument.  The procedure
`continuation-capture` reifies its continuation and calls
*proc* with the corresponding continuation object as its sole
argument.  Like for `call/cc`, the implicit continuation of the
call to *proc* is the implicit continuation of the call to
`continuation-capture`.

The procedure `continuation-graft` performs a procedure call to
the procedure *proc* with arguments *obj*… and the
implicit continuation corresponding to the continuation object
*cont*.  The current continuation of the call to procedure
`continuation-graft` is ignored.

The procedure `continuation-return` invokes the implicit
continuation corresponding to the continuation object *cont* with
the result(s) *obj*….  This procedure can be easily
defined in terms of `continuation-graft`:

```scheme
(define (continuation-return cont . objs)
  (continuation-graft cont apply values objs))
```

For example:

```scheme
> (define x #f)
> (define p (make-parameter 11))
> (pp (parameterize ((p 22))
        (cons 33 (continuation-capture
                  (lambda (c) (set! x c) 44)))))
(33 . 44)
> x
#<continuation #2>
> (continuation-return x 55)
(33 . 55)
> (continuation-graft x (lambda () (expt 2 10)))
(33 . 1024)
> (continuation-graft x expt 2 10)
(33 . 1024)
> (continuation-graft x (lambda () (p)))
(33 . 22)
> (define (map-sqrt1 lst)
    (call/cc
     (lambda (k)
       (map (lambda (x)
              (if (< x 0)
                  (k 'error)
                  (sqrt x)))
            lst))))
> (map-sqrt1 '(1 4 9))
(1 2 3)
> (map-sqrt1 '(1 -1 9))
error
> (define (map-sqrt2 lst)
    (continuation-capture
     (lambda (c)
       (map (lambda (x)
              (if (< x 0)
                  (continuation-return c 'error)
                  (sqrt x)))
            lst))))
> (map-sqrt2 '(1 4 9))
(1 2 3)
> (map-sqrt2 '(1 -1 9))
error
```

### display-continuation-backtrace

```scheme def
(display-continuation-backtrace cont [port [detail-level [highlight-source-level [depth [max-head [max-tail [line-numbers? [context-inner [context-outer]]]]]]]]])
```

The procedure `display-continuation-backtrace` displays the
frames of the continuation corresponding to the continuation object
*cont* on the port *port*.  If it is not specified, *port*
defaults to the current output-port.  The frames are displayed in the
same format as the REPL's `,b` command.

The parameter *detail-level*, which defaults to the value of the
parameter object `repl-backtrace-detail-level` or `1`
whichever is larger, controls the amount of backtrace detail that is
displayed
(see `repl-backtrace-detail-level`).

The parameter *highlight-source-level*, which defaults to the
value of the parameter object
`repl-highlight-source-level`, controls when to
pinpoint source code locations by displaying the relevant part of the
source code with the location highlighted
(see `repl-highlight-source-level`).

The parameter *depth*, which defaults to 0, causes the frame numbers
to be offset by that value.

The parameters *max-head* and *max-tail*, which default to 10
and 4 respectively, control how many frames are displayed at the head
and tail of the continuation.

The parameter *line-numbers?*, which defaults to `#t`, controls
the printing of line numbers when source code highlighting.

The parameters *context-inner* and *context-outer*, which
default to 2 and 2 respectively, control how many lines of source code
to include inside the highlighted section and outside the highlighted
section when source code highlighting.

For example:

```scheme nocheck
> (define x #f)
> (define (fib n)
    (if (< n 2)
        (continuation-capture
         (lambda (c) (set! x c) 1))
        (+ (fib (- n 1))
           (fib (- n 2)))))
> (fib 10)
89
> (display-continuation-backtrace x)
[0] fib            (stdin)@7.12-7.25   (fib (- n 2))
[1] fib            (stdin)@7:12-7:25   (fib (- n 2))
[2] fib            (stdin)@7:12-7:25   (fib (- n 2))
[3] fib            (stdin)@7:12-7:25   (fib (- n 2))
[4] fib            (stdin)@7:12-7:25   (fib (- n 2))
[5] (interaction)  (stdin)@8:1-8:9     (fib 10)
#f
> (display-continuation-backtrace x (current-output-port) 2)
[0] fib            (stdin)@7.12-7.25   (fib (- n 2))
         n = 2
[1] fib            (stdin)@7:12-7:25   (fib (- n 2))
         n = 4
[2] fib            (stdin)@7:12-7:25   (fib (- n 2))
         n = 6
[3] fib            (stdin)@7:12-7:25   (fib (- n 2))
         n = 8
[4] fib            (stdin)@7:12-7:25   (fib (- n 2))
         n = 10
[5] (interaction)  (stdin)@8:1-8:9     (fib 10)
#f
> (display-continuation-backtrace x (current-output-port) 4)
[0] fib            (stdin)@7.12-7.25   (fib (- n 2))
[1] fib            (stdin)@6:9-7:26    (+ (fib (- n 1...
[2] fib            (stdin)@7:12-7:25   (fib (- n 2))
[3] fib            (stdin)@6:9-7:26    (+ (fib (- n 1...
[4] fib            (stdin)@7:12-7:25   (fib (- n 2))
[5] fib            (stdin)@6:9-7:26    (+ (fib (- n 1...
[6] fib            (stdin)@7:12-7:25   (fib (- n 2))
[7] fib            (stdin)@6:9-7:26    (+ (fib (- n 1...
[8] fib            (stdin)@7:12-7:25   (fib (- n 2))
[9] fib            (stdin)@6:9-7:26    (+ (fib (- n 1...
...
[12] ##dynamic-env-bind
[13] ##with-no-result-expected-toplevel
[14] ##repl-debug-main
[15] ##kernel-handlers
#f
```

### call-with-current-continuation call/cc

```scheme def
(call-with-current-continuation proc)
(call/cc proc)
```

The procedure `call-with-current-continuation` is bound to the
global variables `call-with-current-continuation` and
`call/cc`.

## Dynamic environment

The *dynamic environment* is the structure which allows the system
to find the value returned by the standard procedures
`current-input-port` and `current-output-port`.  The
standard procedures `with-input-from-file` and
`with-output-to-file` extend the dynamic environment to produce a
new dynamic environment which is in effect for the dynamic extent of
the call to the thunk passed as their last argument.  These procedures
are essentially special purpose dynamic binding operations on hidden
dynamic variables (one for `current-input-port` and one for
`current-output-port`).  Gambit generalizes this dynamic binding
mechanism to allow the user to introduce new dynamic variables, called
*parameter objects*, and dynamically bind them.  The parameter
objects implemented by Gambit are compatible with the specification of
the “Parameter objects SRFI” (SRFI 39).

One important issue is the relationship between the dynamic
environments of the parent and child threads when a thread is created.
Each thread has its own dynamic environment that is accessed when
looking up the value bound to a parameter object by that thread.  When
a thread's dynamic environment is extended it does not affect the
dynamic environment of other threads.  When a thread is created it is
given a dynamic environment whose bindings are inherited from the
parent thread.  In this inherited dynamic environment the parameter
objects are bound to the same cells as the parent's dynamic
environment (in other words an assignment of a new value to a
parameter object is visible in the other thread).

Another important issue is the interaction between the
`dynamic-wind` procedure and dynamic environments.  When a thread
creates a continuation, the thread's dynamic environment and the
`dynamic-wind` stack are saved within the continuation (an
alternate but equivalent point of view is that the `dynamic-wind`
stack is part of the dynamic environment).  When this continuation is
invoked the required `dynamic-wind` before and after thunks are
called and the saved dynamic environment is reinstated as the dynamic
environment of the current thread.  During the call to each required
`dynamic-wind` before and after thunk, the dynamic environment
and the `dynamic-wind` stack in effect when the corresponding
`dynamic-wind` was executed are reinstated.  Note that this
specification precisely defines the semantics of calling
`call-with-current-continuation` or invoking a continuation
within a before or after thunk.  The semantics are well defined even
when a continuation created by another thread is invoked.  Below is an
example exercising the subtleties of this semantics.

```scheme
(with-output-to-file
 "foo"
 (lambda ()
   (let ((k (call-with-current-continuation
             (lambda (exit)
               (with-output-to-file
                "bar"
                (lambda ()
                  (dynamic-wind
                   (lambda ()
                     (write '(b1))
                     (force-output))
                   (lambda ()
                     (let ((x (call-with-current-continuation
                               (lambda (cont) (exit cont)))))
                       (write '(t1))
                       (force-output)
                       x))
                   (lambda ()
                     (write '(a1))
                     (force-output)))))))))
     (if k
         (dynamic-wind
          (lambda ()
            (write '(b2))
            (force-output))
          (lambda ()
            (with-output-to-file
             "baz"
             (lambda ()
               (write '(t2))
               (force-output)
               ; go back inside (with-output-to-file "bar" ...)
               (k #f))))
          (lambda ()
            (write '(a2))
            (force-output)))))))
```

The following actions will occur when this code is executed:
`(b1)(a1)` is written to “bar”, `(b2)` is then written to
“foo”, `(t2)` is then written to “baz”, `(a2)` is then
written to “foo”, and finally `(b1)(t1)(a1)` is written to
“bar”.

### make-parameter

```scheme def
(make-parameter obj [set-filter [get-filter]])
```

The dynamic environment is composed of two parts: the *local
dynamic environment* and the *global dynamic environment*.  There
is a single global dynamic environment, and it is used to lookup
parameter objects that can't be found in the local dynamic
environment.

The `make-parameter` procedure returns a new *parameter
object*.  The *set-filter* argument is a one argument “set” conversion
procedure.  The *get-filter* argument is a one argument “get” conversion
procedure.  If they are not specified the conversion procedures
default to the identity function.

The global dynamic environment is updated to associate the parameter
object to a new cell.  The initial content of the cell is the result
of applying the “set” conversion procedure to *obj*.

A parameter object is a procedure which accepts zero or one argument.
The cell bound to a particular parameter object in the dynamic
environment is accessed by calling the parameter object.  When no
argument is passed, the value returned is the result
of applying the “get” conversion procedure to the content of the cell.
When one argument is passed the content of the cell is updated with the result
of applying the parameter object's “set” conversion procedure to the
argument.  Note that the conversion procedures can be used for
guaranteeing the type of the parameter object's binding and/or to
perform some conversion of the value.

For example:

```scheme
> (define radix (make-parameter 10))
> (radix)
10
> (radix 2)
> (radix)
2
> (define prompt
    (make-parameter
      123
      (lambda (x)
        (if (string? x)
            x
            (object->string x)))))
> (prompt)
"123"
> (prompt "$")
> (prompt)
"$"
> (define p
    (make-parameter
      100
      (lambda (val) ;; set filter
        (pp (list val: val))
        (list 0 val))
      (lambda (state) ;; get filter
        (pp (list state: state))
        (set-car! state (+ 1 (car state)))
        (+ (car state) (cadr state)))))
(val: 100)
> (p)
(state: (0 100))
101
> (p)
(state: (1 100))
102
> (p)
(state: (2 100))
103
> (p 555)
(val: 555)
> (p)
(state: (0 555))
556
> (p)
(state: (1 555))
557
> (define write-shared
    (make-parameter
      #f
      (lambda (x)
        (if (boolean? x)
            x
            (error "only booleans are accepted by write-shared")))))
> (write-shared 123)
*** ERROR IN ##make-parameter -- only booleans are accepted by write-shared
```

## Environments and features

### interaction-environment scheme-report-environment null-environment

```scheme def
(interaction-environment)
(scheme-report-environment version)
(null-environment version)
```

The environments of standard Scheme for `eval`; *version* is 5. They are here for compatibility.

### features

```scheme def
(features)
```

Returns the features that `cond-expand` of the host knows, as a list.

```scheme
> (and (memq 'gambit (features)) #t)
#t
```

## Foreign objects

A foreign object holds a pointer of C. The [FFI](../guide/ffi.md) makes them.

### foreign? foreign-tags foreign-address

```scheme def
(foreign? obj)
(foreign-tags foreign)
(foreign-address foreign)
```

`foreign?` tells whether *obj* is a foreign object. `foreign-tags` returns the list of the symbols that name its C type, or
`#f`, and `foreign-address` its pointer as an integer.

```scheme
> (foreign? 1)
#f
```

### foreign-release! foreign-released?

```scheme def
(foreign-release! foreign)
(foreign-released? foreign)
```

`foreign-release!` calls the release function of the object now, which the garbage collector would do otherwise. The object
can't be passed to C any more. `foreign-released?` tells whether that has happened.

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
