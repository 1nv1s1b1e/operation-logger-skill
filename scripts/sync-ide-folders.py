#!/usr/bin/env python3
"""
sync-ide-folders.py — Syncs shared files from the canonical source
(skills/operation-logger/) to all IDE-specific folders.

Run this from the repo root before releases:
    python scripts/sync-ide-folders.py

What it syncs:
  - Templates   (operation-log.md)
  - References  (best-practices.md, examples.md)
  - Scripts     (init-log.sh/.ps1, add-session.sh/.ps1, export-summary.py,
                 check-log-complete.sh/.ps1)

What it NEVER touches:
  - SKILL.md           (IDE-specific frontmatter differs per IDE)
  - IDE-specific files  (hooks, prompts, package.json, steering files)

Use --dry-run to preview changes without writing anything.
Use --verify  to check for drift without making changes (exits 1 if drift found).
"""

import argparse
import shutil
import sys
import hashlib
from pathlib import Path

# ─── Canonical source ──────────────────────────────────────────────
CANONICAL = Path("skills/operation-logger")

# ─── Shared source files (relative to CANONICAL) ──────────────────
TEMPLATES = [
    "templates/operation-log.md",
]

REFERENCES = [
    "references/best-practices.md",
    "references/examples.md",
]

SCRIPTS = [
    "scripts/init-log.sh",
    "scripts/init-log.ps1",
    "scripts/add-session.sh",
    "scripts/add-session.ps1",
    "scripts/export-summary.py",
    "scripts/check-log-complete.sh",
    "scripts/check-log-complete.ps1",
]

# ─── IDE sync manifests ───────────────────────────────────────────

def _build_manifest(base, *, ref_style="subdir", template_dirs=None,
                    include_scripts=True, extra_template_dirs=None):
    """Build a sync manifest for an IDE folder."""
    manifest = {}
    b = Path(base)

    # Templates
    if template_dirs is None:
        template_dirs = ["templates/"]
    for tdir in template_dirs:
        for t in TEMPLATES:
            filename = Path(t).name
            manifest[t] = str(b / tdir / filename)

    # Extra template locations
    if extra_template_dirs:
        for tdir in extra_template_dirs:
            for t in TEMPLATES:
                filename = Path(t).name
                manifest[f"{t}__extra_{tdir}"] = str(b / tdir / filename)

    # References
    if ref_style == "subdir":
        for r in REFERENCES:
            manifest[r] = str(b / r)
    elif ref_style == "flat":
        for r in REFERENCES:
            filename = Path(r).name
            manifest[r] = str(b / filename)
    # ref_style == "skip" means don't sync references

    # Scripts
    if include_scripts:
        for s in SCRIPTS:
            manifest[s] = str(b / s)

    return manifest


IDE_MANIFESTS = {
    ".cursor": _build_manifest(
        ".cursor/skills/operation-logger",
        ref_style="subdir",
        include_scripts=False,
    ),

    ".gemini": _build_manifest(
        ".gemini/skills/operation-logger",
        ref_style="subdir",
        include_scripts=True,
    ),

    ".mastracode": _build_manifest(
        ".mastracode/skills/operation-logger",
        ref_style="subdir",
        include_scripts=True,
    ),

    ".opencode": _build_manifest(
        ".opencode/skills/operation-logger",
        ref_style="subdir",
        include_scripts=True,
    ),

    ".codex": _build_manifest(
        ".codex/skills/operation-logger",
        ref_style="subdir",
        include_scripts=True,
        extra_template_dirs=["assets/templates/"],
    ),

    ".codebuddy": _build_manifest(
        ".codebuddy/skills/operation-logger",
        ref_style="subdir",
        include_scripts=True,
        extra_template_dirs=["assets/templates/"],
    ),

    ".kilocode": _build_manifest(
        ".kilocode/skills/operation-logger",
        ref_style="subdir",
        include_scripts=False,
    ),

    ".continue": _build_manifest(
        ".continue/skills/operation-logger",
        ref_style="subdir",
        template_dirs=[],
        include_scripts=True,
    ),

    ".openclaw": _build_manifest(
        ".openclaw/skills/operation-logger",
        ref_style="subdir",
        include_scripts=True,
    ),

    ".adal": _build_manifest(
        ".adal/skills/operation-logger",
        ref_style="subdir",
        include_scripts=True,
    ),

    ".pi": _build_manifest(
        ".pi/skills/operation-logger",
        ref_style="subdir",
        include_scripts=True,
    ),

    ".factory": _build_manifest(
        ".factory/skills/operation-logger",
        ref_style="skip",
        include_scripts=False,
    ),

    ".agent": _build_manifest(
        ".agent/skills/operation-logger",
        ref_style="skip",
        template_dirs=[],
        include_scripts=False,
    ),

    ".kiro": {
        "scripts/check-log-complete.sh": ".kiro/scripts/check-log-complete.sh",
        "scripts/check-log-complete.ps1": ".kiro/scripts/check-log-complete.ps1",
        "scripts/init-log.sh": ".kiro/scripts/init-log.sh",
        "scripts/init-log.ps1": ".kiro/scripts/init-log.ps1",
    },
}


# ─── Utility functions ─────────────────────────────────────────────

def file_hash(path):
    """Return SHA-256 hash of a file, or None if it doesn't exist."""
    try:
        return hashlib.sha256(Path(path).read_bytes()).hexdigest()
    except FileNotFoundError:
        return None


def sync_file(src, dst, *, dry_run=False):
    """Copy src to dst. Returns (action, detail) tuple."""
    if not src.exists():
        return "missing_src", f"Canonical file not found: {src}"

    src_hash = file_hash(src)
    dst_hash = file_hash(dst)

    if src_hash == dst_hash:
        return "skipped", "Already up to date"

    action = "created" if dst_hash is None else "updated"

    if not dry_run:
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(src, dst)

    return action, f"{'Would ' if dry_run else ''}{action}: {dst}"


# ─── Main ──────────────────────────────────────────────────────────

def main():
    parser = argparse.ArgumentParser(
        description="Sync shared operation-logger assets to IDE-specific folders."
    )
    parser.add_argument("--dry-run", action="store_true", help="Preview changes.")
    parser.add_argument("--verify", action="store_true", help="Check for drift; exit 1 if found.")
    args = parser.parse_args()

    if not CANONICAL.exists():
        print(f"Error: Canonical source not found at {CANONICAL}/")
        print("Run this script from the repo root.")
        sys.exit(1)

    print(f"{'[DRY RUN] ' if args.dry_run else ''}{'[VERIFY] ' if args.verify else ''}"
          f"Syncing from {CANONICAL}/\n")

    stats = {"updated": 0, "created": 0, "skipped": 0, "missing_src": 0, "drift": 0}

    for ide_name, manifest in sorted(IDE_MANIFESTS.items()):
        ide_root = Path(ide_name)
        if not ide_root.exists():
            continue

        print(f"  {ide_name}/")
        ide_changes = 0

        for canonical_key, target_path in sorted(manifest.items()):
            canonical_rel = canonical_key.split("__extra_")[0]
            src = CANONICAL / canonical_rel
            dst = Path(target_path)

            if args.verify:
                src_hash = file_hash(src)
                dst_hash = file_hash(dst)
                if src_hash and dst_hash and src_hash != dst_hash:
                    print(f"    DRIFT: {dst}")
                    stats["drift"] += 1
                    ide_changes += 1
                elif src_hash and not dst_hash:
                    print(f"    MISSING: {dst}")
                    stats["drift"] += 1
                    ide_changes += 1
            else:
                action, detail = sync_file(src, dst, dry_run=args.dry_run)
                stats[action] += 1
                if action in ("updated", "created"):
                    print(f"    {action.upper()}: {dst}")
                    ide_changes += 1

        if ide_changes == 0:
            print("    (up to date)")

    print(f"\n{'-' * 50}")
    if args.verify:
        total_drift = stats["drift"]
        if total_drift > 0:
            print(f"DRIFT DETECTED: {total_drift} file(s) out of sync.")
            print("Run 'python scripts/sync-ide-folders.py' to fix.")
            sys.exit(1)
        else:
            print("All IDE folders are in sync.")
    else:
        print(f"  Updated:  {stats['updated']}")
        print(f"  Created:  {stats['created']}")
        print(f"  Skipped:  {stats['skipped']} (already up to date)")
        if stats["missing_src"] > 0:
            print(f"  Missing:  {stats['missing_src']} (canonical source not found)")
        if args.dry_run:
            print("\n  This was a dry run. No files were modified.")


if __name__ == "__main__":
    main()
