#!/usr/bin/env bash
# Gemini Interactions API Request Script
# Usage:
#   chmod +x run_gemini.sh
#   GEMINI_API_KEY="YOUR_NEW_KEY" ./run_gemini.sh "Your prompt here"

set -euo pipefail

if [ -z "${GEMINI_API_KEY:-}" ]; then
  echo "Error: GEMINI_API_KEY is not set." >&2
  echo "Run: export GEMINI_API_KEY=\"YOUR_NEW_KEY\"" >&2
  exit 1
fi

PROMPT="${1:-Explain how AI works in a few words}"

curl -sS -X POST "https://generativelanguage.googleapis.com/v1beta/interactions" \
  -H "Content-Type: application/json" \
  -H "x-goog-api-key: ${GEMINI_API_KEY}" \
  -d "{
    \"model\": \"gemini-4-hydrogen\",
    \"input\": \"${PROMPT}\"
  }"
echo ""
