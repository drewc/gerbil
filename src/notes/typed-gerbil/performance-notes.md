# Typed Gerbil Performance Notes

See [the GVM C backend experiments](../gvm-c-backend.md#holding-instruction-selection-fixed)
for the alignment measurements and the decision to keep the v0.19 defaults.

## Hybrid fixed calls and direct linking

Gambit `5c31db7c` passes the address of the INTRO record immediately
before the procedure as the PC for both local and external fixed calls.
A host containing one procedure can recognize that address and branch
straight past the arity check. A shared host uses the unchecked label
stored in the record to select the procedure.

We replayed the 51 C modules linked into the Gerbil driver on x86-64
with GCC 16.2.1. All variants used automatic host placement and the
same Gambit runtime archive. We regenerated the driver main module
with `gerbil/runtime/thread` registered as a built-in (`5f12159fc`).
Each row covers three fresh `make rebootstrap` processes pinned to CPU 4,
in rotating order ABC, BCA, CAB. Times are seconds.

| Dispatch | Min wall | Median wall | Max wall | Median CPU |
|---|---:|---:|---:|---:|
| A. Local marker and external INTRO (`fcf51315`) | 33.29 | 33.31 | 33.35 | 33.22 |
| B. Unified INTRO | 32.43 | 32.43 | 32.44 | 32.30 |
| C. Unified INTRO plus direct calls in the static link | 32.18 | 32.23 | 32.26 | 32.11 |

We also compared A and B on gxhttpd from Ensemble `d7a409760`, rebuilding
144 dynamically loaded modules in each variant. One worker ran on CPU 4
with four ApacheBench clients on CPUs 1, 3, 7 and 9. Each size used six
alternating pairs. Changes are medians of the within-pair differences.

| File | Median change in requests/s | Pairs won by B |
|---|---:|---:|
| 1 KiB | +5.38% | 6/6 |
| 64 KiB | +5.10% | 6/6 |
| 1 MiB | +1.54% | 5/6 |

### Deferred experiment with static direct calls

The prototype scanned generated C before compilation. It resolved
20,416 of 20,418 fixed global call sites to 565 procedures with unique
providers, matching fixed arity, separate hosts and no observed assignment.
Hidden aliases let GCC tail-call the destination host directly. This saved
another 0.20 s (0.62%) over B during bootstrap generation. The HTTP
measurements cover only the change from A to B.

The first trial exposed a hole in the assumption that a statically linked
provider stays bound. Loading a second copy of `gerbil/runtime/thread`
replaced `with-lock`. The prototype jumped to the original host with the
new copy's PC and crashed. We discarded those timings. After fixing the
built-in list, a diagnostic bootstrap verified the entry and host at every
executed direct call. Revisit direct linking only where the compiler can
establish that later module loads preserve the binding. Keep ordinary
dispatch for replaceable bindings.

## Single-host native entries for cross-module calls

The static Gerbil compiler at `48e528526` used Gambit's single-host fast-call
path, trusted C tail calls, hot state in registers, inline jumps and the default
GVM register configuration. The experiment replayed the native build of 51
generated C modules on Linux x86-64 with GCC 16.2. The runtime stayed fixed.

The linker can see both sides of 20,330 `___JUMPGLOFIXED` call sites. Each
target had a unique provider, a matching fixed arity, and no observed assignment
in the link. This assumes a closed executable with no later rebinding. Dynamic
calls, runtime primitives, local calls and returns retained their usual paths.

1. Give the caller a hidden alias for the provider's C host and the address of
   the INTRO record for the unchecked entry. Publishing that address in a
   variable at initialization gave little benefit. An ELF alias into the label
   table lets the caller materialize both PC and SELF with address arithmetic.
   Startup checks compared these addresses with Gambit's relocated labels.
   This version took 37.05 s versus nearby controls of 37.67 and 37.64 s.
2. The host still dispatched through a computed goto shared by all entries.
   Give each used procedure its own native entry. Repeat the host prologue for
   a nonzero PC, then branch directly to the label following the arity check.
   The caller tail-jumps to that entry using the usual host ABI. The original
   host still handles ordinary Scheme calls. All 564 final branch destinations
   matched GCC's label tables across 41 providers.

Each pair ran `make rebootstrap` on CPU 4, native entries first. Times are seconds.

| Trial | Control wall | Native wall | Control CPU | Native CPU |
|---|---:|---:|---:|---:|
| 1 | 38.945 | 34.749 | 38.728 | 34.619 |
| 2 | 40.515 | 35.733 | 37.963 | 35.620 |
| 3 | 38.742 | 35.942 | 38.575 | 35.487 |

Median wall time fell 8.2% and median CPU time fell 8.0%. The extra native
entries cost about 47 KiB over the ELF alias version including unwind data.
Text remained about 179 KiB smaller than the original executable.

This prototype rewrites assembly. A durable implementation needs compiler
support for entering with the correct stack frame, register assignments and
unwind information. Jumping straight into a C function without reproducing
its setup is invalid. The offsets and prologue patterns depend on the target
and GCC version. Keep ordinary dispatch for unresolved or replaceable bindings.
The experiment only measured bootstrap generation. Generated identifiers and
metadata ordering also vary between control runs.

Local reproduction scripts and raw timings are under
`~/tmp/typed-gerbil/r7rs-harness.9TXZvInO/pads/experiment.md`.

## Local dispatch with multiple hosts

The R7RS probes used typed Gerbil `48e52852` with Gambit `39d71195`. In that
revision the multiple-host backend tail-jumps to a C host on every indirect
call and return. Even a transfer back into the current procedure repeats the
host setup and dispatch. A single host can jump to an internal label instead.

On shortened inputs, `fib` returned to its own host 165.6 million times.
`cpstak` made 113.6 million indirect calls to its own host. By contrast,
`scheme` made 142.2 million indirect calls and 112.6 million returns to
other procedures in the same module. Checking whether the current host can
handle a return helped recursive workloads but penalized frequent crossings.

### GCC calling conventions

Rebuilt Gambit, the Gerbil runtime and the benchmark modules using consistent
host declarations and function pointer types. The reference switches only
the benchmark module to single host and keeps the original multiple-host
runtime. Each ratio is a geometric mean of 12 per-program median time ratios
against that reference. Three trials ran on CPU 10 with reduced iterations.
The programs were selected to diagnose dispatch, so these numbers apply to
this subset. The full suite used separate complete builds and original inputs.

| Multiple-host variant | Relative time |
|---|---:|
| Current convention | 1.314 |
| GCC `no_callee_saved_registers` | 1.262 |
| GCC `preserve_none` | 1.256 |
| No callee saves, pass R2–R4 in r12–r14 | 1.248 |
| Same, operate on the pinned registers directly | 1.239 |
| No callee saves, pass R2–R4 in XMM0–XMM2 | 1.232 |
| Pass R2–R4 in r12–r14 and short-circuit local calls and returns | 1.207 |

Both function attributes still passed six integer arguments on GCC 16.2
x86-64. The register experiments kept the number of GVM registers unchanged.
A configure probe must check support for both the function and its pointer
type. All runtime objects and loadable modules must agree on the convention.
These trials did not verify foreign re-entry, thread switches or mixed builds.

### Grouping related procedures

Use one C host per group. A direct call within a group becomes a local jump.
For an indirect transfer, compare the destination host with the current one.
Keep Gambit's ordinary label and GC tables. The scratch emitter simulates
reordering procedures with a setup-only table of label spans. A backend
implementation could order procedures before assigning label indices.

The static experiment counted each direct call site with weight four, each
other procedure reference with weight one and used adjacency to break ties.
It repeatedly merged the most connected pair of groups whose combined label
count fit a budget. A separate experiment weighted edges by observed calls
and returns. Profiling used the same workload with fewer iterations, so it
estimates what good placement can achieve on that workload.

For `scheme` a budget of 512 labels kept only 15% of observed transfers local
using static edges, versus 99.3% with profiles. Its hot closures hide their
targets from a graph of direct calls. An arbitrary grouping can add an extra
test to a transfer that still has to leave the host.

The following measurements used the original inputs, three runs and the same
multiple-host runtime. These are median times in seconds. The groups used
the profiles obtained earlier with fewer iterations and a 512-label budget.

| Program | One host per procedure | Profile-guided groups | Single host | Groups / procedures |
|---|---:|---:|---:|---:|
| scheme | 3.631 | 2.125 | 2.403 | 80 / 111 |
| lattice | 4.386 | 2.744 | 2.947 | 6 / 16 |
| quicksort | 4.024 | 3.219 | 3.120 | 2 / 8 |
| conform | 2.761 | 1.843 | 1.952 | 22 / 59 |
| maze | 0.990 | 0.599 | 0.625 | 28 / 67 |

Over these five programs the geometric mean relative to single host went
from 1.454 to 0.949. The selection favors programs with expensive transfers.
No inference about the whole suite or bootstrap speed follows from this.

### Possible interface between gxc and gsc

The Gerbil compiler knows the exported bindings, private helpers, lifted
arms and unchecked entries. The Gambit backend knows which procedures and
closures survived and how many labels each needs. Let gxc describe likely
connections by runtime binding ID. Let gsc choose the final groups before
assigning label indices. A private procedure can still escape via a returned
closure, a method binding or a table. Visibility is a placement hint only.

An unmodified gsc accepted this probe through `-prelude` and emitted the
metadata in the C file. It currently has no effect on placement.

```scheme
(##meta-info gerbil-host-hints
  (exports fib#main)
  (group fib#fib fib#run-benchmark))
```

All five benchmark modules export only `main`. Their exports alone cannot
recover the hot edges. An implementation should consume hints during code
generation and avoid retaining them in runtime metadata.

### Auditing exports before using them for grouping

At `48e52852`, 11 of the 20 modules in `src/gerbil/compiler/` use
`(export #t)` alone. Three more combine it with additional exports.
For all 14, match the runtime IDs in the generated
`.ssi` declarations against `___DEF_GLO` entries in the static Gerbil C
modules. Of 1,206 runtime bindings, 846 appear only in their defining module
and five have no matching entry in that build. These counts include
generated bindings and nonprocedures.

Start with `optimize-call`. Its three references from other core modules
out of 193 bindings all come from `optimize`. Two refer to generated arms
of `apply-optimize-call` and `apply-check-return-type`. Keep each arm with
its public procedure when seeding groups. The third is
`check-component-operations`.

Check consumers outside the static build before narrowing an export list.
For example, the only external entry in that build for `optimize-ann` is
`apply-optimize-annotated`, yet `annotation-substitution-test.ss` imports
`optimize-match-block` directly. Include tests, syntax phases, macro-generated
references, re-exports and separately compiled clients in the audit.

Local scripts, inputs, logs and reproduction notes are under
`~/tmp/typed-gerbil/r7rs-harness.9TXZvInO/local/README.md`.

### Hybrid host experiment

The prototype runs in a separate multiple-host build of Gerbil `48e528526`
and Gambit `2a77f2f4`. The latter stores the fixed entry address in INTRO.
That matters when a caller knows the arity and the destination host has
several procedures. A single fixed-entry marker cannot select among them.

While emitting calls, gxc records the resolved operator under the enclosing
definition. A procedure with one distinct local caller gets an attachment
hint, even if both procedures are exported. Self calls do not contribute
to the count. The caller of a nested lambda is approximated by its enclosing
definition. A common helper with many callers has no preferred caller.

An example of the metadata for two exported entry points follows.

```scheme
(##meta-info host-groups
  (entries (m#read m#__read) (m#write))
  (attach (m#__read m#decode)))
```

The C backend removes the hints from module metadata. It first scans the
procedures, including lifted closures, so it knows the label count and
the targets of local references. With at most one exported entry and up to
4,096 labels it keeps everything together. Otherwise it grows bounded groups
from the entries, following attachment hints before other references. A
procedure always stays intact. The backend lays out each group's procedures
contiguously, updates the label references and combines register usage.
Local jumps use labels. Other hosts accept the ordinary or fixed entry PC.
The compiler makes no changes to visibility or calling semantics.

The initial 2,048-label limit kept 53 R7RS programs in a single host. At
4,096, the benchmark modules in 56 of 57 programs had byte-identical
`.text` sections to the corresponding single-host builds. All 57 passed a
reduced-iteration smoke test with the initial policy. The three newly
combined programs also ran on their original inputs, three trials each.

| Program | 2,048 limit | 4,096 limit | Single host | Multiple hosts |
|---|---:|---:|---:|---:|
| nucleic | 1.872 | 1.097 | 1.099 | 1.809 |
| dynamic | 2.544 | 2.388 | 2.499 | 2.566 |
| slatex | 1.839 | 1.817 | 1.820 | 1.840 |

These are median seconds on CPU 4. All four columns use the same runtime.
The variation between identical instruction streams illustrates the noise
in these measurements. The separate public R7RS report compares complete
toolchains at an earlier Gambit revision.

The remaining `compiler` benchmark has 20,728 labels across 1,041 procedures.
The 4,096-label grouping with attachment hints produced 351 hosts. Checking
for a local destination on indirect transfers took 2.256 s versus 2.364 s
for always exiting the host. For the Gerbil compiler itself the opposite
policy helped. Checking for a local destination in every group took 36.903 s
to regenerate the bootstrap in one trial.

The Gerbil compiler build included 4,131 procedures. Grouping reduced the
host count to 2,474 and turned 1,002 of 2,625 local fixed-arity calls into
label jumps. Both variants retained 20,435 cross-module fixed calls and
4,935 fixed primitive calls. A batch that omitted `generate-ssxi:` lost
the fixed entries of earlier providers. We excluded that batch.

The final prototype checks for a local return in one-host modules and in
modules with at most one public entry. Split libraries with multiple public
entries tail-call the destination host directly. Regenerating C for all 52
core modules reproduced the timed hybrid output apart from the new public
entry count. Each selected the same return path as in the timed build.

| Bootstrap generation on CPU 4 (seconds) | Min | Median | Max |
|---|---:|---:|---:|
| Ordinary multiple hosts | 33.840 | 33.916 | 34.332 |
| Hybrid | 34.840 | 34.975 | 34.994 |

Both compilers emit the hints. We stripped them from the control compiler's
own Scheme before compiling it. The three alternating runs per configuration
therefore measure the effect of placement. Hybrid took 3.1% longer at the
median. Compiling and linking the static compiler from Scheme on six physical
cores took 49.241 s and 48.716 s respectively in one trial each. This covers
only the native portion of the build.

The 4,096-label budget limits each group independently. The greedy walk
can leave a caller by itself if earlier groups already claimed its callees.
In the R7RS `compiler` benchmark, 49 groups held 739 procedures, including
290 in the largest group (4,094 labels). Another 302 procedures each had
their own host. The median fell from 2.372 s with the initial grouping to
2.251 s with the final policy on three full-input runs. The placement
experiment and review patches are in
`~/tmp/typed-gerbil/r7rs-harness.9TXZvInO/hints/`.

### Grouping by the local call graph

The second prototype separates direct calls in the GVM code from references
to procedure objects. Constructing closures or installing global definitions
can otherwise create spurious cycles. Two depth-first traversals identify
strongly connected components of the directed call graph. Each component
that fits stays intact. A larger cycle goes through the normal partitioner.

After applying the entry and attachment hints, count direct call sites
between groups in either direction. Try merges in descending order of this
count. It is a static estimate of affinity. An edge in a loop can be much
hotter than several edges in cold code. The backend makes a second pass over
weaker references, skipping the module initializer as a source of edges in
both passes. Distinct public entries can share a host through recursion or
an explicit attachment. Ties follow scan order to keep placement reproducible.

The 52 compiler and runtime modules generated identical C for split budgets
of 2,048 and 4,096. A single procedure can exceed the budget. The compiler
kept 20,435 cross-module fixed calls and 4,935 fixed primitive calls. Relative
to the depth-first placement, another 484 fixed and 8 checked call sites
became local jumps. This saved little time during bootstrap generation.

| Bootstrap generation on CPU 4 (seconds) | Min | Median | Max |
|---|---:|---:|---:|
| Ordinary multiple hosts | 33.871 | 33.924 | 34.034 |
| Call graph | 34.771 | 34.823 | 34.928 |

These are three alternating runs with the same compiler sources. The
median cost of grouping was 2.65%. The two complete batches used different
control runs, so the small difference between grouping algorithms is weak
evidence. The hybrid result on the smaller R7RS modules comes from keeping
the whole program module together. Only the large `compiler` benchmark
exercises the partitioner.

The following comparison keeps the same generated Scheme apart from placement
hints and links each object against the same runtime. C compilation is one
wall-clock sample per object with other native jobs on separate cores. Execution
times are medians of three full-input runs on CPU 4. Transfers count static
direct calls to another host within the module.

| Placement for `compiler` | Hosts | Transfers | C compilation (s) | Execution (s) |
|---|---:|---:|---:|---:|
| Single host | 1 | 0 | 119.4 | 1.808 |
| One host per procedure | 1,041 | 6,462 | 29.6 | 2.137 |
| Depth-first 4,096 | 351 | 4,582 | 36.0 | 2.253 |
| Graph 2,048 | 219 | 3,751 | 35.3 | 2.279 |
| Graph 3,072 | 218 | 3,251 | 45.2 | 2.291 |
| Graph 4,096 | 272 | 3,150 | 50.5 | 2.226 |

All three graph budgets reproduced the same C for the 52 core modules.
The best graph variant removed 31% of the depth-first variant's direct
cross-host sites but ran only 1.2% faster. Ordinary multiple hosts beat
every partition on both metrics. In a split program with one public entry,
the prototype still checks for a local destination on indirect transfers.
Grouped hosts also use the INTRO address to distinguish fixed entries.
The static counts alone cannot tell us the cost of those paths. Keep the
graph variant experimental. Eight synthetic placement cases passed, as
did the closure, arity, tail call and continuation probe in both modes.

### Separating host placement, fixed calls and gxc optimization

The archived R7RS results in `gerbil-benchmarks/r7rs/RESULTS.md`
at Gerbil `48e528526` and Gambit `39d71195` compare complete toolchains.
Gerbil single host beat Gambit 4.9.8 on 30 of 57 programs and upstream
Gambit `0963b4f0` on 18. Gerbil multiple hosts beat Gerbil single host on
11. The graph experiment uses the later Gambit `2a77f2f4`. The two sets
of results answer different questions.

To isolate the fast entries, take the same gxc -O1 output and replace
`JUMPPRMFIXED` with `JUMPPRM` and `JUMPGLOFIXED` with `JUMPGLONOTSAFE`
in the benchmark module's C. This restores the callee's arity check and
ordinary dispatch. The global operator is still known to be a procedure.
Keep local calls and the linked runtime identical. For a second comparison,
generate Scheme using gxc -O0 with the same Gambit optimizations and
fixed-entry support. All three builds use a single C host for the benchmark
module. Each cell gives the median of three full-input runs on CPU 4, in
seconds. The sample includes programs where Gerbil did well and a recursive
arithmetic control. It does not estimate an average speedup for the suite.

| Program | gxc -O0 | gxc -O1, ordinary entries | gxc -O1, fixed entries |
|---|---:|---:|---:|
| gcbench | 19.414 | 0.925 | 0.926 |
| mperm | 3.361 | 3.473 | 3.595 |
| mazefun | 1.368 | 1.393 | 1.287 |
| parsing | 1.235 | 1.286 | 1.250 |
| earley | 2.093 | 2.118 | 2.101 |
| ack | 1.477 | 1.476 | 1.478 |

Only `gcbench` emits explicit `##fast-call` in the program module. Its 18
sites set up record operations. The hot loops in optimized Scheme instead
use `##structure`, `##direct-structure-ref` and `##direct-structure-set!`.
The harness implements `define-record-type` with Gerbil's `defstruct-type`.
The large -O0 to -O1 difference measures this particular expansion and
optimizer together. It cannot establish the cause of the gap between
Gambit versions.

All 57 benchmark modules contain fixed primitive calls chosen by gsc.
The entry change helped `mazefun` by 7.6% and `parsing` by 2.8%, while
`mperm` took 3.5% longer. The gxc optimizer can also remove checks without
improving wall time. In `earley` it emitted 24 unchecked vector reads and
six unchecked writes, with little change in elapsed time. The bootstrap
workload exercises over twenty thousand explicit cross-module call sites.
Its timing is much more informative about that particular optimization.

## IR analysis profiling (after `941a4ea8`)

The preceding 31s versus 79s regeneration timings were not controlled evidence
of an IR regression. This workstation has hybrid cores (Intel Core 7 240H).
Unpinned runs of the same workload and binary were bimodal: roughly 9.6s versus
21.6s. Subsequent measurements used `taskset -c 0`, fresh processes, three trials,
a 2 GiB virtual-memory cap, and external timeouts. Builders were checked before
running the experiments. This does not eliminate every source of system noise.

### Separate expansion, metadata loading, and optimization

Compiling unchanged `src/gerbil/compiler/optimize-ann.ss` with native compilation
disabled initially allocated approximately 7.4 GB per process. That is cumulative
allocation, **not peak resident memory**, and is not attributable to flow graphs.
Pre-expanding the source still left roughly 3.26 GB allocated inside
`compile-module`; most of that was optimizer metadata loading.

The isolated optimizer probe preloads the metadata before timing `optimize!`.
On restored production code its three runs were 1.796s, 1.796s, and 1.815s, each
allocating approximately 496.6 MB. A phase probe mirrored `optimize-source` in its
existing pass order, under the same driver context, and observed:

| Phase | Seconds | Allocated MB (decimal) |
| --- | ---: | ---: |
| Mutator collection | 0.004 | 6.8 |
| Top-level type collection | 0.004 | 4.8 |
| Method specializers | <0.001 | <0.1 |
| Lambda lifting | 0.013 | 25.1 |
| Type collection | 0.071 | 58.6 |
| Mutable type collection | 0.070 | 58.3 |
| Refinement, three rounds including snapshots/comparisons | 0.092 | 71.7 |
| Return checking | 0.008 | 8.5 |
| Declaration collection | <0.001 | <0.1 |
| Annotation optimization | 1.518 | 243.7 |
| Call optimization | 0.032 | 19.1 |

Annotation optimization accounted for about 84% of optimizer wall time in this
sample. Investigate that phase before attributing the cost to IR construction.
This is one compiler workload, not a distribution-wide benchmark or a controlled
comparison against the pre-IR AST compiler.

### Rejected cache prototype

A prototype separated verified structural plans from evaluation, skipped block
fact tables for summary-only consumers, and cached plans by syntax identity within
one `optimize!` invocation. It bounded retained block weight at 8192, never cached
path facts or callee summaries, and kept public graph analysis freshly verified.
The prototype passed stage1 and eight focused cases, including cache eviction,
identity, scope, differential results, and changing mutator/callee information.

With metadata excluded and CPU affinity fixed, enabling its cache changed
allocation from approximately 503.1 MB to 502.3 MB: under 0.2%. Median times were
1.795s without caching and 1.805s with caching. Neither showed a useful speedup
over restored production code. Do not retain extra machinery on the strength of
this result: **the entire compiler prototype was removed**. No production cache,
summary-only engine, new parameters, or new bootstrap changes were promoted.

Two regression cases were retained: normal flow must re-read current facts,
mutators, and callee summaries (including annotation-free calls changing from
unknown to abortive to continuable); public analysis must reverify a graph after
caller mutation. After restoring/rebuilding the original compiler, all 85 cases
in the eight-module regression set passed. The rebuild restored prototype binaries;
it was not required by the test-only changes. No new clean-bootstrap claim is
made; compiler and bootstrap sources are unchanged from the accepted baseline.

### Reproduction and artifacts

From the checkout root, save this probe under `/tmp/typed-gerbil/` and run fresh
processes with `taskset -c 0 ./run.sh gxi <probe.ss>` (with the memory cap and timeout
above). Source expansion and metadata loading are outside the final timed region.

```scheme
(import :gerbil/expander :gerbil/compiler/base
        :gerbil/compiler/optimize :gerbil/compiler/optimize-base)

(parameterize ((current-compilation-target 'C)
               (current-expander-compiling? #t))
  (let (ctx (import-module "src/gerbil/compiler/optimize-ann.ss"))
    (optimizer-info-init!)
    (parameterize ((current-expander-context ctx)
                   (current-expander-phi 0)
                   (current-expander-marks [])
                   (current-compile-optimize #t)
                   (current-compile-context '((profile optimize-ann)))
                   (current-compile-identifiers (make-bound-identifier-table))
                   (current-compile-symbol-table (make-symbol-table))
                   (current-compile-runtime-sections (make-hash-table-eq))
                   (current-compile-runtime-names (make-hash-table)))
      (optimizer-load-builtin-ssxi ctx)
      (optimizer-load-ssxi-deps ctx)
      (time (optimize! ctx)))))
```

Scratch artifacts are in `/tmp/typed-gerbil/flow-profile/`:

- `baseline-*`, `ann-before-*`: cold pre-prototype measurements.
- `ann-after-*`, `ann-warm-*`, `ann-pinned-*`: prototype comparisons.
- `isolated-*`: prototype optimizer-only comparisons, cache limits 0 and 8192.
- `original-*`: restored production optimizer-only measurements.
- `optimizer-profile.ss`, `phase-profile.ss`, `phases.log`: probes and phase data.
- `cache-prototype.patch`, `cache-tests.*`: rejected experiment and focused results.
- `restored-stage1.*`, `restored-tests.*`: restoration and 85-case acceptance logs.

Gambit/native direct calls bypass simple global procedure rebinding. A tracing
wrapper that receives no calls is not evidence that a compiler helper is unused.
The phase probe avoids that problem by invoking the existing passes explicitly.

## Annotation block lookup (after `3615037d`)

A separately compiled, instrumented copy of `optimize-ann` identified repeated
block lookup and block inlining inside `optimize-match-block` as major costs.
The probe saw 18,059 lookups across 53 block-optimization invocations. Instrumented
inclusive timings are not production timings, and recursive inclusive totals must
not be summed. The instrumentation remained under `/tmp/typed-gerbil/flow-profile/`.

A comparison probe ran four lookup variants on the same queries and checked that
all returned the identical block (or `#f`). Aggregate lookup times were:

| Variant | Seconds |
| --- | ---: |
| `find` with `free-identifier=?` | 0.621 |
| `find` with `runtime-identifier=?` | 1.097 |
| `assoc` with `runtime-identifier=?` | 1.018 |
| `assoc` with an `identifier-symbol` comparator | 1.112 |

`assoc` removed a closure, but repeated runtime-name resolution inside its
comparator was still costly. In production, the direct `assoc` replacement passed
all 85 existing regression cases yet increased the pinned optimizer median from
1.796s to 2.255s. It was superseded rather than promoted.

The replacement normalizes candidate block names with `identifier-symbol` **once
per `optimize-match-block` invocation**, then uses `agetq` for symbol comparison.
The ordered alist preserves first-match behavior, including aliases/duplicates.
There is no cross-invocation cache and no cached inferred type or path information.
Empty candidate sets avoid normalizing the query unnecessarily.

Three pinned optimizer measurements were 1.288s, 1.274s, and 1.296s: a median of
1.288s, roughly 28% below the original. Cumulative optimizer allocation remained
essentially flat (496.2 MB versus 496.6 MB). These are measurements of the compiler
optimizing its own `optimize-ann.ss`, including the small source change—not a
fixed-input application benchmark or a distribution-wide speedup claim.

Four new cases check distinct lexical bindings with the same spelling, runtime
aliases and duplicate ordering, missing targets and separate candidate lists,
and preservation of the nonlinear-block no-inline rule. All four passed after
stage1. The sequential rebootstrap → boot-clean → stage0 → stage1 → stdlib → tools
gate then passed, followed by all **89** cases in the nine-module regression set.
Competing builders were checked before every build stage; none were observed at
those checks.
The high-severity source scan found no issues (the earlier project-wide scan timed
out). Full-distribution tests and the libgerbil build were not run.

Post-bootstrap pinned optimizer timings were 1.299s, 1.289s, and 1.279s, confirming
the approximately 28% reduction on this workload. Cumulative allocation remained
496.2 MB. Source/tests/notes and the 69 regenerated bootstrap files are promoted
separately; no module inventory changes were needed.

Additional artifacts in `/tmp/typed-gerbil/flow-profile/`:

- `profile-ann.ss`, `annotation-profile.ss`: scratch instrumentation (not shipped).
- `annotation-details.log`, `annotation-inner.log`: hotspot breakdowns.
- `annotation-comparison.log`: comparison timings and identity assertions.
- `assoc-*.log`, `assoc-tests.*`: rejected direct-comparison measurements/tests.
- `index-[123].log`, `index-lookup-tests.log`: accepted-candidate measurements/tests.
- `index-bootstrap-*`: clean-bootstrap gate logs and status files.
- `index-post-bootstrap-[123].log`: repeat measurements on the clean rebuild.

## Raw block substitution reuse (after `7776f39f`)

Reprofiling with normalized block lookup found 17,240 `inline-block` calls, of
which 14,340 had parameters. Only 444 substitutions were identity substitutions.
Of the parameterized calls, 12,918 repeated the last argument identifiers used
for that same block within the same `optimize-match-block` invocation. Retaining
more than one argument combination per block would not have improved this sample's
hit count. The instrumented probe still performed every substitution; it counted
opportunities without changing optimization behavior.

The candidate retains **one raw substitution result per candidate block**, with
an `eq?` block key and element-wise `eq?` argument matching at the block's fixed
arity. Changed arguments replace the previous entry. Empty parameter lists keep
the existing direct-body fast path. The cache is local to one optimization
invocation, where candidate bodies and the binding context remain fixed.

Crucially, `optimize-e` / `optimize-f` still run on every use. Their results depend
on branch assertions and bindings and are not cached. Reuse neither memoizes
runtime values nor freezes procedure summaries or type/path facts. Exact argument
object matching also avoids conflating different hygiene or source contexts.
Retention is bounded by one substituted body per used candidate block, not by an
absolute byte limit. No cache survives the optimization invocation.

Pinned optimizer-only measurements, three fresh processes per candidate workload:

| Workload | Baseline median | Post-bootstrap median | Allocated before → after |
| --- | ---: | ---: | ---: |
| `optimize-ann.ss` | 1.289 s | 0.831 s | 496.2 → 431.0 MB |
| `src/tools/gxpkg.ss` | 0.092 s | 0.091 s | 89.64 → 89.64 MB |

The compiler workload improved approximately 36% in time and 13% in allocation;
the tool workload was essentially unchanged. The self-compilation input includes
the small compiler source change. These are not distribution-wide gains.

A supplementary whole-process RSS probe (including expansion and metadata, **not
isolated optimizer peak memory**) observed 1,049,920 KiB before versus
1,044,760–1,044,924 KiB after on `optimize-ann`; `gxpkg` was 527,720 KiB before and
530,832–531,048 KiB after. Those roughly unchanged observations are not a general
peak-memory guarantee. Post-bootstrap whole-probe RSS was similarly close to the
baseline: 1,049,996–1,050,088 KiB on `optimize-ann`, 527,408–527,800 KiB on `gxpkg`.
The probes retained the 2 GiB virtual-memory cap and timeout.

Six new cases cover opposite branch facts on the same raw substitution, argument
replacement, distinct lexical scopes with the same spelling, distinct blocks,
assignment targets/RHSs, and fresh results after caller mutation between separate
invocations. All ten focused annotation cases passed after stage1. The sequential
rebootstrap / boot-clean / stage0 / stage1 / stdlib / tools gate passed, followed
by all **95** cases across ten modules. Competing builders were checked before
every build; no competing builder was observed at those checks. Source and test
files passed balance/syntax checks, with checkout-local target-`C` expansion for
the compiler module. High-severity source scans found no issues.

Post-bootstrap optimizer runs were 0.831s, 0.832s, and 0.825s on `optimize-ann`;
0.090s, 0.091s, and 0.092s on `gxpkg`. Source/tests/notes and the 69 generated
bootstrap files are promoted separately. No module inventories changed.
Full-distribution tests and the libgerbil build were not run.

Artifacts under `/tmp/typed-gerbil/flow-profile/`:

- `inline-profile.log`, `inline-last-profile.log`: opportunity counts and timings.
- `inline-gxpkg-before-[123].log`: second-workload baseline.
- `inline-*-before-rss.log`, `inline-*-after-[123].log`: timed/RSS probes.
- `inline-*-post-[123].log`: repeated timed/RSS probes after the clean bootstrap.
- `run-profile.py`: fresh-process driver with CPU affinity, cap, timeout, and RSS.
- `inline-stage1.*`, `inline-tests.log`, `inline-bootstrap-*`: validation evidence.

The scratch optimizer probe now accepts `FLOW_PROFILE_SOURCE` to select another
source module, defaulting to `src/gerbil/compiler/optimize-ann.ss`.

## Whole-Bundle IR View: Default-Path Regression Probe

After the clean bootstrap for the opt-in value-routing view, repeated the same
fresh-process, CPU-0-pinned, 2 GiB-capped probes. Neither workload source changed.
The value view is not invoked by the default optimizer.

| Workload | Previous median | New median | New optimizer allocation |
| --- | ---: | ---: | ---: |
| `optimize-ann.ss` | 0.831 s | 0.828 s | 431.18 MB |
| `gxpkg.ss` | 0.091 s | 0.091 s | 89.64 MB |

Individual optimizer times were 0.835868, 0.827171, 0.828089 seconds and 0.090492,
0.091442, 0.092104 seconds respectively. Compiler-workload allocation increased
by about 0.16 MB (0.04%); timings were comparable to the preceding probes.
Whole-probe RSS was 1,047,592–1,047,788 KiB and 528,088–528,300 KiB respectively.
This is a limited regression check, not a measurement of the experimental view's
cost or a distribution-wide performance claim.

Artifacts: `/tmp/typed-gerbil/flow-profile/flow-values-{ann,gxpkg}-[123].log`.
The clean gate and all 106 cases passed; see
[implementation notes](implementation-notes.md) for the validation scope.
