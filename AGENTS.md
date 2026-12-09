# AGENTS.md (shared rules for Claude Code and Codex)

## Vibecode rule: Simplicity Pass (applies to every project in this repo)

Use the strongest model for this pass (Claude Code: Opus 5.5, set in `.claude/settings.json`).

After any feature works and tests pass, run a **Simplicity Pass** before committing:

1. **Question every big-picture abstraction.** For each class, layer, factory, wrapper, config option, or generic helper, ask: "Does this have 2+ real callers today?" If not, inline it.
2. **Cut branches and LOC by 2 to 4x.** Measure before and after (`git diff --stat`, count of `if`/`switch`/`?:`). Report both numbers in the commit message.
3. **Never cut correctness to hit the number.** Input validation at system edges, error handling for real failures, security checks, and tests are NOT counted against the target. The goal is less accidental complexity, not code golf.
4. **Strict types, no escape hatches.** No `any`, no `as` casts, no non-null `!`, no `# type: ignore` without a one-line reason.
5. **Model state as discriminated unions**, not bags of optional fields or boolean flags.
   ```ts
   type Load =
     | { kind: "idle" }
     | { kind: "loading" }
     | { kind: "ok"; data: Row[] }
     | { kind: "err"; error: string };
   ```
   Handle them with an exhaustive `switch` and no `default` (so a new variant is a compile error).
6. **Parse, don't validate.** Turn untrusted input into a typed value once, at the boundary (Zod / Pydantic). Inside the core, trust the types.
7. **Prefer deleting to adding.** Fewer files, fewer dependencies, flat data, pure functions.

## Lint baseline (AI-generated code gets the strict profile)

### TypeScript
- `tsconfig`: `"strict": true`, `"noUncheckedIndexedAccess": true`, `"exactOptionalPropertyTypes": true`, `"noImplicitReturns": true`, `"noFallthroughCasesInSwitch": true`.
- ESLint: `typescript-eslint` `strictTypeChecked` + `stylisticTypeChecked`, plus:
  - `@typescript-eslint/switch-exhaustiveness-check`: error (with `considerDefaultExhaustiveForUnions: false`, `requireDefaultForNonUnion: true`)
  - `@typescript-eslint/no-explicit-any`, `no-unsafe-*`, `no-non-null-assertion`, `consistent-type-assertions` (`assertionStyle: "never"`): error
  - `complexity` (max 8), `max-depth` (3), `max-lines-per-function` (50), `max-params` (3): error
  - `no-else-return`, `no-nested-ternary`: error
- Faster alternative: Biome or Oxlint with equivalent rules.

### Python
- `mypy --strict` (or `pyright` strict). Use `Literal` + `TypedDict`/dataclasses + `match` with `assert_never` for unions.
- `ruff` with: `E,F,B,UP,SIM,C90 (max-complexity 8),PL,RET,ANN,PGH,TRY,PERF`.

## Definition of done
- [ ] Tests pass, lint and type-check pass with zero warnings
- [ ] Simplicity Pass done; before/after LOC and branch count in the commit message
- [ ] No new abstraction with fewer than 2 callers
