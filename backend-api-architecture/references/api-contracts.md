# API Contract Decisions

For every public or cross-service operation, record:

- Consumer and authorization scope; whether it is tenant-scoped.
- Schema, defaults, nullability, validation, and machine-readable errors.
- Pagination model and a stable sort order. Cursor pagination needs an opaque cursor tied to the sort/filter contract.
- Write idempotency key, concurrency rule (for example version/precondition), and event/audit behavior.
- Caching/freshness expectations and compatibility plan. Prefer additive fields and tolerant readers; do not silently change a field's meaning.
- Timeout, rate limit, and dependency failure behavior.
