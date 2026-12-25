# The REPL

The checker runs examples as the REPL does.

```scheme
> (pp '(a b))
(a b)
> (begin (display "x") 5)
x5
> (let ((p (cons 1 2))) (list p p))
(#0=(1 . 2) #0#)
> (let ((p (cons 1 2))) (list p p))
((1 . 2) (1 . 2))
> (gensym)
#:g0
> (write-char #\=)
=>
```

A continuation returns to the example that resumes it:

```scheme
> (define k #f)
> (+ 1 (call/cc (lambda (c) (set! k c) 1)))
2
> (k 10)
11
```

An example can change how the REPL reads, for the rest of its block:

```scheme
> (input-port-readtable-set!
   (repl-input-port)
   (readtable-case-conversion?-set (input-port-readtable (repl-input-port)) 'upcase))
> 'abc
ABC
```

```scheme
> 'abc
abc
```

A deadlock is raised in the example that blocks:

```scheme
> (let ((m (make-mutex)))
    (mutex-lock! m)
    (thread-join! (thread-start! (make-thread (lambda () (mutex-lock! m))))))
*** ERROR IN ##thread-deadlock-action! -- Deadlock detected
> 'after
after
```
