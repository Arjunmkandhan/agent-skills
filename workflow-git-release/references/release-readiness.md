# Release Readiness

State the artifact/version, scope, compatibility effect, database/configuration/feature-flag changes, validation, dashboards/alerts to watch, rollout stages, owner, and a tested rollback or mitigation path.

If a migration cannot be safely reversed, document the data-repair path and the deployment order that preserves compatibility. Do not call a release reversible merely because Git history can be reverted.
