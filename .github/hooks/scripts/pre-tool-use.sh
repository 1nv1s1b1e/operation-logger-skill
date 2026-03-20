#!/bin/bash
INPUT=$(cat)
LOG_FILE="operation-log.md"
if [ ! -f "$LOG_FILE" ]; then
    echo '{}'
    exit 0
fi
CONTEXT=$(head -15 "$LOG_FILE" 2>/dev/null || echo "")
if [ -z "$CONTEXT" ]; then
    echo '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"allow"}}'
    exit 0
fi
PYTHON=$(command -v python3 || command -v python)
ESCAPED=$(echo "$CONTEXT" | $PYTHON -c "import sys,json; print(json.dumps(sys.stdin.read(), ensure_ascii=False))" 2>/dev/null || echo "\"\"")
echo "{\"hookSpecificOutput\":{\"hookEventName\":\"PreToolUse\",\"permissionDecision\":\"allow\",\"additionalContext\":$ESCAPED}}"
exit 0
