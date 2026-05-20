# GROW v2 Astro Starter (Repo‑Based Blog)

This is a starter website scaffold for the GROW v2 process:
- **Astro** (static-first)
- **Repo-based blog** (Markdown in Git)
- **IA-enforced build** via `target_ia.json` + `target_navigation.json`
- **Validation scripts** to block “IA created but ignored” failures

## How to use

1) Copy this folder into a new repo (or make it your repo root).
2) Replace:
   - `target_ia.json`
   - `target_navigation.json`
3) Add blog posts under `src/content/blog/`.

## Commands

```bash
npm install
npm run dev
```

## IA enforcement (recommended)

```bash
# Validate IA completeness + research mapping + no cannibalization
npm run validate:target-ia

# Build + validate sitemap matches target_ia.json (allows /blog/* via collections prefix)
npm run validate
```

## What makes it “dynamic”

This is **build-time dynamic**:
- Add/remove pages by editing `target_ia.json`
- Update navigation by editing `target_navigation.json`
- Astro generates routes and the sitemap from those files on build

## Notes

- Set `SITE` env var for correct sitemap URLs (domain doesn’t matter for path validation).
  - Example: `SITE=https://example.com`

