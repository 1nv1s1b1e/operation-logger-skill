# Operation Logger: Best Practices

## Logging Granularity

The right granularity is "one entry per meaningful state change." Here's a guide:

### Log as One Entry (Batch)
- Reading 2-3 related files to understand a module
- A search + read combo to find and examine something specific
- Quick successive edits to the same file (e.g., fixing imports then adding a function)

### Log as Separate Entries
- Each file in a multi-file edit (different files = different entries)
- A test run + the fix that follows (TEST entry then FIX entry)
- An error + the investigation + the resolution (ERROR, SEARCH/READ, FIX)

### Don't Log
- Re-reading the log itself
- Reads that yielded nothing useful (unless the "nothing" is itself informative)
- Internal reasoning steps with no external action

## The Running Summary Pattern

The Running Summary at the top of the log is the most important section. It's what gets read most often, and it needs to be accurate and current.

**Good Running Summary:**
```markdown
## Running Summary
**Task**: Add user authentication to the Express API
**Current State**: JWT middleware implemented, testing login endpoint
**Key Files**: src/auth/middleware.ts, src/auth/login.ts, src/types/auth.d.ts
**Open Issues**: Refresh token rotation not yet implemented
**Next Step**: Write tests for login endpoint, then implement refresh tokens
```

**Bad Running Summary:**
```markdown
## Running Summary
We started working on auth and have done some things with JWT.
There might be some issues. Need to keep working on it.
```

The difference: the good one is specific, scannable, and actionable. The bad one is vague and useless.

## Error Logging Pattern

Errors are the highest-value log entries. When an error occurs:

```markdown
#### [OP-015] ERROR | TypeScript compilation failed
- **Time**: 14:32
- **Action**: Ran `tsc --build` after adding auth middleware
- **Result**: Error TS2345: Argument of type 'string' is not assignable to parameter of type 'JwtPayload'
- **Files**: src/auth/middleware.ts:42
- **Context**: The jwt.verify() return type needs proper casting

#### [OP-016] FIX | Correct JWT payload typing
- **Time**: 14:35
- **Action**: Added type assertion and runtime check for jwt.verify() result
- **Result**: Compilation succeeds, all types correct
- **Files**: src/auth/middleware.ts (modified lines 40-48)
- **Context**: Resolves OP-015. Used `as JwtPayload` with runtime validation
```

The ERROR+FIX pair tells a complete story. If this error pattern appears again, the log has the solution.

## Decision Documentation Pattern

Decisions are the second-highest-value entries. Document the alternatives you considered, not just the one you chose:

```markdown
#### [OP-008] DECISION | Session storage strategy
- **Action**: Evaluated three approaches for session storage:
  1. In-memory (simple but lost on restart)
  2. Redis (fast, standard, but adds infrastructure)
  3. Database sessions table (persistent, no new deps, slower)
- **Result**: Chose option 3 (database sessions)
- **Context**: User wants minimal infrastructure. Performance is acceptable
  for current scale (~100 concurrent users). Can migrate to Redis later
  if needed without changing the session interface.
```

## Cross-Session Resumption

When you open a log from a previous session:

1. Read the **Running Summary** first — this is your 10-second orientation
2. Read the **last 5-10 operations** — this is what happened most recently
3. Check for any **unresolved ERROR entries** — these might still be relevant
4. Add a new session header with a PLAN entry:

```markdown
## Session: 2026-03-22 (Resumed)

#### [OP-025] PLAN | Resuming from previous session
- **Time**: 09:15
- **Action**: Reviewed operation log from session 2026-03-21
- **Result**: Previous session completed JWT auth implementation (OP-001 to OP-024).
  Refresh token rotation is the remaining work item.
- **Context**: Continuing task. Next step: implement refresh token endpoint.
```

## Multi-Task Logs

If a conversation involves multiple distinct tasks, you have two options:

**Option A: Separate logs** (preferred for unrelated tasks)
- `operation-log-auth.md`
- `operation-log-dashboard.md`

**Option B: Sections within one log** (for related tasks)
```markdown
## Task 1: Auth Implementation
### Session: 2026-03-21
...

## Task 2: Dashboard (depends on Auth)
### Session: 2026-03-22
...
```

## Log Maintenance

For very long tasks (50+ operations), the log file can get large. Handle this by:

1. **Keeping the Running Summary current** — this is always readable
2. **Archiving completed sections** — move completed task sections to `operation-log-archive.md` if the log exceeds ~200 operations
3. **Never deleting log entries** — archive, don't delete. The history has value.

## Integration Tips

### With planning-with-files
- Reference plan phases in your log: "Starting Phase 3 per task_plan.md"
- When a plan phase completes, log it: "[OP-NNN] REVIEW | Phase 3 complete"
- The plan says what to do; the log says what was done

### With git
- Log commit operations: "[OP-NNN] COMMAND | Committed changes"
- Reference commit hashes in log entries for traceability
- The log provides context that commit messages can't capture

### With testing
- Log every test run with pass/fail counts
- Log test failures as ERROR entries
- Log test fixes as FIX entries linked to the ERROR
