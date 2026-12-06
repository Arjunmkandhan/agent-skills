# ADR and Runbook Templates

## Architecture Decision Record

~~~markdown
# ADR-NNN: Short Decision Title

- Status: Proposed | Accepted | Superseded
- Date: YYYY-MM-DD

## Context
Describe the technical problem, constraints, and forces driving the decision.

## Decision
State the selected approach and its boundaries clearly.

## Alternatives considered
- Option A: why it was rejected and its trade-offs.
- Option B: why it was rejected and its trade-offs.

## Consequences
- Benefits:
- Costs and risks:
- Migration or operational work:
- Revisit trigger:
~~~

## Operational runbook

~~~markdown
# Runbook: Service or Job Name

## Purpose and entry point
What the service/job does and the verified code path.

## Prerequisites and configuration
Required environment variable names, defaults, access, and dependencies. Never include secret values.

## Health and failure signals
Health endpoints, dashboards, alerts, and common failure modes.

## Safe recovery
Verified rollback, queue-drain, restart, or failover steps.

## Verification
Customer-facing signals and checks proving recovery.
~~~

## README quality checklist

- State what the project does and who it is for.
- List actual prerequisites and tested setup/run commands.
- Link to canonical architecture, API, and operational documents.
- Keep troubleshooting tied to observed errors and verified remedies.
- Remove instructions that no longer match the code.