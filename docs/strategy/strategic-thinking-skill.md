# strategic-thinking skill: install record (2026-12-11)

## What it is
A global Agent Skill built on nine numbered principles: 1 Focus, 2 Break down, 3 Unblock, 4 Leverage, 5 Value, 6 Reallocate, 7 Energize, 8 Decide, 9 Execute. Every substantive answer ends with a visible "Strategic Lens".

## Files
| Path | Purpose |
|---|---|
| `.claude/skills/strategic-thinking/SKILL.md` | Canonical skill (YAML frontmatter + workflow + Lens format) |
| `references/principles.md` | Full explanations, examples, analogies, recall drill |
| `references/mckinsey-method.md` | 7-step structured method for complex strategy problems |
| `references/continuous-improvement.md` | Retro template after significant tasks |
| `references/global-trigger.md` | Trigger block added to global CLAUDE.md / AGENTS.md |
| `scripts/install.sh`, `scripts/install.ps1` | User-level installers (macOS/Linux, Windows), safe to re-run |
| `scripts/validate.py` | Structure checks |
| `.agents/skills/strategic-thinking` | Symlink so Codex finds it at repo scope |
| `dist/strategic-thinking-skill.zip` | Portable package |

## Install locations (user level)
- Claude Code: `~/.claude/skills/strategic-thinking/` (verified in official docs; personal beats project on name clash).
- Codex: `~/.codex/skills/` and `~/.agents/skills/` (docs disagree on which one is current, so both are installed).
- Triggers: marked block appended to `~/.claude/CLAUDE.md` and `~/.codex/AGENTS.md`; existing content kept.

## Validation results
- validate.py: PASS (name matches folder, description 625 chars, 9 principles present, referenced files exist, no em dashes).
- Installer re-run 3x on a test home that already had instructions: existing text kept, one block only, identical file hash each run; backups go to `skill-backups/` outside the skills folder.
- Headless Claude Code tests from an empty folder (global install only):
  - Strategic (IT team vs ERP): full answer + Lens with #1, #3, #4, #6, #8. Pass.
  - Routine (F to C): one-line answer, no Lens. Pass.
  - High-risk (cancel backup vendor tomorrow): said "No, not tomorrow", separated reversible vs irreversible steps, Lens led with #8. Pass.
  - Outputs: `docs/strategy/skill-tests/`.
- Not tested: Codex (not installed in this container); Windows installer (no Windows here).

## Limitations
- Built in a temporary cloud container, so the global install there disappears when the container is reclaimed. Run the installer on your own computer for a permanent install.
- The claude.ai web/desktop app uses its own skills upload (Settings > Capabilities), not these folders. Upload the ZIP there separately.
- Skill triggering is decided by the model; the always-on global instruction block and the repo hook are the safety nets.

## Retro
- Worked: validating paths with official docs first; testing the installer in a fake home before touching real config.
- Slow: OpenAI and agentskills.io docs were blocked by the network, so the Codex user path could not be confirmed (worked around by installing to both).
- Bugs found by testing and fixed: backup folder loading as a duplicate skill; blank lines growing on re-run; validator path bug.
- Lesson: always test installers twice (idempotency) in a disposable HOME.
