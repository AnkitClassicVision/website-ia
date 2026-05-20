# Design Direction Sprint (1‑Page Demos)

Goal: help a stakeholder choose an opinionated, “Top 1%” visual direction quickly via 3 distinct one‑page demos (clickable), without falling into generic AI aesthetics.

## Inputs (provide all that exist)
- `brand_kit.json` (logo, colors, fonts) or brand guidelines
- `content_inventory.json` (copy + proof snippets to seed sections)
- `target_ia.json` (approved pages + required elements)
- `target_navigation.json` (approved nav to implement)
- Do/Don’t guardrails + compliance constraints
- Design taste capture (from `templates/design_taste_capture.template.md`)

## Output (what to generate)
Generate **3 distinct one‑page homepage demos**: A / B / C.

Each demo must be:
- A single page that feels designed (not templated).
- Built as a **working HTML/CSS(/JS)** prototype (or equivalent clickable preview).
- Mobile + desktop responsive.
- WCAG-aware (contrast, focus states, reduced motion support).

### Each demo must include (minimum)
- Header + navigation **matching `target_navigation.json`** (desktop + mobile pattern)
- Hero (H1 + subhead + primary CTA)
- One services/offer section
- One proof section (reviews, credentials, outcomes)
- One conversion section (contact/booking CTA)
- Footer (links + NAP placeholder)

### “Signature” nuance requirement (avoid AI look)
Each demo must include **1–2 memorable nuances**, e.g.:
- A typographic moment (unexpected scale, editorial rhythm, crafted letterspacing)
- A subtle texture system (grain/noise, pattern, linework) that matches the brand
- A deliberate motion system (one orchestrated entrance + refined hover states)
- A distinctive layout move (asymmetry, overlap, grid breaks) executed with restraint

## Recommendation format
For each demo (A/B/C), include:
- Name + 1‑sentence thesis (“why this fits the brand”)
- What makes it feel “Top 1%” (2–4 bullets)
- Risks / when not to choose it (1–2 bullets)

## Acceptance criteria (must pass)
- Stakeholder can choose one direction without reading a long doc.
- The chosen direction is explicit: typography, color roles, layout, motion, texture.
- Navigation matches `target_navigation.json` (no “flat menu” shortcuts).

