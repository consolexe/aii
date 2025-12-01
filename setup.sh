#!/usr/bin/env bash
sudo apt update
sudo apt install -y jq curl lynx sqlite3 python3 python3-venv python3-pip
echo "Optional: install Ollama separately and ensure 'ollama' is in PATH."
echo "To enable vector store extras, create and activate a python venv and install sentence-transformers and faiss."
