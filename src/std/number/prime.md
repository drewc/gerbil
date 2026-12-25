# Prime Number Functions

This module offers various functions having to do with
primality tests and factoring integers into prime numbers.

Be careful that these functions while reasonably efficient for casual use
as currently implemented are neither high-performance nor high-security.
They should not be used for real time cryptography in production
without time padding and other appropriate security measures.

Also, these functions use a lot of shared data structures and
were not designed to work in a multithreaded environment.
You must use your own mutex to prevent concurrent use of these data structures.
If there is demand, a future version of this module will include such a mutex,
but at present you shouldn't assume one.

```scheme
(import :std/number/prime)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`IntegerVector`](#integervector) | Store a sequence of integers. |
| [`prime-lookup`](#prime-lookup) | Look up a prime. |
| [`compute-prime-wheel`](#compute-prime-wheel) | Build a sieve wheel. |
| [`double`](#double) | Double a value. |
| [`erathostenes-sieve`](#erathostenes-sieve) | Build a sieve of Eratosthenes. |
| [`factor`](#factor) | Factor an integer. |
| [`largest-sieve-prime`](#largest-sieve-prime) | Find the last prime in a sieve. |
| [`next-prime-above`](#next-prime-above) | Find the next prime. |
| [`nth-prime`](#nth-prime) | Find a prime by index. |
| [`pi-function`](#pi-function-pi-cache), [`pi-cache`](#pi-function-pi-cache) | Count primes. |
| [`prime-sieve`](#prime-sieve) | Construct a prime sieve. |
| [`prime?`](#prime) | Test primality. |
| [`prime?/grh`](#primegrh) | Test primality under GRH. |
| [`prime?/miller`](#primemiller) | Apply the Miller test. |
| [`prime?/miller-rabin`](#primemiller-rabin) | Apply the Miller–Rabin test. |
| [`prime?/sieve`](#primesieve) | Test using a sieve. |
| [`primes`](#primes) | Enumerate primes. |
| [`sieve-end`](#sieve-end) | Find a sieve boundary. |
| [`sieve-prime?`](#sieve-prime) | Query a sieve. |
| [`wheel`](#wheel) | Represent a wheel. |
| [`wheel-next`](#wheel-next) | Advance a wheel. |
| [`wheel-position`](#wheel-position) | Locate a wheel position. |
| [`witness-of-compositeness?`](#witness-of-compositeness) | Test a compositeness witness. |

## Reference

### Types and templates

#### IntegerVector

```scheme def
(definstance IntegerVector (ExtensibleVectorOf :integer))
```

The sieve uses this extensible vector for integers.

### Constants

#### prime-lookup

```scheme def
prime-lookup
```

The dispatch table used by `prime?`. Each pair contains an exclusive
upper bound and a test procedure. The last bound is `+inf.0`.

### Procedures

#### compute-prime-wheel

```scheme def
(def (compute-prime-wheel (prime-list : List))
  => :vector)
```

Given a nonempty list of primes whose product fits in a fixnum, return a vector the size of which is
the product `M` of those primes, that at index `I` contains
the smallest positive increment `J` such that `I+J` is a unit modulo `M`.
This makes it easier to skip over obvious composite numbers when looking for primes,
although with increasing costs and decreasing benefits as the prime numbers get larger.

::: tip Examples:
```scheme
> (compute-prime-wheel '(2 3))
#(1 4 3 2 1 2)
```
:::

#### double

```scheme def
(definline (double (n : :integer))
  => :integer)
```

Return twice the exact integer `n`.

#### erathostenes-sieve

```scheme def
(def (erathostenes-sieve (n :~ positive-integer? :- :integer))
  => :void)
```

Run the sieve of Eratosthenes up to `n`,
which can help easily factor numbers up to `n` squared.
Doesn’t return a value, but will update various internal data structures.
After running this function, `(sieve-end)` is guaranteed to be strictly larger than `n`.

::: tip Examples:
```scheme
> (sieve-end) ;; initially
17
> (erathostenes-sieve 100)
> (list (largest-sieve-prime) (sieve-end))
(97 101)
```
:::

#### factor

```scheme def
(def (factor (n :~ positive-integer? :- :integer))
  => List)
```

Given positive integer `n`, return a list of prime numbers that divide `n`,
each repeated as many times as it divides `n`.

::: tip Examples:
```scheme
> (factor 625)
(5 5 5 5)
> (import :std/func)
> (equal? (factor 808017424794512875886459904961710757005754368000000000)
          [(repeat 2 46)... (repeat 3 20)... (repeat 5 9)...
           (repeat 7 6)... (repeat 11 2)... (repeat 13 3)...
           17 19 23 29 31 41 47 59 71])
#t
```
:::

#### largest-sieve-prime

```scheme def
(def (largest-sieve-prime)
  => :integer)
```

Return the largest prime number found so far using the sieve of Eratosthenes.

::: tip Examples:
```scheme nocheck
> (largest-sieve-prime) ;; initially
13
> (next-prime-above 19890604)
19890631
> (largest-sieve-prime)
13
```
:::

Here `next-prime-above` tests candidates beyond the cached primes without extending the sieve.

#### next-prime-above

```scheme def
(def (next-prime-above (n :~ positive-integer? :- :integer))
  => :integer)
```

Return the next prime number `p` such that `p > n`

::: tip Examples:
```scheme
> (next-prime-above 300)
307
> (next-prime-above 1000)
1009
```
:::

#### nth-prime

```scheme def
(def (nth-prime (n :~ nonnegative-fixnum? :- :fixnum)) => :integer)
```

For a positive fixnum `n`, return the `n`th prime, starting with 2 at index 1.
Index 0 returns the sentinel 0.

::: tip Examples:
```scheme
> (nth-prime 1000)
7919
```
:::

#### pi-function, pi-cache

```scheme def
(pi-function n)
(def pi-cache (:> IntegerVector (list->ExtensibleVector '(0 0 1 2 2 3 3 4 4 4 4))))
```

For a nonnegative fixnum `n`, `(pi-function n)` counts the primes no greater than `n`.
`pi-cache` is an extensible vector that caches the results of `pi-function`.
Note that this is a naive implementation using the sieve of Eratosthenes.

::: tip Examples:
```scheme
> (import :std/vector/extensible)
> (ExtensibleVector->list pi-cache)
(0 0 1 2 2 3 3 4 4 4 4)
> (pi-function 100)
25
```
:::

#### prime-sieve

```scheme def
(def prime-sieve (make-ExtensibleBitVector #u8(#x6E) 8))
```

An extensible bitmap telling which numbers are prime below some fill-pointer.
To save half the space, we only store a bitmask for odd numbers.
We could further save space, by using a variant of the 2,3,5,7-wheel,
from 50% to under 23% (48/210), but that would mean a much larger access factor constant.

#### prime?

```scheme def
(def (prime? (n : :integer) (deterministic? : :boolean := #f))
  => :boolean)
```

Tests the primality of the absolute value of `n`. Below
`3317044064679887385961981`, the result is deterministic in either mode.
At or above that cutoff, odd inputs use randomized Miller–Rabin by default.
Pass `#t` to use `prime?/grh` for these inputs. This can
require many more modular exponentiations for a large prime.

::: tip Examples:
```scheme
> (map prime? (iota 20))
(#f #f #t #t #f #t #f #t #f #f #f #t #f #t #f #f #f #t #f #t)
```
:::

#### prime?/grh

```scheme def
(def (prime?/grh (n : :integer))
  => :boolean)
```

For an integer `n >= 3000`, run the Miller test with all prime bases
up to `min(n - 2, floor(k² / 2))`, where `k` is the bit length of `n`.
The guarantee that these bases detect every composite assumes the
generalized Riemann hypothesis (GRH).

#### prime?/miller

```scheme def
(def (prime?/miller (n : :integer) (as : List))
  => :boolean)
```

For an integer `n >= 2`, test whether `n` passes the strong probable-prime
test for every base in the list `as`. An insufficient set of bases can
miss a composite number.

#### prime?/miller-rabin

```scheme def
(def (prime?/miller-rabin (n : :integer) (extra-checks : :fixnum := 16))
  => (:- :boolean))
```

For odd `n > 3`, the test draws `ceiling(integer-length(n) / 4) + extra-checks`
random bases. With independent, uniformly chosen bases, a fixed odd composite
passes all `t` rounds with probability at most `4^(-t)`. The default 16 extra
rounds multiply the error bound by `2^(-32)`. Requires `n >= 2` and
nonnegative `extra-checks`.

#### prime?/sieve

```scheme def
(def (prime?/sieve (n :~ positive-integer? :- :integer))
  => (:- :boolean))
```

Given a small integer `n`, is it a prime number?
Answer using Eratosthenes' sieve, extending the sieve as needed
to be larger than `(integer-sqrt n)`.

::: tip Examples:
```scheme
> (prime?/sieve 19890604)
#f
> (prime?/sieve (next-prime-above 19890604))
#t
```
:::

#### primes

```scheme def
(def primes (:> IntegerVector (list->ExtensibleVector '(0 2 3 5 7 11 13))))
```

The variable `primes` is bound to an extensible vector of all the primes known so far
to the algorithms in this module. `(ExtensibleVector-ref primes k)` is the kᵗʰ prime
in the usual mathematical notation `$p_k$`.

As an exception, `(ExtensibleVector-ref primes 0)` is `0`,
even though `0` is not usually considered a prime number,
which is unjust since it is the generator of a prime ideal;
either way, it allows the “usual” prime numbers to be numbered from 1 as usual
(English numbering suffers from an off-by-one bug).

::: tip Examples:
```scheme nocheck
> (import :std/vector/extensible)
> (ExtensibleVector->list primes) ;; initial value
(0 2 3 5 7 11 13)

> (factor 1234)
(2 617)

> (ExtensibleVector->list primes)
(0 2 3 5 7 11 13 17 19 23 29)
```
:::

#### sieve-end

```scheme def
(def (sieve-end)
  => :integer)
```

Returns the first odd number whose bit has yet to be sieved.
`(sieve-prime? n)` accepts every integer from zero up to this exclusive limit.

#### sieve-prime?

```scheme def
(def (sieve-prime? (n :~ uint? :- :integer))
  => :boolean)
```

Given an integer `n` between 0 (included) and `(sieve-end)` (excluded),
return true if `n` is prime.

#### wheel

```scheme def
(def wheel (compute-prime-wheel '(2 3 5 7)))
```

The prime wheel we use to weed off most numbers as obviously composite.
By default, we use `(compute-prime-wheel '(2 3 5 7))` as our wheel,
of length `210`, which filters off over 77% of numbers as composite in one test.

::: tip Examples:
```scheme
> wheel
#(1 10 9 8 7 6 5 4 3 2 1 2 1 4 3 2 1 2 1 4 3 2 1 6 5 4 3 2 1 2 1 6 5 4 3 2 1 4 3 2 1 2 1 4 3 2 1 6 5 4 3 2 1 6 5 4 3 2 1 2 1 6 5 4 3 2 1 4 3 2 1 2 1 6 5 4 3 2 1 4 3 2 1 6 5 4 3 2 1 8 7 6 5 4 3 2 1 4 3 2 1 2 1 4 3 2 1 2 1 4 3 2 1 8 7 6 5 4 3 2 1 6 5 4 3 2 1 4 3 2 1 6 5 4 3 2 1 2 1 4 3 2 1 6 5 4 3 2 1 2 1 6 5 4 3 2 1 6 5 4 3 2 1 4 3 2 1 2 1 4 3 2 1 6 5 4 3 2 1 2 1 6 5 4 3 2 1 4 3 2 1 2 1 4 3 2 1 2 1 10 9 8 7 6 5 4 3 2 1 2)
```
:::

#### wheel-next

```scheme def
(def (wheel-next (wheel : :vector)
                 (number : :integer)
                 (position : :fixnum := (wheel-position wheel number))))
```

The optional `position` defaults to `(wheel-position wheel number)`.
Given a `number` at that `position` in the `wheel`, return the next `number`
that is not divisible by a factor of the wheel size, and its position in the wheel.

::: tip Examples:
```scheme
> (wheel-next wheel 32041)
32047
127
```
:::

#### wheel-position

```scheme def
(def (wheel-position (wheel : :vector) (number : :integer))
  => (:- :fixnum))
```

Compute the position of a `number` in the `wheel`. See `compute-prime-wheel`.

::: tip Examples:
```scheme
> (wheel-position wheel 32041)
121
```
:::

#### witness-of-compositeness?

```scheme def
(def (witness-of-compositeness? (a : :integer)
                                (n : :integer)
                                (n-1 : :integer)
                                (r : :integer)
                                (d : :integer))
  => (:- :boolean))
```

Given integers `a` and `n`, and ancillary data
`n-1` which is `(- n 1)`,
`r` which is the valuation of 2 in n-1 (number of times n-1 is divisible by 2), and
`d` which is the rest of `n-1` divided by `2**r`,
return true if `a` is a witness of `n` being composite according to the Miller test.
