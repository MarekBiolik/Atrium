# Glossary

| Term | Meaning |
|------|---------|
| **Atrium** | The shell web app: one installable PWA, one Supabase Auth session, shared visual tokens. Domain features live elsewhere and plug in later as packages. |
| **Shell** | Auth, session glue, navigation chrome, PWA hosting — not household budget logic or gym domain. |
| **Soft Balance** | Light-mode visual style: warm off-white, sage accent, calm spacing. |
| **Gym OLED** | Dark-mode visual style from GymManager tokens: near-black surfaces, orange primary, electric-blue secondary. |
| **Profile** | App row keyed by `auth.users.id` with timestamps only (no email/name/avatar copies). |
| **Family repo** | Separate product repository (e.g. BudgetManager, GymManager) that may later publish a web package pinned by tag into Atrium. |
