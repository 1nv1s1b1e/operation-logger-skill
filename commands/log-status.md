---
description: "Show current operation log status — running summary, operation count, and recent entries."
---

Read the `operation-log.md` file in the current project directory.

If it exists:
1. Show the **Running Summary** section
2. Count total operations (count all `#### [OP-` entries)
3. Show the **last 5 operation entries**
4. Report any unresolved **ERROR** entries (errors without a corresponding FIX within 5 operations)

If it doesn't exist, tell the user: "No operation log found. Use `/log` to start one."
