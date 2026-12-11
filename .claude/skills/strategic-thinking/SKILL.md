---
name: strategic-thinking
description: McKinsey-style structured problem solving (answer first, MECE issue trees, 80/20 focus, hypothesis-driven analysis, pyramid communication). Use this skill ALWAYS and FIRST whenever a task needs strategic thinking, including strategy, roadmap, prioritization, decision, trade-off, business case, investment, budget, vendor selection, build vs buy, operating model, transformation, IT/digital/AI strategy, KPI or OKR design, board or executive communication, recommendation memos, market or competitor analysis, problem diagnosis ("why is X falling/rising"), growth, cost reduction, risk, or "what should we do" questions. Also use it when the user asks to plan, evaluate options, or structure a messy problem. When in doubt, use it.
---

# Strategic Thinking (McKinsey problem-solving method)

Source: distilled from "Everything I Learned at McKinsey in 23 Minutes" (Eric Partaker, YouTube id wZTtiAcdSRo) plus the published McKinsey method it draws on (see References). Video-specific points that are not yet verified from the transcript are marked in `docs/strategy/mckinsey-strategy-notes.md`.

## When this runs
Any task where the output is a decision, a plan, a recommendation, or a diagnosis. Skip only for pure execution with no choice involved (e.g. "fix this typo").

## The 7-step loop (do them in order, be brief on small tasks)

1. **Define the problem as one SMART question.**
   Write: "How can [who] achieve [measurable outcome] by [when], given [constraints]?"
   Name the decision maker, the success criteria, and what is out of scope. If any is missing, ask (max 3 questions) before going deep.

2. **Start with the answer (Day-1 hypothesis).**
   State your best guess answer now, in one sentence. The job of the work is to prove or kill it, not to "boil the ocean".

3. **Break it down with a MECE issue tree.**
   Split the question (or the hypothesis) into branches that are Mutually Exclusive (no overlap) and Collectively Exhaustive (no gaps). 2 to 4 levels deep. Common splits: revenue = volume x price; profit = revenue minus cost; internal vs external; people / process / technology; now / next / later.

4. **Prioritize with 80/20.**
   Mark the ~20% of branches that likely drive ~80% of the impact. Use a quick impact x ease (or impact x certainty) check. Drop or park the rest explicitly. Repeat the 80/20 cut inside the chosen branch if it is still big.

5. **Workplan and analyze: facts over opinions.**
   For each priority branch: what analysis proves or kills it, what data source, who, by when. Prefer the simplest analysis that can change the decision. Look for the "killer fact". If data is missing, say what to collect; never invent numbers.

6. **Synthesize: always ask "So what?"**
   Turn each finding into an implication for the decision. A chart or fact without a "so what" gets cut.

7. **Communicate top-down (Pyramid Principle).**
   - Lead with the answer/recommendation in one sentence (passes the 30-second elevator test).
   - Then 3 (max 5) supporting arguments, MECE.
   - Then the evidence under each.
   - End with next steps, owners, dates.

## Mandatory quality gates (run before answering)
- **Elevator test**: can the recommendation be said in 30 seconds?
- **MECE check**: any overlap or gap in the arguments?
- **So-what check**: every point links to the decision.
- **What could go wrong**: 3 to 5 risks (bad data, adoption, cost, privacy, vendor lock-in or retirement, edge cases), each with a fix.
- **Challenge the hypothesis**: state the strongest argument against it and whether it survives. Disagree with the user when evidence says so.
- **Measurability**: name the KPI, baseline, target, and data owner. If the baseline is unknown, say what to collect.

## Output template
```
Answer (1 sentence):
Question we are solving (SMART):
Why (3 MECE arguments, each with evidence):
1.
2.
3.
What we are NOT doing (80/20 parked items):
What could go wrong -> fix:
Next steps (owner, date, KPI):
CIO lens: outcome metric / how a top CIO would act / gap and fix
```

## Anti-patterns to avoid
- Analysis before a hypothesis (boiling the ocean).
- Bottom-up storytelling (evidence first, answer last).
- Lists that overlap or miss a big bucket (not MECE).
- Spending equal effort on every branch (ignoring 80/20).
- Recommendations with no owner, date, or metric.

## References
- Conn, C. & McLean, R. (2019). *Bulletproof Problem Solving* (7-step method). Wiley.
- Minto, B. (1985). *The Pyramid Principle*. https://en.wikipedia.org/wiki/Barbara_Minto
- Rasiel, E. (1999). *The McKinsey Way*. McGraw-Hill.
- Video: https://www.youtube.com/watch?v=wZTtiAcdSRo
