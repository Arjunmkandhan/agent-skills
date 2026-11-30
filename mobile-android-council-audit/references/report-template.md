# State, Blackboard, Findings, and Report Schemas

## 1. Workspace

All audit artifacts belong under `.agent/audits/android-council/` in the target Android project:

- `STATE.json` — machine-readable progress and fingerprint.
- `PROJECT_MAP.md` — compact project architecture and entry-point map.
- `AUDIT_PLAN.md` — scope, task IDs, agent assignments and dependencies.
- `BLACKBOARD.md` — concise cross-agent findings, questions and challenges.
- `FINDINGS.md` — canonical finding registry.
- `AGENT_NOTES.md` — compact task notes and evidence pointers.
- `DISAGREEMENTS.md` — unresolved objections and minority views.
- `ANDROID_COUNCIL_REPORT.md` — final consolidated report.

Do not create or modify files outside this workspace. Do not add the workspace to `.gitignore` unless the user explicitly asks. Do not commit audit output.

## 2. STATE.json schema example

Use valid JSON. Update after every phase, specialist task, critical discovery, and report section.

```json
{
  "schema_version": "1.0",
  "audit_id": "android-council-YYYYMMDD-001",
  "project_name": "project-name",
  "project_fingerprint": {
    "head_sha": "commit-sha-or-null",
    "working_tree_status_hash": "sha256-or-null",
    "relevant_paths_hash": "sha256-or-null"
  },
  "mode": "resume",
  "status": "in_progress",
  "current_phase": "PHASE_1_SPECIALISTS",
  "phases": {
    "PHASE_0_RECON": "done",
    "PHASE_1_SPECIALISTS": "in_progress",
    "PHASE_2_RESEARCH": "pending",
    "PHASE_3_CRITIQUE": "pending",
    "PHASE_4_REPORT": "pending"
  },
  "agents": {
    "ARCH": "done",
    "PERF": "in_progress",
    "SEC": "pending",
    "OSWEB": "pending",
    "CHAOS": "pending",
    "DATA": "not_applicable",
    "QA": "pending",
    "CRITIC": "pending"
  },
  "tasks": {},
  "completed_report_sections": [],
  "deferred_paths": [],
  "invalidated_tasks": [],
  "finding_counts": {
    "critical": 0,
    "high": 0,
    "medium": 0,
    "low": 0,
    "informational": 0
  },
  "last_completed_action": "Project map created",
  "next_action": "Continue PERF investigation",
  "last_updated": "ISO-8601 timestamp",
  "final_report_generated": false
}
```

Agent/task status values: `pending`, `in_progress`, `blocked`, `done`, `not_applicable`, `invalidated`.

Never mark a partially investigated task as done. Use a stable audit ID and stable task IDs.

## 3. Blackboard entry format

```markdown
### [PERF-001] Unbounded decoded image cache may exhaust app memory
- **Type:** FINDING
- **Severity:** High
- **Confidence:** Medium
- **Evidence status:** Strongly inferred
- **Location:** app/src/main/.../ImageRepository.kt — ImageRepository.load(...)
- **Reachability:** Called from the feed and detail image paths.
- **Trigger:** Long scrolling session with varied high-resolution images.
- **Mechanism:** Cache has no visible size/eviction bound in the inspected implementation.
- **Impact:** Memory pressure, GC churn, possible process termination.
- **Proposed direction:** Bounded cache and measured decode sizing; not implemented.
- **Trade-offs:** Cache misses and additional decode/network work.
- **CROSS-PING -> [CHAOS]:** Assess low-memory/process-kill recovery.
- **CROSS-PING -> [ARCH]:** Verify cache ownership and lifecycle.
- **Evidence:** Exact file/symbol and relevant source lines if available.
- **Open question:** Is an eviction policy configured in another layer?
```

Message types: `FINDING`, `EVIDENCE`, `QUESTION`, `CHALLENGE`, `COUNTERARGUMENT`, `CROSS-PING`, `CONFIRMATION`, `UNRESOLVED`.

## 4. Canonical finding format

### [ID] Consequence-led title

- **Category:** Architecture / Security / Performance / Storage / Compatibility / Reliability / Quality
- **Severity:** Critical / High / Medium / Low / Informational
- **Confidence:** High / Medium / Low
- **Evidence status:** Confirmed / Strongly inferred / Potential risk / Unverified hypothesis
- **Affected files and symbols:** Exact paths and symbols; line ranges when available.
- **Reachability:** Call path, manifest/configuration and feature preconditions.
- **Trigger:** Conditions that expose the problem.
- **Evidence:** Source/config/test/research evidence. Separate observed facts from inference.
- **Failure mechanism:** Step-by-step chain from trigger to consequence.
- **Impact and blast radius:** User, data, security, availability and operational effects.
- **Root cause:** Underlying design or implementation weakness.
- **Worst case:** Realistic adverse outcome.
- **Recommended direction:** Proposed correction; never implement it during the audit.
- **Alternatives:** Other reasonable approaches where meaningful.
- **Feasibility:** High / Medium / Low, with rationale.
- **Effort and migration risk:** Engineering cost and compatibility/data risks.
- **Overhead of fix:** APK/AAB size, RAM, CPU, battery, latency, network, storage, user friction and maintenance as applicable.
- **Risk of doing nothing:** Likelihood, impact and blast radius.
- **Verification required:** Smallest useful test, measurement or external confirmation.
- **Cross-agent review:** Responses and disagreements.
- **References:** Repository evidence and external sources.

Severity reflects realistic impact and likelihood, not code complexity. Confidence reflects strength of evidence, not severity.

## 5. Recommendation decision matrix

| ID | Finding | Proposed direction | Feasibility | Effort | Fix overhead/drawbacks | Risk if ignored | Council verdict |
|---|---|---|---|---|---|---|---|

Verdicts: Adopt now; Adopt with guardrails; Defer/watch; Reject as over-engineered; Investigate further.

## 6. Final report structure

```markdown
# Android Adversarial Council Audit Report

- Project and package:
- Repository snapshot:
- Audit ID and date:
- SDK profile: minSdk / targetSdk / compileSdk
- Toolchain: AGP / Gradle / Kotlin / Java
- Audit mode: Read-only static review (unless separately authorized)
- Council mode: Parallel agents or sequential specialist perspectives
- Coverage and limitations:

## 1. Executive Verdict and Health Scorecard
Overall assessment in 3–5 sentences. Scorecard by architecture, performance/resources, security/privacy, OS compatibility, data integrity, and edge-case resilience. Use Healthy / At Risk / Critical / Not Assessed, each with evidence basis.

## 2. Critical and High-Severity Failure Scenarios
Rank by realistic risk. Include ID, location, preconditions, failure chain, consequence, confidence, and recommended direction.

## 3. Architecture and Design Critique
Current patterns, rationale, pros/cons, coupling, alternatives, migration complexity, and recommendation.

## 4. Performance, Memory, CPU, Battery, and Storage
Separate static risk hypotheses from measured results. Include required profiling/measurement.

## 5. Security, Privacy, Android OS, and Dependency Health
Exact affected components/versions, official-source evidence, compatibility and remediation trade-offs.

## 6. Lifecycle, Network, Offline, Background Work, and Data Integrity
Process death, retries, cancellation, concurrency, migrations, synchronization, and recovery.

## 7. Testing and Verification Gaps
Existing tests inspected, missing coverage, dynamic checks not performed, and suggested verification.

## 8. Feasibility and Trade-off Matrix
Use the decision matrix above. Explain the cost of implementing and ignoring important changes.

## 9. Worst-Case Scenario Analysis
Scenario, preconditions, failure chain, existing handling, outcome, confidence, and verification.

## 10. Prioritized Action Roadmap
Tier 1 immediate; Tier 2 next iteration; Tier 3 watch/defer.

## 11. Disagreements, Assumptions, and Limitations
Preserve material minority views, unverified assumptions, deferred paths, and missing runtime evidence.

## 12. Sources
List authoritative external sources with publisher, URL, relevant version/date, and access date.
```

A report may adapt sections to project scope, but must not silently omit a required risk domain. Mark it not applicable or not assessed with a reason.

## 7. Evidence and integrity rules

- Never invent file paths, symbols, line numbers, measurements, crash reports, test outcomes, dependency versions or citations.
- Use exact file/symbol references if line numbers are unavailable.
- Do not label a static inference as a confirmed runtime defect.
- Do not claim that the app is bug-free or fully production-ready based only on source inspection.
- Cite every material external claim with a source that supports the exact claim.
