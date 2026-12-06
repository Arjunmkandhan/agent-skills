---
name: mobile-android-council-audit
description: Run a read-only, adversarial multi-agent audit of native Android applications and produce an evidence-backed, resumable engineering report without changing application code.
---

# Mobile Android Council Audit

- **Activate when:** conducting an Android pre-release, architecture, lifecycle, security, reliability, resource, or platform-compatibility audit.
- **Boundary / Pair with:** This is strictly read-only for application code. Use mobile-android-compose or mobile-android-ui-ux to implement approved fixes; use sec-vulnerability-audit for separately scoped authorized testing.

## Audit protocol

1. Read [the full audit protocol](references/audit-protocol.md) before starting.
2. Inspect the saved audit state under .agent/audits/android-council/ before reading application source; resume or start a unique audit without destroying history.
3. Map the project, SDK/toolchain profile, modules, permissions, entry points, storage, networking, and high-risk flows.
4. Assign specialist perspectives for architecture/lifecycle, performance/resources, security, platform/dependencies, reliability, data, QA, and adversarial feasibility.
5. Keep evidence, questions, challenges, and cross-domain findings in a compact shared blackboard; use independent agents only when the host actually supports them.
6. Research only current platform/dependency facts relevant to observed project evidence; record authoritative sources and version applicability.
7. Challenge reachability, severity, overhead, feasibility, and the risk of doing nothing before finalizing findings.

## Required references

Read [agent rubrics](references/agent-rubrics.md), [audit checklist](references/android-audit-checklist.md), [report template](references/report-template.md), and [resume protocol](references/analysis-state-and-resume.md) as applicable.

## Output contract

Return a read-only Android Council Audit Report under .agent/audits/android-council/ with snapshot/scope, prioritized evidence-backed findings, reachability and trade-off review, deferred checks, specialist execution mode, limitations, and confirmation that application files were not changed.