---
name: architecture-system-design
description: Design scalable, reliable software systems and service boundaries using explicit requirements, capacity assumptions, failure modes, and operational tradeoffs.
---

# System Design and Architecture

Make architecture decisions traceable to product constraints. Start with the critical user flow, correctness requirements, expected scale, data sensitivity, and operational ownership—not a catalogue of technologies.

## Design method

- Define functional scope and quality attributes: availability, latency, throughput, consistency, durability, recovery objectives, cost, security, and compliance constraints. State estimates and confidence explicitly.
- Map the request path, data lifecycle, trust boundaries, dependencies, and sources of truth. Give each service/store a clear ownership boundary.
- Choose synchronous versus asynchronous communication based on user latency, coupling, failure behavior, and consistency—not ideology. Design timeouts, backpressure, retries, idempotency, ordering, and dead-letter/reconciliation paths where they matter.
- Pick storage from access patterns, consistency needs, retention, and recovery requirements. Caches are disposable accelerators unless explicitly made authoritative with an invalidation/consistency design.
- Design observability, capacity limits, graceful degradation, deployment, rollback, backup/restore, and incident ownership alongside the happy path.

## Communicating the design

- Present the smallest viable architecture first, then explain scale-out and risk-driven refinements.
- Name meaningful tradeoffs and rejected alternatives. Do not imply guarantees such as exactly-once processing or zero downtime without the mechanism and boundaries.

Read [references/architecture-review.md](references/architecture-review.md) for a design review checklist and capacity notes.

## Verification

- Validate critical invariants with sequence diagrams, load/failure tests, recovery exercises, and threat review appropriate to the system's risk.
