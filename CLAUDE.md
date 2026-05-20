# CLAUDE.md — grow_process_v2 (Master Controller)

## Overview

GROW Process v2 is a **repeatable, interview‑driven** framework for taking a local business from “current state” to a **TOP 1% website + Google Business Profile (GBP/GMB) strategy**.

Core idea:
- **Interview first** (goals, constraints, do/don’t, assets, access).
- **Research second** (market + VoC + SEO + entity signals like GBP/citations/reviews).
- **Decide third** (strategic plan + roadmap approved by the owner).
- **Build fourth** (design + rebuild, preserving what matters).
- **Ship properly** (private GitHub repo, deployment, URL migration, measurement).

This topic is represented by **two maps**:
1) **Concept Flow Map (Sense-Making / Logic Trunk)** — `grow_process_v2_concept_map/`
2) **Procedural Flow Map (Execution / Steps)** — this folder

The Concept Flow Map explains **what we’re doing and why it makes sense**.
The Procedural Flow Map explains **how to execute** (tasks, phases, deliverables).

## Where To Go For What
- Concept map build rules: `grow_process_v2_concept_map/CLAUDE.md`
- Procedural map build rules: `PROCEDURAL_MAP_BUILDER.md`
- Control state + flags: `CONTROL_STATE.json`

## Non-Negotiable Order
1) Build / repair the **Concept Flow Map** first.
2) Only then build / repair the **Procedural Flow Map**, using the concept map as the source of truth.

## Framework Summary (v2)

### Phase 0: Business Owner Interview + Guardrails
- Run: `BUSINESS_OWNER_INTERVIEW.md`
- Output: validated inputs + do/don’t guardrails + assets/access checklist + focused research brief

### Phase 1: Research (Modules A–G)
- Run: `ENHANCED_LOCAL_RESEARCH_FRAMEWORK.md`
- Output: 10 deliverables (competitors, VoC, keywords, blueprint, schema/citations/reviews/monitoring, roadmap)

### Phase 2: Strategic Plan (Approval Gate)
- Run: `STRATEGIC_PLAN.md`
- Output: approved website + GBP plan (priorities, sequencing, risks, KPIs, what to avoid)

### Phase 3: Design + Build
- Run: `WEBSITE_DESIGN_PROCESS.md`
- Output: new site that hits TOP 1% benchmarks (speed, accessibility, conversion, schema)

### Phase 4: GitHub + Deployment + Migration
- Run: `WEBSITE_REBUILD_AND_GITHUB_DEPLOYMENT.md`
- Output: private repo, deploy, 301 map, sitemap, tracking, launch checklist

## Self-Correcting Reinforcement (Deviation Protocol)
If you hit **any** of these:
- unclear objective, “why are we doing this?”
- conflicting steps or missing steps
- errors during execution or verification
- too many crosslinks / messy structure
- uncertainty about what to do next
- the user asks for changes/updates (new requirements, restructure, add/remove steps)

Then you must:
0) Restate the change as acceptance criteria (what must be true after the update).
1) Open the Concept Flow Map export: `grow_process_v2_concept_map/knowledge/exports/latest.rivermap.json`
   - If it doesn’t exist yet, run export first.
2) Re-anchor: identify which trunk concept governs the situation.
3) Fix the Concept Flow Map if the understanding changed (add/merge/restructure concepts; every edge needs why/how).
4) Update the Procedural Flow Map to match the Concept Flow Map (do not let procedures drift).
5) Re-run lint + export for the map(s) you touched.
6) Update `CONTROL_STATE.json` (set statuses + add/remove flags).

## Definition Of Done
- Concept map: lint PASS + exports exist.
- Procedural map: lint PASS + exports exist.
- No unresolved flags in `CONTROL_STATE.json`.

## Commands

### Concept Flow Map
```bash
cd grow_process_v2_concept_map
python scripts/lint_db.py
python scripts/export_map.py default
```

### Procedural Flow Map
```bash
python scripts/lint_db.py
python scripts/export_map.py default
```

## Editing the DB (No sqlite3 CLI required)
Use the Python patch runner:
```bash
python scripts/apply_sql.py knowledge/patches/<your_patch>.sql
```

## Source Documents
- `BUSINESS_OWNER_INTERVIEW.md`
- `ENHANCED_LOCAL_RESEARCH_FRAMEWORK.md`
- `STRATEGIC_PLAN.md`
- `WEBSITE_DESIGN_PROCESS.md`
- `WEBSITE_REBUILD_AND_GITHUB_DEPLOYMENT.md`
- `MASTER_PROCESS_FLOW.md`
