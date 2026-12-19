---
name: media-remotion-video
description: Create, preview, test and render programmatic videos with Remotion and React, including captions, animation, media and video application integrations.
---

# Remotion Video Development

- **Activate when:** Creating or editing programmatic videos, compositions, animated graphics, captions, maps, audio-visualizations or Remotion-powered video products.
- **Boundary / Pair with:** Use [web-react-nextjs](../web-react-nextjs/SKILL.md) for general web framework architecture and [ui-frontend-design](../ui-frontend-design/SKILL.md) for product UI; this skill covers video composition and rendering.

## Workflow

1. Inspect the existing project, lockfile, Remotion version, compositions, assets and user changes. Establish target duration, FPS, dimensions, output format and storyboard.
2. Select only the relevant official guide from [Remotion topic router](references/topic-router.md). Check installed API versions against current documentation before introducing APIs.
3. Create or update React compositions with deterministic frame-based animation, explicit scene boundaries and reusable components. Keep timing in frames and calculate seconds using FPS.
4. Verify licensed media, audio, fonts and map assets; prefer local project assets and ensure external assets are ready before render.
5. Use the existing package manager and project scripts. Preview with `npx remotion studio` in npm projects when available; do not install dependencies or start external services without authorization.
6. Check representative frames, scene boundaries, text overflow, captions, audio synchronization, layout and asset loading. Keep composition inputs and render settings explicit.
7. Render/export only when requested; inspect the CLI help for the installed version and verify the resulting file, format, dimensions and duration. Report render failures and retain useful diagnostics.

For detailed routes, example commands and validation, read [topic-router.md](references/topic-router.md). The official source is linked rather than copied because redistribution terms could not be confirmed.

## Constraints

- Preserve user edits and existing project structure; do not overwrite unrelated media or code.
- Avoid wall-clock randomness and nondeterministic CSS animations in rendered compositions; use frame-derived values or seeded randomness.
- Verify package compatibility and Remotion licensing for the intended deployment; do not assume that SDK usage or assets are universally free.
- Never upload private footage or provision paid rendering infrastructure without authorization.

## Output contract

Return a Remotion Handoff with composition IDs, FPS, dimensions, duration, changed files, preview and frame checks, asset/license considerations, render command and output verification if requested, and unresolved limitations.
