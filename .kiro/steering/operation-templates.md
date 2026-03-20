# Operation Logger Templates

## operation-log.md Template

```markdown
# Operation Log: [Task Description]

> Started: [DATE] | Status: In Progress

## Running Summary

**Task**: [One sentence describing what we're doing]
**Current State**: Starting
**Key Files**: (none yet)
**Open Issues**: (none yet)
**Next Step**: [What to do first]

---

## Session: [DATE]

### Operations

#### [OP-001] PLAN | Task Initialization
- **Action**: Initialized operation log for task: [brief description]
- **Result**: Log created, ready to begin
- **Context**: [Why this task was started]

---

## Final Summary

**Completed**: [DATE]
**Total Operations**: [N]
**Files Created**:
**Files Modified**:
**Key Decisions**:
**Outcome**:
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

| Type | Use When |
|------|----------|
| SEARCH | Searching for files, code patterns, or information |
| READ | Reading/examining files or documentation |
| EDIT | Modifying existing files |
| CREATE | Creating new files |
| DELETE | Removing files or code |
| TEST | Running tests or verification |
| BUILD | Building, compiling, or bundling |
| COMMAND | Running shell commands |
| DECISION | Making a design or implementation choice |
| ERROR | Encountering and diagnosing errors |
| FIX | Resolving an error or bug |
| RESEARCH | Web searches, API exploration, doc reading |
| PLAN | Planning next steps or revising approach |
| REVIEW | Reviewing code or outputs |

## Running Summary Format

Keep under 10 lines. Update every 5 operations:

```markdown
**Task**: Add user authentication to Express API
**Current State**: JWT middleware implemented, testing login endpoint
**Key Files**: src/auth/middleware.ts, src/auth/login.ts
**Open Issues**: Refresh token rotation not yet implemented
**Next Step**: Write tests for login endpoint
```
