-- grow_process_v2 — Procedural Flow Map
-- End-to-end execution: interview → research → strategy → rebuild → deploy → iterate

PRAGMA foreign_keys = ON;

UPDATE map
SET
  name = 'GROW Process v2 - Procedural Flow',
  description = 'Execution map for GROW Process v2: interview + guardrails, research (A–G), strategic plan, website rebuild, private GitHub deploy, migration, and post-launch iteration.',
  max_depth = 5,
  max_children = 4
WHERE id = 'default';

UPDATE node
SET
  label = 'GROW Process v2',
  short_def = 'Interview-driven local business workflow: research → plan → rebuild → deploy → iterate',
  why_important = 'Prevents strategy drift, preserves SEO equity, and produces measurable TOP 1% website + GBP outcomes.',
  tags = 'grow,v2,procedural,website,gbp'
WHERE id = 'node_root' AND map_id = 'default';

-- Root support (avoid single-child root)
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_reference_documents', 'default',
 'Reference: Source Documents',
 'Primary docs used across phases (interview, research, plan, design, deploy).',
 'Keeps execution grounded in the source process documents and reduces drift.',
 'reference,docs');

-- Phase nodes (trunk)
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_phase0_interview', 'default',
 'Phase 0: Owner Interview + Guardrails',
 'Capture goals, constraints, do/don’t, assets, access, and operational reality.',
 'If constraints aren’t captured early, research/design will drift and the build will be wrong.',
 'phase,interview,guardrails'),
('node_phase1_research', 'default',
 'Phase 1: Research (A–G)',
 'Run enhanced local research: competitors, VoC, SEO, content, citations, reviews, monitoring.',
 'Research is the evidence base for copy, architecture, GBP actions, and prioritization.',
 'phase,research,local-seo'),
('node_phase2_strategy_plan', 'default',
 'Phase 2: Strategic Plan (Approval Gate)',
 'Turn research into approved decisions: what to do, what not to do, and what to build first.',
 'Building without an approved plan causes rework and misalignment with the owner.',
 'phase,strategy,approval'),
('node_phase3_design_build', 'default',
 'Phase 3: Design + Rebuild',
 'Design system + templates + content population to TOP 1% standards.',
 'Execution quality (speed, UX, trust) determines conversion and rankings.',
 'phase,design,build'),
('node_phase4_deploy_migrate', 'default',
 'Phase 4: GitHub Deploy + Migration',
 'Private repo, deployment pipeline, URL mapping, redirects, sitemap, tracking.',
 'Shipping correctly preserves SEO equity and prevents accidental indexing mistakes.',
 'phase,deploy,github,migration'),
('node_phase5_post_launch', 'default',
 'Phase 5: Post-Launch Iterate',
 'Monitor KPIs, run the GBP/reviews engine, and iterate based on real signals.',
 'TOP 1% results compound via iteration; launch is the beginning, not the end.',
 'phase,iterate,monitoring');

-- Phase 0 children
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_phase0_inputs_gate', 'default',
 'Inputs Validation Gate',
 'Confirm required inputs (location, services, conversion goal, service area) are complete and accurate.',
 'Bad inputs create bad research and bad strategy; validate before you invest time.',
 'inputs,validation,gate'),
('node_phase0_guardrails', 'default',
 'Do/Don’t + Constraints',
 'Capture brand voice, compliance rules, offer boundaries, and “must not do” requirements.',
 'Guardrails prevent copy/design mistakes and keep the plan aligned to the owner.',
 'constraints,guardrails,do-dont'),
('node_phase0_assets_access', 'default',
 'Assets + Access Collection',
 'Collect logos/photos/content and access to website/CMS, GBP, GSC/GA4 where possible.',
 'High-quality assets and access reduce guesswork and enable measurement.',
 'assets,access,gbp,gsc,ga4');

-- Phase 1 children (module groups)
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_phase1_ab', 'default',
 'Modules A–B: Competitors + VoC',
 'Identify who wins and extract verbatim customer language.',
 'Market reality + customer language drives positioning and conversion.',
 'research,competitors,voc'),
('node_phase1_cd', 'default',
 'Modules C–D: SEO Audit + Content Strategy',
 'Baseline technical/local SEO and build the page map + briefs.',
 'Architecture and technical baselines protect rankings and drive scalable content.',
 'research,audit,content'),
('node_phase1_efg', 'default',
 'Modules E–G: Citations + Reviews + Monitoring',
 'Entity authority, reputation engine, and measurement framework.',
 'GBP + entity + measurement are core local ranking and proof systems.',
 'research,citations,reviews,monitoring');

-- Phase 2 children
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_phase2_website_strategy', 'default',
 'Website Strategy',
 'Page map, positioning, offers, CTAs, and conversion flows aligned to research.',
 'This is the blueprint for what gets built and how it converts.',
 'strategy,website,conversion'),
('node_phase2_gbp_strategy', 'default',
 'GBP Strategy',
 'Categories, services, posts cadence, Q&A plan, photos plan, and review engine.',
 'GBP is a core local ranking asset; strategy must be explicit and actionable.',
 'strategy,gbp,gmb,local'),
('node_phase2_roadmap_kpis', 'default',
 'Roadmap + KPIs',
 '30/60/90 plan, owners, risks, and measurable targets.',
 'A plan without owners and metrics is not executable.',
 'strategy,roadmap,kpi');

-- Phase 3 children
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_phase3_extraction', 'default',
 'Extraction + Inventory',
 'Crawl old site, extract brand kit, content inventory, and reusable assets.',
 'Preserves brand trust and identifies what should be kept vs rewritten.',
 'design,extract,inventory'),
('node_phase3_style_build', 'default',
 'Style Selection + Build',
 'Select style direction, generate tokens/templates, populate pages with research-driven content.',
 'Design must match the vertical and use VoC to convert; tokens prevent inconsistency.',
 'design,style,build'),
('node_phase3_qa', 'default',
 'QA (TOP 1% Gates)',
 'Performance, accessibility, schema, conversion flow, and redirect readiness checks.',
 'QA gates prevent shipping a slow or broken site that won’t rank or convert.',
 'qa,performance,accessibility,seo');

-- Phase 4 children
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_phase4_private_repo', 'default',
 'Private GitHub Repo',
 'Create a private repo and push the new site with reproducible build instructions.',
 'Version control enables safe iteration, reviews, rollbacks, and clean deployments.',
 'github,repo,private,deploy'),
('node_phase4_redirects', 'default',
 'Migration Map + Redirects',
 'Old→new URL map, 301 redirects, and internal link updates.',
 'Preserves SEO equity from legacy URLs and prevents traffic loss.',
 'migration,redirects,301'),
('node_phase4_launch_checks', 'default',
 'Launch Checklist',
 'Robots/sitemap, tracking, GSC, GBP website link updates, and smoke tests.',
 'Launch mistakes cause indexing problems and broken measurement.',
 'launch,tracking,gsc,gbp');

-- Phase 5 children
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_phase5_monitor', 'default',
 'Monitor Signals',
 'Track rankings, GBP actions, conversions, and site performance.',
 'Signals decide what to improve next and prove ROI.',
 'monitoring,signals,kpi'),
('node_phase5_reputation_entity', 'default',
 'Reputation + Entity Growth',
 'Run the review engine and citation plan; keep NAP consistent.',
 'Local rankings depend on prominence and entity consistency.',
 'reviews,citations,entity'),
('node_phase5_iterate', 'default',
 'Iterate Website + GBP',
 'Expand content, refine conversion elements, and maintain GBP posts/Q&A.',
 'Iteration is how the system compounds beyond “launch.”',
 'iterate,content,gbp');

-- Trunk edges (execution order)
INSERT INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, depth_hint, notes) VALUES
('edge_root__phase0', 'default', 'node_root', 'node_phase0_interview', 'rel_precedes', 1, 1,
 'Start by interviewing the owner and capturing guardrails to prevent downstream drift.'),
('edge_phase0__phase1', 'default', 'node_phase0_interview', 'node_phase1_research', 'rel_precedes', 1, 1,
 'Validated inputs and guardrails focus research on what matters and what is allowed.'),
('edge_phase1__phase2', 'default', 'node_phase1_research', 'node_phase2_strategy_plan', 'rel_precedes', 1, 1,
 'Research outputs become decisions and a prioritized plan.'),
('edge_phase2__phase3', 'default', 'node_phase2_strategy_plan', 'node_phase3_design_build', 'rel_precedes', 1, 1,
 'Build only after the strategy plan is approved.'),
('edge_phase3__phase4', 'default', 'node_phase3_design_build', 'node_phase4_deploy_migrate', 'rel_precedes', 1, 1,
 'Deployment/migration turns the build into a live, measurable system.'),
('edge_phase4__phase5', 'default', 'node_phase4_deploy_migrate', 'node_phase5_post_launch', 'rel_precedes', 1, 1,
 'Post-launch iteration uses real signals to improve rankings and conversions.');

-- Root support edge (avoid single-child root)
INSERT INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, branch_order, depth_hint, notes) VALUES
('edge_root__refs', 'default', 'node_root', 'node_reference_documents', 'rel_part_of', 0, 1, 1,
 'Source docs: BUSINESS_OWNER_INTERVIEW.md, ENHANCED_LOCAL_RESEARCH_FRAMEWORK.md, STRATEGIC_PLAN.md, WEBSITE_DESIGN_PROCESS.md, WEBSITE_REBUILD_AND_GITHUB_DEPLOYMENT.md, MASTER_PROCESS_FLOW.md');

-- Phase children edges
INSERT INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, branch_order, depth_hint, notes) VALUES
('edge_phase0__inputs', 'default', 'node_phase0_interview', 'node_phase0_inputs_gate', 'rel_part_of', 0, 1, 2, NULL),
('edge_phase0__guardrails', 'default', 'node_phase0_interview', 'node_phase0_guardrails', 'rel_part_of', 0, 2, 2, NULL),
('edge_phase0__assets', 'default', 'node_phase0_interview', 'node_phase0_assets_access', 'rel_part_of', 0, 3, 2, NULL),

('edge_phase1__ab', 'default', 'node_phase1_research', 'node_phase1_ab', 'rel_part_of', 0, 1, 2, NULL),
('edge_phase1__cd', 'default', 'node_phase1_research', 'node_phase1_cd', 'rel_part_of', 0, 2, 2, NULL),
('edge_phase1__efg', 'default', 'node_phase1_research', 'node_phase1_efg', 'rel_part_of', 0, 3, 2, NULL),

('edge_phase2__website', 'default', 'node_phase2_strategy_plan', 'node_phase2_website_strategy', 'rel_part_of', 0, 1, 2, NULL),
('edge_phase2__gbp', 'default', 'node_phase2_strategy_plan', 'node_phase2_gbp_strategy', 'rel_part_of', 0, 2, 2, NULL),
('edge_phase2__kpis', 'default', 'node_phase2_strategy_plan', 'node_phase2_roadmap_kpis', 'rel_part_of', 0, 3, 2, NULL),

('edge_phase3__extract', 'default', 'node_phase3_design_build', 'node_phase3_extraction', 'rel_part_of', 0, 1, 2, NULL),
('edge_phase3__build', 'default', 'node_phase3_design_build', 'node_phase3_style_build', 'rel_part_of', 0, 2, 2, NULL),
('edge_phase3__qa', 'default', 'node_phase3_design_build', 'node_phase3_qa', 'rel_part_of', 0, 3, 2, NULL),

('edge_phase4__repo', 'default', 'node_phase4_deploy_migrate', 'node_phase4_private_repo', 'rel_part_of', 0, 1, 2, NULL),
('edge_phase4__redirects', 'default', 'node_phase4_deploy_migrate', 'node_phase4_redirects', 'rel_part_of', 0, 2, 2, NULL),
('edge_phase4__launch', 'default', 'node_phase4_deploy_migrate', 'node_phase4_launch_checks', 'rel_part_of', 0, 3, 2, NULL),

('edge_phase5__monitor', 'default', 'node_phase5_post_launch', 'node_phase5_monitor', 'rel_part_of', 0, 1, 2, NULL),
('edge_phase5__reputation', 'default', 'node_phase5_post_launch', 'node_phase5_reputation_entity', 'rel_part_of', 0, 2, 2, NULL),
('edge_phase5__iterate', 'default', 'node_phase5_post_launch', 'node_phase5_iterate', 'rel_part_of', 0, 3, 2, NULL);

