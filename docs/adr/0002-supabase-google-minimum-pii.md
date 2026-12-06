# ADR 0002 — Supabase, Google auth, minimum PII

- **Status:** accepted
- **Date:** 2026-03-29

## Context

The shell needs cloud Auth and a place for a thin profile without building social identity or email/password maintenance.

## Decision

1. Backend: **Supabase** (Postgres + Auth + RLS).
2. Provider: **Google** on web; session is the Supabase Auth JWT.
3. App `profiles` store only `id` and timestamps (plus future non-identifying prefs). Do not copy email, display name, or avatar into app tables.
4. Use a **new** Supabase project for Atrium. Do not attach the existing BudgetManager project until a dedicated data migration plan exists.

## Alternatives

1. Firebase Auth + Firestore — rejected for relational shell growth and family SQL later.
2. Email + password — rejected: higher maintenance.
3. Reuse BudgetManager Supabase — rejected: mixes household budget schema with shell ownership before cutover is designed.

## Consequences

Email remains in `auth.users` from the IdP. Operator must configure Google OAuth + Supabase redirect URLs for the Atrium origin.
