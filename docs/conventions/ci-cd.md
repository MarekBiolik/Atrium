# CI / CD

- Keep CI thin until the Vite app exists: typecheck and lint on `apps/web`
- Deploy static hosting from the shell build only
- Family package pins change only via shell `package.json` + lockfile PRs
