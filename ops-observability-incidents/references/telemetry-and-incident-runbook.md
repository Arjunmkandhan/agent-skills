# Telemetry Standards and Incident Runbook

## Structured log example

~~~json
{
  "timestamp": "2026-12-06T10:00:00Z",
  "level": "ERROR",
  "service": "payment-worker",
  "event": "webhook_processing_failed",
  "trace_id": "4bf92f3577b34da6a3ce929d0e0e4736",
  "duration_ms": 142,
  "error_type": "UpstreamTimeoutError",
  "retryable": true
}
~~~

## Redaction and metric-cardinality guardrails

Redact Authorization and Cookie headers, API keys, bearer tokens, passwords, private keys, raw card/payment payloads, and unmasked personal identifiers before data reaches log sinks.

Do not attach user_id, tenant_id, order_id, trace_id, IP addresses, or raw/unbounded URL paths as metric labels. Put high-cardinality details in access-controlled traces/logs with appropriate retention.

## Incident runbook

1. Declare the incident owner and capture start time, affected services, customer impact, and current symptoms.
2. Check recent deployments, configuration changes, feature flags, queue lag, dependency health, and saturation.
3. Choose the least risky mitigation that reduces impact: rollback, disable a feature, shed traffic, pause a consumer, or fail over.
4. Verify recovery with customer-facing signals; do not treat a quiet log stream as proof of recovery.
5. Preserve relevant evidence with secrets and personal data redacted.

## Blameless post-mortem template

- Summary and customer impact:
- Start, detection, mitigation, and recovery times (UTC):
- Timeline and supporting evidence:
- Confirmed root cause and contributing conditions:
- What helped and what hindered response:
- Action items with owner, due date, and measurable verification: