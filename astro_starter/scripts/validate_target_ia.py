#!/usr/bin/env python3
"""
Validate the Target IA spec (target_ia.json).

This checks:
- Required fields + uniqueness (id/slug)
- Blog presence (optional requirement) + allowed collection prefix
- Core-page research coverage (keyword/intent/VoC/proof/internal links)
- Optional: detect keyword cannibalization across core pages

Usage:
  python scripts/validate_target_ia.py --ia target_ia.json

Exit codes:
  0  OK
  1  Validation failed
  2  Error (parse/IO)
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any
from urllib.parse import unquote


CORE_PAGE_TYPES: set[str] = {"home", "service", "service_detail", "location"}


def normalize_path(path: str) -> str:
    path = unquote(path or "").strip()
    if not path:
        return "/"
    if not path.startswith("/"):
        path = "/" + path
    if path != "/" and path.endswith("/"):
        path = path[:-1]
    return path


def normalize_prefix(prefix: str) -> str:
    prefix = normalize_path(prefix)
    if prefix == "/":
        return "/"
    if not prefix.endswith("/"):
        prefix += "/"
    return prefix


def is_allowed_target(link: str, known_slugs: set[str], allowed_prefixes: set[str]) -> bool:
    link = normalize_path(link)
    if link in known_slugs:
        return True
    for prefix in allowed_prefixes:
        if prefix == "/":
            return True
        if link.startswith(prefix):
            return True
    return False


def read_json(path: Path) -> dict[str, Any]:
    doc = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(doc, dict):
        raise ValueError("IA JSON must be an object")
    return doc


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description="Validate target_ia.json completeness and research coverage")
    parser.add_argument("--ia", required=True, help="Path to target_ia.json")
    parser.add_argument("--require-blog", action="store_true", help="Fail if no blog index + posts collection")
    parser.add_argument(
        "--require-core-research",
        action="store_true",
        help="Fail if core pages missing primary_keyword/intent/voc/proof/internal links",
    )
    parser.add_argument(
        "--min-core-internal-links",
        type=int,
        default=3,
        help="Minimum internal_links count required for core pages when --require-core-research is set (default: 3)",
    )
    parser.add_argument(
        "--check-cannibalization",
        action="store_true",
        help="Fail if duplicate primary_keyword appears across core pages",
    )
    args = parser.parse_args(argv)

    ia_path = Path(args.ia)

    try:
        doc = read_json(ia_path)
        pages = doc.get("pages")
        if not isinstance(pages, list) or not pages:
            raise ValueError("IA spec must include a non-empty top-level 'pages' array")
        collections = doc.get("collections") or []
        if not isinstance(collections, list):
            raise ValueError("IA spec 'collections' must be an array when provided")
    except Exception as e:  # noqa: BLE001
        print(f"[ERROR] {e}", file=sys.stderr)
        return 2

    failures: list[str] = []

    ids_seen: set[str] = set()
    slugs_seen: set[str] = set()

    blog_pages: list[dict[str, Any]] = []
    core_pages: list[dict[str, Any]] = []

    # Allow internal links to known page slugs plus allowed collection prefixes.
    allowed_prefixes: set[str] = set()
    for collection in collections:
        if not isinstance(collection, dict):
            continue
        if collection.get("allow_extra_in_sitemap", True) is False:
            continue
        slug_prefix = collection.get("slug_prefix")
        if isinstance(slug_prefix, str) and slug_prefix.strip():
            allowed_prefixes.add(normalize_prefix(slug_prefix))

    for i, page in enumerate(pages):
        if not isinstance(page, dict):
            failures.append(f"pages[{i}] must be an object")
            continue

        page_id = page.get("id")
        slug = page.get("slug")
        page_type = page.get("type")
        h1 = page.get("h1")
        primary_cta = page.get("primary_cta")

        if not isinstance(page_id, str) or not page_id.strip():
            failures.append(f"pages[{i}].id is required")
        else:
            if page_id in ids_seen:
                failures.append(f"Duplicate page id: {page_id!r}")
            ids_seen.add(page_id)

        if not isinstance(slug, str) or not slug.strip():
            failures.append(f"pages[{i}].slug is required")
            normalized_slug = None
        else:
            normalized_slug = normalize_path(slug)
            if normalized_slug in slugs_seen:
                failures.append(f"Duplicate slug: {normalized_slug!r}")
            slugs_seen.add(normalized_slug)

        if not isinstance(page_type, str) or not page_type.strip():
            failures.append(f"pages[{i}].type is required")

        if not isinstance(h1, str) or not h1.strip():
            failures.append(f"pages[{i}].h1 is required")

        if not isinstance(primary_cta, dict) or not isinstance(primary_cta.get("label"), str) or not isinstance(
            primary_cta.get("href"), str
        ):
            failures.append(f"pages[{i}].primary_cta.label + primary_cta.href are required")

        if page_type == "blog":
            blog_pages.append(page)
        if page_type in CORE_PAGE_TYPES:
            core_pages.append(page)

    # Validate internal_links targets exist (or are under allowed collection prefixes)
    for i, page in enumerate(pages):
        if not isinstance(page, dict):
            continue
        links = page.get("internal_links") or []
        if links is None:
            continue
        if not isinstance(links, list):
            failures.append(f"pages[{i}].internal_links must be an array when provided")
            continue
        for link in links:
            if not isinstance(link, str) or not link.strip():
                failures.append(f"pages[{i}].internal_links contains an invalid entry")
                continue
            if not is_allowed_target(link, slugs_seen, allowed_prefixes):
                failures.append(f"pages[{i}] internal_links points to unknown slug/prefix: {normalize_path(link)!r}")

    # Blog requirements (optional)
    if args.require_blog:
        if not blog_pages:
            failures.append("Missing blog index page (type='blog'). Add /blog (or equivalent) to pages[].")
        else:
            # Require a blog_posts collection matching the blog slug prefix
            blog_slug = normalize_path(blog_pages[0].get("slug") or "/blog")
            expected_prefix = normalize_prefix(blog_slug + "/")
            found = False
            for collection in collections:
                if not isinstance(collection, dict):
                    continue
                if collection.get("allow_extra_in_sitemap", True) is False:
                    continue
                slug_prefix = collection.get("slug_prefix")
                if isinstance(slug_prefix, str) and normalize_prefix(slug_prefix) == expected_prefix:
                    found = True
                    break
            if not found:
                failures.append(
                    f"Missing blog posts collection for prefix {expected_prefix!r}. Add collections[].slug_prefix for blog posts."
                )

    # Core research coverage (optional)
    if args.require_core_research:
        for page in core_pages:
            pid = page.get("id")
            slug = normalize_path(page.get("slug") or "/")

            primary_keyword = page.get("primary_keyword")
            intent = page.get("intent")
            voc = page.get("voc_phrases") or []
            proof = page.get("proof_elements") or []
            links = page.get("internal_links") or []

            if not isinstance(primary_keyword, str) or not primary_keyword.strip():
                failures.append(f"Core page missing primary_keyword: id={pid!r} slug={slug!r}")
            if not isinstance(intent, str) or not intent.strip():
                failures.append(f"Core page missing intent: id={pid!r} slug={slug!r}")
            if not isinstance(voc, list) or len([v for v in voc if isinstance(v, str) and v.strip()]) < 1:
                failures.append(f"Core page missing voc_phrases (>=1): id={pid!r} slug={slug!r}")
            if not isinstance(proof, list) or len([p for p in proof if isinstance(p, str) and p.strip()]) < 1:
                failures.append(f"Core page missing proof_elements (>=1): id={pid!r} slug={slug!r}")
            if not isinstance(links, list) or len([l for l in links if isinstance(l, str) and l.strip()]) < args.min_core_internal_links:
                failures.append(
                    f"Core page needs >= {args.min_core_internal_links} internal_links: id={pid!r} slug={slug!r}"
                )

    if args.check_cannibalization:
        keyword_to_pages: dict[str, list[str]] = {}
        for page in core_pages:
            kw = page.get("primary_keyword")
            if not isinstance(kw, str) or not kw.strip():
                continue
            key = kw.strip().lower()
            keyword_to_pages.setdefault(key, []).append(normalize_path(page.get("slug") or "/"))
        dups = {k: v for k, v in keyword_to_pages.items() if len(v) > 1}
        for kw, slugs in sorted(dups.items(), key=lambda x: x[0]):
            failures.append(f"Keyword cannibalization: {kw!r} assigned to multiple core pages: {', '.join(slugs)}")

    if failures:
        print("[FAIL] Target IA validation failed:\n", file=sys.stderr)
        for msg in failures:
            print(" -", msg, file=sys.stderr)
        return 1

    print("[OK] Target IA validation passed.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))

