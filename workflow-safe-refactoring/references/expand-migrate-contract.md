# Expand -> Migrate -> Contract Guide

## Incremental decomposition

~~~text
Expand: introduce new boundary beside old implementation
  Controller -> OldService
  Controller -> NewService -> Repository / Validator

Migrate: switch callers in small verified groups
  Caller A -> NewService
  Caller B -> OldService

Contract: remove old path after caller inventory reaches zero
  Controller -> NewService -> Repository / Validator
~~~

## Safe seam extraction

- Isolate nondeterministic dependencies such as clocks, random generators, filesystem, network, and environment variables behind narrow interfaces.
- Extract pure business rules from I/O orchestration first and cover them with fast tests.
- Keep automated symbol renames or file moves separate from manual logic changes when that improves reviewability.
- Check reflection, dependency injection, serialization, configuration, scripts, and external consumers—not only static references.

## Stop conditions

Stop and report when a latent bug is discovered that callers may rely on, characterization tests reveal undocumented behavior, a public contract must change, or an intermediate state cannot remain buildable. Resolve behavior changes in a separate decision/change.