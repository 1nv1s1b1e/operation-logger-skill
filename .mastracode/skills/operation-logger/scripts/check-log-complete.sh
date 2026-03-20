#!/bin/bash
# operation-logger: Check if operation log Final Summary is filled in
# Used by stop/agentStop hooks to prevent premature session end.
# Returns followup_message to auto-continue if log is incomplete.
# Always exits 0 — uses JSON stdout for control.

LOG_FILE="operation-log.md"

if [ ! -f "$LOG_FILE" ]; then
    # No log file = no logging session, allow stop
    exit 0
fi

# Count total operations
TOTAL_OPS=$(grep -c "#### \[OP-" "$LOG_FILE" || true)
: "${TOTAL_OPS:=0}"

# Check if Final Summary has been filled in (Completed field has a date)
COMPLETED=$(grep -c "^\*\*Completed\*\*: [0-9]" "$LOG_FILE" || true)
: "${COMPLETED:=0}"

# Check for unresolved errors (ERROR entries without a nearby FIX)
ERRORS=$(grep -c "\] ERROR |" "$LOG_FILE" || true)
FIXES=$(grep -c "\] FIX |" "$LOG_FILE" || true)
: "${ERRORS:=0}"
: "${FIXES:=0}"

if [ "$COMPLETED" -gt 0 ]; then
    echo "{\"followup_message\": \"[operation-logger] Operation log complete ($TOTAL_OPS operations logged). Final Summary filled in.\"}"
elif [ "$TOTAL_OPS" -eq 0 ]; then
    # Log exists but empty — might be freshly created, allow stop
    exit 0
else
    UNRESOLVED=""
    if [ "$ERRORS" -gt "$FIXES" ]; then
        UNRESOLVED=" $((ERRORS - FIXES)) unresolved error(s)."
    fi
    echo "{\"followup_message\": \"[operation-logger] Operation log incomplete ($TOTAL_OPS operations logged).${UNRESOLVED} Please fill in the Final Summary section of operation-log.md with: completion date, total operations, files created/modified, key decisions, and outcome.\"}"
fi
exit 0
