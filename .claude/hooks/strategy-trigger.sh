#!/usr/bin/env bash
# UserPromptSubmit hook: if the prompt looks strategic, tell Claude to load the
# strategic-thinking skill. Safety net so the skill is not missed.
prompt=$(jq -r '.prompt // ""' 2>/dev/null | tr '[:upper:]' '[:lower:]')

pattern='strateg|roadmap|priorit|decid|decision|trade-?off|business case|invest|budget|vendor|build vs|buy vs|operating model|transform|okr|kpi|board|executive|recommend|should (we|i)|what should|options|competit|market|growth|cost (cut|reduc|sav)|risk|diagnos|why is|root cause|plan for|go-to-market|pricing|portfolio|governance|cio|cto|initiative'

if printf '%s' "$prompt" | grep -Eq "$pattern"; then
  jq -n '{hookSpecificOutput:{hookEventName:"UserPromptSubmit",additionalContext:"This request involves strategic thinking. Invoke the strategic-thinking skill (.claude/skills/strategic-thinking/SKILL.md) and follow its 7-step loop and quality gates before answering."}}'
fi
exit 0
