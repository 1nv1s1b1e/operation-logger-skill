# Operation Logger Rules

## Rule 1: Log After Every Meaningful Operation

After any tool call that changes state or produces important information, append a log entry:
- File edits, creations, or deletions
- Test or build runs
- Searches with useful results
- Decision points and error encounters

Do NOT log: re-reading the log itself, trivial reads, internal reasoning steps.

## Rule 2: Update Running Summary Every 5 Operations

After every 5th operation (OP-005, OP-010, ...), update the Running Summary at the top of operation-log.md:
- Current task state
- Key files modified
- Open issues or blockers
- What comes next

## Rule 3: Re-read Before Major Decisions

Before making significant choices, re-read the Running Summary to prevent contradictions with earlier work.

## Rule 4: Log Errors with Full Context

When an error occurs, log: exact error message, what was attempted, diagnosis, resolution (or "unresolved").

## Rule 5: Mark Decisions Explicitly

Log DECISION entries with alternatives considered and the rationale for the choice.

## Rule 6: Session Continuity

When resuming from an existing log:
1. Read the Running Summary + last 5-10 operations
2. Add a new session header
3. Log a PLAN entry summarizing your understanding
4. Continue operation numbering from where it left off

## Error Protocol

```
ATTEMPT 1: Diagnose & fix
ATTEMPT 2: Try different approach
ATTEMPT 3: Broader rethink
AFTER 3 FAILURES: Escalate to user
```

## Batch Rapid Operations

If doing 3 quick reads of related files, batch into one log entry instead of 3 separate ones.
