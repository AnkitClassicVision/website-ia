# PROCEDURAL_MAP_BUILDER.md — grow_process_v2 (Procedural River Map Builder)

## Objective
Build the **Procedural Flow Map** into `knowledge/knowledge.db` as a constrained "river map" and export JSON + Mermaid.

This is the **Procedural Map** for **GROW Process v2** — it explains how to execute:
**interview → research → strategic plan → redesign/rebuild → GitHub deploy → launch + operate**.

## Hard Rules (DB Enforced)
- **Max children per node: 4**
- **Recommended children per node: 2–3**
- **No-single-child rule:** Every node must have 0 children OR >=2 children (lint must be clean)
- **No cycles:** Graph must remain a DAG
- **No self-loops:** Nodes cannot link to themselves
- **Max depth: 5** (design goal; use depth_hint if helpful)

## Files
- DB: `knowledge/knowledge.db`
- Migrations: `knowledge/migrations/`
- Patches: `knowledge/patches/`
- Lint: `knowledge/migrations/004_lint_queries.sql`
- Agent guidance: `prompts/agent_knowledge_playbook.md`
- Export: `scripts/export_map.py`
- Apply SQL: `scripts/apply_sql.py`
- Lint runner: `scripts/lint_db.py`

## Process (must follow)
1) Build the trunk first (main execution order) with `rel_precedes` edges and `is_trunk=1`.
2) Expand breadth-first in chunks (2–3 children; max 4).
3) Write a SQL patch under `knowledge/patches/`.
4) Apply → lint until clean → export.

## GROW Process v2 Trunk (Procedural Map)

```
GROW Process v2 (Root)
    │
    ├── Interview & Guardrails (TRUNK START)
    │   ├── Validate required inputs
    │   ├── Capture Do/Don’t + constraints
    │   └── Collect assets + access (website/CMS, GBP, GSC/GA4)
    │
    │   ↓ (precedes)
    │
    ├── Research Phase (Modules A–G)
    │   ├── Competitors + VoC
    │   ├── SEO audit + content strategy
    │   └── Citations + reviews + monitoring
    │
    │   ↓ (precedes)
    │
    ├── Strategic Plan (Approval Gate)
    │   ├── Website strategy (pages, offers, CTAs)
    │   ├── GBP strategy (categories, services, posts, reviews)
    │   └── Roadmap + KPIs (30/60/90)
    │
    │   ↓ (precedes)
    │
    └── Design + Build + Deploy
        ├── Website design process (brand extraction, style selection, build)
        ├── Migration map (old → new URLs, redirects, content reuse)
        └── GitHub private repo + deploy (staging/noindex → launch)
```

## Commands
```bash
python scripts/apply_sql.py knowledge/patches/<your_patch>.sql
python scripts/lint_db.py
python scripts/export_map.py default
```

## DB write conventions
- map_id: "default"
- ids:
  - node: `node_<snake_case_label>_<short_hash>`
  - edge: `edge_<from>__<to>_<short_hash>`
- rel_type_id must be one of:
  - rel_precedes, rel_is_a, rel_part_of, rel_causes, rel_related
