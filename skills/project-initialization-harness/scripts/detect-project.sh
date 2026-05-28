#!/usr/bin/env bash
set -euo pipefail
TARGET="${1:-.}"
cd "$TARGET"

echo "Repository: $(pwd)"
echo "Git:"
git status --short 2>/dev/null || echo "not a git repository"

echo "Project indicators:"
for f in package.json pnpm-lock.yaml yarn.lock package-lock.json next.config.js next.config.ts vite.config.ts tsconfig.json pyproject.toml requirements.txt go.mod Cargo.toml foundry.toml hardhat.config.ts Anchor.toml Move.toml docker-compose.yml; do
  [ -e "$f" ] && echo "- $f"
done

echo "Harness indicators:"
for f in AGENTS.md ARCHITECTURE.md SECURITY.md QUALITY_SCORE.md docs/product-specs/main.md docs/test-plan.md harness/state/features.json harness/state/progress.md harness/policies/permissions.yaml harness/scripts/healthcheck.sh; do
  [ -e "$f" ] && echo "- $f"
done

echo "Web3 indicators:"
if find . -maxdepth 3 \( -name 'foundry.toml' -o -name 'hardhat.config.ts' -o -name 'Anchor.toml' -o -name 'Move.toml' \) | grep -q .; then
  echo "- config detected"
fi
if [ -d contracts ]; then echo "- contracts/"; fi
if [ -f package.json ] && grep -Eiq 'wagmi|viem|ethers|@solana/web3.js|@coral-xyz/anchor|@mysten/sui|privy|reown|walletconnect' package.json; then
  echo "- package dependencies detected"
fi

echo "AI indicators:"
if find . -maxdepth 4 -type f | grep -Eiq 'prompts|evals|agents|rag|vector|embeddings'; then
  echo "- AI folder or filename indicators detected"
fi
if [ -f package.json ] && grep -Eiq 'openai|anthropic|langchain|llamaindex' package.json; then
  echo "- AI package dependencies detected"
fi
