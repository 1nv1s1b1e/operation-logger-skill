#!/bin/bash
INPUT=$(cat)
LOG_FILE="operation-log.md"
PYTHON=$(command -v python3 || command -v python)

if [ -f "$LOG_FILE" ]; then
    CONTEXT=$(head -15 "$LOG_FILE" 2>/dev/null || echo "")
else
    CONTEXT="[operation-logger] No operation log found. When starting a complex task (3+ files, multi-step work), create operation-log.md to record every step, decision, and error."
fi

if [ -z "$CONTEXT" ]; then
    echo '{}'
    exit 0
fi

ESCAPED=$(echo "$CONTEXT" | $PYTHON -c "import sys,json; print(json.dumps(sys.stdin.read(), ensure_ascii=False))" 2>/dev/null || echo "\"\"")
echo "{\"hookSpecificOutput\":{\"hookEventName\":\"SessionStart\",\"additionalContext\":$ESCAPED}}"
exit 0
