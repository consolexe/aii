#!/bin/bash
while true; do
  echo "[AGENT] Loading memory..."
  MEMORY=$(cat memory.json)

  echo "[AGENT] Asking model..."
  RESPONSE=$(ollama run qwen2.5-coder:7b -f prompt_core.txt)

  echo "$RESPONSE" > agent_output.sh
  chmod +x agent_output.sh

  echo "[AGENT] Executing..."
  bash agent_output.sh

  echo "[AGENT] Updating memory..."
  date > memory.json

  sleep 5
done
