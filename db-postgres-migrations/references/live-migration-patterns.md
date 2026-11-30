# Live Migration Pattern

1. **Expand:** add nullable/compatible schema, index concurrently where supported, and deploy code tolerant of old and new forms.
2. **Migrate:** backfill in small, indexed, resumable batches with progress metrics. Throttle or pause based on production load.
3. **Enforce:** verify completion, add constraints through a low-lock validation path where possible, and switch reads/writes.
4. **Contract:** after all supported application versions no longer need the old shape, remove obsolete code/schema in a separate change.

Before execution, inspect lock behavior, query plan, row count, transaction duration, replication lag, disk headroom, and rollback/data-repair procedure.
