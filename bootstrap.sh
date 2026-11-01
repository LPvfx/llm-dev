#!/usr/bin/env bash
# llm-dev setup for a fresh Mac. Safe to re-run.
#
#   ./bootstrap.sh            everything
#   ./bootstrap.sh --link     only (re)link config files and scripts
#   ./bootstrap.sh --models   also pull the local models (~40GB download)
set -euo pipefail
cd "$(dirname "$0")"
REPO="$(pwd)"
say() { printf "\n\033[1;36m==> %s\033[0m\n" "$*"; }

# Symlink $1 -> $2, backing up anything real that's already there.
link() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    mv "$dst" "$dst.backup.$(date +%Y%m%d%H%M%S)"
    echo "  backed up existing $dst"
  fi
  ln -sfn "$src" "$dst"
  echo "  $dst -> $src"
}

link_all() {
  say "Linking Claude Code config into ~/.claude"
  link "$REPO/claude/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
  link "$REPO/claude/settings.json" "$HOME/.claude/settings.json"
  for skill in "$REPO"/claude/skills/*/; do
    link "${skill%/}" "$HOME/.claude/skills/$(basename "$skill")"
  done
  chmod +x "$REPO"/claude/skills/*/scripts/*.sh

  say "Linking OpenCode config"
  link "$REPO/opencode/opencode.json" "$HOME/.config/opencode/opencode.json"

  say "Linking scripts into ~/.local/bin"
  for f in "$REPO"/bin/*; do chmod +x "$f"; link "$f" "$HOME/.local/bin/$(basename "$f")"; done
  chmod +x gateway/*.sh local/*.sh
}

if [[ "${1:-}" == "--link" ]]; then link_all; exit 0; fi

if [[ "$(uname)" == "Darwin" ]]; then
  if ! command -v brew >/dev/null; then
    say "Installing Homebrew"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi
  say "Brewfile"
  brew bundle --file=Brewfile || echo "some Brewfile entries failed - see above"
fi

if ! command -v claude >/dev/null; then
  say "Installing Claude Code (native installer, auto-updates)"
  curl -fsSL https://claude.ai/install.sh | bash
fi

say "Installing OpenCode, aider and ruff"
command -v opencode >/dev/null || npm install -g opencode-ai
uv tool install --python 3.12 aider-chat 2>/dev/null || uv tool upgrade aider-chat
uv tool install ruff 2>/dev/null || true

[[ -f .env ]] || { cp .env.example .env; echo "  created .env - add your OpenRouter key"; }

link_all

if [[ "${1:-}" == "--models" ]]; then
  say "Pulling local models"
  ./local/pull.sh
fi

cat <<EOF

Done.
  claude                 Claude Code (log in on first run)
  ./local/pull.sh        download local models (if you skipped --models)
  ./gateway/run.sh       start the LiteLLM gateway on :4000
  claude-gw [model]      Claude Code driven by another model, via the gateway
  opencode               second harness, defaults to local Qwen3-Coder
  wt new <name>          worktree + tmux window with an agent in it
Make sure ~/.local/bin is on your PATH.
EOF
