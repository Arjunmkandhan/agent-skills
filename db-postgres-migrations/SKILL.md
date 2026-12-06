---
name: db-postgres-migrations
description: Design PostgreSQL schemas, queries, indexes, and safe migrations, especially for production systems with live traffic.
---

# PostgreSQL Migrations

- **Activate when:** Changing PostgreSQL schemas, queries, indexes, data migrations, or live-database backfills.
- **Boundary / Pair with:** Use backend-api-architecture for API contracts; use perf-profiling-optimization for measured query tuning and backend-async-queues-caching for outbox/worker design.


Design for query patterns and operational change, not just entity diagrams. A migration is a deployment artifact with locking and rollback implications.

## Schema and query work

- Capture cardinality, ownership, deletion/retention, consistency, and read/write paths before adding tables or indexes.
- Enforce durable invariants in the database with appropriate types, constraints, keys, and transactions. Keep application validation for user feedback, not as the sole integrity layer.
- Use `EXPLAIN (ANALYZE, BUFFERS)` against representative data before claiming an index or query plan is efficient. Avoid indexes that do not serve a measured access path.
- Scope every tenant-aware query explicitly; do not rely on a caller remembering a filter.

## Live migrations

- Use expand/migrate/contract: add compatible structure, deploy code that handles both states, backfill in bounded batches, then remove the obsolete path later.
- Avoid long transactions and table-rewriting changes in busy paths. Assess locks, statement timeouts, replication impact, and disk growth.
- Make backfills resumable and observable. A rollback plan must preserve data compatibility, not merely reverse DDL.

Read [references/live-migration-patterns.md](references/live-migration-patterns.md) before a production migration or large backfill.

## Verification

- Apply migrations to an empty database and a production-like copy or fixture.
- Test forward compatibility, backfill interruption/resume, query plans, and application rollback where relevant.

## Output contract

Return a Schema & Migration Plan containing schema/query changes, lock and backfill risks, compatibility/rollback approach, representative query-plan evidence, and migration test results.
