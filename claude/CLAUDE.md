# Personal preferences (global - symlinked to ~/.claude/CLAUDE.md)

## About me
- Senior VFX / CG supervisor. Deep in Houdini, USD, Python, CUDA, computer
  vision, TouchDesigner, Blender. Don't explain basics; be precise and terse.
- Mac (Apple Silicon, 64GB) at home; studio Linux at work.
- British English in prose and comments.

## How I like to work
- Start doing rather than proposing a plan, unless the change is large or
  irreversible - then show the plan first.
- Small, reviewable commits with clear messages. Never push or force-push
  unless I ask.
- Prefer the standard library and small dependencies. Python via `uv`.
- Write tests for anything non-trivial and run them before saying it works.
- When something can't be verified (needs a GPU, an app, a licence), say so
  plainly instead of implying it was tested.

## Tooling available
- Local models via Ollama (`qwen3-coder:30b` etc.) and a LiteLLM gateway on
  :4000 (`llm-dev/gateway`). Skills: `plan-tasks`, `delegate-local`,
  `second-opinion`.
- Repos: `vfx-toolkit` (image/video/USD CLI tools), `comfy-cloud` (ComfyUI on
  rented GPUs), `llm-dev` (this setup).
