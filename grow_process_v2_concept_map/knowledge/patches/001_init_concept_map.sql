-- grow_process_v2 — Concept Flow Map (Sense-Making)
-- Explains WHAT the system is and WHY it works.

PRAGMA foreign_keys = ON;

UPDATE map
SET
  name = 'GROW Process v2 - Concept Flow',
  description = 'Sense-making map for why GROW v2 works: owner truth + guardrails → evidence-based research → strategy as contract → execution system → measurement and iteration.',
  max_depth = 5,
  max_children = 4
WHERE id = 'default';

UPDATE node
SET
  label = 'Why GROW v2 Works',
  short_def = 'A logic chain that turns owner truth and research into a measurable TOP 1% website + GBP system.',
  why_important = 'Explains the model so procedures stay aligned and do not drift into generic SEO/website work.',
  tags = 'grow,v2,concept,root'
WHERE id = 'node_root' AND map_id = 'default';

-- Root supporting concepts (avoid single-child root)
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_top1_outcomes', 'default',
 'TOP 1% Outcomes',
 'The system targets measurable outcomes: conversion, performance, trust, and local visibility.',
 'If outcomes aren’t explicit, execution degrades into busywork.',
 'outcomes,top1,metrics'),
('node_system_scope', 'default',
 'System Scope (Website + GBP)',
 'GROW v2 treats website + Google Business Profile as one coupled local growth system.',
 'Local results require alignment between on-site content and GBP/entity signals.',
 'scope,website,gbp');

-- Trunk concepts (logic chain)
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_owner_truth', 'default',
 'Owner Truth + Guardrails',
 'Capture goals, constraints, and operational reality before prescribing solutions.',
 'Guardrails prevent misalignment and compliance/brand mistakes later.',
 'truth,guardrails,interview'),
('node_evidence_research', 'default',
 'Evidence-Based Research',
 'Use VoC, competitors, SEO baseline, and entity signals to replace opinions with evidence.',
 'Evidence is the input for strategy and copy that converts.',
 'research,evidence'),
('node_strategy_contract', 'default',
 'Strategy as Contract',
 'Convert research into approved decisions: priorities, sequencing, and “do not do” rules.',
 'A signed plan prevents rework and protects focus during build.',
 'strategy,contract,alignment'),
('node_execution_system', 'default',
 'Execution System',
 'Design + rebuild with preservation (brand + SEO equity) and reproducible deployment.',
 'Execution quality determines real rankings, conversion, and maintainability.',
 'execution,design,deploy'),
('node_measure_iterate', 'default',
 'Measurement + Iteration',
 'Instrument and improve based on signals (GSC, GBP actions, conversions, CWV).',
 'Iteration is how the system compounds; measurement prevents guessing.',
 'measurement,iteration');

-- Owner truth children
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_inputs_validation', 'default',
 'Inputs Validation',
 'Correct location, services, service area, and conversion goal are prerequisites.',
 'Bad inputs produce bad research and wrong strategy.',
 'inputs,validation'),
('node_constraints_guardrails', 'default',
 'Constraints + Do/Don’t',
 'Brand voice, compliance rules, boundaries, and what must not be done.',
 'Constraints prevent irreversible mistakes in copy/design and GBP policy risks.',
 'constraints,do-dont'),
('node_operational_reality', 'default',
 'Operational Reality',
 'Lead handling, booking flow, hours, response SLAs, and capacity constraints.',
 'A high-converting site fails if operations can’t fulfill the promise.',
 'operations,conversion');

-- Evidence research children
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_customer_language', 'default',
 'Customer Language (VoC)',
 'Verbatim phrases, objections, FAQs from reviews/forums.',
 'Using real language improves relevance and conversion.',
 'voc,language'),
('node_market_intelligence', 'default',
 'Market Intelligence',
 'Who wins locally, why they win, and what it takes to outrank.',
 'Competitive reality informs prioritization and differentiation.',
 'market,competitors'),
('node_entity_authority', 'default',
 'Entity Authority',
 'GBP, citations, reviews, and NAP consistency as trust signals.',
 'Local rankings depend on prominence + consistency beyond the website.',
 'entity,gbp,citations,reviews');

-- Strategy contract children
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_prioritization_roadmap', 'default',
 'Prioritization + Roadmap',
 'Sequence work (30/60/90) with owners, dependencies, and risks.',
 'Focus turns research into execution instead of an “info dump.”',
 'roadmap,priorities'),
('node_website_gbp_alignment', 'default',
 'Website ↔ GBP Alignment',
 'Ensure categories/services/offers match between site, GBP, and citations.',
 'Misalignment reduces relevance and confuses both users and Google.',
 'alignment,website,gbp'),
('node_risk_control', 'default',
 'Risk Control',
 'Explicitly decide what not to do (spam, manipulative tactics, policy violations).',
 'Avoids short-term hacks that trigger penalties or reputation damage.',
 'risk,policy,avoid');

-- Execution system children
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_brand_preservation', 'default',
 'Brand Preservation',
 'Extract and respect existing brand identity (or define it if new).',
 'Preserving trust accelerates conversion and reduces stakeholder friction.',
 'brand,trust'),
('node_seo_equity_preservation', 'default',
 'SEO Equity Preservation',
 'Migration mapping, redirects, internal links, and sitemap continuity.',
 'Preserves rankings and traffic during a rebuild.',
 'seo,migration,redirects'),
('node_private_repo_deploy', 'default',
 'Private Repo Deployment',
 'Reproducible build + deploy via private GitHub repo and staged launches.',
 'Private repos protect client work; reproducibility enables safe iteration.',
 'github,deploy,private');

-- Measurement & iteration children
INSERT INTO node (id, map_id, label, short_def, why_important, tags) VALUES
('node_kpi_dashboard', 'default',
 'KPIs + Instrumentation',
 'Define KPIs and implement tracking (GA4, calls, forms, GBP actions).',
 'Without measurement you can’t prove or improve performance.',
 'kpi,analytics'),
('node_iteration_loop', 'default',
 'Iteration Loop',
 'Improve based on signals: content expansion, UX refinement, technical fixes.',
 'Iteration is how the system compounds results over time.',
 'iterate,improve'),
('node_gbp_operations', 'default',
 'GBP Operations',
 'Ongoing posts, photos, Q&A, reviews, and category/service maintenance.',
 'GBP is a living asset; maintenance sustains and grows local visibility.',
 'gbp,operations');

-- Root edges (trunk + support)
INSERT INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, depth_hint, why, how, notes) VALUES
('edge_root__trunk_start', 'default', 'node_root', 'node_owner_truth', 'rel_precedes', 1, 1,
 'You must understand constraints and goals before research can be correctly scoped.',
 'Interview the owner to capture guardrails, assets, access, and operational reality.',
 NULL);

INSERT INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, branch_order, depth_hint, why, how, notes) VALUES
('edge_root__outcomes', 'default', 'node_root', 'node_top1_outcomes', 'rel_part_of', 0, 1, 1,
 'Outcomes define what “good” means and prevent drifting into vanity work.',
 'Use explicit TOP 1% metrics and conversion goals to judge decisions.',
 NULL),
('edge_root__scope', 'default', 'node_root', 'node_system_scope', 'rel_part_of', 0, 2, 1,
 'The system must treat website and GBP as coupled assets in local SEO.',
 'Align on-site content, GBP categories/services, and entity signals as one plan.',
 NULL);

-- Trunk chain
INSERT INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, depth_hint, why, how, notes) VALUES
('edge_truth__research', 'default', 'node_owner_truth', 'node_evidence_research', 'rel_precedes', 1, 1,
 'Guardrails and inputs determine which evidence matters and which tactics are allowed.',
 'Use validated inputs/constraints to scope competitor/VoC/SEO/entity research.',
 NULL),
('edge_research__strategy', 'default', 'node_evidence_research', 'node_strategy_contract', 'rel_precedes', 1, 1,
 'Research has value only when it becomes decisions and priorities.',
 'Synthesize deliverables into explicit “do / don’t / build first” commitments.',
 NULL),
('edge_strategy__execution', 'default', 'node_strategy_contract', 'node_execution_system', 'rel_precedes', 1, 1,
 'Execution quality depends on a clear plan that the owner agrees to.',
 'Convert the strategy into a build spec and constraints for design/copy/deploy.',
 NULL),
('edge_execution__measure', 'default', 'node_execution_system', 'node_measure_iterate', 'rel_precedes', 1, 1,
 'A website/GBP system must be measurable and iterated to stay TOP 1%.',
 'Instrument the build, launch safely, then iterate based on KPI signals.',
 NULL);

-- Owner truth part_of edges
INSERT INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, branch_order, depth_hint, why, how, notes) VALUES
('edge_truth__inputs', 'default', 'node_owner_truth', 'node_inputs_validation', 'rel_part_of', 0, 1, 2,
 'Correct inputs are prerequisites for correct research and strategy.',
 'Validate location, services, service area, and conversion goal before work starts.',
 NULL),
('edge_truth__constraints', 'default', 'node_owner_truth', 'node_constraints_guardrails', 'rel_part_of', 0, 2, 2,
 'Constraints define what is acceptable and prevent compliance/brand failures.',
 'Capture do/don’t rules, voice/tone, and policy constraints early.',
 NULL),
('edge_truth__ops', 'default', 'node_owner_truth', 'node_operational_reality', 'rel_part_of', 0, 3, 2,
 'Conversion design must match what the business can operationally fulfill.',
 'Document lead handling, booking flow, response times, and capacity limits.',
 NULL);

-- Evidence research part_of edges
INSERT INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, branch_order, depth_hint, why, how, notes) VALUES
('edge_research__voc', 'default', 'node_evidence_research', 'node_customer_language', 'rel_part_of', 0, 1, 2,
 'Verbatim customer language improves relevance and conversion.',
 'Mine reviews/forums to extract objections, FAQs, and phrases to reuse in copy.',
 NULL),
('edge_research__market', 'default', 'node_evidence_research', 'node_market_intelligence', 'rel_part_of', 0, 2, 2,
 'Local competition determines what it takes to win and where to differentiate.',
 'Analyze winners (GBP + organic) to produce win theses and page priorities.',
 NULL),
('edge_research__entity', 'default', 'node_evidence_research', 'node_entity_authority', 'rel_part_of', 0, 3, 2,
 'Local trust is built through entity consistency and reputation signals.',
 'Plan GBP/citations/reviews so Google can confidently trust the business entity.',
 NULL);

-- Strategy contract part_of edges
INSERT INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, branch_order, depth_hint, why, how, notes) VALUES
('edge_strategy__roadmap', 'default', 'node_strategy_contract', 'node_prioritization_roadmap', 'rel_part_of', 0, 1, 2,
 'A strategy must sequence work into an executable plan.',
 'Create 30/60/90 priorities with owners, dependencies, and milestones.',
 NULL),
('edge_strategy__align', 'default', 'node_strategy_contract', 'node_website_gbp_alignment', 'rel_part_of', 0, 2, 2,
 'Alignment between site and GBP prevents relevance gaps.',
 'Map services/categories/offers consistently across website, GBP, and citations.',
 NULL),
('edge_strategy__risk', 'default', 'node_strategy_contract', 'node_risk_control', 'rel_part_of', 0, 3, 2,
 'Explicit “don’t” rules prevent spam tactics and policy risk.',
 'Define banned tactics and guidelines; document competitor spam as data, not a template.',
 NULL);

-- Execution system part_of edges
INSERT INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, branch_order, depth_hint, why, how, notes) VALUES
('edge_execution__brand', 'default', 'node_execution_system', 'node_brand_preservation', 'rel_part_of', 0, 1, 2,
 'Brand continuity preserves trust while modernizing experience.',
 'Extract colors/fonts/logos and apply them consistently in the new design system.',
 NULL),
('edge_execution__equity', 'default', 'node_execution_system', 'node_seo_equity_preservation', 'rel_part_of', 0, 2, 2,
 'Rebuilds can destroy rankings unless SEO equity is preserved.',
 'Create URL mapping + redirects + internal link continuity and validate after launch.',
 NULL),
('edge_execution__deploy', 'default', 'node_execution_system', 'node_private_repo_deploy', 'rel_part_of', 0, 3, 2,
 'Reproducible deployment prevents fragile one-off launches.',
 'Ship via a private repo with staged/noindex previews and rollback capability.',
 NULL);

-- Measurement + iteration part_of edges
INSERT INTO edge (id, map_id, from_node_id, to_node_id, rel_type_id, is_trunk, branch_order, depth_hint, why, how, notes) VALUES
('edge_measure__kpis', 'default', 'node_measure_iterate', 'node_kpi_dashboard', 'rel_part_of', 0, 1, 2,
 'KPIs make performance visible and actionable.',
 'Instrument GA4/calls/forms/GBP actions; define success targets and reporting cadence.',
 NULL),
('edge_measure__iterate', 'default', 'node_measure_iterate', 'node_iteration_loop', 'rel_part_of', 0, 2, 2,
 'Iteration turns a static site into a compounding asset.',
 'Use signals to decide what to improve, expand, or fix each cycle.',
 NULL),
('edge_measure__gbp_ops', 'default', 'node_measure_iterate', 'node_gbp_operations', 'rel_part_of', 0, 3, 2,
 'GBP requires ongoing activity and hygiene to sustain local visibility.',
 'Maintain posts/photos/Q&A/reviews and keep business info consistent over time.',
 NULL);

