#!/usr/bin/env bash
AI_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
MEM="$AI_DIR/memory.json"
echo '{"messages":[]}' > "$MEM"
echo "Memory reset: $MEM"
