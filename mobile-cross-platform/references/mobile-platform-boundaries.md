# Platform Boundaries

Keep these policies explicit per platform: permission rationale and denial recovery, push/deep-link initialization, background execution limits, keyboard/safe area behavior, accessibility semantics, billing/identity SDK requirements, privacy declarations, signing, and store release configuration.

Cross-platform code should own product state and shared contracts. Platform adapters should own native SDK invocation, lifecycle callbacks, OS configuration, and device-specific presentation behavior.
