# Remotion topic router

Official source: https://github.com/remotion-dev/skills
Official documentation: https://www.remotion.dev/docs/agents/skills

Use the official guide matching the task rather than loading the entire collection. These are external references, not locally vendored upstream files. If offline, use the parent skill and report missing API details.

| Task | Official specialized skill | What to check |
| --- | --- | --- |
| General routing | [remotion-best-practices](https://github.com/remotion-dev/skills/tree/main/skills/remotion-best-practices) | Choose relevant guides and preserve project changes |
| New project or composition | [remotion-create](https://github.com/remotion-dev/skills/tree/main/skills/remotion-create) | Project setup, scene layout, target format |
| React video markup | [remotion-markup](https://github.com/remotion-dev/skills/tree/main/skills/remotion-markup) | Composition registration, sequencing, media, animations, effects, typography |
| Studio preview | [remotion-studio](https://github.com/remotion-dev/skills/tree/main/skills/remotion-studio) | Preview server, composition selection, visual checks |
| Render and export | [remotion-render](https://github.com/remotion-dev/skills/tree/main/skills/remotion-render) | Render options, stills, alpha video, editable timeline export |
| Animated geographic data | [remotion-maps](https://github.com/remotion-dev/skills/tree/main/skills/remotion-maps) | Projection, routes, maps, geographic data and provider terms |
| Reusable elements | [remotion-elements](https://github.com/remotion-dev/skills/tree/main/skills/remotion-elements) | Component sources, compatibility, editable properties |
| Subtitles and captions | [remotion-captions](https://github.com/remotion-dev/skills/tree/main/skills/remotion-captions) | Timing, transcription, SRT import, text layout |
| Video application architecture | [remotion-saas](https://github.com/remotion-dev/skills/tree/main/skills/remotion-saas) | Player, render service, deployment, costs and job lifecycle |
| Editable compositions | [remotion-interactivity](https://github.com/remotion-dev/skills/tree/main/skills/remotion-interactivity) | Studio editing, timeline and property controls |
| Current APIs | [remotion-docs](https://github.com/remotion-dev/skills/tree/main/skills/remotion-docs) | Version-specific API and package documentation |
| Remotion licensing | [remotion-license](https://github.com/remotion-dev/skills/tree/main/skills/remotion-license) | Applicable terms, team/project requirements and explicit approval for payments |
| Package upgrades | [remotion-upgrade](https://github.com/remotion-dev/skills/tree/main/skills/remotion-upgrade) | Compatible package versions, migrations and regression checks |
| Media inspection and editing | [remotion-multimedia](https://github.com/remotion-dev/skills/tree/main/skills/remotion-multimedia) | Audio duration, dimensions, metadata and browser media processing |

## Execution checks

- Inspect project scripts and lockfiles first. For npm projects with Remotion already installed, `npx remotion studio` opens the preview. For export inspect `npx remotion render --help`, then use the actual entrypoint, composition ID and requested output path.
- Test frame 0, last frame, scene transitions and frames with long text. Verify the output exists and use existing media inspection tools for metadata where available.
- If the user specifically wants the official upstream skills installed in a project, the upstream README documents `npx remotion skills add` or `npx skills add remotion-dev/skills`. Confirm package installation authorization before running.

## Provenance

The official Remotion skills repository was inspected; no root license file was listed. This is an independently written workflow and link-based router, not a copy of its skill collection. Recheck source availability and license before any future vendoring.
