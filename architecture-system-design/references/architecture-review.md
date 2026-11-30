# Architecture Review

## Questions to answer

- What is the critical request/data flow and who owns each source of truth?
- What load is expected now and at the planning horizon? State request rate, concurrency, payload size, storage growth, and headroom assumptions.
- Which failures are retried, deduplicated, queued, rejected, or surfaced to users? What prevents retry storms and data loss?
- Which operations require strong consistency and which can be asynchronous/eventually consistent?
- How are authentication, authorization, tenant isolation, secrets, and sensitive data protected?
- How do deploy, rollback, backup, restore, monitoring, and on-call diagnosis work?

Use rough capacity estimates to expose orders of magnitude. Revisit them with production measurements; diagrams and estimates are hypotheses, not proof.
