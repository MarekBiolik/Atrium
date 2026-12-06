# Visual style (web)

Atrium uses **two moods**, selected only by the OS (`prefers-color-scheme`):

| Mode | Style | Intent |
|------|--------|--------|
| Light | Soft Balance | Warm off-white, sage accents, generous space, soft card shadow |
| Dark | Gym OLED | Near-black blocks, orange primary, electric-blue secondary, no glass |

Values live in `design/tokens/color.json` and are hand-synced into `apps/web` CSS variables. Do not hardcode brand palette hex in components.

## Type

- **Manrope** — headings and large figures
- **Inter** — body and controls

Fonts ship via `@fontsource/*` packages (bundled at build time; no runtime CDN).

## Contrast notes

Soft Balance marketing muted `#84918A` fails AA at small sizes; SSOT uses `#5C6A63`. Sage buttons use graphite `onAccent` (`#26332E`), not white.
