#!/usr/bin/env bash
LOG="$1"
TASK="$2"
AI_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )"/.. && pwd )"
FIXRAW="$AI_DIR/logs/fix_raw.txt"

if [[ -z "$LOG" || -z "$TASK" ]]; then
  echo "Usage: autofix.sh <logfile> <taskfile>"
  exit 1
fi

ERR=$(tail -n 200 "$LOG")
CMDS=$(sed -n '1,400p' "$TASK" 2>/dev/null || true)

PROMPT="You are an AI DevOps assistant. The following commands failed with errors. Provide a corrected set of commands only, between ### START and ### END.\nERROR:\n$ERR\nFAILED_COMMANDS:\n$CMDS\n### START\n<fixed_commands>\n### END"

ollama run qwen2.5:3b <<< "$PROMPT" > "$FIXRAW" 2>&1 || true
sed -n '/### START/,/### END/p' "$FIXRAW" | sed '1d;$d' > "$TASK"
chmod +x "$TASK"
echo "[AUTOFIX] Rewrote $TASK; re-running executor..."
bash "$AI_DIR/core/executor.sh"
