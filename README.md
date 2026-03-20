# Operation Logger

A Claude Code skill that creates and maintains a persistent `operation-log.md` file, recording every step, decision, error, and file change during complex tasks.

**Problem**: In long conversations, earlier operations get compressed or dropped from context. Claude forgets what it already tried, repeats failed approaches, and loses track of modified files.

**Solution**: Treat the filesystem as long-term memory. Every meaningful operation gets recorded in `operation-log.md` — a single, chronological document that serves as the complete history of what happened.

## Installation

```bash
claude plugin install operation-logger-skill
```

Or add to your `settings.json`:

```json
{
  "extraKnownMarketplaces": {
    "operation-logger-skill": {
      "source": {
        "source": "github",
        "repo": "YOUR_USERNAME/operation-logger-skill"
      }
    }
  }
}
```

### Quick Install (User Commands)

Copy the files from `commands/` to `~/.claude/commands/`:

```bash
cp commands/*.md ~/.claude/commands/
```

This gives you immediate access to `/log`, `/log-status`, and `/log-export`.

## Usage

### Slash Commands

| Command | Description |
|---------|-------------|
| `/log` | Start operation logging for the current task |
| `/log-status` | Show current log status and recent operations |
| `/log-export` | Export statistics summary from the log |

### Auto-Triggering

The skill auto-triggers for multi-step tasks involving:
- Multi-file refactoring or codebase migration
- Complex debugging sessions
- Building features spanning multiple modules
- Security audits, performance optimization
- Any work touching 3+ files

### Example Log Entry

```markdown
#### [OP-007] EDIT | Add validation to PUT endpoint
- **Action**: Added express-validator middleware to PUT /api/users/:id/profile
- **Result**: Validation now rejects invalid input with 400 status
- **Files**: src/routes/profile.ts (modified)
- **Context**: Resolves OP-005 (missing input validation)
```

## Log Structure

The `operation-log.md` has three sections:

1. **Running Summary** — Live-updated snapshot of current state (updated every 5 ops)
2. **Session Entries** — Each conversation gets its own section
3. **Operation Entries** — Chronological record with type, action, result, files, context

### Operation Types

`SEARCH` `READ` `EDIT` `CREATE` `DELETE` `TEST` `BUILD` `COMMAND` `DECISION` `ERROR` `FIX` `RESEARCH` `PLAN` `REVIEW`

## Scripts

| Script | Description |
|--------|-------------|
| `scripts/init-log.sh` / `.ps1` | Initialize a new operation log |
| `scripts/add-session.sh` / `.ps1` | Add a new session to existing log |
| `scripts/export-summary.py` | Generate statistics summary |

## File Structure

```
operation-logger-skill/
├── .claude-plugin/
│   ├── marketplace.json
│   └── plugin.json
├── commands/
│   ├── log.md
│   ├── log-status.md
│   └── log-export.md
├── skills/
│   └── operation-logger/
│       ├── SKILL.md
│       ├── references/
│       │   ├── best-practices.md
│       │   └── examples.md
│       ├── scripts/
│       │   ├── init-log.sh / .ps1
│       │   ├── add-session.sh / .ps1
│       │   └── export-summary.py
│       └── templates/
│           └── operation-log.md
└── README.md
```

## License

MIT
