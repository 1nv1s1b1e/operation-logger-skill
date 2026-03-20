#!/usr/bin/env python3
"""
Export a concise summary from an operation log file.

Parses operation-log.md and generates:
1. A statistics overview (total ops, types breakdown, sessions)
2. Key decisions made
3. Errors encountered and their resolutions
4. Final file inventory

Usage:
    python export-summary.py [path-to-operation-log.md]
"""

import re
import sys
from collections import Counter
from pathlib import Path


def parse_log(content: str) -> dict:
    """Parse operation log content into structured data."""
    result = {
        "operations": [],
        "sessions": [],
        "decisions": [],
        "errors": [],
        "fixes": [],
        "files_created": set(),
        "files_modified": set(),
    }

    # Extract sessions
    session_pattern = r"## Session: (.+)"
    for match in re.finditer(session_pattern, content):
        result["sessions"].append(match.group(1).strip())

    # Extract operations
    op_pattern = r"#### \[OP-(\d+)\] (\w+) \| (.+?)(?=\n)"
    for match in re.finditer(op_pattern, content):
        op_num = int(match.group(1))
        op_type = match.group(2)
        op_desc = match.group(3).strip()

        op = {"number": op_num, "type": op_type, "description": op_desc}
        result["operations"].append(op)

        if op_type == "DECISION":
            result["decisions"].append(op)
        elif op_type == "ERROR":
            result["errors"].append(op)
        elif op_type == "FIX":
            result["fixes"].append(op)

    # Extract file references
    files_pattern = r"\*\*Files\*\*: (.+?)(?=\n)"
    for match in re.finditer(files_pattern, content):
        files_line = match.group(1)
        for file_ref in re.findall(r"([\w./_-]+\.(?:ts|tsx|js|jsx|py|md|json|css|html|yml|yaml|toml|rs|go|java|sh|ps1|sql|txt|vue|svelte|rb|php|c|cpp|h|hpp|cs|swift|kt|scala|xml|conf|cfg|ini|env|lock|d\.ts))", files_line):
            # Clean up parenthetical notes
            clean = re.sub(r"\(.*?\)", "", file_ref).strip().rstrip(",")
            if clean:
                if "created" in files_line.lower():
                    result["files_created"].add(clean)
                elif "modified" in files_line.lower() or "edited" in files_line.lower():
                    result["files_modified"].add(clean)

    return result


def generate_summary(parsed: dict) -> str:
    """Generate a summary report from parsed log data."""
    lines = []
    lines.append("# Operation Log Summary")
    lines.append("")

    # Statistics
    total_ops = len(parsed["operations"])
    type_counts = Counter(op["type"] for op in parsed["operations"])

    lines.append("## Statistics")
    lines.append(f"- **Total Operations**: {total_ops}")
    lines.append(f"- **Sessions**: {len(parsed['sessions'])}")
    lines.append(f"- **Decisions Made**: {len(parsed['decisions'])}")
    lines.append(f"- **Errors Encountered**: {len(parsed['errors'])}")
    lines.append(f"- **Fixes Applied**: {len(parsed['fixes'])}")
    lines.append("")

    # Operation type breakdown
    lines.append("## Operation Breakdown")
    for op_type, count in type_counts.most_common():
        pct = (count / total_ops * 100) if total_ops > 0 else 0
        bar = "#" * int(pct / 5)
        lines.append(f"- **{op_type}**: {count} ({pct:.0f}%) {bar}")
    lines.append("")

    # Key decisions
    if parsed["decisions"]:
        lines.append("## Key Decisions")
        for d in parsed["decisions"]:
            lines.append(f"- [OP-{d['number']:03d}] {d['description']}")
        lines.append("")

    # Errors and resolutions
    if parsed["errors"]:
        lines.append("## Errors & Resolutions")
        for e in parsed["errors"]:
            fix = next(
                (
                    f
                    for f in parsed["fixes"]
                    if f["number"] > e["number"]
                    and f["number"] - e["number"] <= 5
                ),
                None,
            )
            fix_text = (
                f" -> Fixed in OP-{fix['number']:03d}: {fix['description']}"
                if fix
                else " -> (unresolved or resolved inline)"
            )
            lines.append(f"- [OP-{e['number']:03d}] {e['description']}{fix_text}")
        lines.append("")

    # File inventory
    if parsed["files_created"] or parsed["files_modified"]:
        lines.append("## Files Touched")
        if parsed["files_created"]:
            lines.append("### Created")
            for f in sorted(parsed["files_created"]):
                lines.append(f"- {f}")
        if parsed["files_modified"]:
            lines.append("### Modified")
            for f in sorted(parsed["files_modified"]):
                lines.append(f"- {f}")
        lines.append("")

    # Sessions timeline
    if parsed["sessions"]:
        lines.append("## Sessions")
        for s in parsed["sessions"]:
            lines.append(f"- {s}")
        lines.append("")

    return "\n".join(lines)


def main():
    if len(sys.argv) < 2:
        log_path = Path("operation-log.md")
    else:
        log_path = Path(sys.argv[1])

    if not log_path.exists():
        print(f"Error: {log_path} not found")
        sys.exit(1)

    content = log_path.read_text(encoding="utf-8")
    parsed = parse_log(content)
    summary = generate_summary(parsed)

    # Write summary file
    summary_path = log_path.parent / "operation-summary.md"
    summary_path.write_text(summary, encoding="utf-8")
    print(f"Summary written to {summary_path}")
    print(f"Total operations: {len(parsed['operations'])}")
    print(f"Sessions: {len(parsed['sessions'])}")


if __name__ == "__main__":
    main()
