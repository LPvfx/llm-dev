#!/usr/bin/env bash
# Serve any MLX model (Hugging Face mlx-community/*) as an OpenAI-compatible
# API on http://localhost:8080/v1 - exposed in the gateway as "local-mlx".
#
#   ./local/serve-mlx.sh                                   default coder
#   ./local/serve-mlx.sh mlx-community/Qwen3-32B-4bit
#
# Ollama is the default local server (better tool calling, model management);
# this is for trying MLX checkpoints the day they land on Hugging Face.
set -euo pipefail
MODEL="${1:-mlx-community/Qwen3-Coder-30B-A3B-Instruct-4bit}"
PORT="${PORT:-8080}"
exec uvx --from mlx-lm mlx_lm.server --model "$MODEL" --port "$PORT"
