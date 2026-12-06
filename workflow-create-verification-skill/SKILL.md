---
name: workflow-create-verification-skill
description: Build a project-local agent playbook that launches, drives, observes, and verifies real user-facing application behavior.
---

# Create Verification Skill

- **Activate when:** A repository lacks a reliable scripted way to launch the real app, exercise user journeys, and capture verification evidence.
- **Boundary / Pair with:** Pair with test-browser-e2e for browser automation, mobile-specific testing skills for native apps, and workflow-ci-triage for CI integration.

Generate a verification playbook grounded in the target repository. The project-local skill should help a fresh agent prove behavior without relying on hidden context or guesswork.

## Repository interview

Inspect the codebase before asking the user: identify the primary user surface, setup/start commands, required environment, seed data, auth, existing test harnesses, stable interaction handles, observable side effects, and teardown behavior. Prefer existing project tooling over adding new dependencies. Identify whether multiple isolated instances can run safely.

Do not claim the app is verifiable if the current checkout cannot start. Report blockers or fix them only when implementation is requested and safe.

## Generated artifact

Create a project-local skill under the repository's established agent directory (for example, `.cursor/skills/verify-<app>/` or `.agent/skills/verify-<app>/`); discover and follow existing conventions.

The generated instructions must specify:

- **Launch:** exact commands, prerequisites, environment, migrations/seed, readiness signal, and teardown.
- **Doctor:** a read-only health check that confirms the intended instance, version, port, and authentication are usable.
- **Drive:** actual project-specific commands/selectors and a real user path. Prefer ARIA labels, stable test IDs, route paths, CLI prompts, or API contracts over screen coordinates.
- **Evidence:** capture actions and resulting states, not just a final screenshot. Verify visible output and important side effects (files, rows, messages, logs); name persistent artifact locations.
- **Isolation:** prevent multiple agents from sharing mutable data, ports, profiles, or sessions unless safe.
- **Cleanup:** stop only processes/containers created by the verification run and remove scratch data without deleting evidence.
- **Feature map:** list the highest-value user-facing features, how to reach them, preconditions, drive instructions, expected end state, and known gotchas.

Do not invent selectors, routes, credentials, commands, or readiness signals. Mark unknowns as unresolved and ask only for information the repository cannot reveal.

## Prove the playbook

When the target app and required environment are available, run the generated playbook end-to-end for at least one mapped feature: launch, doctor, drive, capture evidence, cleanup, then confirm the evidence survived. Clean up after failed attempts too. If execution is unavailable, label the artifact an unverified draft and enumerate the missing proof steps.

Read [references/verification-evidence.md](references/verification-evidence.md) for journey and evidence standards.

## Output contract

Return the generated skill path, discovered launch/drive/observe/cleanup details, feature map paths, verification run and evidence location, and explicit unverified items. Never represent an unexecuted playbook as proven.
