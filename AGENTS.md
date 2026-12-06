# Agent steering — Atrium

## Delivery

**issue → branch + PR → focused commits → merge** via Ultron skills `workflow`, `commit`, and `pr` (`type(#ISSUE): subject`). Public artifacts in English.

## Domain docs

Root `GLOSSARY.md` and `docs/adr/`. Keep docs as current state only.

## Area skills

Web-only product. Load profiles under `.cursor/profiles/` before area skills (`supabase-db`, `web-react`, `qa-testing`, `design-tokens`, `ui-ux`). Do **not** load Android, iOS, KMP, or `platform-delivery` for this repo.

## Product shape

Atrium is the **shell PWA**: Google sign-in, system theme, shared tokens. Domain families (budget, gym, …) stay in their own repos and enter later as pinned releases. Do not invent module catalogs or runtime plugins in this repo until that integration plan exists.
