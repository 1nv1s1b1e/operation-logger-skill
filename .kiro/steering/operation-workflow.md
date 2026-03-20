# Operation Logger Workflow

Record every meaningful step during complex tasks in a persistent `operation-log.md` file.

## When to Start Logging

Create `operation-log.md` at the start of any task involving:
- Multi-file refactoring or codebase migration
- Complex debugging sessions
- Building features spanning multiple modules
- Any work touching 3+ files or requiring 5+ tool calls

## First: Check for Existing Log

Before starting work:
1. If `operation-log.md` exists: read it to restore context, add a new session header
2. If it doesn't exist: create it with the template from `operation-templates.md`

## Core Workflow

```
For every meaningful operation:
  1. Perform the operation
  2. Append a log entry to operation-log.md
  3. Every 5th entry → update the Running Summary at top of file
  4. Before major decisions → re-read the Running Summary
```

## Operation Entry Format

```markdown
#### [OP-NNN] TYPE | Brief Description
- **Action**: What was done (1-2 sentences)
- **Result**: What happened (success/failure/partial)
- **Files**: Files affected (if any)
- **Context**: Why / connection to other ops (if not obvious)
```

## Operation Types

SEARCH, READ, EDIT, CREATE, DELETE, TEST, BUILD, COMMAND, DECISION, ERROR, FIX, RESEARCH, PLAN, REVIEW

## When to Stop Logging

When the task is complete, add a final REVIEW entry and fill in the Final Summary section with: completion date, total operations, files created/modified, key decisions, and outcome.
