# WORLD-CLASS WEBSITE DESIGN PROCESS
## From Existing Site to New Design with Brand Preservation

> **Synthesized from**: Claude Code Research, OpenAI Codex Analysis, Google Gemini Analysis
> **Skills Used**: `/frontend-design`, `/audit-website`, `/perplexity`

---

## EXECUTIVE SUMMARY

This process transforms an existing local business website into a modern, high-converting design while preserving brand identity. It extracts colors, logos, fonts, and content from the existing site, presents 16 curated design styles, and generates a new site populated with existing information.

---

## PHASE 0: REQUIRED INPUTS

### Input Validation Gate

**The design process CANNOT start until all REQUIRED inputs are collected.**

---

### REQUIRED INPUTS (Blocking - Must Have to Start)

```
┌─────────────────────────────────────────────────────────────────┐
│                    REQUIRED INPUT CHECKLIST                      │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  SOURCE WEBSITE:                                                 │
│  ☐ Existing Website URL (live, accessible)                      │
│       Example: "https://classicvisioncare.com"                  │
│  ☐ Access Level: [Public / Admin Access / Staging Export]      │
│                                                                  │
│  BUSINESS IDENTITY:                                              │
│  ☐ Business Name (legal + DBA)                                  │
│  ☐ Business Type/Vertical (from list below)                     │
│       Options: Medical/Dental/Optometry, Legal/Accounting,      │
│       Home Services, Retail, Restaurant, Beauty/Spa,            │
│       Fitness, Real Estate, Automotive, Nonprofit, Education,   │
│       Tech/IT Services                                           │
│                                                                  │
│  CONVERSION GOAL:                                                │
│  ☐ Primary Action: [Calls / Form Fills / Bookings / Store Visit]│
│                                                                  │
│  MUST-KEEP FACTS (Non-Negotiables):                             │
│  ☐ Business Name (exact)                                         │
│  ☐ Address(es)                                                   │
│  ☐ Phone Number(s)                                               │
│  ☐ Hours of Operation                                            │
│  ☐ Key Services List                                             │
│  ☐ Licenses/Credentials (if applicable)                         │
│                                                                  │
│  TECHNICAL TARGET:                                               │
│  ☐ Output Platform: [Astro (default) / Next.js / WordPress / Webflow / Other] │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘

VALIDATION RULE: Process BLOCKED if any REQUIRED field is empty.
```

---

### REQUIRED INPUTS (Strategy + IA - Must Have to Start)

> **NON‑NEGOTIABLE**: The new website is built from the **approved Target IA**, not copied from the legacy navigation.

**Required artifacts:**
- Approved strategy contract: `STRATEGIC_PLAN.md` (includes IA/Page Map + priorities)
- Research Deliverable 5: Website Blueprint (sitemap visual + page briefs + internal linking map)
- `target_ia.json` (machine-readable page inventory with IDs + slugs)
- `target_navigation.json` (the navigation to implement, derived from `target_ia.json`)

**VALIDATION RULE:** Process BLOCKED if these are missing. If IA changes after Phase 0, you must update `target_ia.json`, `target_navigation.json`, and the redirect map before continuing.

---

### OPTIONAL INPUTS (Enhance Quality)

| Input | Purpose | Default If Missing |
|-------|---------|-------------------|
| Brand Guidelines PDF | Official colors/fonts | Extract from site |
| Logo Files (SVG/PNG) | High-quality logo | Extract from site |
| Photo Library | Original images | Use site images |
| Compliance Requirements | HIPAA, ADA, Bar rules | Assume WCAG AA |
| Integrations Needed | Booking, CRM, payments | None |
| Approval Path | Who signs off | Single stakeholder |

---

## PHASE 1: SITE CRAWL & ASSET EXTRACTION

### Step 1.1: Site Crawl

**Goal**: Capture the current site's structure, assets, and rendered styling.

#### Process
```
CRAWL EXECUTION:
├── Headless browser render (Puppeteer/Playwright)
│   ├── Captures JS-driven styling
│   ├── Computed CSS values
│   └── Responsive screenshots (mobile + desktop)
├── Static fetch for raw CSS/HTML
├── Sitemap.xml parsing
└── Top navigation link following
```

#### Deliverables
- `crawl_manifest.json` - Site structure
- Asset bundle (HTML, CSS, images, fonts)
- Screenshots per unique template

#### Definition of Done

| Criterion | Threshold | Validation |
|-----------|-----------|------------|
| Pages captured | ≥ 90% of top-nav pages | Crawl log review |
| Screenshots taken | 1 per unique template | Screenshot count |
| Hard failures | 0 without documented reason | Error log |
| Assets downloaded | ≥ 80% of images | Asset manifest |

#### Quality Gate: Step 1.1 → Step 1.2

```
☐ CHECK 1: Crawl Completeness
   - ≥90% top-nav pages captured
   - 0 hard failures (DNS/TLS/403) without documented reason
   - Sitemap structure documented

☐ CHECK 2: No Blockers
   - No login walls preventing capture
   - If blocked: Request admin access or staging export

BOTH CHECKS MUST PASS TO PROCEED
```

---

### Step 1.2: Brand Asset Extraction

**Goal**: Extract colors, logo, fonts, and brand elements with confidence scores.

#### Logo Detection Process
```
LOGO DETECTION (Ranked Heuristics):
├── Search locations (priority order):
│   ├── <header> area
│   ├── img[alt*=logo]
│   ├── Elements with id/class containing "logo" or "brand"
│   ├── Homepage link wrappers
│   ├── SVG elements in header
│   ├── og:image meta tag
│   ├── apple-touch-icon
│   └── Favicon/manifest
├── Scoring features:
│   ├── Position (top-left = higher score)
│   ├── Links to homepage
│   ├── File type (SVG preferred)
│   ├── Resolution (≥256px wide)
│   ├── Transparency (PNG/SVG with alpha)
│   └── Repeated usage across pages
└── Output: ranked candidates with confidence scores
```

#### Color Palette Extraction
```
COLOR EXTRACTION:
├── Parse CSS for:
│   ├── CSS custom properties (--primary-color, etc.)
│   ├── Color literals (hex, rgb, hsl)
│   └── Background/border/text colors
├── Normalize to single color space (OKLCH)
├── Cluster similar colors (k-means/DBSCAN)
├── Validate against rendered screenshots
├── Assign roles by usage context:
│   ├── Button backgrounds → primary/accent
│   ├── Large surfaces → background
│   ├── Body text → text color
│   ├── Links/CTAs → accent
│   └── Secondary elements → secondary
└── Output: 5-role palette with confidence
```

#### Font Extraction
```
FONT EXTRACTION:
├── Gather computed font-family from:
│   ├── Body text
│   ├── H1/H2/H3 headings
│   ├── Navigation
│   └── Buttons/CTAs
├── Map to loaded webfonts:
│   ├── CSS @font-face declarations
│   ├── Network requests (fonts.googleapis.com, etc.)
│   └── Font file downloads
├── Determine heading vs body distinction
├── Output fallback stacks
└── Flag if font is proprietary/unavailable
```

#### Deliverables
```json
{
  "brand_kit": {
    "logo_candidates": [
      {
        "url": "https://...",
        "dimensions": "400x120",
        "format": "SVG",
        "transparency": true,
        "confidence": 0.95,
        "source": "header img.logo"
      }
    ],
    "colors": {
      "primary": { "hex": "#1a5f7a", "confidence": 0.92 },
      "secondary": { "hex": "#f5f5f5", "confidence": 0.88 },
      "accent": { "hex": "#e67e22", "confidence": 0.85 },
      "background": { "hex": "#ffffff", "confidence": 0.95 },
      "text": { "hex": "#333333", "confidence": 0.90 }
    },
    "typography": {
      "heading_font": { "family": "Montserrat", "confidence": 0.88 },
      "body_font": { "family": "Open Sans", "confidence": 0.92 },
      "fallback_stack": "system-ui, -apple-system, sans-serif"
    },
    "missing_items": [],
    "low_confidence_items": []
  }
}
```

#### Definition of Done

| Criterion | Threshold | Validation |
|-----------|-----------|------------|
| Logo detected | ≥ 1 candidate ≥ 256px wide with confidence ≥ 0.70 | Logo check |
| Colors extracted | 5-role palette with primary confidence ≥ 0.70 | Palette review |
| Fonts identified | Primary font with confidence ≥ 0.70 | Font check |
| Heading/body distinction | Detected or confirmed "same" | Typography review |

#### Quality Gate: Step 1.2 → Step 1.3

```
☐ CHECK 1: Logo Quality
   - ≥1 logo candidate with confidence ≥ 0.70
   - If confidence < 0.60: Request user upload

☐ CHECK 2: Color Quality
   - Primary color confidence ≥ 0.70
   - If < 0.60: Request user confirmation

☐ CHECK 3: Font Quality
   - Primary font confidence ≥ 0.70
   - If < 0.60: Request user confirmation

IF ANY CHECK FAILS: Pause and request manual input
```

---

### Step 1.3: Content & Image Inventory

**Goal**: Extract usable content blocks and image library with metadata.

#### Content Extraction
```
CONTENT EXTRACTION:
├── Per page:
│   ├── Page title
│   ├── H1-H6 hierarchy
│   ├── Section blocks (with semantic roles)
│   ├── CTAs (text + destination)
│   ├── FAQs (detect Q&A patterns)
│   ├── Testimonials (detect quote patterns)
│   └── Structured data (schema.org)
├── Business facts normalization:
│   ├── NAP (Name, Address, Phone)
│   ├── Hours of operation
│   ├── Services list
│   └── Staff/team information
└── Output: content_inventory.json
```

#### Image Library
```
IMAGE EXTRACTION:
├── Sources:
│   ├── <img> tags
│   ├── <picture> srcset
│   ├── CSS background-image
│   └── Inline SVGs
├── Filter: Exclude < 50x50px (icons/tracking pixels)
├── Download at highest resolution (srcset parsing)
├── Classify by role:
│   ├── Hero images
│   ├── Team photos
│   ├── Gallery/portfolio
│   ├── Service illustrations
│   └── Background/decorative
└── Output: image_library.json with metadata
```

#### Definition of Done

| Criterion | Threshold | Validation |
|-----------|-----------|------------|
| NAP extracted | Confidence ≥ 0.95 OR marked "needs confirmation" | NAP review |
| Services coverage | ≥ 80% of service headings captured | Service list |
| Images captured | ≥ 80% of on-page images at best resolution | Image manifest |
| Content blocks | All scoped pages parsed | Content inventory |

#### Quality Gate: Step 1.3 → Step 1.4

```
☐ CHECK 1: Asset Completeness
   - Logo + colors + fonts extracted with acceptable confidence
   - All low-confidence items flagged

☐ CHECK 2: Content Completeness
   - NAP verified or confirmed
   - Services list captured
   - Images downloaded

☐ CHECK 3: No Conflicts
   - Facts consistent across pages
   - If conflicts: Stakeholder confirms source of truth

ALL 3 CHECKS MUST PASS TO PROCEED
```

---

### Step 1.4: Legacy Navigation Extraction (Migration Input)

**Goal**: Capture the legacy site's complete navigation hierarchy (dropdowns, footer, mobile pattern) so nothing important is accidentally dropped during migration.

> **IMPORTANT**: `navigation_inventory.json` is a **legacy input** (what exists today). The **target** navigation comes from `target_navigation.json` (derived from `target_ia.json`).

#### Navigation Extraction Process
```
NAVIGATION EXTRACTION:
├── Header Navigation:
│   ├── Primary nav items (top-level links)
│   ├── Dropdown/submenu children (hierarchical structure)
│   ├── Utility nav (login, portal, language)
│   └── Mega-menu sections (if applicable)
├── Footer Navigation:
│   ├── Column groupings
│   ├── Link lists per column
│   └── Legal/utility links
├── Mobile Navigation:
│   ├── Pattern used (hamburger, accordion, tab bar)
│   ├── All sections accessible
│   └── Touch target compliance
├── Source of Truth:
│   ├── Parse crawl_manifest.json for hierarchical structure
│   ├── Cross-reference with sitemap.xml (or sitemap-index.xml)
│   └── Validate against rendered navigation
└── Output: navigation_inventory.json
```

#### Deliverables
```json
{
  "header_nav": {
    "primary": [
      {
        "label": "Services",
        "href": "/services",
        "children": [
          {"label": "Comprehensive Eye Exams", "href": "/services/eye-exams"},
          {"label": "Contact Lens Fittings", "href": "/services/contact-lenses"},
          {"label": "Pediatric Eye Care", "href": "/services/pediatric"}
        ]
      },
      {
        "label": "About",
        "href": "/about",
        "children": [
          {"label": "Our Team", "href": "/about/team"},
          {"label": "Our Story", "href": "/about/story"}
        ]
      }
    ],
    "utility": [
      {"label": "Patient Portal", "href": "/portal"},
      {"label": "Pay Bill", "href": "/pay"}
    ]
  },
  "footer_nav": {
    "columns": [
      {
        "heading": "Services",
        "links": [
          {"label": "Eye Exams", "href": "/services/eye-exams"},
          {"label": "Glasses", "href": "/services/glasses"}
        ]
      }
    ],
    "legal": [
      {"label": "Privacy Policy", "href": "/privacy"},
      {"label": "Terms", "href": "/terms"}
    ]
  },
  "mobile_strategy": "accordion",
  "source_manifest_pages": 150,
  "nav_coverage_percent": 95,
  "validation": {
    "all_main_sections_present": true,
    "dropdown_children_match_manifest": true,
    "mobile_includes_all_sections": true,
    "max_click_depth": 3
  }
}
```

#### Definition of Done

| Criterion | Threshold | Validation |
|-----------|-----------|------------|
| Navigation hierarchy extracted | 100% of menu levels captured | Nav structure review |
| Dropdown structure documented | All parent-child relationships | Hierarchy check |
| Mobile nav strategy defined | Pattern documented | Mobile review |
| Footer nav extracted | All footer columns and links | Footer check |
| Coverage validated | ≥90% of manifest pages accessible via nav | Coverage calculation |

#### Quality Gate: Step 1.4 → Step 1.5

```
☐ CHECK 1: Navigation Completeness
   - All main sections from manifest present in header nav
   - Dropdown children match manifest hierarchy
   - Mobile nav includes all sections
   - Footer nav covers key pages
   - Click depth ≤3 for important pages

☐ CHECK 2: Navigation Inventory Complete
   - navigation_inventory.json created
   - Coverage ≥90% of crawl_manifest pages
   - Mobile strategy documented

☐ CHECK 3: Ready for Design
   - All Phase 1 deliverables complete (crawl, brand, content, navigation)
   - Low-confidence items flagged for user input

ALL 3 CHECKS MUST PASS TO PROCEED TO STEP 1.5
```

---

### Step 1.5: Target IA Spec + Target Navigation Spec (Enforcement Step)

**Goal**: Convert the approved Website Blueprint/Page Map into a **single source of truth** that design + build must follow.

#### Outputs (REQUIRED)
- `target_ia.json` — canonical page inventory (IDs + slugs + page-level requirements)
- `target_navigation.json` — canonical header/footer/mobile navigation to implement

**Templates:** `templates/target_ia.template.json`, `templates/target_navigation.template.json`

#### Rules (to prevent IA drift)
- **Source of truth**: `target_ia.json` (not `crawl_manifest.json`, not `navigation_inventory.json`)
- Legacy pages are handled via **redirects/mapping**, not by copying the old menu
- Any change to IA requires updating: `target_ia.json` + `target_navigation.json` + redirect map

**Automation (recommended):**
- Validate IA completeness (blog + research mapping): `python scripts/validate_target_ia.py --ia target_ia.json --require-blog --require-core-research --check-cannibalization`
- Validate the built sitemap against the IA: `python scripts/validate_ia.py --ia target_ia.json --sitemap sitemap.xml` (or `sitemap-index.xml` for Astro)

**Blogs + dynamic pages:** include `/blog` (and any category/tag indexes) in `target_ia.json` as pages, and represent posts as a collection via `collections[].slug_prefix` (e.g., `/blog/`). This keeps IA enforcement strict everywhere else while allowing many post URLs without listing each one.

**Default expectation:** include a blog/resources section unless it is explicitly out-of-scope in guardrails.

#### Definition of Done

| Criterion | Threshold | Validation |
|-----------|-----------|------------|
| IA exported | `target_ia.json` exists and matches approved blueprint | IA review |
| Navigation exported | `target_navigation.json` exists and matches approved IA | Nav review |
| Page completeness | Every page has `id`, `slug`, `type`, `h1`, `primary_cta` | Completeness check |
| URL decisions locked | Slugs approved (no “we’ll decide later”) | Stakeholder sign-off |

#### Quality Gate: Step 1.5 → Step 1.6

```
☐ CHECK 1: Legacy Capture Complete
   - crawl_manifest.json created
   - brand_kit.json created
   - content_inventory.json created
   - navigation_inventory.json created (legacy nav)

☐ CHECK 2: Target IA Locked
   - target_ia.json approved
   - target_navigation.json approved
   - Any legacy→target differences documented for redirects

☐ CHECK 3: Ready for Design
   - Low-confidence items flagged for user input
   - No unresolved conflicts in NAP/hours/services

ALL 3 CHECKS MUST PASS TO PROCEED TO STEP 1.6
```

---

### Step 1.6: CMS/Folder Content Export + Import Package (Migration + Blog)

**Goal**: Pull the legacy site's content via **API/export/folder** (when available) and convert it into an importable package for the new site (especially blog posts).

#### Content Export Sources (Priority Order)
```
CONTENT EXPORT SOURCES:
├── Admin export (preferred)
│   ├── WordPress: WXR XML export + REST API (for media if needed)
│   ├── Webflow: CMS export (CSV) + assets
│   ├── Headless CMS: REST/GraphQL export
│   └── Other platforms: documented export method
├── Repo/folder export (if source is in Git)
│   ├── Existing Markdown/MDX content folder
│   └── Static assets folder (images, PDFs)
└── No access (fallback)
    └── Crawl-based extraction + manual curation
```

#### Outputs (REQUIRED when migrating an existing site)
- `cms_export/` (raw exports, snapshots, API dumps)
- `content/` (normalized content ready for the new site: MD/MDX/JSON)
- `content_migration_manifest.json` (old URL/CMS ID → new slug, keep/rewrite/remove, redirect decision)

> Blog default: include `/blog` in `target_ia.json` and allow posts via `collections[].slug_prefix` (e.g., `/blog/`).

**Template:** `templates/content_migration_manifest.template.json`

#### Definition of Done

| Criterion | Threshold | Validation |
|-----------|-----------|------------|
| Export coverage | 100% posts/pages exported OR all high-value (traffic/backlinks) | Count + sampling |
| Slugs policy | High-value slugs preserved OR mapped with 301s | Manifest review |
| Media referenced | Featured images + key inline assets captured | Spot check |
| Manifest complete | Every imported item appears in manifest | Completeness check |
| Ready to build | Content is in the format the new site will consume | Build preview |

#### Quality Gate: Phase 1 Complete

```
☐ CHECK 1: Target IA + Nav Locked
   - target_ia.json approved (includes /blog)
   - target_navigation.json approved

☐ CHECK 2: Content Export Package Ready
   - cms_export/ exists (if platform export available)
   - content/ exists with normalized items
   - content_migration_manifest.json exists

☐ CHECK 3: Migration Safety
   - All legacy blog post URLs either preserved OR mapped to new slugs for redirects
   - Categories/tags indexing policy decided (indexable vs noindex)

ALL 3 CHECKS MUST PASS TO PROCEED TO PHASE 2
```

---

## PHASE 2: DESIGN STYLE SELECTION

### The 16 Design Styles

Based on the **Classic Vision Care Design Showcase**, these 16 styles are available:

| # | Style Name | Visual Characteristics | Best For |
|---|------------|----------------------|----------|
| 1 | **Refined Luxury** | Forest green, cream, gold; elegant optical boutique aesthetic; custom cursor, subtle animations | Medical, Dental, Optometry, High-end retail |
| 2 | **Dark Gold Premium** | Dark theme with gold accents; horizontal scrolling; animated iris graphics; dramatic | Legal, Financial, Luxury services |
| 3 | **Warm Editorial** | Terracotta/clay tones; magazine-inspired; soft rounded corners; approachable | Healthcare, Wellness, Consulting |
| 4 | **Neo-Brutalist** | Bold, raw aesthetic; chunky borders; clashing colors (yellow/blue/pink); sharp edges | Creative agencies, Tech startups, Bold brands |
| 5 | **Retro 70s** | Burnt orange, avocado green, mustard; sunburst patterns; wavy dividers; nostalgic | Vintage shops, Cafes, Creative businesses |
| 6 | **Glass Morphism** | Aurora gradients; frosted glass cards; floating blobs; soft glows; tech feel | Tech services, Modern startups, SaaS |
| 7 | **Japanese Minimal** | Extreme whitespace; delicate typography; subtle sage accents; zen-inspired | Wellness, Spas, Minimalist brands |
| 8 | **Editorial Forest** | Warm editorial; forest green/cream/gold; scroll animations; parallax; upscale | Professional services, Boutiques |
| 9 | **Art Deco Geometric** | Gold, black, cream; 1920s-30s glamour; sunburst patterns; chevrons | Luxury retail, Event venues, High-end services |
| 10 | **Soft Pastel** | Lavender, mint, blush; floating blobs; cloud-like elements; dreamy | Beauty, Spa, Children's services, Wellness |
| 11 | **Industrial Utilitarian** | Concrete grays, rust orange; blueprint-like; raw, functional | Construction, Manufacturing, Auto repair |
| 12 | **Cyberpunk Neon** | Hot pink, electric cyan; neon glows; glitch effects; holographic | Gaming, Tech, Night venues, Bold youth brands |
| 13 | **Scandinavian Nordic** | White, light wood, soft blue; clean functional minimalism; cozy hygge warmth | Home services, Modern retail, Furniture |
| 14 | **Memphis 80s** | Bold postmodern; clashing colors; geometric shapes; terrazzo; playful | Creative agencies, Youth brands, Fun retail |
| 15 | **Organic Natural** | Moss green, terracotta, sand; flowing organic shapes; botanical motifs | Landscaping, Florists, Eco-friendly brands |
| 16 | **Playful Toy-Like** | Bright primary colors; chunky 3D shapes; toy-like buttons; bouncy animations | Daycare, Pet services, Family entertainment |

---

### Style-to-Business Mapping

| Business Type | Recommended Styles (Top 3) |
|--------------|---------------------------|
| **Medical / Dental / Optometry** | 1 (Refined Luxury), 3 (Warm Editorial), 7 (Japanese Minimal) |
| **Legal / Accounting / Financial** | 2 (Dark Gold Premium), 9 (Art Deco), 8 (Editorial Forest) |
| **Home Services (HVAC/Plumbing/Roofing)** | 11 (Industrial Utilitarian), 13 (Scandinavian Nordic), 3 (Warm Editorial) |
| **Retail / Local Shops** | 1 (Refined Luxury), 13 (Scandinavian Nordic), 5 (Retro 70s) |
| **Restaurants / Hospitality** | 8 (Editorial Forest), 5 (Retro 70s), 9 (Art Deco) |
| **Beauty / Spa / Wellness** | 10 (Soft Pastel), 7 (Japanese Minimal), 15 (Organic Natural) |
| **Fitness / Sports** | 4 (Neo-Brutalist), 12 (Cyberpunk Neon), 11 (Industrial Utilitarian) |
| **Real Estate** | 1 (Refined Luxury), 8 (Editorial Forest), 6 (Glass Morphism) |
| **Automotive** | 11 (Industrial Utilitarian), 2 (Dark Gold Premium), 4 (Neo-Brutalist) |
| **Nonprofit / Community** | 3 (Warm Editorial), 15 (Organic Natural), 13 (Scandinavian Nordic) |
| **Education / Childcare** | 16 (Playful Toy-Like), 10 (Soft Pastel), 14 (Memphis 80s) |
| **Tech / IT Services** | 6 (Glass Morphism), 12 (Cyberpunk Neon), 7 (Japanese Minimal) |

---

### Style Selection Process

```
STYLE SELECTION WORKFLOW:
├── Step 1: Present all 16 styles as interactive previews
│   ├── Each preview uses SAME extracted content
│   ├── User compares DESIGN, not copy
│   └── Thumbnails + full-page previews available
├── Step 2: Highlight top 3 recommendations based on business type
├── Step 3: If unsure → run Design Direction Sprint (1-page demos)
│   ├── Build 3 distinct “homepage demos” (clickable)
│   ├── Each demo uses brand kit + Target IA navigation
│   ├── Each demo has a clear aesthetic thesis + signature micro-interactions
│   └── Stakeholder picks 1 direction
├── Step 4: User selects ONE style/direction
├── Step 5: Confirm selection before proceeding
└── Output: selected_style.json
```

#### Design Direction Sprint (1‑Page Demos) — When They Can’t Decide

**Goal**: Avoid generic AI aesthetics by forcing a real, opinionated design choice.

**Each demo must include (one page):**
- Header/nav (from `target_navigation.json`)
- Hero with CTA, one services section, one proof section, one conversion section, footer
- 1–2 “signature” nuances (micro-interactions, motion, texture, typography moments)

**Deliverables:**
- 3 demos (A/B/C): HTML/CSS prototypes or equivalent clickable previews
- Short rationale per demo: “why this fits the brand + differentiates”
- Stakeholder chooses 1 direction → proceed

#### Definition of Done

| Criterion | Threshold | Validation |
|-----------|-----------|------------|
| Previews generated | All 16 styles render correctly | Visual check |
| Mobile + desktop | Each preview works at both breakpoints | Responsive test |
| Content consistency | Same content in all 16 previews | Content audit |
| If undecided | 3 one-page demos produced and reviewed | Demo review |
| User selection | 1 style selected and confirmed | Selection record |

#### Quality Gate: Phase 2 → Phase 3

```
☐ CHECK 1: Preview Quality
   - All 16 styles render without errors
   - WCAG AA contrast met (4.5:1 body text)
   - Mobile responsive (no horizontal scroll at 320px)

☐ CHECK 2: Selection Confirmed
   - User selected 1 style
   - Selection recorded with timestamp

BOTH CHECKS MUST PASS TO PROCEED TO PHASE 3
```

---

## PHASE 3: DESIGN GENERATION

### Step 3.1: Design System Creation

**Goal**: Merge **extracted brand** + **selected style** into cohesive design system.

#### Using /frontend-design Skill

```
SKILL INVOCATION:
├── Input to /frontend-design:
│   ├── Selected style reference (from 16 options)
│   ├── Extracted brand kit (colors, logo, fonts)
│   ├── Content inventory (sections, CTAs, structure)
│   ├── **target_ia.json** (approved IA/page inventory) ← REQUIRED
│   ├── **target_navigation.json** (target nav to implement) ← REQUIRED
│   ├── navigation_inventory.json (legacy nav; migration/reference)
│   ├── crawl_manifest.json (reference for validation)
│   └── Business type context
├── Generation process:
│   ├── Create design tokens (colors, typography, spacing)
│   ├── Generate component library
│   ├── Build page templates with COMPLETE navigation
│   │   ├── Desktop: Dropdown menus for sections with children
│   │   ├── Mobile: Accordion/hamburger matching mobile_strategy
│   │   └── Footer: All columns and links from footer_nav
│   └── Apply brand + style fusion
└── Output: Complete design system + templates with full navigation
```

#### Navigation Requirements (MANDATORY)

Before creating any templates, analyze the navigation structure:

1. **Source of Truth**: Use `target_navigation.json` (derived from `target_ia.json`) for menu structure
2. **Desktop Navigation**:
   - Implement dropdown menus for sections with children
   - Hover states for dropdown triggers
   - Visual hierarchy matching site architecture
3. **Mobile Navigation**:
   - Follow the `mobile_strategy` from `target_navigation.json` (accordion/hamburger/tab)
   - All sections accessible within 2 taps
   - Touch-friendly targets (≥44px)
4. **Footer Navigation**:
   - Replicate column structure from `footer_nav`
   - Include all legal/utility links
5. **Current Page Indicators**:
   - Highlight active section in nav
   - Breadcrumbs on deep pages (depth ≥2)

**LEGACY NOTE**: Use `navigation_inventory.json` to ensure legacy pages are accounted for in the redirect/migration plan — not as the target menu.

**VALIDATION**: 100% of pages in `target_ia.json` exist and are reachable via navigation and/or internal links per the internal linking plan.

#### Deliverables
```json
{
  "design_tokens": {
    "colors": {
      "primary": "#1a5f7a",
      "secondary": "#f5f5f5",
      "accent": "#e67e22",
      "background": "#ffffff",
      "text": "#333333",
      "text-muted": "#666666"
    },
    "typography": {
      "heading_font": "Montserrat, system-ui, sans-serif",
      "body_font": "Open Sans, system-ui, sans-serif",
      "scale": {
        "h1": "3rem",
        "h2": "2.25rem",
        "h3": "1.75rem",
        "body": "1rem",
        "small": "0.875rem"
      }
    },
    "spacing": {
      "xs": "0.25rem",
      "sm": "0.5rem",
      "md": "1rem",
      "lg": "2rem",
      "xl": "4rem"
    },
    "radii": {
      "sm": "0.25rem",
      "md": "0.5rem",
      "lg": "1rem",
      "full": "9999px"
    }
  },
  "templates": [
    "Home",
    "Services",
    "About",
    "Contact",
    "Service Detail",
    "Location"
  ],
  "components": [
    "Header/Nav",
    "Hero",
    "Service Cards",
    "Testimonials",
    "Team Grid",
    "Contact Form",
    "Footer",
    "CTA Buttons"
  ]
}
```

#### Definition of Done

| Criterion | Threshold | Validation |
|-----------|-----------|------------|
| Tokens complete | All color, type, spacing, radii defined | Token review |
| Templates cover scope | All planned pages have templates | Template count |
| Token-driven | 100% templates use tokens (no hardcoded values) | Code review |
| CTA consistency | Max 1 primary + 1 secondary CTA style | Visual audit |

#### Quality Gate: Step 3.1 → Step 3.2

```
☐ CHECK 1: Design System Complete
   - All design tokens defined
   - Component library complete
   - Templates for all scoped pages

☐ CHECK 2: Brand Match
   - Designer confirms: "Matches extracted brand"
   - Colors/fonts correctly applied

☐ CHECK 3: Style Match
   - Designer confirms: "Matches selected style"
   - Visual language consistent with style choice

ALL 3 CHECKS MUST PASS TO PROCEED
```

---

### Step 3.2: Content Population

**Goal**: Populate templates with extracted (and corrected) content + images.

### Research Integration Gate (MANDATORY)

**Goal**: Ensure the first build uses the research outputs — not just “nice design”.

**Required research inputs (must exist before population starts):**
- Website Blueprint (page briefs + internal linking map + content calendar)
- Keyword Universe (primary keyword mapped per core page)
- VoC bank (verbatim phrases, objections, FAQs)
- Reviews insights (proof elements to feature)
- Citations/NAP canonical decisions

**Definition of Done (must be true for the first shipped pages):**
- Each core page (home + core services + locations) has:
  - primary keyword + intent
  - H1 + section outline from brief
  - ≥1 VoC phrase incorporated (headline/subhead/FAQ)
  - primary CTA placement per conversion plan
  - proof elements included (reviews/credentials/outcomes)
  - internal links implemented (per linking map)

#### Population Process
```
CONTENT POPULATION:
├── Source of truth:
│   ├── target_ia.json (what pages exist + required elements)
│   └── Website Blueprint briefs (what each page must say/do)
├── For each page in target_ia.json:
│   ├── Apply template type
│   ├── Populate sections (VoC, proof, FAQs, CTAs) per brief
│   └── Implement specified internal links
├── Hero Section:
│   ├── Highest resolution hero image
│   ├── H1 from `target_ia.json` (homepage entry)
│   └── Primary CTA
├── Services:
│   ├── Service cards from `target_ia.json` service pages
│   ├── Service detail pages from `target_ia.json` + page briefs (seeded from content inventory)
│   └── Icons/images per service
├── Blog / Resources:
│   ├── `/blog` index page from `target_ia.json` (if in scope)
│   ├── Post template (consistent typography + reading experience)
│   ├── Import posts from `content/` (from Step 1.6) and preserve or map slugs
│   └── Internal links from posts → service/location pages per linking plan
├── About:
│   ├── Business story content
│   ├── Team photos and bios
│   └── Credentials/certifications
├── Contact:
│   ├── NAP (verified)
│   ├── Hours
│   ├── Map embed
│   └── Contact form
├── Footer:
│   ├── NAP
│   ├── Quick links
│   └── Social links
└── Schema markup for all pages
```

#### Definition of Done

| Criterion | Threshold | Validation |
|-----------|-----------|------------|
| IA enforced | 100% `target_ia.json` pages exist (no missing slugs) | Route/sitemap diff |
| Research enforced | All core pages meet Research Integration Gate | Brief checklist |
| No placeholders | 0 "Lorem Ipsum" if source content > 500 words | Content scan |
| Images optimized | Hero images in WebP/AVIF + responsive sizes | Format check |
| Links working | 0 broken internal links | Link checker |
| CTAs present | Primary CTA on every top-level page | CTA audit |
| Phone clickable | All phone numbers use tel: links | Link check |
| Schema included | LocalBusiness schema on all pages | Schema validation |

#### Quality Gate: Phase 3 Complete

```
☐ CHECK 1: Content Accuracy
   - NAP verified correct
   - Hours accurate
   - Services list complete
   - Content owner sign-off

☐ CHECK 2: Technical Quality
   - 0 placeholder content
   - 0 broken links
   - Images optimized
   - Forms functional

☐ CHECK 3: Visual Quality
   - Matches brand identity
   - Matches selected style
   - Mobile responsive

ALL 3 CHECKS MUST PASS TO PROCEED TO PHASE 4
```

---

## PHASE 4: QA & LAUNCH

### TOP 1% QUALITY BENCHMARKS

> **These thresholds separate TOP 1% local business websites from the remaining 99%.**
> Source: Agent Team synthesis (Claude + Codex + Gemini, January 2026)

---

#### Performance Benchmarks (TOP 1% vs Average)

| Metric | TOP 1% Target | Average Site | How to Achieve |
|--------|---------------|--------------|----------------|
| **LCP** | ≤ 1.8s | 2.5-4s | Preload hero, optimize images, CDN |
| **INP** | ≤ 100ms | 200-500ms | Minimize JS, defer non-critical |
| **CLS** | ≤ 0.05 | 0.1-0.25 | Reserve image space, font-display |
| **Total Page Weight** | ≤ 800KB | 2-4MB | Compress, lazy-load, tree-shake |
| **JavaScript Size** | ≤ 100KB | 300KB+ | Bundle analysis, code splitting |
| **Time to First Byte** | ≤ 200ms | 500ms+ | Edge caching, CDN, server optimization |
| **First Contentful Paint** | ≤ 1.2s | 2-3s | Inline critical CSS, preconnect |

---

#### Conversion Benchmarks (TOP 1% vs Average)

| Metric | TOP 1% Target | Average Site | How to Achieve |
|--------|---------------|--------------|----------------|
| **Conversion Rate** | 3.5-7%+ | 1.5-2.5% | VoC copy, clear CTAs, trust signals |
| **Form Completion Rate** | 40-55% | 15-25% | Fewer fields, progress indicators |
| **Click-to-Call Rate (Mobile)** | 8-12% | 3-5% | Sticky header, prominent phone |
| **Bounce Rate** | ≤ 35% | 50-70% | Fast load, relevant content, clear path |
| **Pages per Session** | ≥ 3 | 1.5-2 | Internal linking, related services |
| **Avg Session Duration** | ≥ 3 min | 1-2 min | Engaging content, video, interactive |

---

#### Mobile Experience Benchmarks (TOP 1%)

| Element | TOP 1% Requirement | Why It Matters |
|---------|-------------------|----------------|
| **1-Tap Contact** | Phone clickable in hero AND sticky header | 60%+ traffic is mobile |
| **Tap Target Size** | ≥ 44×44px all interactive elements | Apple/Google HIG compliance |
| **Sticky Action Bar** | CTA visible at all scroll positions | Prevents navigation abandonment |
| **No Horizontal Scroll** | 0 at 320px viewport | Accessibility + UX |
| **Form Fields** | ≤ 4 visible without scroll | Mobile form completion |
| **Click-to-Call Hours Awareness** | Show "Call Now" vs "Leave Message" | Reduces frustration |

---

#### Trust Signal Benchmarks (TOP 1%)

| Element | TOP 1% Requirement | Average Site |
|---------|-------------------|--------------|
| **Review Display** | Live widget with recency (last 30-90 days) | Static "5 stars" badge |
| **Review Count Visibility** | Exact count + platform links | Hidden or vague |
| **Response Time Promise** | "We respond within [X] hours" displayed | No promise |
| **Guarantee Display** | Above-the-fold, specific language | Footer or missing |
| **Real Photos** | 100% staff/work photos, 0% stock | 50%+ stock |
| **Credentials** | Licenses, certifications with verification links | Text-only mention |
| **Social Proof Placement** | Near every CTA, not just testimonials page | Single testimonials section |

---

#### Psychological Triggers (TOP 1% Include, Most Miss)

| Trigger | Implementation | Impact |
|---------|----------------|--------|
| **Authority** | Credentials, media mentions, certifications above fold | +15-25% trust |
| **Social Proof** | Live review count, "X customers served this month" | +10-20% conversion |
| **Scarcity (Ethical)** | "3 appointments left this week" (if true) | +5-15% urgency |
| **Risk Reversal** | "100% satisfaction guarantee" with specifics | +10-20% conversion |
| **Reciprocity** | Free resource/guide/consultation offer | +5-10% engagement |
| **Commitment** | Multi-step forms, micro-commitments | +15-25% completion |

---

#### Micro-Interactions (TOP 1% Include, Most Miss)

| Element | Implementation | Standard State |
|---------|----------------|----------------|
| **Button Hover** | Color shift, subtle scale (1.02x), shadow lift | Flat color change |
| **Button Pressed** | Scale down (0.98x), shadow reduce | No feedback |
| **Button Loading** | Spinner/dots, disabled state, progress indicator | Nothing or freeze |
| **Button Success** | Checkmark animation, color change to green | Redirect only |
| **Form Validation** | Inline, real-time, helpful error messages | Submit-time only |
| **Scroll Indicators** | Progress bar, animated scroll prompts | None |
| **Image Loading** | Blur-up placeholder, skeleton screens | Empty space |

---

### Quality Assurance Checklist

#### Performance
| Metric | Target | Tool |
|--------|--------|------|
| Lighthouse Performance | ≥ 90 (TOP 1%: 95+) | Chrome DevTools |
| Lighthouse Accessibility | ≥ 95 (TOP 1%: 100) | Chrome DevTools |
| Lighthouse Best Practices | ≥ 90 (TOP 1%: 95+) | Chrome DevTools |
| Lighthouse SEO | ≥ 95 (TOP 1%: 100) | Chrome DevTools |
| LCP | ≤ 1.8s (TOP 1%: ≤1.5s) | PageSpeed Insights |
| CLS | ≤ 0.05 (TOP 1%: ≤0.03) | PageSpeed Insights |
| INP | ≤ 100ms (TOP 1%: ≤75ms) | PageSpeed Insights |

#### Accessibility
| Check | Requirement |
|-------|-------------|
| WCAG A | 0 failures |
| WCAG AA | Color contrast 4.5:1 body, 3:1 UI |
| Keyboard navigation | All interactive elements accessible |
| Screen reader | Proper heading hierarchy, alt text |

#### SEO
| Check | Requirement |
|-------|-------------|
| Page titles | Unique, < 60 chars, keyword-optimized |
| Meta descriptions | Unique, < 160 chars |
| H1 tags | 1 per page |
| Canonical tags | Correct on all pages |
| Sitemap | Generated and submitted |
| Robots.txt | Configured correctly |
| Schema | LocalBusiness validated |

#### Redirects
| Requirement | Validation |
|-------------|------------|
| 301 redirects | All high-value legacy URLs mapped |
| Top nav pages | 100% redirected |
| Service pages | 100% redirected |
| Ranking pages | 100% redirected (check GSC) |

#### Definition of Done

| Criterion | Threshold | Validation |
|-----------|-----------|------------|
| Lighthouse scores | All ≥ targets above | Lighthouse report |
| WCAG compliance | 0 A failures | Accessibility audit |
| SEO basics | 0 critical issues | SEO audit |
| Redirects active | 100% high-value URLs | Redirect test |
| Analytics working | GA4/GTM verified | Analytics check |

#### Quality Gate: Launch Approved

```
☐ CHECK 1: Performance (TOP 1% Gate)
   - Lighthouse Performance ≥ 90
   - LCP ≤ 1.8s, INP ≤ 100ms, CLS ≤ 0.05
   - Page weight ≤ 800KB
   - Core Web Vitals ALL pass

☐ CHECK 2: Accessibility (TOP 1% Gate)
   - WCAG 2.2 AA compliant (0 failures)
   - Lighthouse Accessibility ≥ 95
   - All tap targets ≥ 44×44px
   - Screen reader tested

☐ CHECK 3: Conversion Optimization (TOP 1% Gate)
   - Primary CTA visible in hero AND sticky header
   - Phone number clickable (tel: link) in ≥ 2 locations
   - Forms have ≤ 5 fields (or progressive disclosure)
   - Trust signals near every CTA
   - Social proof (reviews) displayed with recency

☐ CHECK 4: SEO (TOP 1% Gate)
   - All pages have titles, descriptions, schema
   - LocalBusiness schema validated
   - Redirects configured (100% high-value URLs)
   - Sitemap submitted

☐ CHECK 5: Mobile Experience (TOP 1% Gate)
   - 1-tap contact works on all mobile pages
   - No horizontal scroll at 320px
   - Sticky action bar functional
   - Form usable without zoom

☐ CHECK 6: IA + Navigation Compliance (TOP 1% Gate)
   - target_ia.json pages exist (100% coverage)
   - Header/footer/mobile nav matches target_navigation.json
   - No “orphan” pages: every page reachable via nav or internal links
   - Legacy pages accounted for: redirect map covers removed/merged URLs

☐ CHECK 7: Stakeholder Approval
   - Content accuracy signed off
   - Design approved
   - Launch authorized

ALL 7 CHECKS MUST PASS TO LAUNCH
```

---

## PHASE 5: CONVERSION INSTRUMENTATION (TOP 1% REQUIREMENT)

> **Most frameworks STOP at launch. TOP 1% websites have a measurement layer from day one.**

### Conversion Tracking Setup

```
TRACKING INFRASTRUCTURE:
├── Analytics (GA4)
│   ├── All pages tagged
│   ├── Events configured (scroll, clicks, forms)
│   └── Conversion goals defined
├── Call Tracking
│   ├── Dynamic number insertion (DNI)
│   ├── Call source attribution
│   └── Call recording (if compliant)
├── Form Tracking
│   ├── Form start events
│   ├── Form completion events
│   └── Field abandonment tracking
├── Heatmaps (Optional but recommended)
│   ├── Click heatmaps
│   ├── Scroll depth
│   └── Session recordings
└── Attribution Model
    ├── First-touch + last-touch
    └── Multi-touch if applicable
```

### Event Taxonomy (Standardized)

| Event Category | Event Name | Parameters |
|----------------|------------|------------|
| **Lead** | `form_submit` | form_name, page_url |
| **Lead** | `phone_click` | phone_number, page_url |
| **Lead** | `chat_start` | page_url |
| **Engagement** | `scroll_50` | page_url |
| **Engagement** | `scroll_90` | page_url |
| **Engagement** | `time_on_page_30s` | page_url |
| **Navigation** | `cta_click` | cta_text, destination |
| **Navigation** | `service_page_view` | service_name |

### Operational Integration (TOP 1% Requirement)

| Integration | Purpose | Standard Setup |
|-------------|---------|----------------|
| **Lead Routing** | Instant notification to sales/ops | Webhook to CRM/SMS |
| **Auto-Confirmation** | Instant email/SMS to prospect | Form → automation |
| **Response SLA** | Track time-to-first-response | Dashboard alert |
| **Lead Scoring** | Prioritize high-intent leads | CRM rules |

### Definition of Done: Instrumentation

| Criterion | Threshold | Validation |
|-----------|-----------|------------|
| GA4 installed | All pages tracked | Real-time check |
| Conversion events | ≥ 3 events configured | Event report |
| Call tracking | DNI working on mobile | Test call |
| Form tracking | Start + complete events firing | Test submission |
| Lead notification | ≤ 1 minute to team | Test form → inbox |
| Attribution | Source tracking working | UTM test |

### Quality Gate: Instrumentation Complete

```
☐ CHECK 1: Analytics Active
   - GA4 tracking on 100% of pages
   - ≥3 conversion events configured
   - Goals/conversions set up

☐ CHECK 2: Call Tracking
   - DNI working (different number per source)
   - Calls logging to analytics/CRM
   - Recording compliant (if applicable)

☐ CHECK 3: Lead Flow
   - Form submission → notification ≤ 1 minute
   - Auto-confirmation to prospect working
   - CRM/sheet integration functional

☐ CHECK 4: Attribution
   - UTM parameters preserved
   - Source/medium tracking accurate
   - Campaign tracking ready

ALL 4 CHECKS MUST PASS FOR TOP 1% STATUS
```

---

## DESIGN PHASE DELIVERABLES WITH SUCCESS CRITERIA

> **Each deliverable has explicit SUCCESS CRITERIA** - a deliverable is NOT complete until all criteria are met.

---

### DESIGN DELIVERABLE 1: Validated Inputs
**Format:** Completed input checklist
**Purpose:** Ensure all required information before starting

#### ✓ SUCCESS CRITERIA: Deliverable Complete When:

| Criterion | Required | Validation |
|-----------|----------|------------|
| Website URL provided | Live, accessible URL | URL loads |
| Business name documented | Legal name + DBA if applicable | Text present |
| Business type selected | 1 of 12 categories chosen | Selection made |
| Conversion goal set | Calls / Forms / Bookings / Store Visit | Selection made |
| NAP documented | Name, address(es), phone(s), hours | All fields complete |
| Key services listed | ≥5 services documented | Count check |
| Output platform specified | Static / WordPress / Webflow / Other | Selection made |
| Stakeholder confirmed | Input accuracy sign-off | Approval record |

```
COMPLETE: ☐ All 8 criteria met
```

---

### DESIGN DELIVERABLE 2: crawl_manifest.json
**Format:** JSON file + asset bundle
**Purpose:** Complete capture of existing site structure and assets

#### ✓ SUCCESS CRITERIA: Deliverable Complete When:

| Criterion | Required | Validation |
|-----------|----------|------------|
| Pages captured | ≥90% of top-nav pages | Crawl log count |
| Screenshots taken | 1 per unique template (mobile + desktop) | Screenshot count |
| Hard failures | 0 without documented reason | Error log review |
| Assets downloaded | ≥80% of on-page images | Asset manifest |
| Sitemap parsed | Structure documented | Sitemap check |
| HTML/CSS captured | All pages have raw source | File check |

```
COMPLETE: ☐ All 6 criteria met
```

---

### DESIGN DELIVERABLE 3: brand_kit.json
**Format:** JSON file with brand assets
**Purpose:** Extracted brand identity ready for design application

#### ✓ SUCCESS CRITERIA: Deliverable Complete When:

| Criterion | Required | Validation |
|-----------|----------|------------|
| Logo detected | ≥1 candidate with confidence ≥0.70 | Confidence score |
| Logo resolution | ≥256px wide | Dimension check |
| Primary color extracted | Hex value with confidence ≥0.70 | Confidence score |
| 5-role palette complete | Primary, secondary, accent, background, text | Palette check |
| Heading font identified | Font family with confidence ≥0.70 | Confidence score |
| Body font identified | Font family with confidence ≥0.70 | Confidence score |
| Fallback stack defined | System fonts specified | Stack present |
| Low-confidence items flagged | Any <0.70 items noted for user input | Flag check |

```
COMPLETE: ☐ All 8 criteria met
```

---

### DESIGN DELIVERABLE 4: content_inventory.json + image_library.json
**Format:** 2 JSON files
**Purpose:** All reusable content and images extracted and organized

#### ✓ SUCCESS CRITERIA: Deliverable Complete When:

| Criterion | Required | Validation |
|-----------|----------|------------|
| NAP extracted | Confidence ≥0.95 OR marked "needs confirmation" | NAP check |
| Services captured | ≥80% of service headings | Service count |
| Hours documented | Business hours extracted | Hours present |
| CTAs catalogued | All CTAs with text + destination | CTA list |
| FAQs detected | Q&A patterns identified (if present) | FAQ check |
| Testimonials captured | Quote patterns identified (if present) | Testimonial check |
| Images downloaded | ≥80% at best resolution | Image count |
| Images classified | Hero, team, gallery, service, decorative | Classification check |
| Images ≥50px | All images above minimum size | Size filter |
| Facts consistent | No conflicting info across pages | Consistency check |

```
COMPLETE: ☐ All 10 criteria met
```

---

### DESIGN DELIVERABLE 4.5: navigation_inventory.json
**Format:** JSON file
**Purpose:** Complete navigation hierarchy from source site to prevent flat-nav oversight

#### ✓ SUCCESS CRITERIA: Deliverable Complete When:

| Criterion | Required | Validation |
|-----------|----------|------------|
| Header nav extracted | All primary nav items captured | Nav item count |
| Dropdown children captured | All submenu items with parent-child relationships | Hierarchy depth check |
| Utility nav extracted | Portal, login, language links (if present) | Utility link count |
| Footer nav extracted | All columns and links | Footer structure check |
| Mobile strategy documented | accordion/hamburger/tab pattern identified | Strategy field present |
| Coverage calculated | nav_coverage_percent ≥90% | Percentage validated |
| Source pages counted | source_manifest_pages matches crawl_manifest | Count match |
| Validation passed | All 4 validation checks true | Validation object complete |

```
COMPLETE: ☐ All 8 criteria met
```

---

### DESIGN DELIVERABLE 5: selected_style.json
**Format:** JSON file with style selection
**Purpose:** Confirmed design direction

#### ✓ SUCCESS CRITERIA: Deliverable Complete When:

| Criterion | Required | Validation |
|-----------|----------|------------|
| All 16 previews rendered | Each style renders without errors | Visual check |
| Mobile previews work | No horizontal scroll at 320px | Responsive test |
| Desktop previews work | Renders correctly at 1440px | Desktop test |
| Same content in all | Content consistent across previews | Content audit |
| WCAG contrast met | 4.5:1 body text in all styles | Contrast check |
| Top 3 recommended | Based on business type mapping | Recommendation present |
| User selection made | 1 style selected | Selection record |
| Selection confirmed | User sign-off on choice | Confirmation record |
| Timestamp recorded | Date/time of selection | Timestamp present |

```
COMPLETE: ☐ All 9 criteria met
```

---

### DESIGN DELIVERABLE 6: design_tokens.json + templates/
**Format:** JSON file + template files
**Purpose:** Complete design system ready for content population

#### ✓ SUCCESS CRITERIA: Deliverable Complete When:

| Criterion | Required | Validation |
|-----------|----------|------------|
| Color tokens defined | All 5 roles + variants | Token count |
| Typography tokens defined | Heading + body + scale (h1-small) | Token check |
| Spacing tokens defined | xs through xl (5 levels) | Token count |
| Radii tokens defined | sm, md, lg, full | Token check |
| All templates created | 1 per planned page type | Template count |
| Templates use tokens | 0 hardcoded values | Code review |
| Component library complete | Header, hero, cards, forms, footer, CTAs | Component count |
| Max 2 CTA styles | 1 primary + 1 secondary | Visual audit |
| Brand match confirmed | Colors/fonts match extracted brand | Visual check |
| Style match confirmed | Visual language matches selected style | Visual check |

```
COMPLETE: ☐ All 10 criteria met
```

---

### DESIGN DELIVERABLE 7: Populated Site
**Format:** Complete website with all content
**Purpose:** Ready-for-QA website with real content

#### ✓ SUCCESS CRITERIA: Deliverable Complete When:

| Criterion | Required | Validation |
|-----------|----------|------------|
| No placeholder content | 0 "Lorem Ipsum" (if source >500 words) | Content scan |
| NAP verified correct | Matches canonical NAP | NAP check |
| Hours accurate | Matches provided hours | Hours check |
| Services complete | All services from inventory | Service check |
| Images optimized | WebP/AVIF + responsive sizes | Format check |
| Internal links working | 0 broken internal links | Link checker |
| CTAs present | Primary CTA on every page | CTA audit |
| Phone clickable | All phones use tel: links | Link check |
| Schema included | LocalBusiness on all pages | Schema validation |
| Forms functional | Submit works, validation works | Form test |
| Mobile responsive | Works at 320px, 768px, 1440px | Responsive test |

```
COMPLETE: ☐ All 11 criteria met
```

---

### DESIGN DELIVERABLE 8: QA Report
**Format:** Document with test results
**Purpose:** Evidence that all quality gates passed

#### ✓ SUCCESS CRITERIA: Deliverable Complete When:

| Criterion | Required | Validation |
|-----------|----------|------------|
| Lighthouse Performance | ≥90 score documented | Score screenshot |
| Lighthouse Accessibility | ≥95 score documented | Score screenshot |
| Lighthouse Best Practices | ≥90 score documented | Score screenshot |
| Lighthouse SEO | ≥95 score documented | Score screenshot |
| LCP measured | ≤1.8s documented | CWV report |
| INP measured | ≤100ms documented | CWV report |
| CLS measured | ≤0.05 documented | CWV report |
| WCAG AA compliance | 0 failures documented | Accessibility report |
| All redirects mapped | 100% high-value URLs | Redirect list |
| Redirects tested | Sample redirects verified | Test log |
| Mobile 1-tap tested | Phone clickable verified | Test record |
| Forms tested | All forms submit successfully | Test record |

```
COMPLETE: ☐ All 12 criteria met
```

---

### DESIGN DELIVERABLE 9: Live Site
**Format:** Deployed website
**Purpose:** Production website accessible to users

#### ✓ SUCCESS CRITERIA: Deliverable Complete When:

| Criterion | Required | Validation |
|-----------|----------|------------|
| Site accessible | Loads at production URL | URL test |
| HTTPS active | SSL certificate valid | Security check |
| DNS configured | Domain resolves correctly | DNS check |
| Redirects live | Old URLs redirect to new | Redirect test |
| Analytics tracking | GA4 receiving data | Real-time check |
| Call tracking active | DNI showing correct numbers | Call test |
| Forms working | Submissions received | Form test |
| Schema validated | Rich results test passes | Schema test |
| Sitemap submitted | GSC sitemap accepted | GSC check |
| Robots.txt correct | Allows crawling | Robots check |
| Stakeholder approved | Launch sign-off received | Approval record |

```
COMPLETE: ☐ All 11 criteria met
```

---

### DESIGN DELIVERABLE 10: Instrumentation Package
**Format:** Configured tracking + documentation
**Purpose:** Conversion measurement from day 1

#### ✓ SUCCESS CRITERIA: Deliverable Complete When:

| Criterion | Required | Validation |
|-----------|----------|------------|
| GA4 on all pages | 100% page coverage | Real-time check |
| Conversion events | ≥3 events configured | Event report |
| Goals/conversions set | GA4 conversions defined | GA4 check |
| Call tracking live | DNI working on mobile | Test call |
| Call source attribution | Source tracked per call | Attribution test |
| Form start event | Fires on form focus | Event test |
| Form complete event | Fires on submission | Event test |
| Lead notification | ≤1 minute to team | Timing test |
| Auto-confirmation | Prospect receives email/SMS | Confirmation test |
| UTM tracking | Parameters preserved | UTM test |
| Attribution documented | Model described | Documentation check |

```
COMPLETE: ☐ All 11 criteria met
```

---

### Design Deliverable Completion Tracker

| # | Deliverable | Criteria Count | Status | Sign-Off |
|---|-------------|----------------|--------|----------|
| 1 | Validated Inputs | 8 criteria | ☐ Complete | ______ |
| 2 | crawl_manifest.json | 6 criteria | ☐ Complete | ______ |
| 3 | brand_kit.json | 8 criteria | ☐ Complete | ______ |
| 4 | content_inventory.json + image_library.json | 10 criteria | ☐ Complete | ______ |
| 4.5 | **navigation_inventory.json** | 8 criteria | ☐ Complete | ______ |
| 5 | selected_style.json | 9 criteria | ☐ Complete | ______ |
| 6 | design_tokens.json + templates/ | 10 criteria | ☐ Complete | ______ |
| 7 | Populated Site | 11 criteria | ☐ Complete | ______ |
| 8 | QA Report | 12 criteria | ☐ Complete | ______ |
| 9 | Live Site | 11 criteria | ☐ Complete | ______ |
| 10 | Instrumentation Package | 11 criteria | ☐ Complete | ______ |
| | **TOTAL** | **104 criteria** | | |

**DESIGN PHASE COMPLETE WHEN: All 11 deliverables show "Complete" status**

---

## PROCESS STATUS TRACKER

| Phase | Step | Status | Gate Passed | Deliverables |
|-------|------|--------|-------------|--------------|
| **Phase 0** | Input Collection | ☐ | ☐ | Validated inputs (8 criteria) |
| **Phase 1** | 1.1 Site Crawl | ☐ | ☐ | crawl_manifest.json (6 criteria) |
| **Phase 1** | 1.2 Asset Extraction | ☐ | ☐ | brand_kit.json (8 criteria) |
| **Phase 1** | 1.3 Content Inventory | ☐ | ☐ | content_inventory.json + image_library.json (10 criteria) |
| **Phase 1** | **1.4 Navigation Extraction** | ☐ | ☐ | **navigation_inventory.json (8 criteria)** |
| **Phase 2** | Style Selection | ☐ | ☐ | selected_style.json (9 criteria) |
| **Phase 3** | 3.1 Design Generation | ☐ | ☐ | design_tokens.json + templates/ (10 criteria) |
| **Phase 3** | 3.2 Content Population | ☐ | ☐ | Populated site (11 criteria) |
| **Phase 4** | QA & Launch | ☐ | ☐ | QA report (12 criteria) + Live site (11 criteria) |
| **Phase 5** | Instrumentation | ☐ | ☐ | Instrumentation package (11 criteria) |

**PROCESS COMPLETE WHEN: All phases show "Complete" + All 104 criteria met**

---

## APPENDIX: TECHNICAL IMPLEMENTATION

### Brand Extraction Tools

| Task | Recommended Tool | Alternative |
|------|-----------------|-------------|
| Headless browser | Puppeteer | Playwright |
| Color extraction | node-vibrant | Color Thief |
| Font detection | Computed styles + network | Font Ninja API |
| Screenshot | Puppeteer screenshot | Percy |
| Content parsing | Cheerio | JSDOM |
| Image optimization | Sharp | ImageMagick |

### Output Formats

| Platform | Export Format |
|----------|---------------|
| Static | HTML/CSS/JS bundle |
| WordPress | Theme + content XML |
| Webflow | Webflow-compatible JSON |
| Framer | Framer component library |

---

*This process ensures brand continuity while enabling modern, high-converting website designs. Each step has clear acceptance criteria and quality gates to ensure world-class output.*
