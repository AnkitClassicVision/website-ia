# WEBSITE REBUILD + GITHUB DEPLOYMENT (GROW v2)
## Repurpose the Old Site → Build the New Site → Ship via Private Repo

This document defines the v2 “build + ship” layer: **repurposing the old website**, creating a **migration/redirect map**, and pushing the redesigned site to a **private GitHub repo** for deployment.

---

## Outcomes (Definition of Done)
- New site built from `WEBSITE_DESIGN_PROCESS.md` outputs (tokens/templates/content populated).
- Site structure enforced by `target_ia.json` + `target_navigation.json` (routes + sitemap match the approved IA).
- Old → new **URL map** exists for all high‑value legacy URLs.
- 301 redirects implemented + spot‑tested.
- Repo is **private**, with a clean history and reproducible build.
- Deployment has **staging/noindex** until stakeholder approval, then launch.

---

## Step 0: Choose Build Target (Decision)
Choose one:
- **Astro (default)** — static-first, fast, excellent for content + blog
- Next.js (if you need app-like features, auth, or heavy dynamic pages)
- WordPress (if editing needs require it and client insists on WP)
- Webflow (if client insists on visual editor)
- Other (document why)

Record:
- Hosting target (Vercel/Netlify/WP host)
- CMS needs (none/headless/WP)
- Forms + booking integrations

If using Astro, start from `astro_starter/` (pre-wired `target_ia.json` + `target_navigation.json` + validators).

Clarify “dynamic”:
- **Option 1 (default)**: build-time dynamic (edit IA/content → rebuild/redeploy)
- **Option 2**: runtime dynamic (auth/dashboards/DB reads) → use Astro SSR adapter or Next.js

---

## Step 1: Repurpose Audit (What to Keep vs Replace)
From the old site (crawl + inventory):
- Keep: accurate NAP, key service descriptions, credentials, real photos, testimonials
- Replace: thin pages, duplicated content, low‑quality stock imagery, confusing navigation
- Fix: inconsistencies (NAP/hours/services) using canonical decisions from research

Output:
- `content_inventory.json` (from design process)
- If available: CMS/API export packaged for import (`cms_export/`, `content/`, `content_migration_manifest.json`)
- “Keep/Rewrite/Remove” list

---

## Step 2: URL + Content Mapping (Migration Map)

Create a table:
- Old URL
- New URL (from `target_ia.json` slugs)
- Keep/Rewrite/Remove
- Redirect type (301 / 410 / none)
- Notes (keyword intent, backlinks, traffic, internal links)

Rules:
- Preserve SEO equity: redirect every URL with backlinks/traffic/rankings.
- Avoid cannibalization: one primary keyword per page.
- If structure changes, update internal linking plan accordingly (and ensure the final build matches `target_ia.json`).

### Blog Migration Rules (If the legacy site has posts)
- Always include a blog/resources section in the new IA: `/blog` (index) + post template + collection prefix (e.g., `/blog/`).
- Prefer keeping existing post slugs when they have rankings/backlinks.
- If post URLs must change, create a 301 map for **every** legacy post URL → new post URL.
- Ensure categories/tags don’t create thin/duplicate pages (decide: indexable vs noindex).
- Update internal links from legacy posts to the new service/location pages (per the internal linking map).

---

## Step 3: Create Private GitHub Repo

Repo rules:
- Must be private (client projects are not public by default).
- Include README with build/deploy instructions.
- Include environment variable documentation (no secrets committed).

If using an agent toolchain, prefer using `/github-operations` to:
- Create the private repo
- Push initial commit
- Set branch protections (optional)

---

## Step 4: Build + QA (TOP 1% Gates)

Build:
- Apply design tokens + templates
- Populate with research‑driven content + VoC language
- Implement schema + canonical NAP + conversion elements

QA (must pass):
- Lighthouse performance ≥90
- Accessibility ≥95 (or document exceptions)
- Forms/calls working end‑to‑end
- Redirect map implemented + tested
- Sitemap + robots correct for staging vs production

---

## Step 5: Deploy (Staging → Launch)

Staging:
- Deploy from private repo
- Ensure **noindex** (robots + headers) until approval
- Stakeholder sign‑off on design/content/flows

Launch:
- Remove noindex controls (if approved)
- Implement DNS + SSL
- Submit sitemap in GSC
- Update GBP website link if changed

---

## Post‑Launch (First 14 Days)
- Monitor: GSC, GBP actions, conversions, CWV
- Fix: any redirect misses, 404s, tracking gaps
- Begin: GBP posts cadence + review engine SOP
