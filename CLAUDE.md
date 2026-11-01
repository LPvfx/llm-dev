# llm-dev (this repo)

Configuration and glue for a multi-model coding setup on macOS. Mostly bash,
JSON, YAML and Markdown skills - no application code.

- `claude/` is symlinked into `~/.claude/` by `bootstrap.sh`; editing files
  here changes the live config. Keep `settings.json` valid JSON.
- Skills follow Claude Code's SKILL.md format (frontmatter + instructions);
  bundled scripts live in `scripts/` and are referenced via `${CLAUDE_SKILL_DIR}`.
- `gateway/run.sh` pins the LiteLLM version. Never change it to a floating
  version; never install litellm 1.82.7 or 1.82.8.
- Secrets live in `.env` (git-ignored). Never write keys into tracked files.
- Shell scripts: `set -euo pipefail`, run `shellcheck` on anything you change,
  keep them macOS-compatible (bash 3.2/zsh-safe, BSD tools).
- Test changes to scripts in a throwaway git repo before committing.
