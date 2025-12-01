#!/usr/bin/env bash
# ai-os optimized - entrypoint

AI_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
CORE="$AI_DIR/core"
MODULES="$AI_DIR/modules"
LOGS="$AI_DIR/logs"

mkdir -p "$CORE" "$MODULES" "$LOGS"

echo "AI-OS Optimized - menu"
echo "1) Generate & Execute (interactive)"
echo "2) Run Agent (multi-step)"
echo "3) Add Cron Task (quick)"
echo "4) View logs"
echo "5) Reset memory"
echo "0) Exit"
read -p "Choose: " CH

case "$CH" in
  1)
    read -p "Model (ex: qwen2.5:3b): " MODEL
    read -p "Task description: " TASK
    bash "$CORE/generator.sh" "$MODEL" "$TASK"
    bash "$CORE/executor.sh"
    ;;
  2)
    read -p "Model (ex: qwen2.5:3b): " MODEL
    read -p "Task description: " TASK
    bash "$CORE/agent_runner.sh" "$MODEL" "$TASK"
    ;;
  3)
    read -p "Cron (e.g. 0 8 * * *): " CRON
    read -p "Command: " CMD
    read -p "Tag: " TAG
    sudo bash "$MODULES/ai_cron.sh" add "$CRON" "$CMD" "$TAG"
    ;;
  4) ls -1 "$LOGS" ;;
  5) bash "$CORE/reset_memory.sh" ;;
  0) exit 0 ;;
  *) echo "Bye" ;;
esac
