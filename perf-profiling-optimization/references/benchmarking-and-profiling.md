# Benchmarking and Profiling Reference

## Tool selection

| Layer | Tools and techniques |
|---|---|
| CPU and hotspots | perf, py-spy, cProfile, Node/V8 profiler, async-profiler, flamegraphs |
| Memory and leaks | Heap dumps, allocation profilers, tracemalloc, Android Memory Profiler, Valgrind, sanitizers |
| PostgreSQL | EXPLAIN (ANALYZE, BUFFERS), slow-query logs, buffer/read ratios |
| Web frontend | Chrome DevTools Performance, Lighthouse, bundle analyzer, React Profiler |
| Distributed paths | OpenTelemetry spans, critical-path waterfall, queue-lag metrics |

## Measurement protocol

1. Fix the input dataset, hardware/runtime, build mode, concurrency, and command or endpoint.
2. Record warm-up policy and run enough repetitions to expose variation; report median and p95 where meaningful.
3. Record CPU, peak RSS/heap, throughput, latency, and relevant resource constraints.
4. Use the profiler to explain the bottleneck; a timing difference alone does not establish its cause.
5. Repeat the exact workload after one controlled change and run correctness/regression checks.

## Common traps

- Measuring debug builds, cold JIT/cache state, or tiny fixtures that hide scaling problems.
- Reporting a single average without variance or tail latency.
- Optimizing a small helper while an unindexed query, network call, or queue wait dominates the critical path.
- Comparing different datasets, concurrency, hardware, or build settings.
- Claiming improvement when the difference is within measurement noise.