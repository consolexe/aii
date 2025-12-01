#!/usr/bin/env bash
AI_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" /.. && pwd )"
DB="$AI_DIR/core/memory_simple.txt"
QUERY="$*"
if [[ ! -f "$DB" ]]; then exit 0; fi
grep -i --line-number -m 10 "$QUERY" "$DB" || true
