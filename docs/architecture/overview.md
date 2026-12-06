# Architecture — overview

## Idea in one sentence

A React PWA on Firebase Hosting talks to **Supabase** (Auth + Postgres + RLS) for a shared shell; domain families stay in other repos and join later as pinned packages.

## Diagram

```mermaid
flowchart TB
  phone[PhonePWA]
  host[FirebaseHosting]
  spa[ReactSPA]
  auth[SupabaseAuth]
  db[PostgresRLS]
  phone --> host
  host --> spa
  spa --> auth
  spa --> db
```

## Layers

| Layer | Responsibility | Does not do |
|-------|----------------|-------------|
| Web UI (`apps/web/`) | Presentation, session glue, shell chrome | Security boundary, domain ledgers |
| Design tokens (`design/tokens/`) | Soft Balance light + Gym OLED dark SSOT | Screens |
| Postgres + RLS | Persistence, profile isolation | UI |
| Supabase Auth | Google identity, JWT session | App profile fields beyond id |

## Target layout

```
Atrium/
  apps/web/           # React + Vite + supabase-js
  design/tokens/      # visual SSOT (hand-sync)
  supabase/           # profiles migrations + RLS
  docs/
  .cursor/profiles/
  GLOSSARY.md
  AGENTS.md
```

## Principles

1. One PWA origin — one icon, one Auth redirect allow-list
2. RLS first — strangers with the link see nothing
3. Thin UI — no parallel TypeScript domain layer for future family packages
4. Docs before deep code; ADRs for irreversible choices
5. Family repos publish packages; Atrium pins tags and remains the only deploy
