# Installation Reference

## Claude Code

Personal install:

```bash
mkdir -p ~/.claude/skills/project-initialization-harness
cp skills/project-initialization-harness/SKILL.md ~/.claude/skills/project-initialization-harness/SKILL.md
```

Invoke:

```text
/project-initialization-harness Initialize this repository.
```

## Codex

User install:

```bash
mkdir -p ~/.agents/skills/project-initialization-harness
cp skills/project-initialization-harness/SKILL.md ~/.agents/skills/project-initialization-harness/SKILL.md
```

Repository install:

```bash
mkdir -p .agents/skills/project-initialization-harness
cp skills/project-initialization-harness/SKILL.md .agents/skills/project-initialization-harness/SKILL.md
```

Invoke:

```text
Use $project-initialization-harness to audit and retrofit this repository.
```

## Generic Agent

Paste `skills/project-initialization-harness/SKILL.md` into project instructions or system prompt.
