#!/bin/bash
if [ -f operation-log.md ]; then
    echo "[operation-logger] Active operation log detected. If you have not read operation-log.md in this conversation, read it now to restore context before proceeding."
fi
exit 0
