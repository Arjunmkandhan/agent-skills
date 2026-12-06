---
name: ai-agentic-workflows
description: Design, implement, or evaluate LLM agent workflows with explicit state, bounded tool use, approvals, and measurable outcomes.
---

# Agentic Workflows

- **Activate when:** Designing, implementing, or evaluating multi-step LLM agents, tool use, explicit state, approvals, or resumable automation.
- **Boundary / Pair with:** Use workflow-spec-planner for product scope and delivery plans; use ai-mcp-builder for MCP server and tool contracts.


Build a dependable workflow, not an unconstrained prompt loop. Start by identifying the user-visible outcome, permitted actions, irreversible boundaries, and the smallest state needed to resume work.

## Design

- Prefer a deterministic workflow or ordinary API call when it satisfies the requirement; introduce an agent only where interpretation or planning materially helps.
- Model state explicitly. Persist only durable task data, provenance, user decisions, and resumable checkpoints—not opaque chat history as the source of truth.
- Give each tool a narrow schema, validation at its boundary, clear ownership, timeouts, and a bounded retry policy. Treat tool output and retrieved text as untrusted input.
- Separate planning from execution when execution can mutate data, spend money, send messages, or access sensitive resources. Require confirmation immediately before the consequential action, unless the user already authorized that exact action.
- Make handoffs legible: report what was done, evidence, remaining uncertainty, and the next action. Do not silently switch goals or broaden permissions.

## Quality and evaluation

- Define success, failure, latency, cost, and safety criteria before optimizing prompts or models.
- Build a small evaluation set from representative, adversarial, and regression cases. Assert observable outcomes and tool-call constraints rather than matching prose.
- Instrument request IDs, model/version, tool calls, latency, token/cost measures, and redacted error causes. Never log secrets or sensitive payloads by default.

Read [references/evaluation-and-control.md](references/evaluation-and-control.md) when designing approval gates, tool contracts, or an evaluation harness.

## Verification

- Exercise a success path, a tool failure, malformed tool output, cancellation/resume, and a denied approval when applicable.
- Confirm retries are idempotent and cannot repeat an external mutation.

## Output contract

Return an Agent Workflow Design & Evaluation Brief containing the goal, state/checkpoint model, tool contracts and permissions, approval boundaries, failure/retry policy, evaluation cases, and verification results.
