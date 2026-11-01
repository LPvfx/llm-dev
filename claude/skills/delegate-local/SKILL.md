---
name: delegate-local
description: Hand a small, well-specified coding task to a local model (Qwen3-Coder via Ollama, driven by aider) instead of doing it yourself, then review the diff. Use when the user says "delegate", "use the local model", "let qwen do it", or when executing a plan in tasks/*.md that was written for delegation.
argument-hint: [task-file] [files...]
allowed-tools: Bash(${CLAUDE_SKILL_DIR}/scripts/delegate.sh *) Bash(git diff *) Bash(git status *)
---

# Delegate a task to the local model

You are the planner and reviewer; the local model is the executor. It is
capable but much weaker than you, so the task you hand over must be small and
unambiguous.

## 1. Make sure the task is delegable
A good task touches 1-3 files, has a clear spec and a way to check it. If the
task is vague or spans the codebase, split it first (see the `plan-tasks`
skill) or do it yourself.

Write (or reuse) a task file, normally `tasks/NN-short-name.md`, containing:
- **Goal**: one or two sentences
- **Files**: exact paths it may edit (and read-only context files)
- **Spec**: function signatures, behaviour, edge cases, style to match
- **Check**: a command that proves it works (test, script, lint)

## 2. Run it
```
${CLAUDE_SKILL_DIR}/scripts/delegate.sh <task-file> <file> [<file>...] [--read <file>...] [--check "<cmd>"]
```
- Files after the task file are editable; `--read` files are context only.
- `--check` runs after the edit; the script retries the model once with the
  failure output if the check fails.
- Uses `$DELEGATE_MODEL` (default `ollama_chat/qwen3-coder:30b`). Ollama must be running.
- Nothing is committed - changes are left in the working tree.

## 3. Review like a senior reviewer
Read the full `git diff` the script prints. Then either:
- **accept**: tell the user what was done, suggest committing;
- **send back**: rerun with a sharper task file that names the problem;
- **fix**: make small corrections yourself, and say you did.

Report briefly: task, model, pass/fail of the check, what you changed on review.
Never claim the local model's work passed checks you didn't see pass.
