#!/usr/bin/env bash
AI_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )"/.. && pwd )"
TASK_FILE="$AI_DIR/task.sh"
LOGS="$AI_DIR/logs"
RESULT="$LOGS/result_$(date +%Y-%m-%d_%H-%M-%S).txt"

if [[ ! -f "$TASK_FILE" ]]; then
  echo "[ERROR] No task at $TASK_FILE"
  exit 1
fi

echo "[EXEC] Running task... (log: $RESULT)"
bash "$TASK_FILE" > "$RESULT" 2>&1
RC=$?
echo "[EXEC] Return code: $RC"

if [[ $RC -ne 0 ]]; then
  echo "[EXEC] Error detected. See $RESULT. Invoking autofix..."
  bash "$AI_DIR/core/autofix.sh" "$RESULT" "$TASK_FILE"
else
  echo "[EXEC] Success."
fi
