# Examples fixture

```scheme
;; setup before the first example
(def (pair-up x) (values x x))
> (values->cons (pair-up 1))
(1 . 1)
> (first-value (values 1 2)) ; a comment on the input
1    ; and one on the output

(def two 2)

> (+ two 1)
3
> (display "out")
out
> (list->values [1 2])
1
2
> car
#<procedure #6 car>
> (string-append "a" "bc")
"a..."
> (string-append "a" "b" "c" "d")
"a...c..."
> (list car cdr)
(#<procedure #2 car>
   #<procedure #3 cdr>)
> (first-value (values))
*** ERROR IN ...
> (vector->values 42)
error    ; not a vector
```

```scheme
> (+ 1 1)
3
> (car '())
> (list 1
```

```scheme nocheck
> (this-is-not-run)
```
