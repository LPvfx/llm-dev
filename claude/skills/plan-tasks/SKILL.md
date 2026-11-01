---
name: plan-tasks
description: Break a feature into small, self-contained task files under tasks/ that a weaker local model can execute one at a time. Use when the user asks to "plan this for delegation", "break this down", or before running delegate-local on anything bigger than one small change.
argument-hint: [feature description]
---

# Plan work for delegation

Goal: turn the feature into an ordered set of `tasks/NN-name.md` files, each
small enough that a local 30B model with only that file and 1-3 source files
in context gets it right first time.

1. Read enough of the codebase to know the real structure. Don't guess paths.
2. Decide the architecture yourself: interfaces, file layout, data shapes.
   Write it to `tasks/00-plan.md` (short: goal, design, task order).
   Create any scaffolding with shared interfaces yourself, so tasks don't
   have to invent them.
3. Write one file per task using this template:

```markdown
# NN - <title>
**Goal:** <one or two sentences>
**Edit:** <path>, <path>
**Read (context only):** <path>
**Spec:**
- <signatures, behaviour, edge cases, error handling>
- <style rules to match, libraries to use / avoid>
**Check:** `<command that passes only when done>`
**Depends on:** <task numbers or none>
```

Rules of thumb:
- One concern per task; 1-3 editable files; under ~150 lines of new code.
- Every task has a runnable check. Write the test first as its own task if needed.
- Put everything the model needs in the task file; it can't see this conversation.
- Mark tasks that are too subtle for a local model as `**Executor:** claude`.

Finish by listing the tasks with their executor, and ask whether to start
running them (via `delegate-local`) or adjust the plan.
