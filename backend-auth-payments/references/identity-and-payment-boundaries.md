# Identity and Payment Review Boundaries

## Identity

- Derive subject and tenant from verified credentials, not request body/header claims.
- Enforce authorization close to the protected data/action; test horizontal and vertical privilege escalation.
- Bind OAuth callbacks to state/nonce and exact registered redirects; restrict token exposure and log redaction.

## Payments

- Create provider requests from server-side product/price/entitlement records.
- Persist a state transition and idempotency key before a mutation, then reconcile provider events by verified, deduplicated event ID.
- Accept a payment outcome only from verified provider evidence. Model pending, failed, refunded, disputed, and late/out-of-order events.
