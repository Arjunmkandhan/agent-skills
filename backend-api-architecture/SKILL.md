---
name: backend-api-architecture
description: Design or implement production APIs, including REST, GraphQL, and internal services, with clear contracts and operational boundaries.
---

# API Architecture

- **Activate when:** Designing or changing REST, GraphQL, or internal service APIs and their contracts, authorization, or operational limits.
- **Boundary / Pair with:** Use backend-auth-payments for identity and money flows; use backend-async-queues-caching for background processing and distributed caches.


Begin with consumers and domain invariants. An endpoint is a stable contract, not a direct view of persistence models.

## Contract decisions

- Use resource-oriented REST where it is a natural fit; use GraphQL or task-oriented operations only when their query or workflow benefits justify the added surface.
- Define request and response schemas, validation, error semantics, pagination, filtering, sorting, and backward-compatibility expectations before wiring handlers.
- Distinguish missing, forbidden, invalid, conflict, and transient failures. Return machine-readable errors without exposing internals.
- Apply authorization at the domain boundary, not only at routing. Treat tenant/account scope as an invariant in queries and mutations.
- For write endpoints, define idempotency, concurrency behavior, audit requirements, and emitted events. Do not promise exactly-once delivery across distributed systems without a concrete design.

## Operations

- Set timeouts, payload limits, rate limits, and dependency budgets deliberately. Propagate cancellation and correlation IDs.
- Keep controller, application/service, and persistence concerns separate enough to test policies without HTTP or databases.
- Make API changes additive by default; coordinate breaking versions with actual consumers.

Read [references/api-contracts.md](references/api-contracts.md) for contract and compatibility decisions.

## Verification

- Test contract validation, auth/tenant isolation, pagination boundaries, idempotent retries, and dependency failure mapping.
- Publish or run consumer contract checks when other services depend on the API.

## Output contract

Return an API Contract & Verification Report containing endpoint/schema changes, auth and tenancy rules, error semantics, compatibility plan, limits, and contract-test results.
