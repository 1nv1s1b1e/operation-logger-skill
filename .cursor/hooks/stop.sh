#!/bin/bash
LOG_FILE="operation-log.md"
if [ ! -f "$LOG_FILE" ]; then exit 0; fi

TOTAL_OPS=$(grep -c "#### \[OP-" "$LOG_FILE" || true)
: "${TOTAL_OPS:=0}"
COMPLETED=$(grep -c "^\*\*Completed\*\*: [0-9]" "$LOG_FILE" || true)
: "${COMPLETED:=0}"

if [ "$TOTAL_OPS" -eq 0 ]; then exit 0; fi

if [ "$COMPLETED" -gt 0 ]; then
    echo "{\"followup_message\": \"[operation-logger] Operation log complete ($TOTAL_OPS operations). Final Summary filled in.\"}"
else
    echo "{\"followup_message\": \"[operation-logger] Operation log has $TOTAL_OPS operations but no Final Summary. Please fill in the Final Summary section of operation-log.md before finishing.\"}"
fi
exit 0
