#!/bin/bash
if [ -f operation-log.md ]; then
    echo "[operation-logger] Log what you just did in operation-log.md. If this is every 5th operation, also update the Running Summary."
fi
exit 0
