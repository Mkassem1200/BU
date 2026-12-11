#!/usr/bin/env bash
# Installs the strategic-thinking skill at user level for Claude Code and Codex,
# and adds a short trigger block to the global instruction files.
# Safe to re-run: replaces only its own skill folder and its own marked block.
set -euo pipefail
SRC="$(cd "$(dirname "$0")/.." && pwd)"
NAME="strategic-thinking"
BLOCK="$SRC/references/global-trigger.md"

install_skill() {  # $1 = skills dir
  mkdir -p "$1"
  rm -rf "$1/$NAME.tmp"; cp -R "$SRC" "$1/$NAME.tmp"
  if [ -d "$1/$NAME" ]; then  # back up OUTSIDE the skills dir so it never loads as a duplicate
    mkdir -p "$1/../skill-backups"; mv "$1/$NAME" "$1/../skill-backups/$NAME.$(date +%s)"
  fi
  mv "$1/$NAME.tmp" "$1/$NAME"
  echo "skill -> $1/$NAME"
}

add_trigger() {  # $1 = instruction file; keeps all existing content
  mkdir -p "$(dirname "$1")"; touch "$1"
  if grep -q '<!-- strategic-thinking:start -->' "$1"; then
    # remove the old block and the blank lines left before it
    awk '/<!-- strategic-thinking:start -->/{skip=1} !skip{buf[++n]=$0} /<!-- strategic-thinking:end -->/{skip=0}
         END{while(n>0 && buf[n]=="") n--; for(i=1;i<=n;i++) print buf[i]}' "$1" > "$1.tmp"
    mv "$1.tmp" "$1"
  fi
  if [ -s "$1" ]; then printf '\n' >> "$1"; fi
  cat "$BLOCK" >> "$1"
  echo "trigger -> $1"
}

install_skill "$HOME/.claude/skills"     # Claude Code personal skills
install_skill "$HOME/.codex/skills"      # Codex user skills (documented path)
install_skill "$HOME/.agents/skills"     # Agent Skills / newer Codex user path
add_trigger "$HOME/.claude/CLAUDE.md"    # Claude Code global instructions
add_trigger "$HOME/.codex/AGENTS.md"     # Codex global instructions
echo "Done. Restart Claude Code / Codex to load the skill."
