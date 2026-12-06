# Worker and Cache Reliability Patterns

## Transactional outbox flow

~~~text
Application transaction
  +-- update business rows
  +-- insert outbox event
  +-- commit atomically
          |
          v
Outbox publisher -> Queue -> Worker pool
                              +-- success: durable side effect, then acknowledge
                              +-- transient failure: bounded retry with jitter
                              +-- permanent/exhausted failure: dead-letter queue
~~~

## Failure checklist

- Duplicate delivery: a worker crashes after the side effect but before acknowledgement. A retry must be a safe no-op through durable idempotency.
- Out-of-order events: reject stale updates using an entity version or domain-specific sequence.
- Poison messages: route malformed or permanently invalid payloads to a DLQ after bounded handling; preserve enough metadata to investigate without leaking secrets.
- Lease expiry: set visibility/lease timeout above observed processing duration or extend it safely during long jobs.
- Shutdown: stop accepting new work and finish or release in-flight messages before process exit.
- Cache stampede: use TTL jitter and request coalescing/singleflight on hot keys; avoid relying on a single unbounded lock.
- Tenant isolation: include tenant or subject scope in keys and verify that authorization is still applied on cache hits.

## Cache policy record

For each key family, document owner/source of truth, key schema/version, TTL, write-through or invalidate-after-write behavior, stale-read tolerance, eviction behavior, and recovery after cache loss.