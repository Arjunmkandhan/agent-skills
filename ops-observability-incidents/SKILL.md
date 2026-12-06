---
name: ops-observability-incidents
description: Instrument structured logs, metrics, and traces with correlation IDs and PII redaction, and triage live production incidents safely.
---

# Observability and Incident Triage

Design telemetry that explains service behavior; during incidents, stabilize user impact before deep root-cause work.

- **Activate when:** adding structured logs, metrics, tracing or alerts, or investigating production errors, latency spikes, saturation, or live outages.
- **Boundary / Pair with:** Use devops-docker-cloud for deployment infrastructure and perf-profiling-optimization for controlled code-level benchmarks.

## Telemetry design

1. Propagate trace/correlation context through ingress, downstream calls, queue headers, and logs.
2. Emit structured events with timestamp, level, service, event, trace ID, duration, and normalized error type.
3. Redact secrets and sensitive personal data at the logging boundary; never log tokens, credentials, cookies, or raw payment data.
4. Keep metric labels low-cardinality; do not use user, tenant, request, trace, or order IDs as metric dimensions.
5. Alert on user symptoms and saturation: error rate, latency percentiles, queue lag, and resource exhaustion.

## Incident response

1. Establish customer impact and scope; inspect recent deploys, flags, config changes, and dependency health.
2. Mitigate first with a safe rollback, feature flag, traffic shedding, or consumer pause when justified.
3. Correlate logs, metrics, and traces to confirm the failure path; distinguish evidence from hypotheses.
4. Record a blameless timeline, confirmed root cause, recovery, and prevention items with owners and verification.

Read [references/telemetry-and-incident-runbook.md](references/telemetry-and-incident-runbook.md) for log schema, redaction, and post-mortem templates.

## Output contract

Return a Telemetry Design or Incident Report: instrumentation fields/metric/alert definitions, or impact/timeline/mitigation/evidence/root cause/prevention actions with verification criteria.