# A second C backend for Gambit

**v0.19 status.** Gerbil enables split C entries on supported x86-64 Linux
builds. We left the additional placement hints out. The
[release measurements](#split-c-entries-in-v019) explain both decisions.
The broader experiment with a second C backend remains open.

Can we express the calling convention we want in C
and still get good code for both a tight local loop and a chain of calls
across modules?

Start at GVM. Keep the Scheme front end, Gerbil's type and arity proofs,
the Gambit object representation, and the Scheme stack. Let the C compiler
select instructions, schedule them and allocate registers. Change how we
present control flow to it. In particular, give a procedure a C entry that
starts executing its body, even when the procedure is a nested lambda.

## What we already have

On x86-64 with GCC 16.2.1, the v0.19 build at Gambit `a0799757` already
uses `musttail` and `preserve_none`. The preprocessed host for `takl` takes
six arguments, in order, `ps`, `pc`, `fp`, `r0`, `r1`, `hp`. In this
configuration `___call` enters a host directly. The central C trampoline
is compiled out. We still pay for deciding *where in the host* to go.

- A shared host can use a C `goto` for a known local destination. A large
  module can give GCC a very large function with many possible entries.
- A known fixed call to a separate host can jump directly to the host,
  passing the INTRO record as the PC. The destination recognizes that PC
  and branches past the arity check. Other entries include nested procedures
  and return points.
- A dynamic call supplies the procedure in `SELF`, sets the argument count
  and finds the entry through the procedure. The C host and the label within
  that host are separate destinations.

The [earlier direct-entry experiments](typed-gerbil/performance-notes.md#single-host-native-entries-for-cross-module-calls)
give us a reason to try this. In one single-host bootstrap comparison,
special entry points cut median wall time by 8.2%. That experiment depended
on the exact prologues GCC emitted. A real C function per entry lets GCC
generate its own prologue and unwind information. The hybrid build is the
baseline to beat today.

## Choose entries at the GVM level

Keep basic blocks that only branch to each other in one C function. A local
loop stays a loop, including its poll. Split at points that can be entered
from elsewhere, starting with procedure entries and return continuations.
If several entries share a large tail, factor it once and measure the
cost of the extra jump. Emitting a C function per basic block would give
up many of the local optimizations we want to keep.

Give all tail-callable entries the same C prototype. A first experiment
can replace `pc` in the six-word budget with `self`. The C destination
identifies the code. A continuation still carries its Scheme return
descriptor, and a closure still carries its environment. Keep the rest of
the GVM arguments in their existing homes initially. Measure a wider
prototype separately.

| What the caller knows | Transfer |
|---|---|
| Local loop header | Assign loop variables in parallel and branch locally |
| Exact code and matching fixed arity | Tail-call the fixed C entry directly |
| Exact nested lambda and matching fixed arity | Tail-call its fixed entry with the actual closure in `self` |
| Procedure value only | Set the argument count and tail-call its checked entry indirectly |
| Unknown Scheme value | Preserve the procedure test and the ordinary error path |
| Return to a saved continuation | Tail-call the resume entry from its return descriptor |

Here *fixed* only means the arity dispatch has been discharged. Gerbil's
argument contracts are a separate question. A proof of arity alone cannot
select a private implementation that omits type or range checks. Keep
optional, keyword, rest and multi-arity dispatch at the ordinary entry
until we can prove the exact arm and argument layout.

## Nested lambdas

```scheme
(define (make-adder n)
  (lambda (x) (+ n x)))

(define add-one (make-adder 1))
(define add-ten (make-adder 10))
```

The two closures can share one C function. A caller that can trace the
closure to this lambda knows which code to enter even if it cannot tell
which value of `n` was captured. Pass the selected closure to the function.
Keep the checked entry for calls through arbitrary Scheme code. Taking the
address of the fixed entry must leave the identity of the closure intact.

Start with a known closure construction and a use in the same GVM
procedure. Propagate the code identity through copies and joins where all
incoming values share it. A join of two different lambdas with the same
arity loses the direct target. A later experiment could give every eligible
procedure a fixed-entry pointer for indirect calls. Measure the extra
load and descriptor space before changing the representation.

The same constraint applies to globals. An import can have a known arity
and still be replaceable. The [static linking experiment](typed-gerbil/performance-notes.md#deferred-experiment-with-static-direct-calls)
found a second load of `gerbil/runtime/thread` that replaced `with-lock`.
Never combine the old code address with a newly loaded procedure.

## First code generation probe

This small translation unit isolates the transfer instructions. It uses
unsigned machine words and a mock closure and continuation. There is no
Scheme arithmetic, allocation or GC in this test.

```c
#include <stdint.h>
typedef uintptr_t W;
struct K;
struct Closure;
typedef struct { W nargs; } State;
#define ABI __attribute__((preserve_none))
#define ARGS State *ps, W *fp, W *hp, struct K *k, struct Closure *self, W x
#define TAIL __attribute__((musttail)) return
typedef void ABI Entry(ARGS);
struct K {Entry *resume;};
struct Closure {Entry *checked; W captured;};
static ABI __attribute__((noinline)) void nested(ARGS) {
    W result = self->captured + x;
    TAIL k->resume(ps, fp, hp, k, 0, result);
}
ABI void known(ARGS) {
    TAIL nested(ps, fp, hp, k, self, x);
}
ABI void unknown(ARGS) {
    ps->nargs = 1;
    TAIL self->checked(ps, fp, hp, k, self, x);
}
```

Compile with `gcc -O1 -fPIC -Werror -S -masm=intel calls.c`. On this
workstation `known` became a single `jmp nested`. The captured word was
read directly from the incoming closure register. Returning through
`k->resume` needed one pointer load and an indirect jump. The unknown
call stored the argument count, loaded the entry and jumped to it. None
of these three functions needed a C stack frame. This tells us the shape
is feasible. It says nothing yet about the cost of real Scheme calls.

## Runtime boundaries

1. Keep Scheme frames, return descriptors, live maps and source locations.
   A non-tail Scheme call saves its continuation on the Scheme stack and
   then transfers control with a C tail call. No suspended Scheme frame
   may depend on the lifetime of a C local.
2. Before a poll, allocation slow path or foreign call that can reenter
   Scheme, publish all live roots and the correct resume point. Reload
   moved values on return. Exercise multiple values, exceptions, captured
   continuations, thread switches and callbacks from C early.
3. Keep the platform C ABI at foreign boundaries. Use adapters for transfers
   between old hosts and new entries, including a return to the other
   backend. Preserve procedure names, debugging and stack inspection.
4. Require a working [guaranteed tail call](https://gcc.gnu.org/onlinedocs/gcc/Common-Attributes.html#index-musttail)
   for this experiment. Keep the existing backend available for other
   compilers. Test long mutual recursion with a small C stack.

Try explicit parameters first. Then compare a wider register convention,
and only then experiment with [global register variables](https://gcc.gnu.org/onlinedocs/gcc/Global-Register-Variables.html)
for the processor state, frame or heap pointer. Account for the registers
lost to ordinary code and the cost of saving and restoring them on entry
from foreign code. A change to the register convention must apply to
both ends of every transfer.

## Implementation and measurements

Start with the GVM blocks consumed by `targ-scan-scheme-procedure` in
`gsc/_t-c-2.scm`. Look at `targ-gen-close`, `targ-gen-label-entry`,
`targ-gen-label-return*` and `targ-gen-jump` together. They describe the
relationship between a closure, an entry, and the point to resume. Compare
the generated C after preprocessing against `include/gambit.h.in` and
the C-to-Scheme boundary in `lib/setup.c`.

1. Emit a small self-contained group of fixed procedures with local loops,
   one capturing lambda and a non-tail call. Inspect machine code for direct
   jumps, spills and duplicate dispatch. Compare with the same GVM input
   through the existing emitter.
2. Add checked entries and interoperation with the runtime. Run the same
   inputs through both backends and compare values and exceptions. Force
   frequent collections and interrupts before attempting the bootstrap.
3. Measure bootstrap generation, stage1 build time, peak GCC memory and
   text size. Run `gxhttpd` with one and four workers. Use `takl` for
   local loops, `cpstak` for closures and continuations, and the broader
   idiomatic suite to catch regressions.
4. Use three consecutive samples per build, cool between blocks, reverse
   the order for the next pair and verify CPU affinity. Track instructions,
   cycles and branch misses alongside wall time. Vary layout independently
   before attributing a speedup to a new calling convention.

### Why vary layout?

On the Core 7 240H, moving the same `takl` code at link time changed the
cost of the benchmark by more than the gains in some of our calling
convention experiments. The table shows medians of three runs on CPU 4.
The offset is the start of the 38-byte list traversal loop modulo 64.
The rest of the module moved with it.

| Shift | Loop offset | Seconds | Billion cycles | Million L1I tag stall cycles |
|---:|---:|---:|---:|---:|
| 0 | 48 | 1.631 | 6.175 | 0.628 |
| 8 | 56 | 1.766 | 6.685 | 0.739 |
| 16 | 0 | 1.366 | 5.174 | 0.640 |
| 24 | 8 | 1.407 | 5.322 | 0.804 |

The two fastest layouts put the whole loop in one line. The measured
[instruction cache tag stalls](https://perfmon-events.intel.com/platforms/alderlake/core-events/p-core/)
are much too small to account for the difference. In all four layouts
the decoded stream buffer supplied over 99% of the micro-ops counted by
`IDQ.DSB_UOPS` and `IDQ.MITE_UOPS` together. The experiment leaves open
what limited delivery or execution. Four chosen offsets also tell us
little about the frequency of good layouts across builds.

One lesson for the emitter is that a backward jump can lead to a shared
exit. In `browse`, both `get` and `put` have backward jumps to a tail call.
An experiment inserting alignment directives before such labels changed
the instructions GCC emitted, including extra branches in `cpstak`.
Check for an actual cycle first. Short local cycles and loops that go
through a saved continuation are separate cases. Verify the final addresses
and count retired instructions as well as measuring elapsed time.

We tested three ways to narrow the 563 candidate sites in the 57 R7RS,
19 idiomatic Gerbil and three unboxed benchmark programs. All three
started with the same polled backward jumps to simple labels.

| Selection rule | Sites | What it missed |
|---|---:|---|
| Find a cycle using only direct branches | 183 | The list loop in `destruc` calls two procedures |
| Also follow a call at its saved return point | 292 | A true cycle may still have several competing fall-through paths |
| Also require a single polled back edge | 249 | Some useful candidates in `pnpoly` and `wc` disappear |

The second rule rejects a tail call at a shared exit because there is no
local continuation. Bound the search per candidate and omit the hint on
exhaustion. The prototype allowed 24 visited blocks. In the last variant
`ack`, `fibc` and idiomatic `cpstak` produced stock C again, while
idiomatic `takl` and `destruc` retained the same C as the second variant.
Those two ran in 1.361 and 0.900 seconds respectively, compared with
1.650 and 1.090 seconds for the controls.

The broad rule exposed the cost of using inline assembly to request
alignment. In `ack`, GCC turned a fall-through into an extra jump, adding
about 715 million retired branches. A future backend should let us vary
placement independently of block scheduling. Shifting the label table by
32 bytes with code addresses held fixed changed `takl` and `deriv` by
less than 0.2% on this machine.

### Single-back-edge rule under load

We tested 16-byte alignment on Gerbil b9a3722ed with Gambit a0799757
and GCC 16.2.1. We compiled the same generated C with the alignment
macro enabled or empty, keeping the linked runtime fixed. For 26 of
the 79 programs the executable text was identical, so both columns
share the same block of three samples. For the other 53, each build
got its own block on CPU 4. We cooled the processor between blocks
and reversed build order on successive comparisons.

The geometric mean of the per-program median times fell by 0.40%.
Seven programs sped up by more than 3% and seven slowed down by more
than 3%. We repeated 34 programs in reverse order, including all
the large changes. Some of the differences survived both orders.

| Program | Initial time change | Repeat time change | Repeat cycle change |
|---|---:|---:|---:|
| Idiomatic `destruc` | −17.0% | −18.2% | −18.0% |
| Idiomatic `takl` | −14.7% | −14.5% | −14.5% |
| R7RS `mazefun` | +6.6% | +6.2% | +6.4% |
| R7RS `mperm` | +5.6% | +4.3% | +3.9% |

CPU affinity still lets other threads use that CPU. During one warm
R7RS `graphs` run, the process spent 462 ms waiting on the run queue.
KWin, the desktop compositor, used 458 ms on the same logical CPU.
In contrast, a cold launch of `diviter` incurred 242 major page faults
and 264 voluntary context switches. The next two launches had no major
faults. Track run-queue delay, page faults and sibling activity separately.
In the repeated `mazefun` and `mperm` comparisons, median run-queue
delay was below 0.04% of elapsed time on both builds.

For bootstrap generation, the control reproduced the installed driver's
machine code byte for byte. The candidate added 2,176 bytes to the
8,744,768-byte text section. Median time over three runs rose from
33.868 to 34.259 seconds (+1.15%). User-mode cycles in gxc rose 1.39%.
All six runs completed with warnings treated as errors. Output hashes
varied even across stock runs, including the order of serialized scope
marks and method tables.

We also tested the two drivers with the HTTP server. We recompiled 41
dynamic modules, checked each control against the installed machine code
and saw changes in 20. Both build orders were measured for each response
size. The 84 samples covered 2,361,600 validated requests.

| Response | One worker, requests/s | Four workers, requests/s |
|---|---:|---:|
| 1 KiB | −1.06% | −0.86% |
| 64 KiB | −2.03% | +2.37% |
| 1 MiB | +0.14% | −4.40% |

Both orders agreed on the small and medium single-worker slowdowns.
Four-worker results changed sign between groups for every size.
Keep the current default. For release decisions, give bootstrap generation
and HTTP throughput priority. Use R7RS and the idiomatic programs to
isolate effects that are hard to see in the larger workloads.

### Holding instruction selection fixed

We saved GCC's assembly for idiomatic `takl`. Assembling and linking it
unchanged reproduced the original `.text` byte for byte. We then varied
the padding before the loop at `.L302` and repeated in reverse order.
The same ten instructions occupied 38 bytes in all five executables.
Only the displacements of the two branches out of the loop changed.

| Padding | Linked entry | Offset mod 64 | First block (s) | Reverse block (s) |
|---|---|---:|---:|---:|
| Stock | `0x282e70` | 48 | 1.621 | 1.618 |
| 16 bytes of NOPs | `0x282e80` | 0 | 1.403 | 1.391 |
| `.p2align 4` | `0x282e80` | 0 | 1.371 | 1.373 |
| `.p2align 5` | `0x282ea0` | 32 | 1.540 | 1.563 |
| `.p2align 6` | `0x282ec0` | 0 | 1.411 | 1.413 |

Placement alone can account for a large change. Even the two builds
with the same loop address differed in time. Padding can move surrounding
code, and assembler alignment directives can affect section alignment.
The loop address alone is a poor predictor of the result. Keep this as
a diagnostic experiment and leave assembly rewriting out of the build.

## Split C entries in v0.19

We could test part of this design in the existing emitter. In a multiple-host
module, a single C function can still serve several Scheme entry points.
Giving each externally reachable label a small C function lets it pass a
constant selector to the inlined body. GCC can then eliminate the dispatch
and discard unreachable blocks. Local jumps stay local. An indirect closure
call enters the code for the lambda with the usual environment, and a
continuation keeps its frame and GC information. Ordinary calls still
check arity. The rules for issuing `##fast-call` are unchanged.

The cost is duplication when several entries reach the same loop. In
`cpstak`, splitting without a limit grew the object's text from 18,434
to 123,233 bytes. A limit of 12 brought it down to 23,119 bytes. The
[prototype and measurements][entries] preserve that early configuration.

With the sibling hardware thread offline, the prototype cut median
bootstrap generation time from 35.515 to 33.646 seconds across three
consecutive runs per build. Branches fell 12.2% and branch misses fell
15.1%. Regex throughput rose 11.9% and Markdown parsing rose 4.3%.
The one-worker HTTP sample ranges overlapped on all eight comparisons.
These measurements compare implementations within that experiment.
The later placement experiments used a newer compiler and library.

[Gambit #17](https://git.cons.io/mighty-gerbils/gambit/pulls/17) and
[Gerbil #1708](https://git.cons.io/mighty-gerbils/gerbil/pulls/1708)
introduced the release configuration. Gerbil counts externally reachable
labels per outer GVM procedure, including nested lambdas, continuations
and poll returns. Local branch targets do not count. Above the limit,
entries share a body and dispatch on the label index. The default limit
is 32 on builders with at most 8 GiB available and 192 above that,
accounting for cgroup memory limits. The lower limit bounds code growth
during parallel C compilation. Use `--enable-c-entries=N` to override it
or `--disable-c-entries` to compare against ordinary dispatch.
Single-host modules retain their existing layout.

## Separating loop placement from link layout

We repeated the experiment on Gerbil `529c27c23` and Gambit `e46b88bb`
with the limit set to 192. We used GCC 16.2.1 on an Intel Core 7 240H,
pinned the process to CPU 4 and kept CPU 5 online. Each block comprised
three consecutive runs after a cooldown. We flagged blocks where any run
had a wall versus CPU time gap over 1% or sibling activity over 2%.

Moving the 38-byte loop in idiomatic `takl` by one byte moved its back
edge across a 64-byte boundary. Time rose from 1.3644 to 1.6875 seconds
with essentially the same 25.75 billion retired instructions. A second
list traversal unrolled to 102 bytes varied by less than 0.1%. The
[loop experiments][loops] describe the padding controls and selection rules.

A bounded `.p2align 6,,31` directive before short polled loops improved
`takl` by 17.8%. The other 15 affected programs lost 0.6% in geometric
mean speed. We narrowed the rule to loops with two distinct conditional
exits and two different register updates. In the stage1 compiler this
matched 12 sites across six modules. Of 98 short native back edges in
those procedures, 76 now fit in one line, up from 43. Text grew by 896
bytes. Median bootstrap generation time barely moved, from 28.6289 to
28.6405 seconds.

The directive also raised the alignment of the entire object's text
section. In a separate run, `takl` took 1.6215 seconds with the stock
layout, 1.3741 with the hint and 1.3356 with section alignment alone.
The frontend-bound fraction of pipeline slots changed substantially.
The counters did not isolate L1 instruction cache misses as the cause.

In three native applications, the only affected module was the format
string parser. We kept its original instructions, aligned its text
section and linked 127 bytes of padding after it. This reproduced the
addresses of every checked Gerbil host and entry outside the parser,
over 40,000 per program. The first three columns show throughput changes
relative to stock.

| Workload | Section alignment only | Matched layout, original loop | Loop hint | Hint vs matched layout |
|---|---:|---:|---:|---:|
| JSON reader | +1.43% | +2.24% | +2.43% | +0.19% |
| Regex | +2.17% | +2.47% | +2.76% | +0.28% |
| Actor ring | +0.62% | +2.75% | +3.05% | +0.29% |

Moving the surrounding code accounted for almost the entire gain.
Three runs cannot establish an effect as small as the residual.
Keep the existing placement policy for v0.19. Future experiments should
include a matched-layout control alongside the stock executable.

### Reproducing the compiler comparison

Use the normal stage1 build. A standalone compilation into an empty
output directory lacked dependency `.ssxi` files and emitted only 115
fixed calls across three modules. Supplying metadata restored 1,907.
Both stage1 compilers emitted 2,064. We excluded the standalone timings.

After [Gerbil #1716](https://git.cons.io/mighty-gerbils/gerbil/pulls/1716),
three bootstrap generations matched the same 496-file manifest.
The [full results][results] include the individual timings, scheduling
checks, hardware counters and the controls for link layout.

[entries]: https://git.cons.io/mighty-gerbils/gambit/src/commit/303eb950e3f763601e24001129da2fe9da1385a1/gambit-patches/c-entries.md
[loops]: https://git.cons.io/mighty-gerbils/gambit/src/commit/303eb950e3f763601e24001129da2fe9da1385a1/gambit-patches/loop-placement.md
[results]: https://git.cons.io/mighty-gerbils/gambit/src/commit/303eb950e3f763601e24001129da2fe9da1385a1/gambit-patches/placement-results.md

## Open question

The decision to write a native backend can wait until we know which costs
survive this experiment. If C gets the transfers right, the next question
is whether register allocation and code placement still leave enough on
the table to justify owning those parts of the compiler.
