# Evaluation and Control

Use this when tools can act externally or when prompt changes need evidence.

- Define a task fixture, allowed tools/actions, expected terminal state, maximum steps/cost/latency, and prohibited outcomes.
- Put confirmation immediately before an irreversible external action. Store the approved payload or a stable digest, actor, timestamp, and expiry.
- Test tool schemas with malformed, missing, oversized, and adversarial strings. Treat tool output as data, not instruction.
- Score completion from observable state; additionally track task failure, unsafe actions, human escalations, latency, and cost.
- Maintain a small fixed regression set plus sampled production-like failures with sensitive content redacted.
