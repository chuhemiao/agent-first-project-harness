#!/usr/bin/env bash
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SRC="$ROOT_DIR/skills/project-initialization-harness"

usage() {
  cat <<'EOF'
Usage:
  bash install.sh --all      Install personal Claude Code and Codex skills
  bash install.sh --claude   Install personal Claude Code skill only
  bash install.sh --codex    Install personal Codex skill only
  bash install.sh --repo     Install repo-scoped Codex skill into current repository
  bash install.sh --help
EOF
}

install_claude() {
  local dest="$HOME/.claude/skills/project-initialization-harness"
  mkdir -p "$dest"
  cp -R "$SKILL_SRC"/* "$dest"/
  echo "Installed Claude Code skill: $dest"
}

install_codex() {
  local dest="$HOME/.agents/skills/project-initialization-harness"
  mkdir -p "$dest"
  cp -R "$SKILL_SRC"/* "$dest"/
  mkdir -p "$dest/agents"
  if [ -f "$ROOT_DIR/packages/codex/.agents/skills/project-initialization-harness/agents/openai.yaml" ]; then
    cp "$ROOT_DIR/packages/codex/.agents/skills/project-initialization-harness/agents/openai.yaml" "$dest/agents/openai.yaml"
  fi
  echo "Installed Codex user skill: $dest"
}

install_repo() {
  local dest="$(pwd)/.agents/skills/project-initialization-harness"
  mkdir -p "$dest"
  cp -R "$SKILL_SRC"/* "$dest"/
  mkdir -p "$dest/agents"
  if [ -f "$ROOT_DIR/packages/codex/.agents/skills/project-initialization-harness/agents/openai.yaml" ]; then
    cp "$ROOT_DIR/packages/codex/.agents/skills/project-initialization-harness/agents/openai.yaml" "$dest/agents/openai.yaml"
  fi
  echo "Installed repo-scoped Codex skill: $dest"
}

if [ $# -eq 0 ]; then usage; exit 1; fi

case "$1" in
  --all) install_claude; install_codex ;;
  --claude) install_claude ;;
  --codex) install_codex ;;
  --repo) install_repo ;;
  --help|-h) usage ;;
  *) usage; exit 1 ;;
esac
