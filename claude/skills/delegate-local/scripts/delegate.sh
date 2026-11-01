#!/usr/bin/env bash
# delegate.sh TASK_FILE FILE [FILE...] [--read FILE...] [--check "CMD"]
#
# Runs aider headlessly with a local model on a tightly scoped task, optionally
# verifies with a check command (one retry with the failure fed back), and
# prints the resulting diff. Never commits.
set -uo pipefail

usage() { sed -n '2,6p' "$0"; exit 2; }
[[ $# -lt 2 ]] && usage

TASK="$1"; shift
[[ -f "$TASK" ]] || { echo "task file not found: $TASK" >&2; exit 2; }

EDIT=(); READ=(); CHECK=""; mode=edit
while [[ $# -gt 0 ]]; do
  case "$1" in
    --read)  mode="read"; shift ;;
    --check) CHECK="$2"; shift 2 ;;
    *) if [[ $mode == read ]]; then READ+=("$1"); else EDIT+=("$1"); fi; shift ;;
  esac
done
[[ ${#EDIT[@]} -gt 0 ]] || { echo "no editable files given" >&2; exit 2; }

MODEL="${DELEGATE_MODEL:-ollama_chat/qwen3-coder:30b}"
export PYTHONDONTWRITEBYTECODE=1  # avoid stale .pyc when a retry edits within the same second
export OLLAMA_API_BASE="${OLLAMA_API_BASE:-http://127.0.0.1:11434}"

command -v aider >/dev/null || { echo "aider not installed (uv tool install aider-chat)" >&2; exit 3; }
if [[ $MODEL == ollama* ]] && ! curl -fsS "$OLLAMA_API_BASE/api/version" >/dev/null 2>&1; then
  echo "Ollama is not running at $OLLAMA_API_BASE (start it with: ollama serve)" >&2; exit 3
fi

READ_ARGS=()
for f in ${READ[@]+"${READ[@]}"}; do READ_ARGS+=(--read "$f"); done

run_aider() {
  aider --model "$MODEL" \
    --no-auto-commits --no-dirty-commits --no-gitignore \
    --yes-always --no-pretty --no-stream --no-show-model-warnings \
    --map-tokens 0 \
    ${READ_ARGS[@]+"${READ_ARGS[@]}"} \
    --message "$1" \
    "${EDIT[@]}"
}

PROMPT="Implement exactly this task. Only edit the files you were given. Match existing style.

$(cat "$TASK")"

start=$(date +%s)
echo "=== delegate: $(basename "$TASK") -> $MODEL"
run_aider "$PROMPT" > /tmp/delegate-aider.log 2>&1
status=$?

check_status="skipped"
if [[ -n "$CHECK" ]]; then
  if out=$(bash -c "$CHECK" 2>&1); then
    check_status="pass"
  else
    echo "=== check failed, retrying once with the error"
    run_aider "Your change fails this check:
\$ $CHECK
$(echo "$out" | tail -60)

Fix it. Same rules: only the given files." >> /tmp/delegate-aider.log 2>&1
    if out=$(bash -c "$CHECK" 2>&1); then check_status="pass (after retry)"
    else check_status="FAIL"; fi
  fi
fi

echo "=== aider exit: $status   check: $check_status   time: $(( $(date +%s) - start ))s"
[[ $check_status == FAIL ]] && { echo "--- check output (tail)"; echo "$out" | tail -40; }
echo "--- aider log: /tmp/delegate-aider.log"
echo "=== diff"
git --no-pager diff --stat -- "${EDIT[@]}"
git --no-pager diff -- "${EDIT[@]}"
[[ $check_status == FAIL ]] && exit 1 || exit 0
