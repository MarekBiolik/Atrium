# ADR 0001 — Shell PWA, one Supabase, no runtime plugins

- **Status:** accepted
- **Date:** 2026-03-29

## Context

Several personal web tools (budget, gym, later calendar and shopping) should share one Google sign-in and one phone icon. Separate Firebase Hosting apps would multiply icons and sessions. A monorepo of every product is undesirable; family code should stay in its own repositories.

## Decision

1. Ship **one React PWA** from this repository as the only user-facing web deploy.
2. Use **one Supabase project** for Atrium Auth and shell tables.
3. Domain families remain in separate repos and will enter later as **pinned package releases** consumed at build time — not as separately hosted PWAs.
4. Do **not** build runtime plugins, module federation, or cross-origin iframes for modules.

## Alternatives

1. Separate PWA per family — rejected: multiple icons and OAuth allow-lists.
2. Monorepo of shell + all families — rejected: coupling and release noise across products.
3. Runtime plugin loader — rejected: CSP, versioning, and auth complexity without gain for a small personal catalog.

## Consequences

Positive: one install surface and one Auth session. Negative: shell must pin and redeploy to pick up family releases; migration history for domain SQL must be coordinated at deploy time later.
