#!/usr/bin/env bash
# ask.sh MODEL FILE  - send FILE's contents to MODEL via the LiteLLM gateway.
set -euo pipefail
MODEL="${1:?model}"; FILE="${2:?file}"
URL="${LITELLM_URL:-http://localhost:4000}"
KEY="${LITELLM_MASTER_KEY:-sk-local-dev}"

curl -fsS "$URL/v1/models" -H "Authorization: Bearer $KEY" >/dev/null 2>&1 \
  || { echo "gateway not reachable at $URL - start it with gateway/run.sh" >&2; exit 3; }

jq -n --arg m "$MODEL" --rawfile c "$FILE" \
  '{model:$m, messages:[{role:"system",content:"You are a blunt, senior reviewer. Point out real problems and better alternatives. Be concise."},{role:"user",content:$c}]}' \
| curl -fsS "$URL/v1/chat/completions" \
    -H "Authorization: Bearer $KEY" -H "Content-Type: application/json" -d @- \
| jq -r '.choices[0].message.content'
