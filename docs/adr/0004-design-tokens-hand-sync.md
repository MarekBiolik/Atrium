# ADR 0004 — Design tokens hand-sync

- **Status:** accepted
- **Date:** 2026-03-29

## Context

Area skill `design-tokens` requires a pipeline profile. A Style Dictionary generator is unnecessary for a single web client at the start. Light and dark must both live in the SSOT.

## Decision

`pipeline: hand-sync`. Edit `design/tokens/` SSOT (light Soft Balance + dark Gym OLED), then sync CSS variables under `apps/web/` by hand. Category/data colors that are not theme roles stay out of the shell chrome tokens.

## Alternatives

1. Full generator + CI regen gate — deferred until hand-sync hurts or a second client consumes the same SSOT from this repo.

## Consequences

Do not hardcode brand palette hex in components; bind to synced CSS variables. Profile: `.cursor/profiles/design-tokens.md`.
