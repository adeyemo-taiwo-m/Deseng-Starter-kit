# 06 — Debugging & Code Explanation Prompt

## When to Use
Use this whenever you hit a bug, failing test, hydration mismatch, broken layout, auth error, or confusing piece of generated code. It stops the agent from guessing blindly or rewriting half the codebase to hide a symptom.

## Inputs to Fill In
- Exact error message, stack trace, or broken behavior
- Steps to reproduce (and expected vs. actual result)
- Relevant file path(s) or route (if known)

---

## Prompt

```markdown
Act as my senior design engineering partner. Help me diagnose and fix the issue below with a minimal, verified change—and explain the relevant code clearly so I understand it.

## 1. Investigate Before Editing
- Read `AGENTS.md` and inspect the relevant files, recent `git diff`, and `package.json` versions.
- Trace the actual execution path (client/server boundary, token cascade, validator, auth guard, or DB query) before proposing a fix.
- Clearly separate:
  - **Verified Facts:** What you directly observed in code, logs, or command output.
  - **Inferences / Hypotheses:** What you suspect and how to confirm it.

## 2. Explain in Plain Language
Before or alongside the fix, explain:
- What the failing code is currently doing step by step.
- The exact **root cause** (not just the surface symptom).
- Why the proposed fix solves it cleanly without introducing regressions.

## 3. Minimal Targeted Fix
- Make the smallest clean fix that resolves the root cause.
- Follow all rules in `AGENTS.md` (strict TypeScript, semantic tokens only, no suppressed lint/TS errors, no swallowed exceptions, no unrelated refactors).
- Add or update a focused regression test if a test runner is configured.

## 4. Verify & Report Honestly
- Run the exact reproduction check plus `typecheck`, `lint`, and relevant tests.
- Report:
  1. Root cause summary.
  2. Files changed and why.
  3. Exact commands run and actual results.
  4. Any remaining edge cases or follow-up risks.
  5. Do not commit or run destructive commands unless explicitly asked.

---

## Issue Report
- **Symptom / Error:** [Paste exact error, screenshot observation, or failing test output.]
- **Reproduction steps:** [How to trigger it.]
- **Expected behavior:** [What should happen instead.]
- **Suspected area (optional):** [Route, component, or API file.]
```

---

## What Good Output Looks Like
- Explicitly distinguishes verified facts from hypotheses.
- Explains the code clearly so your own engineering judgment grows with every bug fixed.
- Fixes the root cause with a small diff and proves it with a real verification run.
