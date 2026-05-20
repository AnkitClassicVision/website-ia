-- 007_add_design_taste_calibration.sql
-- Updates Phase 0 guardrails to include design taste calibration and updates Phase 3 style/build to include 1-page demo sprint fallback.
-- Date: 2026-02-02

PRAGMA foreign_keys = ON;

UPDATE node
SET
  short_def = 'Capture brand voice, compliance rules, offer boundaries, “must not do” requirements, and design taste calibration (love/hate references, adjectives, motion tolerance).',
  why_important = 'Guardrails prevent copy/design mistakes, avoid generic aesthetics, and keep execution aligned to the owner.',
  deep_dive = 'Ask for 3 sites they love + 3 they hate (any industry) and extract why (type, spacing, color, motion, vibe). Capture 5 adjectives that must describe the site and any hard “no” boundaries. If they cannot decide, run a Design Direction Sprint: produce 3 one-page demos and have the owner pick 1 direction before full build.'
WHERE id = 'node_phase0_guardrails' AND map_id = 'default';

UPDATE node
SET
  why_important = 'Style choice is where most “AI template” sites happen. A clear, opinionated direction (plus a demo sprint when needed) prevents generic output and improves perceived quality.',
  deep_dive = 'If stakeholder is unsure, generate 3 distinct one-page homepage demos (A/B/C) using brand kit + target_ia.json + target_navigation.json. Each demo must include nav, hero, one services section, one proof section, one conversion section, and footer, plus 1–2 signature nuances (typography moment, texture system, motion choreography). Stakeholder picks 1 direction, then generate tokens/components/templates consistently.'
WHERE id = 'node_phase3_style_build' AND map_id = 'default';

