# llm-dev

My coding-agent setup: Claude Code as the main driver, local models on the
Mac for cheap or private work, cloud models through one gateway, and the
glue to make them work together.

```bash
git clone https://github.com/LPvfx/llm-dev ~/dev/llm-dev && cd ~/dev/llm-dev
./bootstrap.sh --models     # tools, config links, and ~40GB of local models
```

## How it fits together

```
 you ──► Claude Code (Claude, your login)        ◄── main driver: plans, edits, reviews
            │  skills: plan-tasks, delegate-local, second-opinion
            │
            ├─ delegate-local ──► aider ──► Ollama (qwen3-coder:30b)      small scoped tasks
            └─ second-opinion ──► LiteLLM gateway :4000 ──► GPT / Gemini / DeepSeek / local

 OpenCode ───────────────────► Ollama or gateway       second harness, any model first-class
 claude-gw <model> ──────────► gateway                 Claude Code's loop on another model (experimental)
```

| layer | what | where |
|---|---|---|
| local inference | Ollama (MLX backend), optional raw `mlx_lm.server` | `local/` |
| gateway | LiteLLM, pinned version, one endpoint for everything | `gateway/` |
| harnesses | Claude Code (main), OpenCode (model-agnostic), aider (executor) | `claude/`, `opencode/` |
| parallel work | git worktrees + tmux | `bin/wt` |

## Day-one checklist

1. `./bootstrap.sh --models`, then `claude` and log in.
2. Add `OPENROUTER_API_KEY` to `.env` (optional - only for cloud non-Claude models).
3. `./gateway/run.sh` in a spare terminal (or tmux pane).
4. Try the loop in any repo:
   - `claude` → "use plan-tasks to plan X for delegation"
   - "run tasks 01 and 02 with delegate-local"
   - Claude reviews the local model's diffs and fixes what's wrong.
5. `wt new experiment "claude-gw local-coder"` to race the same task on a local model in a separate worktree, then `wt diff experiment`.

## What's in here

- **`claude/CLAUDE.md`** - global preferences, linked to `~/.claude/CLAUDE.md`.
- **`claude/settings.json`** - macOS notifications when Claude needs you or
  finishes, `ruff format` on Python edits, sensible allow/deny rules.
- **`claude/skills/`**
  - `plan-tasks` - Claude breaks work into `tasks/NN-*.md` files small enough
    for a local model, each with its own check command.
  - `delegate-local` - runs one task through aider + local Qwen3-Coder, checks
    it, retries once on failure, and hands the diff back to Claude to review.
  - `second-opinion` - asks GPT/Gemini/etc. via the gateway for an
    unanchored review of a plan or diff.
- **`gateway/litellm.yaml`** - model aliases (`local-coder`, `local-fast`,
  `gpt`, `gemini`, `deepseek`, `qwen-cloud`, `claude`), fallback from local to
  cloud, spend logging. Version pinned in `run.sh` (see the note there about
  the compromised 1.82.7/1.82.8 releases).
- **`local/`** - `models.txt` (sized for 64GB), `pull.sh`, `serve-mlx.sh`.
- **`opencode/opencode.json`** - Ollama and gateway providers.
- **`bin/claude-gw`** - run Claude Code's loop on any gateway model.
  Anthropic doesn't support non-Claude models behind Claude Code, so treat this
  as an experiment; for serious work on other models use OpenCode.
- **`bin/wt`** - worktree + tmux helper for running agents side by side.
- **`mcp/README.md`** - MCP servers for DCCs and creative apps (Blender, Resolve,
  TouchDesigner, ComfyUI...), with notes on maturity and how to add them.

## Realistic expectations on a 64GB M5 Pro

- `qwen3-coder:30b` (MoE, ~3B active) is the sweet spot: fast generation,
  decent tool calling. Prompt processing is the slow part, which is why
  tasks are kept small.
- Dense 32B: usable, noticeably slower. 70B: fits, single-digit tok/s.
- Keep the planning and reviewing on Claude; send the local model work that
  has a spec and a check.
