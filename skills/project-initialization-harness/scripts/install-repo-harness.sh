#!/usr/bin/env bash
set -euo pipefail
TARGET="${1:-.}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$TARGET"

mkdir -p docs/product-specs docs/design-docs docs/operations docs/generated
mkdir -p harness/{agents,prompts,policies,scripts,state,evals,reports}

copy_if_missing() {
  local src="$1"; local dst="$2"
  if [ ! -e "$dst" ]; then
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
    echo "created $dst"
  else
    echo "preserved $dst"
  fi
}

copy_if_missing "$ROOT_DIR/templates/AGENTS.md" "AGENTS.md"
copy_if_missing "$ROOT_DIR/templates/permissions.yaml" "harness/policies/permissions.yaml"
copy_if_missing "$ROOT_DIR/templates/architecture-rules.yaml" "harness/policies/architecture-rules.yaml"

[ -e README.md ] || cat > README.md <<'EOF'
# Project

This project has been initialized with an Agent-first engineering harness.

See AGENTS.md and harness/ for agent operating rules.
EOF

[ -e ARCHITECTURE.md ] || cat > ARCHITECTURE.md <<'EOF'
# Architecture

## Project Purpose

Unknown. Requires human confirmation.

## Agent-first Architecture Addendum

This repository uses harness policies, state, and scripts to support long-running AI coding work.
EOF

[ -e SECURITY.md ] || cat > SECURITY.md <<'EOF'
# Security

## Secret Handling

Never commit private keys, API keys, seed phrases, production database URLs, or production RPC credentials.

## Agent-first Security Addendum

Risky actions require human approval according to harness/policies/permissions.yaml.
EOF

[ -e QUALITY_SCORE.md ] || cat > QUALITY_SCORE.md <<'EOF'
# Quality Score

Initial Agent-first compliance score: pending audit.

Run:

```bash
bash scripts/audit-harness.sh .
```
EOF

[ -e docs/product-specs/main.md ] || cat > docs/product-specs/main.md <<'EOF'
# Product Spec

## Product Goal

Unknown. Requires human confirmation.

## Target Users

Unknown. Requires human confirmation.

## Core Features

See harness/state/features.json.
EOF

[ -e docs/test-plan.md ] || cat > docs/test-plan.md <<'EOF'
# Test Plan

## Required Checks

- lint
- typecheck
- unit tests
- build
- E2E tests where available

## Feature Verification

Each feature in harness/state/features.json must include verification steps and evidence before passes can be set to true.
EOF

[ -e harness/state/features.json ] || cat > harness/state/features.json <<'EOF'
[
  {
    "id": "F001",
    "title": "Agent-first Harness baseline exists",
    "category": "harness",
    "priority": "P0",
    "description": "The repository contains the minimum Agent-first operating files.",
    "user_story": "As a future coding agent, I can read durable project instructions before changing code.",
    "acceptance_criteria": ["AGENTS.md exists", "harness/state/progress.md exists", "harness/policies/permissions.yaml exists", "harness/scripts/healthcheck.sh exists"],
    "verification_steps": ["Check required files", "Run bash harness/scripts/healthcheck.sh"],
    "passes": false,
    "evidence": null,
    "last_verified_at": null,
    "dependencies": [],
    "risk_level": "low"
  },
  {
    "id": "F002",
    "title": "Project architecture is documented",
    "category": "documentation",
    "priority": "P0",
    "description": "The repository has an architecture document with system boundaries.",
    "user_story": "As an agent, I can understand the architecture before editing code.",
    "acceptance_criteria": ["ARCHITECTURE.md exists", "Architecture assumptions are documented"],
    "verification_steps": ["Open ARCHITECTURE.md", "Confirm project purpose and boundaries are documented"],
    "passes": false,
    "evidence": null,
    "last_verified_at": null,
    "dependencies": [],
    "risk_level": "medium"
  },
  {
    "id": "F003",
    "title": "Healthcheck script runs successfully",
    "category": "quality",
    "priority": "P0",
    "description": "The repository exposes a repeatable local quality gate.",
    "user_story": "As an agent, I can verify whether the project is healthy before and after changes.",
    "acceptance_criteria": ["healthcheck.sh exists", "healthcheck reports available commands"],
    "verification_steps": ["Run bash harness/scripts/healthcheck.sh"],
    "passes": false,
    "evidence": null,
    "last_verified_at": null,
    "dependencies": [],
    "risk_level": "medium"
  },
  {
    "id": "F004",
    "title": "Test strategy is documented",
    "category": "testing",
    "priority": "P1",
    "description": "The test plan explains required checks and feature verification expectations.",
    "user_story": "As a maintainer, I know how to prove a feature works.",
    "acceptance_criteria": ["docs/test-plan.md exists", "Feature verification requirements are documented"],
    "verification_steps": ["Open docs/test-plan.md"],
    "passes": false,
    "evidence": null,
    "last_verified_at": null,
    "dependencies": [],
    "risk_level": "low"
  },
  {
    "id": "F005",
    "title": "Permission policy exists",
    "category": "security",
    "priority": "P0",
    "description": "Risky commands and forbidden actions are documented.",
    "user_story": "As a human operator, I can constrain high-risk agent behavior.",
    "acceptance_criteria": ["permissions.yaml exists", "restricted and forbidden actions are listed"],
    "verification_steps": ["Open harness/policies/permissions.yaml"],
    "passes": false,
    "evidence": null,
    "last_verified_at": null,
    "dependencies": [],
    "risk_level": "high"
  },
  {
    "id": "F006",
    "title": "Security policy exists",
    "category": "security",
    "priority": "P0",
    "description": "The repository has basic secret, auth, and production safety rules.",
    "user_story": "As a reviewer, I can evaluate security expectations consistently.",
    "acceptance_criteria": ["SECURITY.md exists", "Secret handling is documented"],
    "verification_steps": ["Open SECURITY.md"],
    "passes": false,
    "evidence": null,
    "last_verified_at": null,
    "dependencies": [],
    "risk_level": "high"
  },
  {
    "id": "F007",
    "title": "Recovery workflow exists",
    "category": "recovery",
    "priority": "P1",
    "description": "The repository documents how a new agent resumes after context loss.",
    "user_story": "As a new agent session, I can recover work state from repository files.",
    "acceptance_criteria": ["harness/agents/recovery.md exists", "progress.md exists"],
    "verification_steps": ["Open recovery.md and progress.md"],
    "passes": false,
    "evidence": null,
    "last_verified_at": null,
    "dependencies": [],
    "risk_level": "medium"
  },
  {
    "id": "F008",
    "title": "Existing business-critical path has E2E verification",
    "category": "testing",
    "priority": "P1",
    "description": "At least one critical user journey can be verified end to end.",
    "user_story": "As a product owner, I can trust core behavior after agent changes.",
    "acceptance_criteria": ["A critical path is identified", "E2E verification steps exist"],
    "verification_steps": ["Identify critical path", "Run or document E2E verification"],
    "passes": false,
    "evidence": null,
    "last_verified_at": null,
    "dependencies": [],
    "risk_level": "high"
  }
]
EOF

[ -e harness/state/progress.md ] || cat > harness/state/progress.md <<EOF
# Progress Log

## Initial Harness Retrofit

Status: initialized
Mode: retrofit or new repository
Repository: $(pwd)

Generated files are recorded by install-repo-harness.sh output.

Known issues:
- Compliance score requires audit.
- Project-specific architecture may require human confirmation.

Next recommended task:
Run bash harness/scripts/healthcheck.sh and implement exactly one P0 feature.
EOF

[ -e harness/state/decisions.md ] || cat > harness/state/decisions.md <<'EOF'
# Decisions

## D001: Agent-first Harness Added

Decision:
Add a repository-local Agent-first engineering harness.

Reason:
Future agents need durable operating rules, state, and verification workflow.

Alternatives:
Rely on chat history or README only.

Impact:
Improves recoverability and auditability.
EOF

[ -e harness/state/risks.md ] || cat > harness/state/risks.md <<'EOF'
# Risks

## R001: Project-specific assumptions may be incomplete

Severity: Medium

Description:
The harness can infer project structure, but product-specific architecture and security details may require human confirmation.

Mitigation:
Update ARCHITECTURE.md, docs/product-specs/main.md, and SECURITY.md.
EOF

[ -e harness/state/open_questions.md ] || cat > harness/state/open_questions.md <<'EOF'
# Open Questions

## Q001: What is the primary production deployment target?

Default assumption: Unknown

Impact:
Deployment policy and environment handling depend on this decision.

Status: Open
EOF

for f in planner builder evaluator reviewer garbage_collector recovery; do
  [ -e "harness/agents/$f.md" ] || cat > "harness/agents/$f.md" <<EOF
# ${f} Agent

## Responsibility

This agent role supports the Agent-first engineering harness.

## Required Inputs

- AGENTS.md
- ARCHITECTURE.md
- docs/product-specs/main.md
- harness/state/features.json
- harness/state/progress.md
- harness/policies/permissions.yaml

## Rules

- Preserve existing business logic unless explicitly asked to change it.
- Do not mark work complete without evidence.
- Record decisions, risks, and progress.
EOF
done

cat > harness/scripts/healthcheck.sh <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

echo "== Agent-first healthcheck =="
git status --short 2>/dev/null || echo "not a git repository"

if [ -f package.json ]; then
  if [ -f pnpm-lock.yaml ]; then PM="pnpm"; elif [ -f yarn.lock ]; then PM="yarn"; else PM="npm"; fi
  for script in lint typecheck test build; do
    if node -e "const p=require('./package.json'); process.exit(p.scripts && p.scripts['$script'] ? 0 : 1)" 2>/dev/null; then
      echo "running $PM run $script"
      $PM run $script
    else
      echo "missing package script: $script"
    fi
  done
else
  echo "package.json not found; skipping Node.js checks"
fi

echo "healthcheck complete"
EOF
chmod +x harness/scripts/healthcheck.sh

for s in init test-unit test-e2e verify-feature evaluate gc; do
  [ -e "harness/scripts/$s.sh" ] || cat > "harness/scripts/$s.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
SCRIPT_NAME="$(basename "$0")"
echo "$SCRIPT_NAME is a harness placeholder. Customize this script for the project."
EOF
  chmod +x "harness/scripts/$s.sh"
done

bash "$ROOT_DIR/scripts/audit-harness.sh" . || true

echo "Repo harness installation complete."
