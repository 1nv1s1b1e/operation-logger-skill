---
description: "Start operation logging — creates and maintains operation-log.md to record every step of a complex task, preventing context loss in long conversations."
---

# Operation Logger

You are now using the Operation Logger skill. Your job is to create and maintain a persistent `operation-log.md` file that records every meaningful step during this task.

## FIRST: Check for Existing Log

Check if `operation-log.md` exists in the current project directory:
- If it exists: Read it to restore context, then add a new session header and continue.
- If it doesn't: Create it now using the template below.

## Log Template

Create `operation-log.md` with this structure:

```markdown
# Operation Log: [Task Description from ARGUMENTS or user's request]

> Started: [TODAY'S DATE] | Status: In Progress

## Running Summary

**Task**: [One sentence]
**Current State**: Starting
**Key Files**: (none yet)
**Open Issues**: (none yet)
**Next Step**: [First action]

---

## Session: [TODAY'S DATE]

### Operations

#### [OP-001] PLAN | Task Initialization
- **Action**: Initialized operation log
- **Result**: Log created, ready to begin
- **Context**: [Brief description of the task]
```

## Core Rules

1. **Log after every meaningful operation** — file edits, test runs, searches with useful results, decisions, errors
2. **Update Running Summary every 5 operations** — keep it under 10 lines
3. **Re-read Running Summary before major decisions** — prevents contradictions
4. **Log ALL errors with full context** — exact message, what was tried, resolution
5. **Mark decisions explicitly** — include alternatives considered and rationale

## Operation Entry Format

```
#### [OP-NNN] TYPE | Brief Description
- **Action**: What was done (1-2 sentences)
- **Result**: What happened (success/failure/partial)
- **Files**: Files affected (if any)
- **Context**: Why / connection to other ops (if not obvious)
```

**Types**: SEARCH, READ, EDIT, CREATE, DELETE, TEST, BUILD, COMMAND, DECISION, ERROR, FIX, RESEARCH, PLAN, REVIEW

## What NOT to Log
- Re-reading the log itself
- Trivial reads with no useful output
- Internal reasoning with no external action

## Batch Rapid Operations
If doing 3 quick reads of related files, batch into one entry.

## When Done
Add a final REVIEW entry summarizing all work, files touched, and outcome.

ARGUMENTS: $ARGUMENTS
