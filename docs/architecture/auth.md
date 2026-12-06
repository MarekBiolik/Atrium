# Authentication

## Goal

Members sign in with Google and recover access on any device. Minimum PII in app tables.

## Decision

| Element | Choice |
|---------|--------|
| IdP | Google (web) |
| Session | Supabase Auth JWT |
| App profile | `profiles.id` = `auth.users.id`; no email/name/avatar copied into app tables |
| Access | Owner RLS on `profiles`; household and domain sharing stay in family repos |

## Happy path

1. Open HTTPS URL → Sign in with Google
2. Trigger creates `profiles` row for `auth.uid()`
3. Subsequent requests carry JWT; RLS allows only that user’s profile

## Keys

| Key | Where |
|-----|-------|
| anon + project URL | Client `.env.local` / Hosting env (not committed) |
| service_role | Never in clients or git |
| OAuth client secrets | Supabase / Google Cloud consoles |

See [ADR 0002](../adr/0002-supabase-google-minimum-pii.md).
