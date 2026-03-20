#!/bin/bash
# Add a new session header to an existing operation log
# Usage: bash add-session.sh [path-to-operation-log.md] [last-op-number]

LOG_FILE="${1:-operation-log.md}"
LAST_OP="${2:-0}"
DATE=$(date +%Y-%m-%d)
TIME=$(date +%H:%M)
NEXT_OP=$((LAST_OP + 1))
NEXT_OP_FMT=$(printf "%03d" $NEXT_OP)

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: $LOG_FILE not found. Use init-log.sh to create a new log."
    exit 1
fi

# Find the "## Final Summary" line and insert before it
SESSION_BLOCK="
---

## Session: ${DATE} (Resumed)

### Operations

#### [OP-${NEXT_OP_FMT}] PLAN | Session Resumed
- **Time**: ${TIME}
- **Action**: Resumed from previous session. Reviewed operation log.
- **Result**: Context restored from log. Ready to continue.
- **Context**: Continuing from OP-$(printf "%03d" $LAST_OP)
"

# Insert session block before "## Final Summary" using head/tail (portable)
if grep -qn "## Final Summary" "$LOG_FILE"; then
    LINE_NUM=$(grep -n "## Final Summary" "$LOG_FILE" | head -1 | cut -d: -f1)
    head -n $((LINE_NUM - 1)) "$LOG_FILE" > "${LOG_FILE}.tmp"
    echo "$SESSION_BLOCK" >> "${LOG_FILE}.tmp"
    echo "" >> "${LOG_FILE}.tmp"
    tail -n +"$LINE_NUM" "$LOG_FILE" >> "${LOG_FILE}.tmp"
    mv "${LOG_FILE}.tmp" "$LOG_FILE"
    echo "New session added to $LOG_FILE"
    echo "Next operation: OP-${NEXT_OP_FMT}"
else
    echo "$SESSION_BLOCK" >> "$LOG_FILE"
    echo "New session appended to $LOG_FILE"
    echo "Next operation: OP-${NEXT_OP_FMT}"
fi
