# Requirements Question Bank

Use only questions whose answers could change contracts, schemas, security, user-visible behavior, or delivery risk. Ask one at a time when the answer determines the next branch; otherwise batch a few independent questions.

## Start with the outcome

- What does a successful first version let a real user do?
- Which user journey is mandatory, and what is explicitly out of scope?
- What would make the result unacceptable even if the happy path works?

## Probe decisions

For every important noun or verb, test its boundaries:
- Who owns it? Who can create, read, update, delete, approve, or override it?
- What happens when it is missing, duplicated, stale, malformed, too large, or out of order?
- Is it synchronous or asynchronous? What should the user see while work is pending?
- What is the source of truth, and which system wins when values conflict?
- Which existing API, schema, file format, or behavior must remain compatible?

## Explore failure paths

- What happens on timeout, partial success, retry, restart, network loss, or dependency failure?
- Should retries be idempotent? How are duplicate requests identified?
- Is rollback required, or can the operation be resumed safely?
- What should happen when two users edit the same resource concurrently?

## Challenge assumptions

When an answer is broad, ask for one concrete example or counterexample:
- "What should happen if the list is empty?"
- "Can two users trigger this at the same time?"
- "Should this be rejected, queued, or accepted with a warning?"
- "Which matters more here: strict consistency or availability during a dependency outage?"

## Question format

Pair questions with a default and its tradeoff. Prefer:

"Should duplicate webhook deliveries return success idempotently (recommended, avoids retry storms) or return a conflict?"

Avoid open-ended questions such as "How should errors work?" Do not ask about facts already observable in the repository.

## Completion test

Stop asking when:
- The user journey and non-goals are clear.
- Data ownership, access rules, and lifecycle are explicit.
- Important edge cases and failure behavior have defaults.
- Compatibility and operational constraints are known.
- Remaining unknowns are low-risk, reversible, or explicitly accepted.