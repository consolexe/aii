#!/usr/bin/env bash
AI_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" /.. && pwd )"
DB="$AI_DIR/core/memory_simple.txt"
mkdir -p "$(dirname "$DB")"
echo "[$(date)] $*" >> "$DB"
echo "OK"
