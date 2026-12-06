---
name: backend-async-queues-caching
description: Design and review asynchronous job queues, event consumers, retries, dead-letter handling, and distributed caching with safe invalidation.
---

# Asynchronous Queues and Caching

Assume messages may be duplicated or reordered and cache entries may be stale or evicted at any moment.

- **Activate when:** building background workers, queue consumers, scheduled jobs, retries/DLQs, event processing, or shared/distributed caching.
- **Boundary / Pair with:** Use backend-api-architecture for synchronous API contracts and db-postgres-migrations for relational transactions and schema changes.

## Queue and worker reliability

1. Make consumers idempotent with a durable event/idempotency key and an atomic record of completed work.
2. Use a transactional outbox or equivalent when a database commit and event publication must not diverge.
3. Apply bounded exponential backoff with jitter; cap attempts and route poison messages to a DLQ with safe diagnostic metadata.
4. Bound concurrency, set visibility/lease timeouts against observed job duration, and acknowledge only after durable completion.
5. Handle cancellation and graceful shutdown by draining or safely releasing in-flight work.

## Distributed caching

1. Treat the cache as disposable acceleration, not the source of truth.
2. Define key ownership, tenant/subject scope, schema version, TTL, and invalidation for every cached entity.
3. Invalidate or refresh after authoritative writes commit; use TTL jitter and request coalescing for hot keys.
4. Test stale reads, eviction, stampedes, duplicate delivery, out-of-order events, and worker restarts.

Read [references/worker-and-cache-patterns.md](references/worker-and-cache-patterns.md) for flows and failure cases.

## Output contract

Return an Async & Cache Reliability Contract: delivery/ordering guarantees, idempotency design, retry/DLQ policy, concurrency and shutdown limits, cache key/TTL/invalidation rules, and failure-mode tests.