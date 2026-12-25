# What the HTTP heap experiments tell us about generational GC

The amount of data an application keeps is a poor proxy for how fast it
allocates. A worker can keep a small routing table and allocate a great
deal of short-lived data on behalf of clients.

## What we measured

The first experiment changed how `gxhttpd` loads a compiled handler.
Loading the tool and handler by runtime name reduced the live set from
about 152 MiB to 37 MiB. On 90,000 file requests at the default live
percentage, collections rose from 20 to 80. The longest collection fell
from 53 to 14 ms, but total GC time barely moved, from 644 to 619 ms.
This first series predates the foreign-call fix in Gambit #15.

We repeated the direct-loader experiment on Gerbil `bcb9d38fe` with
Mighty Gerbils Gambit `0d3bc1d6`. The table combines separate single-worker
GC traces and four-worker throughput runs on Linux x86-64.

| Runtime option | Live MiB | Heap MiB | Collections | Total GC ms | Longest ms | File requests/s, four workers | Peak MiB per worker |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Default | 37 | 87 | 80 | 545 | 12 | 53,892 | 164 |
| `-:m64M` | 37 | 87 | 80 | 560 | 17 | 56,118 | 165 |
| `-:m128M` | 37 | 149 | 35 | 250 | 12 | 72,072 | 230 |
| `-:l25` | 37 | 171 | 29 | 220 | 16 | 78,261 | 245 |
| `-:l15` | 37 | 284 | 15 | 120 | 13 | 86,228 | 354 |

Gambit's default `adjust_heap` in `lib/mem.c` uses the live size divided
by the configured live fraction, subject to a minimum. The initial
minimum on this workstation was 12 MiB. The collector resizes the heap
but does not feed allocation rate, pause times or collector CPU cost back
into that decision. Reducing the live set reduces the space available
between collections as well as the work of each collection.

These are measurements of the existing collector. They do not measure
young-object survival or establish how much of the four-worker scaling
loss comes from GC. The two traces show why we should measure both
frequency and duration. Counting only the longest pause would miss most
of the improvement at 128 MiB.

## What to try

Size the nursery independently of the old generation. Count allocated,
surviving and promoted bytes, elapsed time between collections, collector
CPU time and pause durations. Track old-generation occupancy, remembered
set scanning and major collection costs separately. Compare allocation
rates per worker, since connections can be unevenly distributed.

Test a controller that grows the nursery when minor collections consume
too much time and few objects survive. Limit growth by the pause target
and process memory budget. Check for excessive promotion and major
collections before attributing a win to a cheaper minor collection.
Smooth observations over several collections and avoid resizing in
response to a single burst. Include the cost of returning memory to the
system when a worker becomes idle.

Use the `gerbil-benchmarks/gerbil/http` workloads as a regression test.
Compare the default and hand-tuned baselines at similar memory budgets.
Hold request rate fixed while varying retained data, then hold retained
data fixed while varying request rate. Include sustained traffic, bursts
followed by idle periods, one and four workers, and a handler that keeps
objects across requests. Measure throughput, high-percentile latency,
idle and peak RSS, and startup. Keep GC tracing out of the timed runs.
