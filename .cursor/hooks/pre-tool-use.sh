#!/bin/bash
if [ -f operation-log.md ]; then
    head -15 operation-log.md >&2
fi
echo '{"decision": "allow"}'
exit 0
