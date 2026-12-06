---
name: perf-profiling-optimization
description: Diagnose and optimize CPU, memory, I/O, query, or startup bottlenecks using reproducible baselines, profiler evidence, and before-and-after measurements.
---

# Performance Profiling and Optimization

Never optimize from intuition or claim speedups without reproducible measurements.

- **Activate when:** investigating slow endpoints, high CPU or memory, slow queries, UI jank, startup delays, or low throughput.
- **Boundary / Pair with:** This skill owns profiling and benchmarking; pair with the domain skill for implementation and db-postgres-migrations for schema/index changes.

## Optimization protocol

1. Define the workload, dataset, runtime/build, hardware, concurrency, and target metric (for example p95 latency, throughput, peak memory, or frame time).
2. Capture a reproducible baseline with warm-up and multiple representative runs.
3. Find the dominant bottleneck using a profiler, flamegraph, heap/allocation profile, I/O trace, distributed trace, or query plan.
4. Change one variable at a time while preserving functional behavior.
5. Repeat the identical workload and compare median, p95, throughput, and memory; account for noise and trade-offs.
6. Revert changes with no meaningful measured benefit.

Read [references/benchmarking-and-profiling.md](references/benchmarking-and-profiling.md) for tool selection, measurement traps, and reporting.

## Output contract

Return a Before/After Benchmark Report: exact workload and environment, baseline/optimized measurements, profiler evidence, correctness checks, uncertainty, and speed/memory/complexity trade-offs.