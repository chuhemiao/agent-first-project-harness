---
name: project-initialization-harness
description: Initialize an empty repository or audit and retrofit an existing repository into an Agent-first engineering project with AGENTS.md, harness state, permissions, tests, recovery, Web3 and AI safety add-ons. Use for project bootstrap, existing project harness audit, Codex/Claude Code repository standardization, and long-running AI coding workflows.
---


# Project Initialization Harness Skill v1.0

## Purpose

Initialize or retrofit a repository into an Agent-first engineering project.

This skill supports two modes:

1. New Repository Initialization: create a complete Agent-first project harness in an empty or near-empty repository.
2. Existing Repository Audit and Retrofit: inspect an existing project, score compliance, generate a gap report, and non-destructively add missing Agent-first engineering files.

The repository itself must become the source of truth for future AI coding agents. Do not rely on chat history as the only source of project rules.

## Trigger Phrases

Use this skill when the user asks any of the following:

- initialize harness project
- initialize agent-first project
- project initialization harness
- empty repository initialization
- retrofit this project with an agent harness
- audit this project for agent-first readiness
- add AGENTS.md and harness files
- initialize Web3 project harness
- initialize AI agent project harness
- 检查这个项目是否符合 Agent-first 工程规范
- 给现有项目补齐 Harness
- 空仓库初始化
- 初始化工程化项目

## Core Principle

Harness means the engineering control layer around the model.

It includes:

- AGENTS.md operating rules
- product and architecture documentation
- feature state
- progress logs
- decision logs
- risk registers
- permission policies
- verification scripts
- evaluator and reviewer roles
- recovery procedures
- Web3 or AI-domain safety add-ons when relevant

The harness must make agent work recoverable, testable, auditable, and safe.

## Execution Modes

Before generating files, inspect the repository and select one mode.

### Mode A: New Repository Initialization

Use this when the repository is empty or has no meaningful project structure.

Generate a full Agent-first repository skeleton.

### Mode B: Existing Repository Audit Only

Use this when the user asks only to inspect the current project.

Do not modify files. Generate a compliance report only.

### Mode C: Existing Repository Retrofit

Use this when an existing project lacks Agent-first standards.

Preserve existing business code. Add missing files. Append to existing docs instead of replacing them. Back up important files before risky updates.

### Mode D: Domain Extension

Use this when the project is already Agent-first but lacks Web3, AI-agent, or other domain-specific harness rules.

Add only the relevant domain add-ons.

## Required Repository Inspection

Run or simulate:

```bash
pwd
ls -la
git status --short || true
find . -maxdepth 3 -type f | sort | head -200
```

Detect project type by checking for:

```text
package.json
pnpm-lock.yaml
yarn.lock
package-lock.json
next.config.js
next.config.ts
vite.config.ts
tsconfig.json
pyproject.toml
requirements.txt
go.mod
Cargo.toml
foundry.toml
hardhat.config.ts
Anchor.toml
Move.toml
docker-compose.yml
```

Detect Web3 by checking for:

```text
contracts/
foundry.toml
hardhat.config.ts
Anchor.toml
Move.toml
wagmi
viem
ethers
@solana/web3.js
@coral-xyz/anchor
@mysten/sui
privy
reown
walletconnect
```

Detect AI-agent project by checking for:

```text
openai
anthropic
langchain
llamaindex
agents
prompts
evals
rag
vector
embeddings
```

Detect existing harness files:

```text
AGENTS.md
ARCHITECTURE.md
SECURITY.md
QUALITY_SCORE.md
docs/product-specs/main.md
docs/test-plan.md
harness/state/features.json
harness/state/progress.md
harness/policies/permissions.yaml
harness/agents/builder.md
harness/scripts/healthcheck.sh
```

## Compliance Scoring

For existing repositories, calculate an Agent-first compliance score from 0 to 100.

| Category | Weight |
|---|---:|
| Agent Operating Rules | 15 |
| Product and Architecture Documentation | 15 |
| Harness State Management | 15 |
| Verification and Test Scripts | 15 |
| Permission and Security Policies | 15 |
| Recovery and Progress Tracking | 10 |
| Review and Evaluation System | 10 |
| Domain-Specific Safety Rules | 5 |

Score interpretation:

| Score | Meaning |
|---:|---|
| 90-100 | Agent-first ready |
| 75-89 | Mostly ready, minor retrofit needed |
| 50-74 | Partially ready, structured retrofit required |
| 25-49 | Weak agent-readiness, major retrofit required |
| 0-24 | Not agent-ready |

Generate `harness/reports/compliance-report.md` for every existing-project audit or retrofit.

## Required Files

A complete Agent-first repository should contain:

```text
AGENTS.md
README.md
ARCHITECTURE.md
SECURITY.md
QUALITY_SCORE.md
.env.example
.gitignore
docs/product-specs/main.md
docs/design-docs/system-overview.md
docs/test-plan.md
docs/operations/deployment.md
docs/generated/initial-summary.md
harness/agents/planner.md
harness/agents/builder.md
harness/agents/evaluator.md
harness/agents/reviewer.md
harness/agents/garbage_collector.md
harness/agents/recovery.md
harness/prompts/intake.md
harness/prompts/feature_decomposition.md
harness/prompts/implementation.md
harness/prompts/evaluation.md
harness/prompts/review.md
harness/prompts/recovery.md
harness/policies/permissions.yaml
harness/policies/architecture-rules.yaml
harness/policies/coding-style.yaml
harness/policies/security-rules.yaml
harness/policies/merge-policy.yaml
harness/scripts/init.sh
harness/scripts/healthcheck.sh
harness/scripts/test-unit.sh
harness/scripts/test-e2e.sh
harness/scripts/verify-feature.sh
harness/scripts/evaluate.sh
harness/scripts/gc.sh
harness/state/features.json
harness/state/progress.md
harness/state/decisions.md
harness/state/risks.md
harness/state/open_questions.md
harness/evals/product-eval.yaml
harness/evals/frontend-eval.yaml
harness/evals/backend-eval.yaml
harness/evals/security-eval.yaml
harness/evals/reliability-eval.yaml
harness/reports/latest-eval.md
harness/reports/latest-run.md
harness/reports/regression-report.md
```

## Web3 Add-ons

If Web3 is detected or requested, add:

```text
harness/web3/chain-config.yaml
harness/web3/wallet-test-plan.md
harness/web3/contract-invariants.yaml
harness/web3/tx-simulation.md
harness/web3/security-checklist.md
harness/web3/indexer-checklist.md
```

Required Web3 policies:

- validate chain id
- use environment-specific contract addresses
- never mark failed transactions as successful
- show transaction parameters before signing
- handle wallet connect, disconnect, account switch, chain switch
- separate chain truth from database/indexer convenience state
- treat indexer data as reconcilable, not absolute truth

## AI Application Add-ons

If an AI application is detected or requested, add:

```text
harness/ai/model-policy.yaml
harness/ai/prompt-registry.md
harness/ai/eval-plan.md
harness/ai/tool-permissions.yaml
harness/ai/memory-policy.md
harness/ai/context-engineering.md
```

Required AI policies:

- define allowed model providers
- define prompt versioning
- define eval strategy
- define tool permissions
- define memory retention and deletion policy
- define context handoff and compression strategy

## Existing Project Safety Rules

When operating on an existing repository:

- do not delete existing source code
- do not overwrite README.md without preserving original content
- do not rewrite architecture unless explicitly requested
- do not modify production configuration
- do not change auth, wallet, payment, database, or contract logic without approval
- append Agent-first sections instead of replacing existing docs
- record every generated or modified file in `harness/state/progress.md`
- record every assumption in `harness/state/decisions.md`
- record unresolved issues in `harness/state/open_questions.md`
- record risks in `harness/state/risks.md`

Before risky updates, create backups under:

```text
harness/backups/YYYY-MM-DD/
```

## Required AGENTS.md Content

Generate or update AGENTS.md with:

- purpose
- required reading before work
- standard work loop
- completion definition
- forbidden actions
- human approval requirements
- existing-project audit-first rule

Required standard work loop:

1. Run `pwd`.
2. Run `git status --short`.
3. Read recent git log.
4. Read AGENTS.md, ARCHITECTURE.md, docs/product-specs/main.md, docs/test-plan.md, harness/state/features.json, harness/state/progress.md, harness/state/decisions.md, harness/policies/permissions.yaml, and harness/policies/security-rules.yaml.
5. Run `harness/scripts/healthcheck.sh`.
6. Select exactly one highest-priority unfinished feature from features.json.
7. Implement the smallest complete change.
8. Add or update tests.
9. Run lint, typecheck, tests, build, and E2E where available.
10. Update features.json only if verified.
11. Append progress to progress.md.
12. Record decisions and risks.
13. Commit the change.

## Required features.json Schema

`harness/state/features.json` must be valid JSON. Each feature must contain:

```json
{
  "id": "F001",
  "title": "User can open the application landing page",
  "category": "frontend",
  "priority": "P0",
  "description": "The user can open the application and understand the product's core value.",
  "user_story": "As a user, I want to open the app and immediately understand what the product does.",
  "acceptance_criteria": [
    "Landing page loads successfully",
    "Main headline is visible",
    "Primary CTA is visible",
    "No critical console errors appear"
  ],
  "verification_steps": [
    "Run the local development server",
    "Open the application in a browser",
    "Verify the headline and primary CTA",
    "Check browser console for critical errors"
  ],
  "passes": false,
  "evidence": null,
  "last_verified_at": null,
  "dependencies": [],
  "risk_level": "low"
}
```

For a new project, generate at least 8 features.

For an existing project, infer current features where possible but keep `passes=false` unless verified.

Recommended retrofit features:

```text
F001 Agent-first Harness baseline exists
F002 Project architecture is documented
F003 Healthcheck script runs successfully
F004 Test strategy is documented
F005 Permission policy exists
F006 Security policy exists
F007 Recovery workflow exists
F008 Existing business-critical path has E2E verification
```

## Required Script Behavior

Generate scripts under `harness/scripts/`.

- `init.sh`: create missing harness directories and run basic checks.
- `healthcheck.sh`: adaptive quality gate. Detect package manager and run only available scripts.
- `test-unit.sh`: run detected unit tests or report missing test command.
- `test-e2e.sh`: run detected E2E tests or report missing E2E framework.
- `verify-feature.sh`: accept a feature id, print acceptance criteria and verification steps, and remind that `passes=true` requires evidence.
- `evaluate.sh`: generate `harness/reports/latest-eval.md`.
- `gc.sh`: scan for TODO/FIXME density, missing docs, missing tests, possible secrets, and features marked complete without evidence.

## Package Script Rules

If `package.json` exists, add missing scripts without removing existing ones:

```json
{
  "harness:init": "bash harness/scripts/init.sh",
  "harness:health": "bash harness/scripts/healthcheck.sh",
  "harness:test:unit": "bash harness/scripts/test-unit.sh",
  "harness:test:e2e": "bash harness/scripts/test-e2e.sh",
  "harness:verify": "bash harness/scripts/verify-feature.sh",
  "harness:evaluate": "bash harness/scripts/evaluate.sh",
  "harness:gc": "bash harness/scripts/gc.sh"
}
```

If the project is not Node.js-based, generate a Makefile with equivalent targets.

## Git Rules

If the repository is not a git repository, run:

```bash
git init
```

For new initialization:

```bash
git add .
git commit -m "chore: initialize agent-first project harness"
```

For existing retrofit:

```bash
git add .
git commit -m "chore: add agent-first engineering harness"
```

If commit fails, record the reason in `harness/state/progress.md`.

## Final Output

After execution, output:

```text
Initialization or Retrofit Summary

Mode:
Detected project type:
Detected tech stack:
Web3 detected:
AI detected:
Compliance score before:
Compliance score after:

Created files:
Updated files:
Preserved files:
Known issues:
Next P0 tasks:

How to continue:
Read AGENTS.md, ARCHITECTURE.md, docs/product-specs/main.md, harness/state/features.json, and harness/state/progress.md. Then run harness/scripts/healthcheck.sh and implement exactly one highest-priority unfinished feature.

Recommended command:
bash harness/scripts/healthcheck.sh
```

Only say “This repository is now Agent-first ready” if the compliance score after retrofit is 75 or higher.

## Safety Rules

Do not:

- fabricate successful test results
- mark features complete without verification
- claim deployment readiness without evidence
- delete existing project files without explicit permission
- overwrite existing docs without preserving original content
- modify production secrets
- deploy contracts
- run production migrations
- force push
- publish packages
- ignore failing tests

## Completion Criteria

The skill is complete only when:

- repository state has been inspected
- mode has been selected
- required files have been created or updated
- compliance report exists for existing projects
- features.json is valid JSON
- progress.md records the run
- permissions.yaml exists
- healthcheck script exists
- Web3 or AI-specific files exist when relevant
- known issues are documented
- git commit is attempted
- final report is produced
