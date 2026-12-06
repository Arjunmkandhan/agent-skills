# Requirements Question Bank

Select only questions whose answers could change contracts, schemas, security, user-visible behavior, or delivery risk.

## Functional scope and non-goals

- Which end-to-end user flow must work in the first release, and what is explicitly excluded?
- Is the operation synchronous, or should it run asynchronously with status and notification?

## Data and concurrency

- What is the source of truth, and how should duplicate or concurrent updates be resolved?
- What are the expected maximum payload size, item count, request rate, and retention period?

## Failure and offline behavior

- When a dependency fails or the client is offline, should the system queue and retry, preserve a draft, or fail with a recovery action?
- What should happen after partial batch success, timeout, or process restart?

## Security and compatibility

- Which users or services may read or mutate each resource? Is strict tenant/account isolation required?
- Must existing APIs, database records, CLI flags, clients, or stored files remain compatible during rollout?

## Question formatting

Pair every question with a concrete default. Prefer: "Should duplicate webhook deliveries return success idempotently (recommended) or a conflict?" Avoid broad questions such as "How should errors work?"