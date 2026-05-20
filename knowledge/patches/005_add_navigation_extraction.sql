-- 005_add_navigation_extraction.sql
-- Adds legacy navigation extraction (Step 1.4) and navigation validation gates to the Procedural Flow Map.
-- Date: 2026-02-02

PRAGMA foreign_keys = ON;

-- Step 1.3: Content Inventory (formalize as a node so Extraction isn't a black box)
INSERT OR IGNORE INTO node (id, map_id, label, short_def, why_important, deep_dive, example, eli5, tags)
VALUES (
  'node_phase3_content_inventory',
  'default',
  'Content Inventory',
  'Extract usable content blocks, business facts (NAP/hours/services), and images from the legacy site into content_inventory.json.',
  'Prevents content loss and ensures the new site starts from accurate facts before copy improvements.',
  'Crawl pages, extract headings/sections/CTAs, normalize NAP/hours/services, build an image library, and output content_inventory.json + image_library.json.',
  'Extract the services list, team bios, and phone/hours from the old site so the new site doesn’t ship with wrong facts.',
  'Pull the important words and facts from the old site so you can reuse and improve them.',
  'content,inventory,extraction,nap,images'
);

-- Step 1.4: Legacy Navigation Extraction (migration input, not target IA)
INSERT OR IGNORE INTO node (id, map_id, label, short_def, why_important, deep_dive, example, eli5, tags)
VALUES (
  'node_phase3_legacy_navigation_extraction',
  'default',
  'Legacy Navigation Extraction',
  'Capture the legacy site navigation hierarchy (dropdowns, footer columns, mobile pattern) into navigation_inventory.json.',
  'Prevents missing important legacy pages during migration and ensures redirects/internal link updates don’t overlook hidden submenu URLs.',
  'Extract header primary nav items, dropdown children, utility links, footer columns, and mobile navigation pattern. Cross-check against crawl_manifest.json and sitemap.xml. Output navigation_inventory.json with coverage validation.',
  'A site had dropdown service pages that weren’t visible in a flat menu; capturing legacy nav prevented missing redirects for those pages.',
  'Write down every menu link (including dropdowns) so you don’t forget any old pages when moving to the new site.',
  'navigation,legacy,migration,dropdown,footer,mobile'
);

-- QA: Launch Approval Gate (represents the TOP 1% launch checklist)
INSERT OR IGNORE INTO node (id, map_id, label, short_def, why_important, deep_dive, example, eli5, tags)
VALUES (
  'node_phase3_launch_approval_gate',
  'default',
  'Launch Approval Gate',
  'All TOP 1% QA checks pass before launch (performance, accessibility, conversion, SEO, mobile, navigation, stakeholder sign-off).',
  'Forces verification before shipping so the site doesn’t launch slow, broken, or mismeasured.',
  'Run Lighthouse/CWV checks, WCAG validation, form/call tests, schema validation, sitemap/robots review, navigation checks, redirect readiness, and get stakeholder sign-off.',
  'Failing Lighthouse or broken forms blocks launch until fixed.',
  'Don’t launch until the site is fast, accessible, and everything works.',
  'qa,launch,gate,performance,accessibility,seo,conversion'
);

-- QA: Navigation Validation Gate (legacy vs implementation sanity check)
INSERT OR IGNORE INTO node (id, map_id, label, short_def, why_important, deep_dive, example, eli5, tags)
VALUES (
  'node_phase3_nav_validation_gate',
  'default',
  'Navigation Validation Gate',
  'Verify navigation completeness (dropdowns, mobile, footer) to prevent missing critical paths and broken user journeys.',
  'Catches navigation mismatches before launch, reducing 404s and dead-end pages.',
  'Validate header/footer/mobile navigation renders as intended, dropdowns work, click depth is reasonable, and key pages are reachable via nav or internal links.',
  'If Services dropdown doesn’t show child pages, the gate fails and launch is blocked.',
  'Does the menu actually show all the links people need, including dropdown ones?',
  'navigation,validation,gate,qa'
);

-- Link nodes under Phase 3 Extraction + Inventory
INSERT OR IGNORE INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, branch_order, depth_hint, notes)
VALUES
  (
    'edge_phase3_extraction__content_inventory',
    'default',
    'node_phase3_extraction',
    'node_phase3_content_inventory',
    'rel_part_of',
    0,
    1,
    4,
    'Step 1.3: Build content_inventory.json + image_library.json from the legacy site.'
  ),
  (
    'edge_phase3_extraction__legacy_nav',
    'default',
    'node_phase3_extraction',
    'node_phase3_legacy_navigation_extraction',
    'rel_part_of',
    0,
    2,
    4,
    'Step 1.4: Extract legacy navigation into navigation_inventory.json (migration input).'
  );

-- Link gates under Phase 3 QA
INSERT OR IGNORE INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, branch_order, depth_hint, notes)
VALUES
  (
    'edge_phase3_qa__nav_validation',
    'default',
    'node_phase3_qa',
    'node_phase3_nav_validation_gate',
    'rel_part_of',
    0,
    1,
    4,
    'Navigation validation is a launch-blocking QA gate.'
  ),
  (
    'edge_phase3_qa__launch_approval',
    'default',
    'node_phase3_qa',
    'node_phase3_launch_approval_gate',
    'rel_part_of',
    0,
    2,
    4,
    'Represents the full TOP 1% launch approval checklist.'
  );

-- Update Phase 3 Extraction node to mention navigation inventory (legacy) as an output
UPDATE node
SET
  short_def = 'Crawl old site, extract brand kit, content inventory, and legacy navigation (migration input).',
  why_important = 'Preserves brand trust and facts, captures legacy navigation for migration, and identifies what should be kept vs rewritten.'
WHERE id = 'node_phase3_extraction' AND map_id = 'default';

