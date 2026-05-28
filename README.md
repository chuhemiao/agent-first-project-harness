# Project Initialization Harness Skill

An installable Agent-first project initialization and retrofit skill for Claude Code, Codex, and generic coding agents.

This package helps users initialize empty repositories or upgrade existing projects into Agent-first engineering repositories with:

- AGENTS.md operating rules
- project architecture documentation
- feature state tracking
- progress and decision logs
- permission policies
- healthcheck scripts
- evaluator, reviewer, builder, planner, recovery, and garbage collector roles
- Web3-specific safety files when relevant
- AI-application-specific policy files when relevant

## Why this exists

Long-running AI coding workflows fail when the repository does not contain enough durable context, validation logic, safety policy, or recovery state. This package turns those requirements into reusable project files.

## Supported Tools

### Claude Code

Claude Code skills are stored as directories containing `SKILL.md`. Claude Code can invoke them directly as slash commands such as `/project-initialization-harness`. Claude Code documentation states that skills extend Claude’s capabilities and that skills use a `SKILL.md` file in a skill directory.

### Codex

Codex skills are directories containing `SKILL.md` plus optional scripts, references, and assets. Codex scans repository skills in `.agents/skills`, user skills in `$HOME/.agents/skills`, and system/admin skills in `/etc/codex/skills`.

Codex also reads `AGENTS.md` files for project instructions.

## Quick Install

From this package directory:

```bash
bash install.sh --all
```

Install only for Claude Code:

```bash
bash install.sh --claude
```

Install only for Codex:

```bash
bash install.sh --codex
```

Install into the current repository only:

```bash
bash install.sh --repo
```

## Use with Claude Code

After installing:

```text
/project-initialization-harness Initialize this repository as an Agent-first project. If it is an existing project, audit first and retrofit non-destructively.
```

## Use with Codex

After installing:

```text
Use $project-initialization-harness to audit this repository and add the missing Agent-first engineering harness.
```

Or in a repository with the repo-scoped skill:

```bash
codex "Use the project-initialization-harness skill to initialize this repository."
```

## Use with generic agents

Copy `skills/project-initialization-harness/SKILL.md` into any agent system prompt or project instruction and ask it to execute the skill.

## Repository Layout

```text
skills/project-initialization-harness/SKILL.md
skills/project-initialization-harness/scripts/
skills/project-initialization-harness/references/
skills/project-initialization-harness/assets/
packages/claude-code/.claude/skills/project-initialization-harness/SKILL.md
packages/codex/.agents/skills/project-initialization-harness/SKILL.md
templates/
scripts/
install.sh
README.md
LICENSE
```

## Install Locations

Claude Code personal skill:

```text
~/.claude/skills/project-initialization-harness/SKILL.md
```

Codex user skill:

```text
~/.agents/skills/project-initialization-harness/SKILL.md
```

Codex repository skill:

```text
$REPO_ROOT/.agents/skills/project-initialization-harness/SKILL.md
```

Generic repository instruction:

```text
AGENTS.md
```

## Core Commands

```bash
bash scripts/audit-harness.sh .
bash scripts/install-repo-harness.sh .
bash scripts/detect-project.sh .
```

## License

MIT
