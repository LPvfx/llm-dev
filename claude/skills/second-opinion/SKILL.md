---
name: second-opinion
description: Ask a different model (GPT, Gemini, DeepSeek, or a local model) for an independent review of a plan, diff or design via the LiteLLM gateway. Use when the user asks for a second opinion, another model's view, or "what would GPT/Gemini say".
argument-hint: [model] [what to review]
allowed-tools: Bash(${CLAUDE_SKILL_DIR}/scripts/ask.sh *)
---

# Second opinion from another model

The gateway (`./gateway/run.sh` in llm-dev, http://localhost:4000) exposes
models by name: `gpt`, `gemini`, `deepseek`, `qwen-cloud`, `local-coder`,
`local-fast`. Default to `gemini` for large context, `gpt` otherwise.

1. Write what you want reviewed to a temp file: the plan or diff plus a short
   framing of the question. Don't include your own conclusion - you want an
   unanchored read.
2. Run: `${CLAUDE_SKILL_DIR}/scripts/ask.sh <model> <file>`
3. Report the other model's points that are actually new or that you
   disagree with, say which you'd act on and why. Don't paste its whole reply.
