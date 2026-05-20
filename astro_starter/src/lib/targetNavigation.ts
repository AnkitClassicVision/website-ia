import fs from "node:fs";
import { fileURLToPath } from "node:url";

import { normalizePath } from "./url";

export type MobileStrategy = "accordion" | "hamburger" | "tab" | "drawer" | "off-canvas";

export interface NavItem {
	label: string;
	href: string;
	children?: NavItem[];
}

export interface TargetNavigation {
	source_ia?: string;
	header_nav: {
		primary: NavItem[];
		utility?: NavItem[];
	};
	footer_nav?: {
		columns?: { heading: string; links: NavItem[] }[];
		legal?: NavItem[];
	};
	mobile_strategy: MobileStrategy;
	notes?: string;
}

let cachedNav: TargetNavigation | null = null;

function readJsonFile<T>(fileUrl: URL): T {
	const filePath = fileURLToPath(fileUrl);
	const raw = fs.readFileSync(filePath, "utf-8");
	return JSON.parse(raw) as T;
}

function assert(condition: unknown, message: string): asserts condition {
	if (!condition) throw new Error(message);
}

function normalizeItem(item: NavItem): NavItem {
	return {
		...item,
		href: item.href.startsWith("http") || item.href.startsWith("tel:") || item.href.startsWith("mailto:")
			? item.href
			: normalizePath(item.href),
		children: item.children?.map(normalizeItem),
	};
}

function validateNav(doc: unknown): TargetNavigation {
	assert(!!doc && typeof doc === "object", "target_navigation.json must be a JSON object");
	const typed = doc as Partial<TargetNavigation>;

	assert(!!typed.header_nav, "target_navigation.json must include header_nav");
	assert(Array.isArray(typed.header_nav?.primary), "target_navigation.json header_nav.primary must be an array");
	assert(typeof typed.mobile_strategy === "string", "target_navigation.json must include mobile_strategy");

	const normalized: TargetNavigation = {
		source_ia: typed.source_ia,
		mobile_strategy: typed.mobile_strategy as MobileStrategy,
		header_nav: {
			primary: typed.header_nav.primary.map(normalizeItem),
			utility: typed.header_nav.utility?.map(normalizeItem),
		},
		footer_nav: typed.footer_nav
			? {
					columns: typed.footer_nav.columns?.map((c) => ({
						heading: c.heading,
						links: c.links.map(normalizeItem),
					})),
					legal: typed.footer_nav.legal?.map(normalizeItem),
				}
			: undefined,
		notes: typed.notes,
	};

	return normalized;
}

export function getTargetNavigation(): TargetNavigation {
	if (cachedNav) return cachedNav;
	const navUrl = new URL("../../target_navigation.json", import.meta.url);
	const doc = readJsonFile<unknown>(navUrl);
	cachedNav = validateNav(doc);
	return cachedNav;
}

