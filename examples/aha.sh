#!/bin/sh
set -eu
WORK="$(mktemp -d "${TMPDIR:-/tmp}/jos-aha.XXXXXX")"
trap 'rm -rf "$WORK"' EXIT

curl -fsSL https://josfox.cloud/aha.jos -o "$WORK/refund.jos"

printf '\n\033[1;33m✦ .jos LIVE AHA DEMO — AI WITH INTENTION, GUARDRAILS & HARD BUDGET (BYOK)\033[0m\n'
if [ -n "${OPENAI_API_KEY:-}" ] || [ -n "${GEMINI_API_KEY:-}" ] || [ -n "${ANTHROPIC_API_KEY:-}" ]; then
  printf '  Mode: \033[1;32mLIVE BYOK MODEL DETECTED\033[0m (your key stays local on your machine)\n'
else
  printf '  Mode: \033[1;36mInstant Zero-Key Preview\033[0m (re-run with OPENAI_API_KEY=..., GEMINI_API_KEY=... or ANTHROPIC_API_KEY=... for live LLM)\n'
fi

printf '\n\033[1m━━━ 1/3 · Normal AI Run (under $50 refund, 0 leaked card digits, <= $0.005 budget) ━━━\033[0m\n'
npx -y @josfox/jos@6.0.2 run "$WORK/refund.jos" --runs "$WORK/runs"
OK_RUN="$(ls -1tr "$WORK/runs" | head -n 1)"

printf '\n\033[1m━━━ 2/3 · Rogue AI Hallucination ($500 refund + leaked Visa + $0.018 over budget) ━━━\033[0m\n'
ROGUE_AI=1 npx -y @josfox/jos@6.0.2 run "$WORK/refund.jos" --runs "$WORK/runs" || true

printf '\n\033[1m━━━ 3/3 · Cryptographic Hash-Chained Audit Ledger Proof ━━━\033[0m\n'
npx -y @josfox/jos@6.0.2 ledger verify "$WORK/runs/$OK_RUN/ledger.jsonl"
