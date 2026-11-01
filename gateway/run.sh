#!/usr/bin/env bash
# Run the LiteLLM gateway on http://localhost:4000
#
# Version is PINNED on purpose: litellm 1.82.7 and 1.82.8 on PyPI shipped
# credential-stealing malware (BerriAI/litellm#24518). Bump deliberately,
# after checking the release notes, never with a floating "latest".
set -euo pipefail
cd "$(dirname "$0")/.."

LITELLM_VERSION="1.106.6"

[[ -f .env ]] && set -a && source .env && set +a
: "${LITELLM_MASTER_KEY:=sk-local-dev}"
export LITELLM_MASTER_KEY

exec uvx --from "litellm[proxy]==${LITELLM_VERSION}" litellm \
  --config gateway/litellm.yaml --host 127.0.0.1 --port "${LITELLM_PORT:-4000}" "$@"
