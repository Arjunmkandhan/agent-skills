---
name: swarm-council
description: Convene a structured ten-perspective council for complex decisions, designs, or reviews, then synthesize evidence, disagreements, and an accountable recommendation.
---

# Swarm Council

Use this skill when a decision has meaningful tradeoffs, cross-functional impact, or uncertainty that benefits from independent critique. It is not a substitute for a single owner, subject-matter expertise, or user approval.

## Convene the council

- Write a neutral brief: decision to make, scope/non-goals, available evidence, constraints, success criteria, deadline, and authority boundary. Do not prime members with a preferred answer.
- If the host supports independent agents and the task authorizes delegation, assign the ten seats in [references/council-protocol.md](references/council-protocol.md) separate evidence-gathering briefs. Ask each seat to return assumptions, recommendation, strongest counterargument, risks, and evidence.
- If parallel agents are unavailable, conduct the same seats sequentially and label them as structured perspectives, not independent research. Do not fabricate external evidence or claim consensus.
- Give the security, reliability, and dissent seats authority to identify stop conditions, but not unilateral authority to expand scope or veto a user decision without evidence.

## Deliberate and decide

- Keep factual claims linked to sources, repository evidence, tests, or clearly marked assumptions. Deduplicate overlapping observations before debate.
- Run one rebuttal round for material disagreements: each seat addresses the strongest relevant objection, not a strawman.
- Synthesize rather than vote blindly. Name agreement, unresolved conflicts, rejected alternatives, decision owner, recommended path, confidence, and the next validation step.
- Scale down the council for low-risk decisions. Do not spend ten agents on a straightforward implementation or use the council to evade an explicit user choice.

## Verification

- Check that the final recommendation respects the authority boundary and that each high-impact claim has evidence or a stated validation plan.
- Save a compact decision record only when the decision will affect later work; do not preserve raw debate by default.
