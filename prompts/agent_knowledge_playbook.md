# Agent Knowledge Playbook (Claude/Gemini CLI)

## Objective
Maintain a constrained "river map" in `knowledge/knowledge.db` so it is:
- easy to traverse (trunk + branches)
- chunked (2–3 children recommended; max 4)
- never finalized with exactly 1 child under any node

## Required Workflow
1) Read `map` + `root_node_id`.
2) Add children in chunks (2–3; max 4).
3) Mark trunk edges with `is_trunk = 1` (or use `precedes` relationship consistently).
4) Run lint queries before finalizing (`knowledge/migrations/004_lint_queries.sql` must return empty sets).
5) Export JSON + Mermaid to `knowledge/exports/`.

## Change Requests (Drift-Control Loop)
If the user asks to **change/update** this concept:
1) Restate the change as acceptance criteria (what must be true when done).
2) Update the **map content** (nodes/edges) via a SQL patch under `knowledge/patches/` (don’t grow `CLAUDE.md` with exceptions).
3) Apply the patch, lint until clean, export.
4) Verify the exports match the intended change and the map shape constraints still hold.

## Canonical Queries
Root:
```sql
SELECT root_node_id, max_depth, max_children FROM map WHERE id = ?;
```

Children:
```sql
SELECT e.to_node_id, rt.name AS rel, e.is_trunk, e.branch_order
FROM edge e
JOIN rel_type rt ON rt.id = e.rel_type_id
WHERE e.from_node_id = ?
ORDER BY e.is_trunk DESC, e.branch_order ASC;
```

Lint (must be empty):
```sql
SELECT from_node_id, COUNT(*) AS child_count
FROM edge
GROUP BY from_node_id
HAVING child_count = 1;
```
