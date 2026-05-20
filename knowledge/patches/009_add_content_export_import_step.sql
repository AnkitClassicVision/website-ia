-- 009_add_content_export_import_step.sql
-- Adds a Phase 3 extraction step to export legacy content via API/folder and normalize it for the new site (especially blog posts).
-- Date: 2026-02-03

PRAGMA foreign_keys = ON;

-- Step 1.6: Content Export + Import Package
INSERT OR IGNORE INTO node (id, map_id, label, short_def, why_important, deep_dive, example, eli5, tags)
VALUES (
  'node_phase3_content_export_import',
  'default',
  'Content Export + Import Package',
  'Export legacy site content via CMS/API or folder export and normalize it for the new site (posts/pages/media) with a migration manifest.',
  'Migration fails when content is “scraped” instead of properly exported. A structured export preserves dates, authors, categories, and slugs — especially for blogs.',
  'Preferred: admin export (WordPress WXR XML + REST API for media, Webflow CSV export, headless CMS API export). Fallback: repo/folder export for Markdown/MDX. Output cms_export/ (raw), content/ (normalized MD/MDX/JSON), and content_migration_manifest.json mapping old URLs/CMS IDs to new slugs + redirect decisions. Preserve high-value blog slugs when possible; otherwise 301 map every post URL.',
  'Export all legacy blog posts, keep their slugs (/blog/my-post/), and map any changed URLs with 301 redirects using content_migration_manifest.json.',
  'Download the old content in a clean format so the new site can import it without losing details.',
  'content,migration,blog,cms,export,import'
);

-- Link it under Phase 3 Extraction + Inventory (max children = 4)
INSERT OR IGNORE INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, branch_order, depth_hint, notes)
VALUES (
  'edge_phase3_extraction__content_export_import',
  'default',
  'node_phase3_extraction',
  'node_phase3_content_export_import',
  'rel_part_of',
  0,
  4,
  4,
  'Step 1.6: Export legacy content via API/folder and create an importable content package + migration manifest.'
);

-- Update Phase 3 Extraction node summary to include the export/import package
UPDATE node
SET
  short_def = 'Crawl old site, extract brand kit, content inventory, legacy navigation, and a structured content export/import package.',
  why_important = 'Preserves brand trust and facts, captures legacy navigation for migration, and packages legacy content (especially blog posts) for clean import.'
WHERE id = 'node_phase3_extraction' AND map_id = 'default';

