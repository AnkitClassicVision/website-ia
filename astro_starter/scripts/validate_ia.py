#!/usr/bin/env python3
"""
Validate that a built site's sitemap matches the approved Target IA.

Usage:
  python scripts/validate_ia.py --ia target_ia.json --sitemap sitemap.xml
  python scripts/validate_ia.py --ia target_ia.json --sitemap sitemap-index.xml

Exit codes:
  0  OK (matches)
  1  Mismatch (missing/extra)
  2  Error (parse/IO)
"""

from __future__ import annotations

import argparse
import json
import sys
import xml.etree.ElementTree as ET
from pathlib import Path
from urllib.parse import unquote, urlsplit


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


def load_expected_slugs(ia_path: Path, only_required: bool) -> set[str]:
    doc = json.loads(ia_path.read_text(encoding="utf-8"))
    pages = doc.get("pages")
    if not isinstance(pages, list):
        raise ValueError("IA spec must include a top-level 'pages' array")

    expected: set[str] = set()
    for page in pages:
        if not isinstance(page, dict):
            continue
        status = str(page.get("status") or "required").lower()
        if status == "future":
            continue
        if only_required and status != "required":
            continue
        slug = page.get("slug")
        if isinstance(slug, str) and slug.strip():
            expected.add(normalize_path(slug))

    if not expected:
        raise ValueError("No slugs found in IA spec (pages[].slug)")

    return expected


def load_allowed_collection_prefixes(ia_path: Path) -> set[str]:
    doc = json.loads(ia_path.read_text(encoding="utf-8"))
    collections = doc.get("collections") or []
    if not isinstance(collections, list):
        raise ValueError("IA spec 'collections' must be an array when provided")

    prefixes: set[str] = set()
    for collection in collections:
        if not isinstance(collection, dict):
            continue
        allow_extra = collection.get("allow_extra_in_sitemap", True)
        if allow_extra is False:
            continue
        slug_prefix = collection.get("slug_prefix")
        if isinstance(slug_prefix, str) and slug_prefix.strip():
            prefixes.add(normalize_prefix(slug_prefix))

    return prefixes


def parse_sitemap_paths(sitemap_path: Path) -> set[str]:
    root = ET.fromstring(sitemap_path.read_text(encoding="utf-8"))
    tag = root.tag.lower()
    if tag.endswith("sitemapindex"):
        paths: set[str] = set()
        for sitemap_node in root.findall(".//{*}sitemap"):
            loc_node = sitemap_node.find("{*}loc")
            if loc_node is None or not (loc_node.text or "").strip():
                continue
            loc = (loc_node.text or "").strip()
            parts = urlsplit(loc)
            ref_path = unquote(parts.path or loc).strip()
            if not ref_path:
                continue

            referenced = sitemap_path.parent / ref_path.lstrip("/")
            if not referenced.is_file():
                raise ValueError(f"Referenced sitemap not found: {referenced}")

            paths |= parse_sitemap_paths(referenced)

        if not paths:
            raise ValueError("No <sitemap><loc> entries found in sitemap index")

        return paths

    if not tag.endswith("urlset"):
        raise ValueError(f"Unexpected sitemap root element: {root.tag!r}")

    paths: set[str] = set()
    for url_node in root.findall(".//{*}url"):
        loc_node = url_node.find("{*}loc")
        if loc_node is None or not (loc_node.text or "").strip():
            continue
        loc = (loc_node.text or "").strip()
        parts = urlsplit(loc)
        paths.add(normalize_path(parts.path))

    if not paths:
        raise ValueError("No <url><loc> entries found in sitemap")

    return paths


def is_allowed_by_prefix(path: str, prefixes: set[str]) -> bool:
    if not prefixes:
        return False
    normalized = normalize_path(path)
    for prefix in prefixes:
        if prefix == "/":
            return True
        if normalized.startswith(prefix):
            return True
    return False


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description="Validate sitemap.xml against target_ia.json")
    parser.add_argument("--ia", required=True, help="Path to target_ia.json")
    parser.add_argument("--sitemap", required=True, help="Path to sitemap.xml or sitemap-index.xml")
    parser.add_argument(
        "--only-required",
        action="store_true",
        help="Only enforce pages with status='required' (ignore optional)",
    )
    parser.add_argument(
        "--allow-extra",
        action="store_true",
        help="Ignore sitemap pages not listed in IA (still fails on missing)",
    )
    args = parser.parse_args(argv)

    ia_path = Path(args.ia)
    sitemap_path = Path(args.sitemap)

    try:
        expected = load_expected_slugs(ia_path, only_required=args.only_required)
        allowed_prefixes = load_allowed_collection_prefixes(ia_path)
        actual = parse_sitemap_paths(sitemap_path)
    except Exception as e:  # noqa: BLE001 - CLI tool
        print(f"[ERROR] {e}", file=sys.stderr)
        return 2

    missing = sorted(expected - actual)
    extra_all = sorted(actual - expected)
    extra = [p for p in extra_all if not is_allowed_by_prefix(p, allowed_prefixes)]

    ok = True
    if missing:
        ok = False
        print("[FAIL] Missing pages (in IA, not in sitemap):")
        for p in missing:
            print(" -", p)

    if extra and not args.allow_extra:
        ok = False
        print("[FAIL] Extra pages (in sitemap, not in IA):")
        for p in extra:
            print(" -", p)

    if ok:
        print("[OK] Sitemap matches Target IA.")
        return 0

    print(
        f"\nSummary: expected={len(expected)} sitemap={len(actual)} missing={len(missing)} extra={len(extra)}",
        file=sys.stderr,
    )
    return 1


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
