# Shuffling

Randomize the order of a list or vector with an optional random source.
Use `shuffle` or `vector-shuffle` to keep the original collection intact,
or `vector-shuffle!` to rearrange a vector in place.

Choose the copying operation when the original order matters, for example when
selecting a random presentation order for a fixed list of questions. An owned
scratch vector can be shuffled in place.

```scheme
(import :std/shuffle)
```

## Migration notes

Replace the old `:std/misc/shuffle` import with `:std/shuffle`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`shuffle`](#shuffle) | Randomize a sequence. |
| [`vector-shuffle`](#vector-shuffle) | Return a shuffled vector. |
| [`vector-shuffle!`](#vector-shuffle-1) | Shuffle a vector in place. |

## Reference

### Procedures

#### shuffle

```scheme def
(def (shuffle (lst : List) (rng default-random-source))
  => List)
```

- `lst` — proper list to shuffle
- `rng` — random source, default default-random-source

Creates a pseudo-random permutation of the values in *lst* and returns a new
list. *lst* will not be modified during this.

Implementation detail: *lst* is converted to a random-access vector first, which
is then shuffled via `vector-shuffle!`, and finally converted back to a proper
list.

::: tip Examples:
```scheme nocheck
> (def lst [1 2 3 4 5])

> (shuffle lst)
(2 1 3 5 4)

> (shuffle lst)
(3 4 2 1 5)

> lst
(1 2 3 4 5)    ; lst is unaffected by the shuffling
```
:::

#### vector-shuffle

```scheme def
(def (vector-shuffle (vec : :vector) (rng default-random-source))
  => :vector)
```

- `vec` — vector to shuffle
- `rng` — random source, default default-random-source

Creates a pseudo-random permutation of the values in *vec* and returns a new
vector. *vec* will not be modified during this.

Implementation detail: *vec* is copied first, and it is this very copy that is
then shuffled via `vector-shuffle!`.

::: tip Examples:
```scheme nocheck
> (def vec #(1 2 3 4 5))

> (vector-shuffle vec)
#(2 1 5 4 3)

> (vector-shuffle vec)
#(4 2 5 1 3)

> vec
#(1 2 3 4 5)    ; vec is unaffected by the shuffling
```
:::

#### vector-shuffle!

```scheme def
(def (vector-shuffle! (vec : :vector) (rng default-random-source))
  => :vector)
```

- `vec` — vector to shuffle
- `rng` — random source, default default-random-source

Creates a pseudo-random permutation of the values in *vec*, but does so
in-place, which means that *vec* will be modified directly instead of allocating
a new vector.

Implementation detail: The shuffling is performed with the Fisher-Yates
algorithm.

::: tip Examples:
```scheme nocheck
> (def vec #(1 2 3 4 5))

> (vector-shuffle! vec)
#(3 4 1 5 2)

> (vector-shuffle! vec)
#(3 1 5 4 2)

> vec
#(3 1 5 4 2)
```
:::
