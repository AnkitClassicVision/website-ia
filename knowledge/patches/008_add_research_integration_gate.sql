-- 008_add_research_integration_gate.sql
-- Adds a research integration QA gate and updates IA nodes to include blog + collections handling.
-- Date: 2026-02-02

PRAGMA foreign_keys = ON;

-- QA gate: Research Integration Gate
INSERT OR IGNORE INTO node (id, map_id, label, short_def, why_important, deep_dive, example, eli5, tags)
VALUES (
  'node_phase3_research_integration_gate',
  'default',
  'Research Integration Gate',
  'Verify the first shipped pages implement the research mapping (keywords, VoC, briefs, internal linking, proof elements).',
  'Prevents “research done but ignored” failures by blocking launch until core pages reflect the strategy and evidence.',
  'For core pages (home + core services + locations): confirm primary keyword + intent, H1/section outline from brief, at least one VoC phrase incorporated, proof elements featured (reviews/credentials/outcomes), and internal links implemented per the internal linking map. This is a launch-blocking gate.',
  'A homepage shipped without VoC language or proof elements; this gate forces those to be added before launch.',
  'Make sure the pages actually use what we learned in research.',
  'research,gate,voc,keywords,briefs,internal-links,qa'
);

-- Link Research Integration Gate under Phase 3 QA
INSERT OR IGNORE INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, branch_order, depth_hint, notes)
VALUES (
  'edge_phase3_qa__research_integration',
  'default',
  'node_phase3_qa',
  'node_phase3_research_integration_gate',
  'rel_part_of',
  0,
  4,
  4,
  'Launch-blocking: verifies research mapping is implemented on core pages.'
);

-- Update Phase 3 QA node summary to include IA/research gates explicitly
UPDATE node
SET
  short_def = 'Performance, accessibility, SEO/schema, conversion flow, IA compliance, research integration, and launch approval checks.',
  deep_dive = 'QA is launch-blocking: validate IA compliance (target_ia + target_navigation), navigation behavior, research integration on core pages, performance/CWV, accessibility, forms/calls, schema, redirects, and stakeholder sign-off.'
WHERE id = 'node_phase3_qa' AND map_id = 'default';

-- Update Target IA Spec node to include blog + collections convention
UPDATE node
SET deep_dive = COALESCE(deep_dive,'') || '\n\nBlog convention: include /blog (index) as a page and allow posts via collections[].slug_prefix (e.g., /blog/) so sitemap validation stays strict without listing every post slug.'
WHERE id = 'node_phase3_target_ia_spec' AND map_id = 'default';

-- Update IA Compliance Gate to mention collections/prefix allowances
UPDATE node
SET deep_dive = COALESCE(deep_dive,'') || '\n\nDynamic pages: allow extra sitemap URLs only under explicit collections prefixes (e.g., blog posts under /blog/). Everything else must match target_ia exactly.'
WHERE id = 'node_phase3_ia_compliance_gate' AND map_id = 'default';

