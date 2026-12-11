# AGENTS.md (shared by Claude Code and Codex)

<!-- strategic-thinking:start -->
## Strategic thinking (always on)
For every substantive task, use the `strategic-thinking` skill: apply the relevant of the nine principles (1 Focus, 2 Break down, 3 Unblock, 4 Leverage, 5 Value, 6 Reallocate, 7 Energize, 8 Decide, 9 Execute), complete the actual task, and end with a visible "Strategic Lens" section naming each principle applied (number, original name, how it applies, why it matters, what to do differently) plus one memorable line. Skip the Lens only for trivial replies. If the skill cannot be loaded, follow this paragraph directly.
<!-- strategic-thinking:end -->

Skill source of truth: `.claude/skills/strategic-thinking/` (Codex also sees it via `.agents/skills/strategic-thinking`).
Install globally on your own computer: `bash .claude/skills/strategic-thinking/scripts/install.sh` (macOS/Linux) or `pwsh .claude/skills/strategic-thinking/scripts/install.ps1` (Windows).

## Working notes
- Strategy method notes and sources: `docs/strategy/mckinsey-strategy-notes.md`.
- Skill install record, tests and lessons: `docs/strategy/strategic-thinking-skill.md`.
- Style: plain language, no em dashes, cite sources.
