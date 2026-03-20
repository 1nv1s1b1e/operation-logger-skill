#!/bin/bash
# Initialize operation-log.md in the current project directory
# Usage: bash init-log.sh [task-description] [project-dir]

TASK_DESC="${1:-Untitled Task}"
PROJECT_DIR="${2:-.}"
DATE=$(date +%Y-%m-%d)
TIME=$(date +%H:%M)
LOG_FILE="${PROJECT_DIR}/operation-log.md"

if [ -f "$LOG_FILE" ]; then
    echo "operation-log.md already exists in ${PROJECT_DIR}"
    echo "To start a new session, add a session header manually."
    exit 0
fi

cat > "$LOG_FILE" << EOF
# Operation Log: ${TASK_DESC}

> Started: ${DATE} | Status: In Progress

## Running Summary

**Task**: ${TASK_DESC}
**Current State**: Starting
**Key Files**: (none yet)
**Open Issues**: (none yet)
**Next Step**: Begin task

---

## Session: ${DATE}

### Operations

#### [OP-001] PLAN | Task Initialization
- **Time**: ${TIME}
- **Action**: Initialized operation log for task: ${TASK_DESC}
- **Result**: Log created, ready to begin
- **Context**: Starting new task

---

## Final Summary
<!-- Fill this in when the task is complete -->

**Completed**:
**Total Operations**:
**Files Created**:
**Files Modified**:
**Key Decisions**:
**Outcome**:
EOF

echo "Created ${LOG_FILE}"
echo "Task: ${TASK_DESC}"
echo "Session: ${DATE}"
