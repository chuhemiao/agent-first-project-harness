#!/usr/bin/env bash
set -euo pipefail
TARGET="${1:-.}"
cd "$TARGET"
mkdir -p harness/reports

score=0
report="harness/reports/compliance-report.md"
missing=()
weak=()

check_file() {
  local f="$1"; local pts="$2"
  if [ -s "$f" ]; then
    score=$((score + pts))
  else
    missing+=("$f")
  fi
}

check_file "AGENTS.md" 15
if [ -s "ARCHITECTURE.md" ] && [ -s "docs/product-specs/main.md" ]; then score=$((score+15)); else weak+=("Product/architecture docs incomplete"); fi
if [ -s "harness/state/features.json" ] && [ -s "harness/state/progress.md" ]; then score=$((score+15)); else weak+=("Harness state incomplete"); fi
if [ -x "harness/scripts/healthcheck.sh" ] || [ -s "harness/scripts/healthcheck.sh" ]; then score=$((score+15)); else missing+=("harness/scripts/healthcheck.sh"); fi
if [ -s "harness/policies/permissions.yaml" ] && [ -s "SECURITY.md" ]; then score=$((score+15)); else weak+=("Permissions/security policy incomplete"); fi
if [ -s "harness/agents/recovery.md" ] && [ -s "harness/state/decisions.md" ]; then score=$((score+10)); else weak+=("Recovery and decision tracking incomplete"); fi
if [ -s "harness/agents/evaluator.md" ] && [ -s "harness/agents/reviewer.md" ]; then score=$((score+10)); else weak+=("Evaluator/reviewer incomplete"); fi
if [ -d "harness/web3" ] || [ -d "harness/ai" ]; then score=$((score+5)); else weak+=("No domain-specific harness detected"); fi

if [ "$score" -gt 100 ]; then score=100; fi

cat > "$report" <<EOF
# Agent-first Compliance Report

## Summary

Repository: $(pwd)
Mode: audit
Compliance score: $score

## Missing Required Files

EOF
if [ ${#missing[@]} -eq 0 ]; then echo "None detected." >> "$report"; else printf -- '- %s\n' "${missing[@]}" >> "$report"; fi
cat >> "$report" <<EOF

## Weak or Incomplete Areas

EOF
if [ ${#weak[@]} -eq 0 ]; then echo "None detected." >> "$report"; else printf -- '- %s\n' "${weak[@]}" >> "$report"; fi
cat >> "$report" <<EOF

## Recommended Retrofit Plan

1. Add or update AGENTS.md.
2. Add harness/state/features.json and progress.md.
3. Add permissions and security policies.
4. Add healthcheck and verification scripts.
5. Add evaluator, reviewer, recovery, and garbage collector agent definitions.
6. Add Web3 or AI-specific safety add-ons if applicable.

## Next Recommended Agent Action

Use the project-initialization-harness skill to retrofit missing files non-destructively.
EOF

echo "Compliance score: $score"
echo "Report: $report"
