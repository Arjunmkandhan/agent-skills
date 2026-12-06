# Oxlint migration reference

## Cloudflare preset

The upstream `@cloudflare/oxlint-config` README documents two supported paths.

Standalone Oxlint uses the package preset and explicitly supplies its environment and ignore patterns:

```ts
import cloudflare from '@cloudflare/oxlint-config';
import { defineConfig } from 'oxlint';

export default defineConfig({
  extends: [cloudflare],
  env: cloudflare.env,
  ignorePatterns: cloudflare.ignorePatterns,
});
```

Vite+ uses the `@cloudflare/oxlint-config/vite-plus` entrypoint in the Vite+ config. Do not mix the standalone and Vite+ setup paths.

Always verify current versions and Node requirements from the package README before installing. The upstream README has documented Node 22.18+ on the 22.x line or Node 24+ for TypeScript config loading; these requirements may change.

## Important behavior documented upstream

- Keep a TypeScript compiler/type-check command: Oxlint does not report compiler errors by default unless type checking is configured.
- Enabled preset rules are errors; do not assume category membership alone enables new rules after an Oxlint upgrade.
- `@ts-ignore` is disallowed by the preset; use a justified, described `@ts-expect-error` when necessary.
- Promise-returning callbacks where void is expected may be flagged. Handle rejections explicitly.
- Empty interfaces, `eval`, and self-imports are reported.
- Test-file overrides may intentionally relax selected type-safety rules. Preserve or refine these deliberately rather than applying them globally.
- `no-console` may apply to scripts; add a scoped override only where logging is intentional.

## Safe migration sequence

1. Capture baseline lint and type-check results.
2. Adopt the preset while temporarily disabling newly failing rules.
3. Confirm a passing baseline and commit it.
4. Enable one rule at a time, fix findings, run relevant tests/type checks, and commit each rule's changes.
5. Document any rule kept disabled and its narrowest valid scope.
6. Open one review with the baseline and rule commits; squash only after review.

The upstream package's `skills/migrate-oxlint-config/SKILL.md` is the detailed source workflow. This reference summarizes it for this repository's skill format.
