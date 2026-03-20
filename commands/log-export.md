---
description: "Export a summary report from the operation log — statistics, decisions, errors, and file inventory."
---

Read the `operation-log.md` file in the current project directory and generate an `operation-summary.md` with:

## Statistics
- Total operations count
- Operations by type (with counts and percentages)
- Number of sessions
- Number of decisions, errors, and fixes

## Key Decisions
List all DECISION entries with their OP number and description.

## Errors & Resolutions
List all ERROR entries and match them with nearby FIX entries (within 5 ops).

## Files Touched
List all files that were created or modified (extracted from **Files** fields).

## Sessions
List all session dates.

Write the summary to `operation-summary.md` in the project directory.
