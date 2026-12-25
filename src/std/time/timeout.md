# Timeouts

Convert a duration or an absolute time to a deadline. Compute the
deadline once when several operations must share a single time budget.

```scheme
(import :std/time/timeout)
```

A *timeout* is anything that answers the `AbsTimeout` interface, or `#f` for
no timeout:

- a real number: seconds from now;
- a time object (`time?`): an absolute point in time;
- an `InexactTime`, `CoarseTime` or `PreciseTime` from `:std/time/time` and
  `:std/time/precise`: an absolute point in time;
- an `IOTimeout`: a wrapper around any of these, or `#f`.

Functions that take a timeout, such as `channel-put` and `channel-get` in
`:std/sync/channel`, convert it with `timeout->abs-timeout`.

## Migration notes

In v0.19 this moved from `:std/misc/timeout`; `make-timeout` is gone.

## Exports

| Binding | Purpose |
| --- | --- |
| [`AbsTimeout`](#abstimeout) | Define an absolute timeout conversion. |
| [`IOTimeout`](#iotimeout) | Represent an I/O deadline. |
| [`!NoTimeout`](#notimeout) | Wait without a deadline. |
| [`timeout->abs-timeout`](#timeout-abs-timeout) | Obtain an absolute timeout. |
| [`timeout->deadline`](#timeout-deadline) | Compute a deadline. |
| [`timeout?`](#timeout) | Check a timeout argument. |

## Reference

### Types and templates

#### AbsTimeout
```scheme def
(interface AbsTimeout
  (abs-timeout) => :t)

(AbsTimeout-abs-timeout obj)
(is-AbsTimeout? obj)
```

The interface of timeouts. The `abs-timeout` method returns the absolute
deadline in seconds since the epoch, a time object, or `#f` for no timeout.
Implement it to make your own type usable as a timeout.

#### IOTimeout
```scheme def
(defstruct IOTimeout (t) transparent: #t final: #t)

(IOTimeout t)
(IOTimeout? obj)
(IOTimeout-t obj)
```

A timeout wrapped in a struct, used for typed timeout slots and arguments in
`:std/io`, `:std/net` and `:std/db`. `!NoTimeout` is the `IOTimeout` that
never expires.

::: tip Examples:
```scheme
> (IOTimeout 5)
#<IOTimeout #6 t: 5>
```
:::

### Constants

#### !NoTimeout

```scheme def
(def !NoTimeout (IOTimeout #f))
```

Use this shared value when a slot or argument expects an `IOTimeout`
and the operation has no deadline.

### Procedures

#### timeout->abs-timeout

```scheme def
(def (timeout->abs-timeout timeo (none #!void)
                           value: (value : :procedure := identity)))
```

- `timeo` — timeout or #f
- `none` — value returned when there is no timeout
- `value` — procedure applied to the deadline

Converts *timeo* to an absolute deadline in seconds (a flonum) and returns
`(value deadline)`. If *timeo* is `#f`, or a timeout whose deadline is `#f`
such as `!NoTimeout`, returns *none* without calling *value*; if *none* is not
given, returns `absent-obj`, so the result can be passed straight on as an
optional argument.

::: tip Examples:
```scheme
> (- (timeout->abs-timeout 5) (time->seconds (current-time)))
4.99...
> (timeout->abs-timeout (seconds->time 100.))
100.
> (timeout->abs-timeout #f 'none)
none
> (timeout->abs-timeout !NoTimeout 'none)
none
> (time? (timeout->abs-timeout 1 value: seconds->time))
#t
```
:::

#### timeout->deadline

```scheme def
(def (timeout->deadline timeo)
  => IOTimeout)
```

- `timeo` — timeout

Fixes the deadline of *timeo* at the moment of the call and returns it as an
`IOTimeout` of an `InexactTime`. A timeout without a deadline gives
`!NoTimeout`.

Note that `#f` itself does not implement `AbsTimeout`, so `(timeout->deadline
#f)` raises an error; pass `!NoTimeout` instead.

::: tip Examples:
```scheme
> (timeout->deadline 5)
#<IOTimeout #7 t: #<time #8 time: ...>>
> (eq? (timeout->deadline !NoTimeout) !NoTimeout)
#t
```
:::

#### timeout?

```scheme def
(def (timeout? obj))
```

Returns `#t` if *obj* is `#f` or implements `AbsTimeout`.

::: tip Examples:
```scheme
> (timeout? 5)
#t
> (timeout? #f)
#t
> (timeout? (IOTimeout 5))
#t
> (timeout? "5")
#f
```
:::
