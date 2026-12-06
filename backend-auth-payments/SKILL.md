---
name: backend-auth-payments
description: Implement or review authentication, authorization, OAuth, payments, and webhooks where identity and financial state require strict controls.
---

# Identity and Payments

- **Activate when:** Implementing or reviewing login, sessions, OAuth, authorization, payment state, provider webhooks, or identity-sensitive operations.
- **Boundary / Pair with:** Use backend-api-architecture for general API contracts; pair with sec-vulnerability-audit for an authorized security review.


Treat identity and money flows as security-sensitive state machines. Preserve provider evidence and authorization context; do not infer either from client-controlled fields.

## Identity

- Use mature identity providers and established libraries unless the task genuinely requires custom protocol work.
- Validate issuer, audience, signature, expiry, nonce/state, and redirect URI as appropriate to the selected flow. Keep tokens out of logs, URLs, and browser-accessible storage when a safer session pattern is available.
- Authorize each protected operation using server-side subject, tenant, role/attribute, and ownership data. Default to deny when policy data is unavailable.
- Rotate secrets, use short-lived credentials, and make session revocation and account recovery deliberate flows.

## Payments and webhooks

- Calculate price, currency, entitlement, and authorization server-side. Use the provider's hosted/tokenized collection methods so application servers do not handle raw payment data.
- Persist an idempotency key and a durable transaction state before triggering a provider mutation. Reconcile asynchronous provider events; the browser redirect is not proof of payment.
- Verify webhook signature, timestamp/replay window, and event identity before processing. Store raw event metadata and deduplicate by provider event ID.
- Define compensation and support paths for pending, failed, duplicate, refunded, and out-of-order events.

Read [references/identity-and-payment-boundaries.md](references/identity-and-payment-boundaries.md) for review criteria.

## Verification

- Test unauthorized cross-tenant access, expired/revoked credentials, duplicate delivery, reordered webhook events, and provider timeouts.
- Use provider test mode and fixtures; never run financial tests against live customer data without explicit authorization.

## Output contract

Return an Identity & Payment Security Report containing trust boundaries, authentication/authorization flows, transaction states, idempotency/webhook controls, risks, and negative-test results.
