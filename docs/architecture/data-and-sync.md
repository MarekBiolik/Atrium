# Data and sync

## Source of truth

Postgres in a **dedicated Atrium Supabase project**. Do not reuse the BudgetManager project for the shell — household budget tables stay there until a later migration plan.

## Shell tables

| Table | Scope | Notes |
|-------|-------|-------|
| `profiles` | `auth.uid()` owner | `id`, `created_at`, `updated_at` only |

No email, display name, or avatar columns. Prefer preferences that are not identifying if added later.

## Sync

Online-first via `supabase-js`. No offline write queue in the shell scope.

## Later families

Budget household, gym nutrition, and other domain schemas remain owned by family repos. When integrated, Atrium applies their migrations from the pinned tags that built the UI.
