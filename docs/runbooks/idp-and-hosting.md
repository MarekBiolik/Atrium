# Operator: IdP and hosting

Human steps to enable live Google login and Firebase Hosting for Atrium.

1. Create a **new** Supabase project for Atrium (do not reuse BudgetManager’s project).
2. Copy Project URL + anon key into `apps/web/.env.local` from `.env.example`.
3. Enable Google provider in Supabase Auth; add redirect URL `https://<hosting-domain>/` and local `http://localhost:5173/`.
4. Create Google Cloud OAuth web client; paste client id/secret into Supabase.
5. Create Firebase project; `firebase deploy --only hosting` using `firebase.json` once the web app exists.
6. Add the Hosting URL to the Supabase Auth allow-list.

Never put `service_role` in the web app or git.
