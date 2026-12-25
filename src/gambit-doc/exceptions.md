# Exceptions of the Host

<!-- Made by doc/gambit-doc.ss. Don't edit it: edit the text in src/gerbil/runtime/gambit, and run that again. -->

Raising and handling exceptions, and the exceptions that the primitives raise. Those of Gerbil are in [Exception Objects](../gerbil/runtime/exception-objects.md).

These primitives are available in the Gerbil prelude. See the [Gambit reference](../gambit.md) for related topics.

## How Gerbil differs

Gerbil has its own exception classes, and its own versions of some procedures of the host:

- An exception that a primitive raises reaches a handler inside an object of the class `RuntimeException`. The predicates
  and accessors below, such as `type-exception?` and `type-exception-arguments`, take such an object too.
- `error` raises an instance of the class `Error`, and not an error-exception. Use `error?`, `error-message` and
  `error-irritants` for it, which are in [Exception Objects](../gerbil/runtime/exception-objects.md).
- `with-exception-catcher` is another name of `with-catch`.

## Exceptions

### Exception-handling

Gambit's exception-handling model is inspired from the withdrawn
“Exception Handling SRFI” (SRFI 12), the “Multithreading support
SRFI” (SRFI 18), and the “Exception Handling for Programs SRFI”
(SRFI 34).  The two fundamental operations are the dynamic binding of
an exception handler (i.e. the procedure
`with-exception-handler`) and the invocation of the exception
handler (i.e. the procedure `raise`).

All predefined procedures which check for errors (including type
errors, memory allocation errors, host operating-system errors, etc)
report these errors using the exception-handling system (i.e. they
“raise” an exception that can be handled in a user-defined exception
handler).  When an exception is raised and the exception is not
handled by a user-defined exception handler, the predefined exception
handler will display an error message (if the primordial thread raised
the exception) or the thread will silently terminate with no error
message (if it is not the primordial thread that raised the
exception).  This default behavior can be changed through the
`-:debug=...` runtime option (see [Runtime options](runtime-options.md#runtime-options)).

Predefined procedures normally raise exceptions by performing a
tail-call to the exception handler (the exceptions are “complex”
procedures such as `eval`, `compile-file`, `read`,
`write`, etc).  This means that the continuation of the exception
handler and of the REPL that may be started due to this is normally
the continuation of the predefined procedure that raised the
exception.  By exiting the REPL with the `,(c expression)`
command it is thus possible to resume the program as though the call
to the predefined procedure returned the value of *expression*.
For example:

```scheme
> (define (f x) (+ (car x) 1))
> (f 2) ; typo... we meant to say (f '(2))
*** ERROR IN f, (console)@1.18 -- (Argument 1) PAIR expected
(car 2)
1> ,(c 2)
3
```

#### current-exception-handler

```scheme def
(current-exception-handler [new-exception-handler])
```

The parameter object `current-exception-handler` is bound to the
current exception-handler.  Calling this procedure with no argument
returns the current exception-handler and calling this procedure with
one argument sets the current exception-handler to
*new-exception-handler*.

For example:

```scheme nocheck
> (current-exception-handler)
#<procedure #2 primordial-exception-handler>
> (current-exception-handler (lambda (exc) (pp exc) 999))
> (/ 1 0)
#<divide-by-zero-exception #3>
999
```

#### with-exception-handler

```scheme def
(with-exception-handler handler thunk)
```

Returns the result(s) of calling *thunk* with no arguments.  The
*handler*, which must be a procedure, is installed as the current
exception-handler in the dynamic environment in effect during the call
to *thunk*.  Note that the dynamic environment in effect during
the call to *handler* has *handler* as the exception-handler.
Consequently, an exception raised during the call to *handler* may
lead to an infinite loop.

For example:

```scheme nocheck
> (with-exception-handler
    (lambda (e) (write e) 5)
    (lambda () (+ 1 (* 2 3) 4)))
11
> (with-exception-handler
    (lambda (e) (write e) 5)
    (lambda () (+ 1 (* 'foo 3) 4)))
#<RuntimeException #2 continuation: #<continuation #3> exception: #<type-exception #4>>10
> (with-exception-handler
    (lambda (e) (write e 9))
    (lambda () (+ 1 (* 'foo 3) 4)))
infinite loop
```

#### with-exception-catcher

```scheme def
(with-exception-catcher handler thunk)
```

Returns the result(s) of calling *thunk* with no arguments.  A new
exception-handler is installed as the current exception-handler in the
dynamic environment in effect during the call to *thunk*.  This
new exception-handler will call the *handler*, which must be a
procedure, with the exception object as an argument and with the same
continuation as the call to `with-exception-catcher`.  This
implies that the dynamic environment in effect during the call to
*handler* is the same as the one in effect at the call to
`with-exception-catcher`.  Consequently, an exception raised
during the call to *handler* will not lead to an infinite loop.

For example:

```scheme
> (with-exception-catcher
    (lambda (e) (write e) 5)
    (lambda () (+ 1 (* 2 3) 4)))
11
> (with-exception-catcher
    (lambda (e) (write e) 5)
    (lambda () (+ 1 (* 'foo 3) 4)))
#<RuntimeException #2 continuation: #<continuation #3> exception: #<type-exception #4>>5
> (with-exception-catcher
    (lambda (e) (write e 9))
    (lambda () (+ 1 (* 'foo 3) 4)))
*** ERROR IN (console)@7.1 -- (Argument 2) Object OUTPUT PORT expected
(write '#<RuntimeException #5 continuation: #<continuation #6> exception: #<type-exception #7>> 9)
```

#### raise

```scheme def
(raise obj)
```

This procedure calls the current exception-handler with *obj*
as the sole argument.  In Gerbil, unlike in Gambit, it is noncontinuable: the exception-handler
has to escape, as those of `with-catch` and `try` do.  If it returns, the thread ends with *obj* as
its uncaught exception, and in the primordial thread the program exits with status 70.

`raise-continuable` is for an exception-handler that returns. The result is then that of the call to
`raise-continuable`.

For example:

```scheme
> (with-exception-handler
    (lambda (exc)
      (pp exc)
      100)
    (lambda ()
      (+ 1 (raise-continuable "hello"))))
"hello"
101
> (with-catch
    (lambda (exc)
      (pp exc)
      100)
    (lambda ()
      (+ 1 (raise "hello"))))
"hello"
100
```

#### abort noncontinuable-exception? noncontinuable-exception-reason

```scheme def
(abort obj)
(noncontinuable-exception? obj)
(noncontinuable-exception-reason exc)
```

The procedure `abort` calls the current exception-handler with
*obj* as the sole argument.  If the exception-handler returns, the
procedure `abort` will be tail-called with a
noncontinuable-exception object, whose reason field is *obj*, as
sole argument.

Noncontinuable-exception objects are raised by the `abort`
procedure when the exception-handler returns.  The parameter *exc*
must be a noncontinuable-exception object.

The procedure `noncontinuable-exception?` returns
`#t` when *obj* is a noncontinuable-exception
object and `#f` otherwise.

The procedure `noncontinuable-exception-reason` returns the
argument of the call to `abort` that raised *exc*.

For example:

```scheme
> (call-with-current-continuation
    (lambda (k)
      (with-exception-handler
        (lambda (exc)
          (pp exc)
          (if (noncontinuable-exception? exc)
              (k (list (noncontinuable-exception-reason exc)))
              100))
        (lambda ()
          (+ 1 (abort "hello"))))))
"hello"
#<RuntimeException #2
   continuation: #<continuation #3>
   exception: #<noncontinuable-exception #4>>
("hello")
```

### Exception objects related to memory management

#### heap-overflow-exception?

```scheme def
(heap-overflow-exception? obj)
```

Heap-overflow-exception objects are raised when the allocation of an
object would cause the heap to use more memory space than is available.

The procedure `heap-overflow-exception?` returns
`#t` when *obj* is a heap-overflow-exception
object and `#f` otherwise.

For example:

```scheme nocheck
> (define (handler exc)
    (if (heap-overflow-exception? exc)
        exc
        'not-heap-overflow-exception))
> (with-exception-catcher
    handler
    (lambda ()
      (define (f x) (f (cons 1 x)))
      (f '())))
#<heap-overflow-exception #2>
```

#### stack-overflow-exception?

```scheme def
(stack-overflow-exception? obj)
```

Stack-overflow-exception objects are raised when the allocation of a
continuation frame would cause the heap to use more memory space than
is available.

The procedure `stack-overflow-exception?` returns
`#t` when *obj* is a stack-overflow-exception
object and `#f` otherwise.

For example:

```scheme nocheck
> (define (handler exc)
    (if (stack-overflow-exception? exc)
        exc
        'not-stack-overflow-exception))
> (with-exception-catcher
    handler
    (lambda ()
      (define (f) (+ 1 (f)))
      (f)))
#<stack-overflow-exception #2>
```

### Exception objects related to the host environment

#### os-exception? os-exception-procedure os-exception-arguments …

```scheme def
(os-exception? obj)
(os-exception-procedure exc)
(os-exception-arguments exc)
(os-exception-code exc)
(os-exception-message exc)
```

Os-exception objects are raised by procedures which access the host
operating-system's services when the requested operation fails.  The
parameter *exc* must be a os-exception object.

The procedure `os-exception?` returns
`#t` when *obj* is a os-exception
object and `#f` otherwise.

The procedure `os-exception-procedure`
returns the procedure that raised *exc*.

The procedure `os-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

The procedure `os-exception-code` returns an exact integer error
code that can be converted to a string by the `err-code->string`
procedure.  Note that the error code is operating-system dependent.

The procedure `os-exception-message` returns
`#f` or a string giving details of the exception in a
human-readable form.

For example:

```scheme
> (define (handler exc)
    (if (os-exception? exc)
        (list (os-exception-procedure exc)
              (os-exception-arguments exc)
              (err-code->string (os-exception-code exc))
              (os-exception-message exc))
        'not-os-exception))
> (with-exception-catcher
    handler
    (lambda () (host-info "x.y.z")))
(#<procedure #2 host-info> ("x.y.z") "Unknown host" #f)
```

#### no-such-file-or-directory-exception? no-such-file-or-directory-exception-procedure no-such-file-or-directory-exception-arguments

```scheme def
(no-such-file-or-directory-exception? obj)
(no-such-file-or-directory-exception-procedure exc)
(no-such-file-or-directory-exception-arguments exc)
```

No-such-file-or-directory-exception objects are raised by procedures
which access the filesystem (such as `open-input-file` and
`directory-files`) when the path specified can't be found on the
filesystem.  The parameter *exc* must be a
no-such-file-or-directory-exception object.

The procedure `no-such-file-or-directory-exception?` returns
`#t` when *obj* is a no-such-file-or-directory-exception
object and `#f` otherwise.

The procedure `no-such-file-or-directory-exception-procedure`
returns the procedure that raised *exc*.

The procedure `no-such-file-or-directory-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (no-such-file-or-directory-exception? exc)
        (list (no-such-file-or-directory-exception-procedure exc)
              (no-such-file-or-directory-exception-arguments exc))
        'not-no-such-file-or-directory-exception))
> (with-exception-catcher
    handler
    (lambda () (with-input-from-file "nofile" read)))
(#<procedure #2 with-input-from-file> ("nofile" #<procedure #3 read>))
```

#### file-exists-exception? file-exists-exception-procedure file-exists-exception-arguments

```scheme def
(file-exists-exception? obj)
(file-exists-exception-procedure exc)
(file-exists-exception-arguments exc)
```

File-exists-exception objects are raised by procedures
which access the filesystem (such as `open-output-file` and
`create-directory`) when the path specified is an existing
file on the filesystem.  The parameter *exc* must be a
file-exists-exception object.

The procedure `file-exists-exception?` returns
`#t` when *obj* is a file-exists-exception
object and `#f` otherwise.

The procedure `file-exists-exception-procedure`
returns the procedure that raised *exc*.

The procedure `file-exists-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

For example:

```scheme nocheck
> (define (handler exc)
    (if (file-exists-exception? exc)
        (list (file-exists-exception-procedure exc)
              (file-exists-exception-arguments exc))
        'not-file-exists-exception))
> (with-exception-catcher
    handler
    (lambda () (with-output-to-file '(path: "foo" create: #t) newline)))
> (with-exception-catcher
    handler
    (lambda () (with-output-to-file '(path: "foo" create: #t) newline)))
(#<procedure #2 with-output-to-file>
 ((path: "foo" create: #t) #<procedure #3 newline>))
```

#### permission-denied-exception? permission-denied-exception-procedure permission-denied-exception-arguments

```scheme def
(permission-denied-exception? obj)
(permission-denied-exception-procedure exc)
(permission-denied-exception-arguments exc)
```

Permission-denied-exception objects are raised by procedures
which access the filesystem (such as `open-file` and
`open-directory`) when the access to the specified path is not
allowed, or search permission is denied for a directory in the path prefix,
or write access to the parent directory isn't allowed for a file that
doesn't exist yet on the filesystem.  The parameter *exc* must be a
permission-denied-exception object.

The procedure `permission-denied-exception?` returns
`#t` when *obj* is a permission-denied-exception
object and `#f` otherwise.

The procedure `permission-denied-exception-procedure`
returns the procedure that raised *exc*.

The procedure `permission-denied-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

For example:

```scheme nocheck
> (define (handler exc)
    (if (permission-denied-exception? exc)
        (list (permission-denied-exception-procedure exc)
              (permission-denied-exception-arguments exc))
        'not-permission-denied-exception))
> (with-exception-catcher
    handler
    (lambda () (with-input-from-file "empty" read)))
#!eof
> (with-exception-catcher
    handler
    (lambda () (with-input-from-file "noperm" read)))
(#<procedure #2 with-input-from-file> ("noperm" #<procedure #3 read>))
```

#### unbound-os-environment-variable-exception? unbound-os-environment-variable-exception-procedure unbound-os-environment-variable-exception-arguments

```scheme def
(unbound-os-environment-variable-exception? obj)
(unbound-os-environment-variable-exception-procedure exc)
(unbound-os-environment-variable-exception-arguments exc)
```

Unbound-os-environment-variable-exception objects are raised when an
unbound operating-system environment variable is accessed by the
procedures `getenv` and `setenv`.  The parameter *exc*
must be an unbound-os-environment-variable-exception object.

The procedure `unbound-os-environment-variable-exception?` returns
`#t` when *obj* is an unbound-os-environment-variable-exception
object and `#f` otherwise.

The procedure `unbound-os-environment-variable-exception-procedure`
returns the procedure that raised *exc*.

The procedure `unbound-os-environment-variable-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (unbound-os-environment-variable-exception? exc)
        (list (unbound-os-environment-variable-exception-procedure exc)
              (unbound-os-environment-variable-exception-arguments exc))
        'not-unbound-os-environment-variable-exception))
> (with-exception-catcher
    handler
    (lambda () (getenv "DOES_NOT_EXIST")))
(#<procedure #2 getenv> ("DOES_NOT_EXIST"))
```

### Exception objects related to threads

#### scheduler-exception? scheduler-exception-reason

```scheme def
(scheduler-exception? obj)
(scheduler-exception-reason exc)
```

Scheduler-exception objects are raised by the scheduler when some
operation requested from the host operating system failed
(e.g. checking the status of the devices in order to wake up threads
waiting to perform I/O on these devices).  The parameter *exc*
must be a scheduler-exception object.

The procedure `scheduler-exception?` returns
`#t` when *obj* is a scheduler-exception
object and `#f` otherwise.

The procedure `scheduler-exception-reason` returns the
os-exception object that describes the failure detected by the
scheduler.

#### deadlock-exception?

```scheme def
(deadlock-exception? obj)
```

Deadlock-exception objects are raised when the scheduler discovers
that all threads are blocked and can make no further progress.  In
that case the scheduler unblocks the primordial-thread and forces it
to raise a deadlock-exception object.

The procedure `deadlock-exception?` returns `#t` when
*obj* is a deadlock-exception object and `#f` otherwise.

For example:

```scheme
> (define (handler exc)
    (if (deadlock-exception? exc)
        exc
        'not-deadlock-exception))
> (with-exception-catcher
    handler
    (lambda () (read (open-vector))))
#<RuntimeException #2
   continuation: #<continuation #3>
   exception: #<deadlock-exception #4>>
```

#### abandoned-mutex-exception?

```scheme def
(abandoned-mutex-exception? obj)
```

Abandoned-mutex-exception objects are raised when the current thread
locks a mutex that was owned by a thread which terminated (see
`mutex-lock!`).

The procedure `abandoned-mutex-exception?` returns
`#t` when *obj* is a abandoned-mutex-exception
object and `#f` otherwise.

For example:

```scheme
> (define (handler exc)
    (if (abandoned-mutex-exception? exc)
        exc
        'not-abandoned-mutex-exception))
> (with-exception-catcher
    handler
    (lambda ()
      (let ((m (make-mutex)))
        (thread-join!
          (thread-start!
            (make-thread
              (lambda () (mutex-lock! m)))))
        (mutex-lock! m))))
#<RuntimeException #2
   continuation: #<continuation #3>
   exception: #<abandoned-mutex-exception #4>>
```

#### join-timeout-exception? join-timeout-exception-procedure join-timeout-exception-arguments

```scheme def
(join-timeout-exception? obj)
(join-timeout-exception-procedure exc)
(join-timeout-exception-arguments exc)
```

Join-timeout-exception objects are raised when a call to the
`thread-join!` procedure reaches its timeout before the target
thread terminates and a timeout-value parameter is not specified.  The
parameter *exc* must be a join-timeout-exception object.

The procedure `join-timeout-exception?` returns
`#t` when *obj* is a join-timeout-exception
object and `#f` otherwise.

The procedure `join-timeout-exception-procedure`
returns the procedure that raised *exc*.

The procedure `join-timeout-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (join-timeout-exception? exc)
        (list (join-timeout-exception-procedure exc)
              (join-timeout-exception-arguments exc))
        'not-join-timeout-exception))
> (with-exception-catcher
    handler
    (lambda ()
      (thread-join!
        (thread-start!
          (make-thread
            (lambda () (thread-sleep! 10))))
        5)))
(#<procedure #2 thread-join!> (#<thread #3> 5))
```

#### started-thread-exception? started-thread-exception-procedure started-thread-exception-arguments

```scheme def
(started-thread-exception? obj)
(started-thread-exception-procedure exc)
(started-thread-exception-arguments exc)
```

Started-thread-exception objects are raised when the target thread of
a call to the procedure `thread-start!` is already started.  The
parameter *exc* must be a started-thread-exception object.

The procedure `started-thread-exception?` returns
`#t` when *obj* is a started-thread-exception
object and `#f` otherwise.

The procedure `started-thread-exception-procedure`
returns the procedure that raised *exc*.

The procedure `started-thread-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (started-thread-exception? exc)
        (list (started-thread-exception-procedure exc)
              (started-thread-exception-arguments exc))
        'not-started-thread-exception))
> (with-exception-catcher
    handler
    (lambda ()
      (let ((t (make-thread (lambda () (expt 2 1000)))))
        (thread-start! t)
        (thread-start! t))))
(#<procedure #2 thread-start!> (#<thread #3>))
```

#### terminated-thread-exception? terminated-thread-exception-procedure terminated-thread-exception-arguments

```scheme def
(terminated-thread-exception? obj)
(terminated-thread-exception-procedure exc)
(terminated-thread-exception-arguments exc)
```

Terminated-thread-exception objects are raised when the
`thread-join!` procedure is called and the target thread has
terminated as a result of a call to the `thread-terminate!`
procedure.  The parameter *exc* must be a
terminated-thread-exception object.

The procedure `terminated-thread-exception?` returns
`#t` when *obj* is a terminated-thread-exception
object and `#f` otherwise.

The procedure `terminated-thread-exception-procedure`
returns the procedure that raised *exc*.

The procedure `terminated-thread-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (terminated-thread-exception? exc)
        (list (terminated-thread-exception-procedure exc)
              (terminated-thread-exception-arguments exc))
        'not-terminated-thread-exception))
> (with-exception-catcher
    handler
    (lambda ()
      (thread-join!
        (thread-start!
          (make-thread
            (lambda () (thread-terminate! (current-thread))))))))
(#<procedure #2 thread-join!> (#<thread #3>))
```

#### uncaught-exception? uncaught-exception-procedure uncaught-exception-arguments uncaught-exception-reason

```scheme def
(uncaught-exception? obj)
(uncaught-exception-procedure exc)
(uncaught-exception-arguments exc)
(uncaught-exception-reason exc)
```

Uncaught-exception objects are raised when an object is raised in a
thread and that thread does not handle it (i.e. the thread terminated
because it did not catch an exception it raised).  The parameter
*exc* must be an uncaught-exception object.

The procedure `uncaught-exception?` returns
`#t` when *obj* is an uncaught-exception
object and `#f` otherwise.

The procedure `uncaught-exception-procedure`
returns the procedure that raised *exc*.

The procedure `uncaught-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

The procedure `uncaught-exception-reason` returns the object that
was raised by the thread and not handled by that thread.

For example:

```scheme
> (define (handler exc)
    (if (uncaught-exception? exc)
        (list (uncaught-exception-procedure exc)
              (uncaught-exception-arguments exc)
              (uncaught-exception-reason exc))
        'not-uncaught-exception))
> (with-exception-catcher
    handler
    (lambda ()
      (thread-join!
        (thread-start!
          (make-thread
            (lambda () (open-input-file "data" 99)))))))
(#<procedure #2 thread-join!>
 (#<thread #3>)
 #<RuntimeException #4
    continuation: #<continuation #5>
    exception: #<wrong-number-of-arguments-exception #6>>)
```

### Exception objects related to C-interface

#### cfun-conversion-exception? cfun-conversion-exception-procedure cfun-conversion-exception-arguments …

```scheme def
(cfun-conversion-exception? obj)
(cfun-conversion-exception-procedure exc)
(cfun-conversion-exception-arguments exc)
(cfun-conversion-exception-code exc)
(cfun-conversion-exception-message exc)
```

Cfun-conversion-exception objects are raised by the C-interface when
converting between the Scheme representation and the C representation
of a value during a call from Scheme to C.  The parameter *exc*
must be a cfun-conversion-exception object.

The procedure `cfun-conversion-exception?` returns `#t` when
*obj* is a cfun-conversion-exception object and `#f`
otherwise.

The procedure `cfun-conversion-exception-procedure` returns the
procedure that raised *exc*.

The procedure `cfun-conversion-exception-arguments` returns the
list of arguments of the procedure that raised *exc*.

The procedure `cfun-conversion-exception-code` returns an exact
integer error code that can be converted to a string by the
`err-code->string` procedure.

The procedure `cfun-conversion-exception-message` returns
`#f` or a string giving details of the exception in a
human-readable form.

For example:

```sh
$ cat test1.scm
(define weird
  (c-lambda (char-string) nonnull-char-string
    "___return(___arg1);"))
$ gsc test1.scm
$ gsi
Gambit v4.9.8-138-ge566b3d7

> (load "test1")
"/Users/feeley/gambit/doc/test1.o1"
> (weird "hello")
"hello"
> (define (handler exc)
    (if (cfun-conversion-exception? exc)
        (list (cfun-conversion-exception-procedure exc)
              (cfun-conversion-exception-arguments exc)
              (err-code->string (cfun-conversion-exception-code exc))
              (cfun-conversion-exception-message exc))
        'not-cfun-conversion-exception))
> (with-exception-catcher
    handler
    (lambda () (weird 'not-a-string)))
(#<procedure #2 weird>
 (not-a-string)
 "(Argument 1) Can't convert to C char-string"
 #f)
> (with-exception-catcher
    handler
    (lambda () (weird #f)))
(#<procedure #2 weird>
 (#f)
 "Can't convert result from C nonnull-char-string"
 #f)
```

#### sfun-conversion-exception? sfun-conversion-exception-procedure sfun-conversion-exception-arguments …

```scheme def
(sfun-conversion-exception? obj)
(sfun-conversion-exception-procedure exc)
(sfun-conversion-exception-arguments exc)
(sfun-conversion-exception-code exc)
(sfun-conversion-exception-message exc)
```

Sfun-conversion-exception objects are raised by the C-interface when
converting between the Scheme representation and the C representation
of a value during a call from C to Scheme.  The parameter *exc*
must be a sfun-conversion-exception object.

The procedure `sfun-conversion-exception?` returns `#t` when
*obj* is a sfun-conversion-exception object and `#f`
otherwise.

The procedure `sfun-conversion-exception-procedure` returns the
procedure that raised *exc*.

The procedure `sfun-conversion-exception-arguments` returns the
list of arguments of the procedure that raised *exc*.

The procedure `sfun-conversion-exception-code` returns an exact
integer error code that can be converted to a string by the
`err-code->string` procedure.

The procedure `sfun-conversion-exception-message` returns
`#f` or a string giving details of the exception in a
human-readable form.

For example:

```sh
$ cat test2.scm
(c-define (f str) (nonnull-char-string) int "f" ""
  (string->number str))
(define t1 (c-lambda () int "___return(f (\"123\"));"))
(define t2 (c-lambda () int "___return(f (0));"))
(define t3 (c-lambda () int "___return(f (\"1.5\"));"))
$ gsc test2.scm
$ gsi
Gambit v4.9.8-138-ge566b3d7

> (load "test2")
"/u/feeley/test2.o1"
> (t1)
123
> (define (handler exc)
    (if (sfun-conversion-exception? exc)
        (list (sfun-conversion-exception-procedure exc)
              (sfun-conversion-exception-arguments exc)
              (err-code->string (sfun-conversion-exception-code exc))
              (sfun-conversion-exception-message exc))
        'not-sfun-conversion-exception))
> (with-exception-catcher handler t2)
(#<procedure #2 f>
 ()
 "(Argument 1) Can't convert from C nonnull-char-string"
 #f)
> (with-exception-catcher handler t3)
(#<procedure #2 f> () "Can't convert result to C int" #f)
```

#### multiple-c-return-exception?

```scheme def
(multiple-c-return-exception? obj)
```

Multiple-c-return-exception objects are raised by the C-interface when
a C to Scheme procedure call returns and that call's stack frame is no
longer on the C stack because the call has already returned, or has
been removed from the C stack by a `longjump`.

The procedure `multiple-c-return-exception?` returns `#t`
when *obj* is a multiple-c-return-exception object and `#f`
otherwise.

For example:

```sh
$ cat test3.scm
(c-define (f str) (char-string) scheme-object "f" ""
  (pp (list 'entry 'str= str))
  (let ((k (call-with-current-continuation (lambda (k) k))))
    (pp (list 'exit 'k= k))
    k))
(define scheme-to-c-to-scheme-and-back
  (c-lambda (char-string) scheme-object
    "___return(f (___arg1));"))
$ gsc test3.scm
$ gsi
Gambit v4.9.8-138-ge566b3d7

> (load "test3")
"/Users/feeley/gambit/doc/test3.o1"
> (define (handler exc)
    (if (multiple-c-return-exception? exc)
        exc
        'not-multiple-c-return-exception))
> (with-exception-catcher
    handler
    (lambda ()
      (let ((c (scheme-to-c-to-scheme-and-back "hello")))
        (pp c)
        (c 999))))
(entry str= "hello")
(exit k= #<procedure #2>)
#<procedure #2>
(exit k= 999)
#<multiple-c-return-exception #3>
```

#### wrong-processor-c-return-exception?

```scheme def
(wrong-processor-c-return-exception? obj)
```

Wrong-processor-c-return-exception objects are raised by the runtime
system when a C to Scheme procedure call returns and that call's stack frame
was created by another processor.

The procedure `wrong-processor-c-return-exception?` returns `#t`
when *obj* is a wrong-processor-c-return-exception object and `#f`
otherwise.

### Exception objects related to the reader

#### datum-parsing-exception? datum-parsing-exception-kind datum-parsing-exception-parameters datum-parsing-exception-readenv

```scheme def
(datum-parsing-exception? obj)
(datum-parsing-exception-kind exc)
(datum-parsing-exception-parameters exc)
(datum-parsing-exception-readenv exc)
```

Datum-parsing-exception objects are raised by the reader (i.e. the
`read` procedure) when the input does not conform to the grammar
for datum.  The parameter *exc* must be a datum-parsing-exception
object.

The procedure `datum-parsing-exception?` returns `#t` when
*obj* is a datum-parsing-exception object and `#f`
otherwise.

The procedure `datum-parsing-exception-kind` returns a symbol
denoting the kind of parsing error that was encountered by the
reader when it raised *exc*.  Here is a table of the possible
return values:

|   |   |
| --- | --- |
| `datum-or-eof-expected` | Datum or EOF expected |
| `datum-expected` | Datum expected |
| `improperly-placed-dot` | Improperly placed dot |
| `incomplete-form-eof-reached` | Incomplete form, EOF reached |
| `incomplete-form` | Incomplete form |
| `character-out-of-range` | Character out of range |
| `invalid-character-name` | Invalid '#\\' name |
| `illegal-character` | Illegal character |
| `s8-expected` | Signed 8 bit exact integer expected |
| `u8-expected` | Unsigned 8 bit exact integer expected |
| `s16-expected` | Signed 16 bit exact integer expected |
| `u16-expected` | Unsigned 16 bit exact integer expected |
| `s32-expected` | Signed 32 bit exact integer expected |
| `u32-expected` | Unsigned 32 bit exact integer expected |
| `s64-expected` | Signed 64 bit exact integer expected |
| `u64-expected` | Unsigned 64 bit exact integer expected |
| `inexact-real-expected` | Inexact real expected |
| `invalid-hex-escape` | Invalid hexadecimal escape |
| `invalid-escaped-character` | Invalid escaped character |
| `open-paren-expected` | '(' expected |
| `invalid-token` | Invalid token |
| `invalid-sharp-bang-name` | Invalid '#!' name |
| `duplicate-label-definition` | Duplicate definition for label |
| `missing-label-definition` | Missing definition for label |
| `illegal-label-definition` | Illegal definition of label |
| `invalid-infix-syntax-character` | Invalid infix syntax character |
| `invalid-infix-syntax-number` | Invalid infix syntax number |
| `invalid-infix-syntax` | Invalid infix syntax |

The procedure `datum-parsing-exception-parameters` returns a list
of the parameters associated with the parsing error that was
encountered by the reader when it raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (datum-parsing-exception? exc)
        (list (datum-parsing-exception-kind exc)
              (datum-parsing-exception-parameters exc))
        'not-datum-parsing-exception))
> (with-exception-catcher
    handler
    (lambda ()
      (with-input-from-string "(s #\\pace)" read)))
(invalid-character-name ("pace"))
```

### Exception objects related to evaluation and compilation

#### expression-parsing-exception? expression-parsing-exception-kind expression-parsing-exception-parameters expression-parsing-exception-source

```scheme def
(expression-parsing-exception? obj)
(expression-parsing-exception-kind exc)
(expression-parsing-exception-parameters exc)
(expression-parsing-exception-source exc)
```

Expression-parsing-exception objects are raised by the evaluator and
compiler of the host when the input does not conform to the grammar for
expression.  Gerbil expands the code before they get it, so its `eval` and its compiler find these
mistakes first, and raise a `SyntaxError` instead.  The
parameter *exc* must be a expression-parsing-exception object.

The procedure `expression-parsing-exception?` returns `#t` when
*obj* is a expression-parsing-exception object and `#f`
otherwise.

The procedure `expression-parsing-exception-kind` returns a
symbol denoting the kind of parsing error that was encountered by the
evaluator or compiler when it raised *exc*.  Here is a table of
the possible return values:

|   |   |
| --- | --- |
| `id-expected` | Identifier expected |
| `ill-formed-namespace` | Ill-formed namespace |
| `ill-formed-namespace-prefix` | Ill-formed namespace prefix |
| `namespace-prefix-must-be-string` | Namespace prefix must be a string |
| `macro-used-as-variable` | Macro name can't be used as a variable |
| `variable-is-immutable` | Variable is immutable |
| `ill-formed-macro-transformer` | Macro transformer must be a lambda expression |
| `reserved-used-as-variable` | Reserved identifier can't be used as a variable |
| `ill-formed-special-form` | Ill-formed special form |
| `cannot-open-file` | Can't open file |
| `filename-expected` | Filename expected |
| `ill-placed-define` | Ill-placed 'define' |
| `ill-placed-**include` | Ill-placed '##include' |
| `ill-placed-**define-macro` | Ill-placed '##define-macro' |
| `ill-placed-**declare` | Ill-placed '##declare' |
| `ill-placed-**namespace` | Ill-placed '##namespace' |
| `ill-formed-expression` | Ill-formed expression |
| `unsupported-special-form` | Interpreter does not support |
| `ill-placed-unquote` | Ill-placed 'unquote' |
| `ill-placed-unquote-splicing` | Ill-placed 'unquote-splicing' |
| `parameter-must-be-id` | Parameter must be an identifier |
| `parameter-must-be-id-or-default` | Parameter must be an identifier or default binding |
| `duplicate-parameter` | Duplicate parameter in parameter list |
| `ill-placed-dotted-rest-parameter` | Ill-placed dotted rest parameter |
| `parameter-expected-after-rest` | #!rest must be followed by a parameter |
| `ill-formed-default` | Ill-formed default binding |
| `ill-placed-optional` | Ill-placed #!optional |
| `ill-placed-rest` | Ill-placed #!rest |
| `ill-placed-key` | Ill-placed #!key |
| `key-expected-after-rest` | #!key expected after rest parameter |
| `ill-placed-default` | Ill-placed default binding |
| `duplicate-variable-definition` | Duplicate definition of a variable |
| `empty-body` | Body must contain at least one expression |
| `variable-must-be-id` | Defined variable must be an identifier |
| `else-clause-not-last` | Else clause must be last |
| `ill-formed-selector-list` | Ill-formed selector list |
| `duplicate-variable-binding` | Duplicate variable in bindings |
| `ill-formed-binding-list` | Ill-formed binding list |
| `ill-formed-call` | Ill-formed procedure call |
| `ill-formed-cond-expand` | Ill-formed 'cond-expand' |
| `unfulfilled-cond-expand` | Unfulfilled 'cond-expand' |

The procedure `expression-parsing-exception-parameters` returns a list
of the parameters associated with the parsing error that was
encountered by the evaluator or compiler when it raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (expression-parsing-exception? exc)
        (list (expression-parsing-exception-kind exc)
              (expression-parsing-exception-parameters exc))
        'not-expression-parsing-exception))
> (with-exception-catcher
    handler
    (lambda ()
      (eval '(+ do 1))))
not-expression-parsing-exception
> (with-exception-catcher
    SyntaxError?
    (lambda ()
      (eval '(+ do 1))))
#t
```

#### unbound-global-exception? unbound-global-exception-variable unbound-global-exception-code unbound-global-exception-rte

```scheme def
(unbound-global-exception? obj)
(unbound-global-exception-variable exc)
(unbound-global-exception-code exc)
(unbound-global-exception-rte exc)
```

Unbound-global-exception objects are raised when an unbound global
variable is accessed.  The parameter *exc* must be an
unbound-global-exception object.

The procedure `unbound-global-exception?` returns
`#t` when *obj* is an unbound-global-exception
object and `#f` otherwise.

The procedure `unbound-global-exception-variable` returns a
symbol identifying the unbound global variable.

For example:

```scheme
> (define (handler exc)
    (if (unbound-global-exception? exc)
        (list 'variable= (unbound-global-exception-variable exc))
        'not-unbound-global-exception))
> (with-exception-catcher
    handler
    (lambda () foo))
(variable= foo)
```

#### not-in-compilation-context-exception? not-in-compilation-context-exception-procedure not-in-compilation-context-exception-arguments

```scheme def
(not-in-compilation-context-exception? obj)
(not-in-compilation-context-exception-procedure exc)
(not-in-compilation-context-exception-arguments exc)
```

Not-in-compilation-context-exception objects are raised by the
procedure `compilation-target` when it is executed outside of a
compilation context.  The parameter *exc* must be a
not-in-compilation-context-exception object.

The procedure `not-in-compilation-context-exception?` returns
`#t` when *obj* is a not-in-compilation-context-exception
object and `#f` otherwise.

The procedure `not-in-compilation-context-exception-procedure`
returns the procedure that raised *exc*.

The procedure `not-in-compilation-context-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (not-in-compilation-context-exception? exc)
        (list (not-in-compilation-context-exception-procedure exc)
              (not-in-compilation-context-exception-arguments exc))
        'not-not-in-compilation-context-exception))
> (with-exception-catcher
    handler
    (lambda () (compilation-target)))
(#<procedure #2 compilation-target> ())
```

### Exception objects related to type checking

#### type-exception? type-exception-procedure type-exception-arguments …

```scheme def
(type-exception? obj)
(type-exception-procedure exc)
(type-exception-arguments exc)
(type-exception-arg-id exc)
(type-exception-type-id exc)
```

Type-exception objects are raised when a primitive procedure is called
with an argument of incorrect type (i.e. when a run time type-check
fails).  The parameter *exc* must be a type-exception object.

The procedure `type-exception?` returns
`#t` when *obj* is a type-exception
object and `#f` otherwise.

The procedure `type-exception-procedure`
returns the procedure that raised *exc*.

The procedure `type-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

The procedure `type-exception-arg-id` returns the identity of the
argument whose type is incorrect, which can be an exact integer position
(1 for the first argument) or a pair whose `car` is the position
and the `cdr` is the parameter name as a symbol.

The procedure `type-exception-type-id` returns an identifier of
the type expected.  The type-id can be a symbol, such as `number`
and `string-or-nonnegative-fixnum`, or a record type descriptor.

For example:

```scheme
> (define (handler exc)
    (if (type-exception? exc)
        (list (type-exception-procedure exc)
              (type-exception-arguments exc)
              (type-exception-arg-id exc)
              (type-exception-type-id exc))
        'not-type-exception))
> (with-exception-catcher
    handler
    (lambda () (vector-ref '#(a b c) 'foo)))
(#<procedure #2 vector-ref> (#(a b c) foo) (2 . k) exact-integer)
> (with-exception-catcher
    handler
    (lambda () (time->seconds 'foo)))
(#<procedure #3 time->seconds> (foo) 1 #<type #4 time>)
```

#### range-exception? range-exception-procedure range-exception-arguments range-exception-arg-id

```scheme def
(range-exception? obj)
(range-exception-procedure exc)
(range-exception-arguments exc)
(range-exception-arg-id exc)
```

Range-exception objects are raised when a numeric parameter is not in
the allowed range.  The parameter *exc* must be a range-exception
object.

The procedure `range-exception?` returns `#t` when *obj*
is a range-exception object and `#f` otherwise.

The procedure `range-exception-procedure`
returns the procedure that raised *exc*.

The procedure `range-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

The procedure `range-exception-arg-id` returns the identity of the
argument which is not in the allowed range, which can be an exact integer position
(1 for the first argument) or a pair whose `car` is the position
and the `cdr` is the parameter name as a symbol.

For example:

```scheme
> (define (handler exc)
    (if (range-exception? exc)
        (list (range-exception-procedure exc)
              (range-exception-arguments exc)
              (range-exception-arg-id exc))
        'not-range-exception))
> (with-exception-catcher
    handler
    (lambda () (string-ref "abcde" 10)))
(#<procedure #2 string-ref> ("abcde" 10) (2 . k))
```

#### divide-by-zero-exception? divide-by-zero-exception-procedure divide-by-zero-exception-arguments

```scheme def
(divide-by-zero-exception? obj)
(divide-by-zero-exception-procedure exc)
(divide-by-zero-exception-arguments exc)
```

Divide-by-zero-exception objects are raised when a division by zero is
attempted.  The parameter *exc* must be a divide-by-zero-exception
object.

The procedure `divide-by-zero-exception?` returns
`#t` when *obj* is a divide-by-zero-exception
object and `#f` otherwise.

The procedure `divide-by-zero-exception-procedure`
returns the procedure that raised *exc*.

The procedure `divide-by-zero-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (divide-by-zero-exception? exc)
        (list (divide-by-zero-exception-procedure exc)
              (divide-by-zero-exception-arguments exc))
        'not-divide-by-zero-exception))
> (with-exception-catcher
    handler
    (lambda () (/ 5 0 7)))
(#<procedure #2 /> (5 0 7))
```

#### length-mismatch-exception? length-mismatch-exception-procedure length-mismatch-exception-arguments length-mismatch-exception-arg-id

```scheme def
(length-mismatch-exception? obj)
(length-mismatch-exception-procedure exc)
(length-mismatch-exception-arguments exc)
(length-mismatch-exception-arg-id exc)
```

Length-mismatch-exception objects are raised by some procedures when
they are called with two or more list arguments and the lists are not
of the same length.  The parameter *exc* must be a
length-mismatch-exception object.

The procedure `length-mismatch-exception?` returns
`#t` when *obj* is an length-mismatch-exception
object and `#f` otherwise.

The procedure `length-mismatch-exception-procedure`
returns the procedure that raised *exc*.

The procedure `length-mismatch-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

The procedure `length-mismatch-exception-arg-id` returns the identity of the
argument whose length is the shortest, which can be an exact integer position
(1 for the first argument) or a pair whose `car` is the position
and the `cdr` is the parameter name as a symbol.

### Exception objects related to procedure call

#### wrong-number-of-arguments-exception? wrong-number-of-arguments-exception-procedure wrong-number-of-arguments-exception-arguments

```scheme def
(wrong-number-of-arguments-exception? obj)
(wrong-number-of-arguments-exception-procedure exc)
(wrong-number-of-arguments-exception-arguments exc)
```

Wrong-number-of-arguments-exception objects are raised when a
procedure is called with the wrong number of arguments.  The parameter
*exc* must be a wrong-number-of-arguments-exception object.

The procedure `wrong-number-of-arguments-exception?` returns
`#t` when *obj* is a wrong-number-of-arguments-exception
object and `#f` otherwise.

The procedure `wrong-number-of-arguments-exception-procedure`
returns the procedure that raised *exc*.

The procedure `wrong-number-of-arguments-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (wrong-number-of-arguments-exception? exc)
        (list (wrong-number-of-arguments-exception-procedure exc)
              (wrong-number-of-arguments-exception-arguments exc))
        'not-wrong-number-of-arguments-exception))
> (with-exception-catcher
    handler
    (lambda () (open-input-file "data" 99)))
(#<procedure #2 open-input-file> ("data" 99))
```

#### number-of-arguments-limit-exception? number-of-arguments-limit-exception-procedure number-of-arguments-limit-exception-arguments

```scheme def
(number-of-arguments-limit-exception? obj)
(number-of-arguments-limit-exception-procedure exc)
(number-of-arguments-limit-exception-arguments exc)
```

Number-of-arguments-limit-exception objects are raised by the
`apply` procedure when the procedure being called is passed more
than 8192 arguments.  The parameter *exc* must be a
number-of-arguments-limit-exception object.

The procedure `number-of-arguments-limit-exception?` returns
`#t` when *obj* is a number-of-arguments-limit-exception
object and `#f` otherwise.

The procedure `number-of-arguments-limit-exception-procedure`
returns the target procedure of the call to `apply` that raised
*exc*.

The procedure `number-of-arguments-limit-exception-arguments`
returns the list of arguments of the target procedure of the call to
`apply` that raised *exc*.

For example:

```scheme
> (define (iota n) (if (= n 0) '() (cons n (iota (- n 1)))))
> (define (handler exc)
    (if (number-of-arguments-limit-exception? exc)
        (list (number-of-arguments-limit-exception-procedure exc)
              (length (number-of-arguments-limit-exception-arguments exc)))
        'not-number-of-arguments-limit-exception))
> (with-exception-catcher
    handler
    (lambda () (apply + 1 2 3 (iota 8190))))
(#<procedure #2 +> 8193)
```

#### nonprocedure-operator-exception? nonprocedure-operator-exception-operator nonprocedure-operator-exception-arguments …

```scheme def
(nonprocedure-operator-exception? obj)
(nonprocedure-operator-exception-operator exc)
(nonprocedure-operator-exception-arguments exc)
(nonprocedure-operator-exception-code exc)
(nonprocedure-operator-exception-rte exc)
```

Nonprocedure-operator-exception objects are raised when a procedure
call is executed and the operator position is not a procedure.  The
parameter *exc* must be an nonprocedure-operator-exception object.

The procedure `nonprocedure-operator-exception?` returns
`#t` when *obj* is an nonprocedure-operator-exception
object and `#f` otherwise.

The procedure `nonprocedure-operator-exception-operator` returns
the value in operator position of the procedure call that raised
*exc*.

The procedure `nonprocedure-operator-exception-arguments` returns
the list of arguments of the procedure call that raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (nonprocedure-operator-exception? exc)
        (list (nonprocedure-operator-exception-operator exc)
              (nonprocedure-operator-exception-arguments exc))
        'not-nonprocedure-operator-exception))
> (with-exception-catcher
    handler
    (lambda () (11 22 33)))
(11 (22 33))
```

#### wrong-number-of-values-exception? wrong-number-of-values-exception-vals

```scheme def
(wrong-number-of-values-exception? obj)
(wrong-number-of-values-exception-vals exc)
```

Wrong-number-of-values-exception objects are raised by the
`let-values` and `define-values` forms of the host when the number of
values does not conform to the number of variables to be bound.  The
forms of Gerbil raise an `Error` instead.  The parameter *exc* must be an wrong-number-of-values-exception
object.

The procedure `wrong-number-of-values-exception?` returns
`#t` when *obj* is an wrong-number-of-values-exception
object and `#f` otherwise.

The procedure `wrong-number-of-values-exception-vals` returns
the values that were to be bound.

For example:

```scheme
> (define (handler exc)
    (if (wrong-number-of-values-exception? exc)
        (call-with-values
         (lambda () (wrong-number-of-values-exception-vals exc))
         list)
        'not-wrong-number-of-values-exception))
> (with-exception-catcher
    handler
    (lambda () (let-values (((a b) (values 11 22 33))) (* a b))))
not-wrong-number-of-values-exception
> (with-exception-catcher
    error-message
    (lambda () (let-values (((a b) (values 11 22 33))) (* a b))))
"Too many values for context"
```

#### unknown-keyword-argument-exception? unknown-keyword-argument-exception-procedure unknown-keyword-argument-exception-arguments

```scheme def
(unknown-keyword-argument-exception? obj)
(unknown-keyword-argument-exception-procedure exc)
(unknown-keyword-argument-exception-arguments exc)
```

Unknown-keyword-argument-exception objects are raised when a procedure
of the host accepting keyword arguments is called and one of the keywords supplied
is not among those that are expected.  For a procedure of Gerbil, an `Error` is raised instead.  The parameter *exc* must be
an unknown-keyword-argument-exception object.

The procedure `unknown-keyword-argument-exception?` returns
`#t` when *obj* is an unknown-keyword-argument-exception
object and `#f` otherwise.

The procedure `unknown-keyword-argument-exception-procedure`
returns the procedure that raised *exc*.

The procedure `unknown-keyword-argument-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (unknown-keyword-argument-exception? exc)
        (list (unknown-keyword-argument-exception-procedure exc)
              (unknown-keyword-argument-exception-arguments exc))
        'not-unknown-keyword-argument-exception))
> (with-exception-catcher
    handler
    (lambda () ((lambda (foo: (foo 5)) foo) bar: 11)))
not-unknown-keyword-argument-exception
> (with-exception-catcher
    error-message
    (lambda () ((lambda (foo: (foo 5)) foo) bar: 11)))
"Unexpected keyword argument"
```

#### keyword-expected-exception? keyword-expected-exception-procedure keyword-expected-exception-arguments

```scheme def
(keyword-expected-exception? obj)
(keyword-expected-exception-procedure exc)
(keyword-expected-exception-arguments exc)
```

Keyword-expected-exception objects are raised when a procedure
of the host accepting keyword arguments is called and a nonkeyword was supplied
where a keyword was expected.  For a procedure of Gerbil, a wrong-number-of-arguments-exception is
raised instead.  The parameter *exc* must be an
keyword-expected-exception object.

The procedure `keyword-expected-exception?` returns
`#t` when *obj* is an keyword-expected-exception
object and `#f` otherwise.

The procedure `keyword-expected-exception-procedure`
returns the procedure that raised *exc*.

The procedure `keyword-expected-exception-arguments`
returns the list of arguments of the procedure that raised *exc*.

For example:

```scheme
> (define (handler exc)
    (if (keyword-expected-exception? exc)
        (list (keyword-expected-exception-procedure exc)
              (keyword-expected-exception-arguments exc))
        'not-keyword-expected-exception))
> (with-exception-catcher
    handler
    (lambda () ((lambda (foo: (foo 5)) foo) 11 22)))
not-keyword-expected-exception
> (with-exception-catcher
    wrong-number-of-arguments-exception?
    (lambda () ((lambda (foo: (foo 5)) foo) 11 22)))
#t
```

### Other exception objects

#### error-exception? error-exception-message error-exception-parameters error

```scheme def
(error-exception? obj)
(error-exception-message exc)
(error-exception-parameters exc)
(error message obj ...)
```

Error-exception objects are raised when the `error` procedure of the host,
which Gerbil has as `##error`, is called.  The `error` of Gerbil raises an instance of `Error`
instead, which these procedures are not for: use `error?`, `error-message` and `error-irritants`.  The parameter *exc* must be an error-exception
object.

The procedure `error-exception?` returns
`#t` when *obj* is an error-exception
object and `#f` otherwise.

The procedure `error-exception-message` returns the first
argument of the call to `##error` that raised *exc*.

The procedure `error-exception-parameters` returns the list of
arguments, starting with the second argument, of the call to
`##error` that raised *exc*.

The `error` procedure raises an `Error` whose
message is *message* and whose irritants are the list of
values *obj*….

For example:

```scheme
> (define (handler exc)
    (if (error-exception? exc)
        (list (error-exception-message exc)
              (error-exception-parameters exc))
        'not-error-exception))
> (with-exception-catcher
    handler
    (lambda () (##error "unexpected object:" 123)))
("unexpected object:" (123))
> (with-exception-catcher
    handler
    (lambda () (error "unexpected object:" 123)))
not-error-exception
> (with-exception-catcher
    error-message
    (lambda () (error "unexpected object:" 123)))
"unexpected object:"
```

## Exceptions of R7RS

### r7rs-with-exception-handler r7rs-raise r7rs-raise-continuable

```scheme def
(r7rs-with-exception-handler handler thunk)
(r7rs-raise obj)
(r7rs-raise-continuable obj)
```

The procedures that R7RS calls `with-exception-handler`, `raise` and `raise-continuable`. R7RS calls the handler in the
dynamic environment of the `raise`, but with the handler outside of this one. When the handler returns, `r7rs-raise` raises
another exception, and `r7rs-raise-continuable` returns what the handler did.

```scheme
> (r7rs-with-exception-handler (lambda (e) 10) (lambda () (+ 1 (r7rs-raise-continuable 'oops))))
11
```

### error-object? error-object-message error-object-irritants

```scheme def
(error-object? obj)
(error-object-message exc)
(error-object-irritants exc)
```

`error-object?` tells whether *obj* is an exception such as `error` raises. The others return the message and the list of
the other arguments of an error-exception of the host only. They raise an exception for the errors of Gerbil: use
`error-message` and `error-irritants`, which take both.

```scheme
> (with-catch error-object? (lambda () (error "Bad thing" 1 2)))
#t
> (with-catch error-message (lambda () (error "Bad thing" 1 2)))
"Bad thing"
> (with-catch error-irritants (lambda () (error "Bad thing" 1 2)))
(1 2)
```

### file-error? read-error?

```scheme def
(file-error? obj)
(read-error? obj)
```

Whether *obj* is an exception of the host raised because a file can't be opened, or by `read` because of the syntax of its
input. They return `#f` for the `RuntimeException` that a handler gets. Use the predicates that see through it:

```scheme
> (with-catch no-such-file-or-directory-exception? (lambda () (open-input-file "/no/such/file")))
#t
> (with-catch datum-parsing-exception? (lambda () (call-with-input-string ")" read)))
#t
```

## Other exceptions

The procedures that end with `-procedure` and `-arguments` return the procedure whose call raised the exception, and the
list of the arguments of the call.

### module-not-found-exception?

```scheme def
(module-not-found-exception? obj)
(module-not-found-exception-procedure exc)
(module-not-found-exception-arguments exc)
```

Raised when the module system of the host can't find a module. The modules of Gerbil don't use it.

### invalid-utf8-encoding-exception?

```scheme def
(invalid-utf8-encoding-exception? obj)
(invalid-utf8-encoding-exception-procedure exc)
(invalid-utf8-encoding-exception-arguments exc)
```

Raised when bytes that should be UTF-8 aren't.

### invalid-hash-number-exception?

```scheme def
(invalid-hash-number-exception? obj)
(invalid-hash-number-exception-procedure exc)
(invalid-hash-number-exception-arguments exc)
```

Raised by `serial-number->object` when no object has that serial number.

### nonempty-input-port-character-buffer-exception?

```scheme def
(nonempty-input-port-character-buffer-exception? obj)
(nonempty-input-port-character-buffer-exception-procedure exc)
(nonempty-input-port-character-buffer-exception-arguments exc)
```

Raised when bytes are read from a port, or its settings are changed, while there are still characters in its character buffer.

### rpc-remote-error-exception?

```scheme def
(rpc-remote-error-exception? obj)
(rpc-remote-error-exception-procedure exc)
(rpc-remote-error-exception-arguments exc)
(rpc-remote-error-exception-message exc)
```

Raised for an error at the other end of a remote procedure call of the host. The message says what it was. Gerbil doesn't
use these calls: see [Actors](../std/actor.md).

### err-code->string

```scheme def
(err-code->string code)
```

Returns the message for an error code of the operating system or of the host, such as the one that `os-exception-code` returns.

### primordial-exception-handler

```scheme def
(primordial-exception-handler exc)
```

The exception handler that a thread starts with, when no other is there. It ends the thread with the exception.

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
