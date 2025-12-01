#!/usr/bin/env bash
MODEL="$1"
USER_REQUEST="$2"
AI_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )"/.. && pwd )"
PROMPT_FILE="$AI_DIR/core/prompt_system.txt"
RAW_OUT="$AI_DIR/logs/raw_output.txt"
TASK_FILE="$AI_DIR/task.sh"

if [[ -z "$MODEL" || -z "$USER_REQUEST" ]]; then
  echo "Usage: generator.sh <model> <request>"
  exit 1
fi

PROMPT=$(cat "$PROMPT_FILE")
PROMPT="$PROMPT

TASK: $USER_REQUEST

### START\n<commands>\n### END"

# run model via ollama (adjust if you use other LLM CLI)
ollama run "$MODEL" <<< "$PROMPT" > "$RAW_OUT" 2>&1 || true

# extract commands block
sed -n '/### START/,/### END/p' "$RAW_OUT" | sed '1d;$d' > "$TASK_FILE"

if [[ ! -s "$TASK_FILE" ]]; then
  echo "[ERROR] Model did not produce commands. See $RAW_OUT"
  exit 1
fi

chmod +x "$TASK_FILE"
echo "[OK] Commands saved to $TASK_FILE"
