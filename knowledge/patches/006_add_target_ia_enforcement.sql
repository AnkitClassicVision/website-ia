-- 006_add_target_ia_enforcement.sql
-- Adds Target IA enforcement (Step 1.5) and IA compliance QA gate to the Procedural Flow Map.
-- Date: 2026-02-02

PRAGMA foreign_keys = ON;

-- Step 1.5: Target IA Spec + Target Navigation Spec (single source of truth for build)
INSERT OR IGNORE INTO node (id, map_id, label, short_def, why_important, deep_dive, example, eli5, tags)
VALUES (
  'node_phase3_target_ia_spec',
  'default',
  'Target IA Spec + Navigation Spec',
  'Export the approved page map + briefs to target_ia.json and target_navigation.json (the build contract).',
  'Prevents strategy drift: templates, routes, navigation, redirects, and sitemap must match the approved IA.',
  'Convert the Website Blueprint/Page Map into a machine-readable target_ia.json (IDs + slugs + H1 + primary CTA + internal links). Derive target_navigation.json for header/footer/mobile navigation. Any IA change requires updating both files plus the redirect map.',
  'If the old site has 30 pages but the approved IA has 12, we build the 12 and map/redirect the rest — we do not copy the old nav as the new site structure.',
  'Make a final list of pages and their URLs, then build exactly that.',
  'ia,information-architecture,contract,blueprint,navigation,urls'
);

-- QA gate: IA Compliance Gate
INSERT OR IGNORE INTO node (id, map_id, label, short_def, why_important, deep_dive, example, eli5, tags)
VALUES (
  'node_phase3_ia_compliance_gate',
  'default',
  'IA Compliance Gate',
  'Verify the built site matches target_ia.json + target_navigation.json (pages, nav, sitemap, and internal links).',
  'Prevents “IA created but ignored” failures by blocking launch until the site structure matches the approved contract.',
  'Check 100% coverage: every target IA slug exists, navigation matches target_navigation.json, and there are no orphan pages. Validate sitemap.xml against target_ia.json (scriptable). Confirm legacy pages are accounted for via the redirect/migration map.',
  'Run a sitemap diff: missing IA pages block launch; extra pages must be explicitly approved or removed.',
  'Make sure the site has exactly the pages you agreed to build.',
  'ia,validation,gate,qa,sitemap,navigation'
);

-- Link Target IA Spec under Phase 3 Extraction + Inventory
INSERT OR IGNORE INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, branch_order, depth_hint, notes)
VALUES (
  'edge_phase3_extraction__target_ia',
  'default',
  'node_phase3_extraction',
  'node_phase3_target_ia_spec',
  'rel_part_of',
  0,
  3,
  4,
  'Step 1.5: Create target_ia.json + target_navigation.json as the single source of truth for build.'
);

-- Link IA Compliance Gate under Phase 3 QA
INSERT OR IGNORE INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, branch_order, depth_hint, notes)
VALUES (
  'edge_phase3_qa__ia_compliance',
  'default',
  'node_phase3_qa',
  'node_phase3_ia_compliance_gate',
  'rel_part_of',
  0,
  3,
  4,
  'IA compliance is a launch-blocking QA gate.'
);

-- Update existing nodes to explicitly mention Target IA as a contract
UPDATE node
SET short_def = 'Page map, positioning, offers, CTAs, and conversion flows aligned to research (export to target_ia.json + target_navigation.json).'
WHERE id = 'node_phase2_website_strategy' AND map_id = 'default';

UPDATE node
SET short_def = 'Select style direction, generate tokens/templates, and build pages from the approved Target IA.'
WHERE id = 'node_phase3_style_build' AND map_id = 'default';

