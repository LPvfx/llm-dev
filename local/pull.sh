#!/usr/bin/env bash
# Pull every model listed in local/models.txt into Ollama.
set -euo pipefail
cd "$(dirname "$0")"

if ! curl -fsS http://localhost:11434/api/version >/dev/null 2>&1; then
  echo "starting ollama..."
  (ollama serve >/tmp/ollama.log 2>&1 &)
  sleep 3
fi

grep -vE '^\s*(#|$)' models.txt | awk '{print $1}' | while read -r tag; do
  echo "==> $tag"
  ollama pull "$tag"
done
ollama list
