AI-OS Optimized
===============

This project is an optimized, modular AI-driven local automation framework for Linux.
It integrates with local LLMs via `ollama` (or other CLI) and provides:
- generator -> executor flow
- persistent memory (simple + vector-store placeholder)
- agent runner (multi-step)
- ai-cron module
- web-reading (curl + lynx)
- safe autofix loop

How to use:
1. unzip and cd into folder
2. chmod +x scripts: chmod +x *.sh core/*.sh modules/*.sh
3. edit core/prompt_system.txt to fit your needs
4. run ./menu.sh

Dependencies (suggested):
- ollama CLI (or adjust generator to your model CLI)
- jq, curl, lynx, sqlite3, python3, pip
- optional: sentence-transformers + faiss for vector store

