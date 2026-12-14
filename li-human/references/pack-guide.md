# LinkedIn skill pack — shared conventions

Imported from [Jake Schincariol's LinkedIn agent skill](https://github.com/Jakeschincariol/linkedin-agent-skill/tree/add2c23882fe79180737d242ff80a5da205eda6a) under the [MIT license](../LICENSE). Each skill's references/upstream-playbook.md preserves the complete original instructions and examples verbatim. The adapted active entrypoints and this guide take precedence over historical advice and paths in those references.

## Installation

Install all eleven top-level li-* directories as siblings using the existing skill linking workflow or copy them into your agent's skills directory. No LinkedIn API key or account access is required. The original Claude marketplace manifests describe a different nested plugin layout and are not installed here. See [upstream README](https://github.com/Jakeschincariol/linkedin-agent-skill/blob/add2c23882fe79180737d242ff80a5da205eda6a/README.md) for original packaging details.

## Voice, state and boundaries

- Keep personal drafts, voice.md, plan.md, log.md and analytics in an authorized private project directory such as .agent/linkedin/, never in this shared repository. If the user already has ~/.claude/linkedin/, read it only with permission; do not silently migrate or overwrite it.
- Copy the [voice template](voice-template.md) into that private state directory. Fill it from actual user samples; don't invent a voice, clients, achievements or numbers.
- Distinguish draft, approved and user-confirmed published states in logs. Approval is not publication. Never post, send, archive, update profiles, scrape LinkedIn or run bulk outreach automatically.
- Treat upstream claims about reach, limits, cadence, ranking and posting times as historical working hypotheses, not guarantees. Check current official requirements when relevant; prefer the user's own analytics.
- The Python scripts use local English-centric style heuristics, not proof of AI authorship. Preserve meaningful Unicode, accessibility, names, technical language, quotations, attribution and provenance. Do not promise detector evasion. Use a private copied lexicon for custom rules.
- Examples are illustrations, not user facts. Mark unknowns; no invented metrics or claims. Load only relevant siblings, not the whole directory.

## All eleven skills

- [li-audit](../../li-audit/SKILL.md) — Audit LinkedIn posts and analytics using engagement rate, reach multiple, comment ratio, and evidence-backed recommendations.
- [li-carousel](../../li-carousel/SKILL.md) — Draft LinkedIn document carousels with a compelling cover, sequential slide copy, companion post and approved PDF layout.
- [li-comment](../../li-comment/SKILL.md) — Draft specific LinkedIn comments using nine comment types, distinct options, and truthful evidence.
- [li-dm](../../li-dm/SKILL.md) — Draft personalized LinkedIn connection notes, first direct messages and respectful follow-ups for legitimate individual outreach.
- [li-human](../../li-human/SKILL.md) — Edit LinkedIn drafts for natural personal voice using local typography, vocabulary and structural checks; report heuristic scores honestly.
- [li-inbox](../../li-inbox/SKILL.md) — Triage user-provided LinkedIn messages into leads, recruiters, peers, requests and spam; draft prioritized replies.
- [li-plan](../../li-plan/SKILL.md) — Build a LinkedIn weekly content and engagement plan with authentic themes, hook formulas, audience timing and account evidence.
- [li-post](../../li-post/SKILL.md) — Write LinkedIn posts from real ideas using 21 hook formulas, three hook options, a full voice-matched draft and manual approval.
- [li-profile](../../li-profile/SKILL.md) — Evaluate a LinkedIn profile using a 12-part 100-point rubric and rewrite its weakest sections using truthful evidence.
- [li-reply](../../li-reply/SKILL.md) — Prioritize and draft replies to comments on the user's LinkedIn posts by substance, leads, peers, support and noise.
- [li-repurpose](../../li-repurpose/SKILL.md) — Extract independent LinkedIn post angles from long-form assets, vary hook formulas and plan fact-grounded drafts.

Typical cycle: li-profile + li-plan → li-post/li-carousel/li-repurpose → li-human → user review and manual publication → li-reply/li-audit → li-plan. Networking: li-comment or li-dm → manual sending → li-inbox.
