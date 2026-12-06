# Coding standards

- TypeScript strict; prefer explicit types at module boundaries
- Thin React UI — no parallel domain layer for shell concerns
- English identifiers, comments, and logs; Polish only in user-visible UI copy
- Never commit secrets; never ship `service_role` to the browser
- Theme and brand colors only via CSS variables synced from `design/tokens/`
