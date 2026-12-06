# ADR 0003 — System theme: Soft Balance + Gym OLED

- **Status:** accepted
- **Date:** 2026-03-29

## Context

Light and dark should feel like two intentional moods, not a single palette dimmed. The user wants the phone/browser setting to choose the mood — no in-app toggle and no theme preference stored on the profile.

## Decision

1. Theme source: **`prefers-color-scheme`** and `color-scheme: light dark` only.
2. Light mood: **Soft Balance** (warm off-white, sage accent, soft card shadow).
3. Dark mood: **Gym OLED** (near-black surfaces, orange `#FF6B35`, electric blue `#00D4FF`) from GymManager token values.
4. Shared typefaces: **Manrope** for headings and large figures, **Inter** for UI — local font files, not a runtime CDN.
5. Do not store theme choice in `profiles` or localStorage as a product preference.

## Alternatives

1. In-app light/dark toggle — rejected by product choice.
2. Neon / brass / phosphor dark candidates — rejected after visual comparison.
3. Soft Balance alone for both modes — rejected: dark must stay vivid.

## Consequences

`theme-color` and PWA chrome must also follow media queries. Contrast fixes for Soft Balance secondary text are part of the token SSOT (use darker muted text than the marketing hex when AA requires it).
