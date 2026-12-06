# Clients

## Web

- Path: `apps/web/`
- Data: `supabase-js` only (`service_role` never in the browser)
- Auth: Google OAuth redirect via Supabase Auth
- Install: PWA (manifest + service worker as needed) hosted on Firebase Hosting
- Theme: OS `prefers-color-scheme` only — Soft Balance light, Gym OLED dark

## Not clients

Android, iOS, and desktop native apps are out of scope for Atrium. GymManager may keep native clients in its own repository against the same Supabase project later; they are not this PWA icon.

See [ADR 0001](../adr/0001-shell-pwa-one-supabase.md).
