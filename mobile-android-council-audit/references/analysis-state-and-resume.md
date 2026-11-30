# Analysis State, Checkpoint, Resume, and Delta Protocol

## 1. Core rule

Checkpoint-first execution is mandatory. Read the saved state before re-reading application source. The audit workspace is the durable source of progress; chat history and live agent context are not.

## 2. State machine

Audit phases:

1. `PHASE_0_RECON`
2. `PHASE_1_SPECIALISTS`
3. `PHASE_2_RESEARCH`
4. `PHASE_3_CRITIQUE`
5. `PHASE_4_REPORT`
6. `COMPLETED`

Task states: `pending`, `in_progress`, `blocked`, `done`, `not_applicable`, `invalidated`.

A task marked done must have evidence and notes. A partial task remains in progress or blocked.

## 3. Repository fingerprint

Capture, when available:
- `git rev-parse HEAD`.
- A deterministic hash of `git status --porcelain` output.
- A deterministic hash or inventory of relevant project paths and file metadata/content hashes.
- Audit scope and selected modules.

Do not include the audit workspace itself in the source fingerprint. Record uncommitted user changes without modifying or stashing them.

If Git metadata is unavailable, record the limitation and use a bounded relevant-path inventory. Do not pretend a weak fingerprint guarantees the entire repository is unchanged.

## 4. Checkpoint timing

Update `STATE.json` immediately after:
- Initial recon and project map.
- Task assignments.
- Each specialist task completes or becomes blocked.
- A critical finding is discovered.
- External research is completed.
- Cross-critique completes.
- Each final report section is written.

Also update the relevant blackboard, finding registry, and agent notes. Save partial work before context exhaustion or session termination.

## 5. Agent notes

For each stable task ID, record:
- Role and assigned scope.
- Paths inspected.
- Important symbols and evidence references.
- Findings IDs.
- External sources and access date.
- Assumptions and unresolved questions.
- Work completed and deferred.
- Exact next action.

Keep notes compact. Do not persist full chat transcripts, entire source files, large logs, or duplicate explanations.

## 6. Resume procedure

On invocation:
1. Inspect whether `.agent/audits/android-council/STATE.json` exists.
2. If it exists, read it before project source.
3. Read project map, plan, blackboard, findings, and only relevant agent notes.
4. Verify the repository fingerprint.
5. Reconcile task statuses against actual notes and evidence; do not trust a status flag alone.
6. Identify the earliest necessary incomplete task.
7. Resume that task without repeating valid completed work.
8. Re-check only evidence needed for disputed findings or invalidated tasks.

If state is corrupt, incomplete, or from an incompatible schema, preserve it. Explain the issue and ask before creating a replacement state.

## 7. Changed repository and selective invalidation

If the repository fingerprint changed:
- Identify changed paths using available Git metadata.
- Map changed paths to specialist-owned globs, call paths, shared interfaces, and dependent tasks.
- Invalidate only affected tasks and findings that rely on changed evidence.
- Preserve unrelated completed tasks.
- Record why each task was invalidated and what must be rechecked.
- Recompute the fingerprint after recon.

If changes are broad or cross-cutting, explain why a full fresh audit may be more reliable. Never silently treat old evidence as current.

## 8. Delta mode

When the user requests `--delta`:
- Compare current paths/snapshot with the last completed audit.
- Identify added, modified, renamed, and deleted files.
- Select specialist tasks whose ownership or dependency graph intersects those changes.
- Inspect changed files and necessary callers, callees, manifests, schemas, and tests.
- Reuse unchanged findings only if their evidence remains valid.
- Reopen a finding if a changed path could alter reachability, severity, or remediation.
- Clearly label the result as a delta audit, not a complete re-audit.

## 9. Token discipline

- Build and reuse a compact project map.
- Give agents only their rubric slice and relevant paths.
- Limit each initial specialist pass to six high-signal findings.
- Share finding IDs and concise evidence summaries, not source dumps.
- Search narrowly; inspect relevant symbols and call paths.
- Batch only closely related external research.
- Avoid repeating completed debate or settled research.
- Record deferred paths and resume them deliberately.
- Generate the final report incrementally rather than regenerating it from scratch after every checkpoint.

## 10. Safe interruption

Before interruption:
1. Save all completed findings and evidence pointers.
2. Update task and phase statuses.
3. Mark incomplete work in progress or blocked.
4. Record deferred paths and unresolved questions.
5. Set a precise next action.
6. Update checkpoint timestamp.

Never mark an interrupted task complete.

## 11. Completion criteria

Mark the audit completed only when:
- Required tasks are done or explicitly blocked/not applicable.
- Coverage and deferred paths are disclosed.
- Findings and cross-pings are consolidated.
- Material disagreements are retained.
- The report has all applicable sections.
- Report and state agree.
- No forbidden project modifications were made.

Completed means the declared scope was investigated; it does not mean the app has no bugs.
