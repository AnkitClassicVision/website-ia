import fs from "node:fs";
import { fileURLToPath } from "node:url";

import { normalizePath } from "./url";

export type TargetIaPageStatus = "required" | "optional" | "future";

export type TargetIaPageType =
	| "home"
	| "service"
	| "service_detail"
	| "location"
	| "about"
	| "team"
	| "contact"
	| "faq"
	| "reviews"
	| "blog"
	| "post"
	| "legal"
	| "utility"
	| "other";

export type SearchIntent = "transactional" | "informational" | "navigational";

export interface TargetIaPage {
	id: string;
	slug: string;
	type: TargetIaPageType;
	parent_id?: string | null;
	nav_label?: string;
	title?: string;
	h1: string;
	primary_keyword?: string;
	intent?: SearchIntent;
	voc_phrases?: string[];
	proof_elements?: string[];
	primary_cta: { label: string; href: string };
	internal_links?: string[];
	status?: TargetIaPageStatus;
	notes?: string;
}

export interface TargetIaCollection {
	id: string;
	type: "blog_posts" | "docs" | "locations" | "other";
	slug_prefix: string;
	allow_extra_in_sitemap?: boolean;
	notes?: string;
}

export interface TargetIa {
	version: number;
	site?: { name?: string; primary_domain?: string; notes?: string };
	source?: { strategic_plan?: string; website_blueprint?: string };
	pages: TargetIaPage[];
	collections?: TargetIaCollection[];
}

let cachedIa: TargetIa | null = null;

function readJsonFile<T>(fileUrl: URL): T {
	const filePath = fileURLToPath(fileUrl);
	const raw = fs.readFileSync(filePath, "utf-8");
	return JSON.parse(raw) as T;
}

function assert(condition: unknown, message: string): asserts condition {
	if (!condition) throw new Error(message);
}

function validateIa(doc: unknown): TargetIa {
	assert(!!doc && typeof doc === "object", "target_ia.json must be a JSON object");
	const typed = doc as Partial<TargetIa>;
	assert(typeof typed.version === "number", "target_ia.json must include a numeric 'version'");
	assert(Array.isArray(typed.pages) && typed.pages.length > 0, "target_ia.json must include a non-empty pages[]");

	const ids = new Set<string>();
	const slugs = new Set<string>();

	for (const [i, page] of typed.pages.entries()) {
		assert(!!page && typeof page === "object", `pages[${i}] must be an object`);
		const p = page as Partial<TargetIaPage>;

		assert(typeof p.id === "string" && p.id.trim(), `pages[${i}].id is required`);
		assert(typeof p.slug === "string" && p.slug.trim(), `pages[${i}].slug is required`);
		assert(typeof p.type === "string" && p.type.trim(), `pages[${i}].type is required`);
		assert(typeof p.h1 === "string" && p.h1.trim(), `pages[${i}].h1 is required`);
		assert(
			!!p.primary_cta && typeof p.primary_cta === "object",
			`pages[${i}].primary_cta is required`,
		);
		assert(
			typeof p.primary_cta?.label === "string" && p.primary_cta.label.trim(),
			`pages[${i}].primary_cta.label is required`,
		);
		assert(
			typeof p.primary_cta?.href === "string" && p.primary_cta.href.trim(),
			`pages[${i}].primary_cta.href is required`,
		);

		const normalizedSlug = normalizePath(p.slug);
		p.slug = normalizedSlug;

		assert(!ids.has(p.id), `Duplicate page id found: ${p.id}`);
		ids.add(p.id);

		assert(!slugs.has(normalizedSlug), `Duplicate page slug found: ${normalizedSlug}`);
		slugs.add(normalizedSlug);
	}

	return typed as TargetIa;
}

export function getTargetIa(): TargetIa {
	if (cachedIa) return cachedIa;
	const iaUrl = new URL("../../target_ia.json", import.meta.url);
	const doc = readJsonFile<unknown>(iaUrl);
	cachedIa = validateIa(doc);
	return cachedIa;
}

export function getTargetPageBySlug(slug: string): TargetIaPage | null {
	const normalized = normalizePath(slug);
	return getTargetIa().pages.find((p) => p.slug === normalized) ?? null;
}

export function getRoutableTargetPages(): TargetIaPage[] {
	return getTargetIa().pages.filter((p) => (p.status ?? "required") !== "future");
}

export function getTargetPageLabel(slug: string): string {
	const page = getTargetPageBySlug(slug);
	if (!page) return normalizePath(slug);
	return page.nav_label?.trim() || page.h1;
}

export function getAllowedExtraSitemapPrefixes(): string[] {
	const ia = getTargetIa();
	return (ia.collections ?? [])
		.filter((c) => c.allow_extra_in_sitemap !== false)
		.map((c) => normalizePath(c.slug_prefix) + "/")
		.map((p) => p.replace(/\/+$/, "/"));
}

