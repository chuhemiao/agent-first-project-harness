# AGENTS.md

## Purpose

This repository is designed to be operated by humans and AI coding agents.

The repository itself is the source of truth.

## Required Reading Before Any Work

Before making changes, an agent must read:

1. AGENTS.md
2. ARCHITECTURE.md
3. docs/product-specs/main.md
4. docs/test-plan.md
5. harness/state/features.json
6. harness/state/progress.md
7. harness/state/decisions.md
8. harness/policies/permissions.yaml
9. harness/policies/security-rules.yaml

## Standard Work Loop

1. Run `pwd`.
2. Run `git status --short`.
3. Read recent git log.
4. Run `bash harness/scripts/healthcheck.sh`.
5. Select exactly one highest-priority unfinished feature from `harness/state/features.json`.
6. Implement the smallest complete change.
7. Add or update tests.
8. Run lint, typecheck, tests, build, and E2E verification where available.
9. Update features.json only if verified.
10. Append progress to harness/state/progress.md.
11. Record decisions in harness/state/decisions.md.
12. Record risks in harness/state/risks.md.
13. Commit the change.

## Completion Definition

A feature is complete only when:

- implementation exists
- tests exist or a test gap is documented
- verification steps were executed
- evidence is recorded
- features.json is updated
- progress.md is updated
- no critical security issue is introduced
- git commit is created

## Forbidden Actions

Agents must not:

- delete tests to make a build pass
- mark features as complete without evidence
- modify production secrets
- commit private keys or API keys
- bypass authentication
- bypass wallet or transaction validation
- perform destructive shell commands without approval
- make unrelated large-scale rewrites
- directly access database from UI layers
- ignore architecture boundaries
- hide failing tests
- fabricate verification results

## Existing Project Rule

If this is an existing project, preserve existing business logic.

Audit first, retrofit second, implement features third.

## Human Approval Required

Human approval is required for:

- production deployment
- production database migration
- contract deployment
- payment logic changes
- authentication changes
- destructive file operations
- force push
- dependency upgrades with security impact
