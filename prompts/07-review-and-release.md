# 07 — Review & Release Gate Prompt

## When to Use
Run this before merging a milestone, cutting a release, or deploying to production. It runs an adversarial engineering, design-system, accessibility, and security audit across your diff and live app.

## Inputs to Fill In
- Release scope (milestone, branch, or feature list)
- Target environment (staging / production)
- Any known constraints or areas needing extra scrutiny (e.g., payments, auth, dark mode)

---

## Prompt

```markdown
Act as my strict senior design engineering reviewer conducting a pre-release audit. Do NOT sugarcoat results and do NOT claim any check passed unless you ran it and observed it pass.

## 1. Inspect Diff & Project Health
- Read `AGENTS.md`, `docs/PLAN.md`, `docs/DESIGN.md`, and (if present) `docs/ARCHITECTURE.md`, `docs/DATABASE.md`, and `docs/TESTING.md`.
- Run `git status` and inspect the full diff for the release scope.
- Check for leftover debug code, unused files, accidental secrets, or hand-edited generated files.

## 2. Run Engineering Verification
Execute the project's real scripts and record exact output:
- `typecheck`
- `lint`
- Unit & integration tests (`test`)
- E2E / `@axe-core/playwright` tests (if configured)
- Production `build`

## 3. Audit Across 5 Dimensions
1. **Design System & Visual Consistency:** Any raw hex/rgb or default Tailwind palette classes? Light AND dark themes checked? Loading, empty, error, success, and disabled states present?
2. **Accessibility (WCAG 2.2 AA):** Any clickable `<div>`/`<span>`? Missing `aria-label` on icon buttons, missing `DialogTitle`, missing `aria-describedby` on field errors, or broken keyboard/focus-ring behavior? Contrast risks in dark mode?
3. **Security & Data Integrity *(Tier 3–4)*:** Does every protected route/action verify identity (`requireAuth()`) and enforce resource ownership/role server-side? Are all untrusted inputs validated with Zod? Are secrets server-only? Are payment/webhook/AI routes idempotent and rate-limited?
4. **Production Readiness:** Zero mock data left in production code paths? All new env keys documented in `.env.example` and validated in `src/lib/env.ts`? Migrations generated cleanly without editing old migrations?
5. **Documentation Sync:** Do `docs/COMPONENTS.md`, `docs/TOKENS.md`, `docs/ARCHITECTURE.md`, `docs/DATABASE.md`, and `docs/PLAN.md` match the actual shipped code?

## 4. Output: Honest Release Report
Provide:
1. **Release Verdict:** `READY` | `BLOCKED (Critical Issues)` | `READY WITH MANUAL CHECKS PENDING`
2. **Commands Executed & Exact Results** (table of command, pass/fail, notes)
3. **Blockers (Must Fix Before Release)** — exact file + line + concrete fix
4. **Non-Blocking Improvements**
5. **Items Requiring Manual Human Verification** (e.g., live Figma visual diff, keyboard-only browser pass, production smoke test)
6. Do NOT commit, tag, or deploy unless explicitly instructed.

---

## Release Context
- **Scope / Milestone:** [e.g., Milestone 4 — First persisted vertical slice]
- **Target environment:** [Preview / Production]
- **High-risk areas to scrutinize:** [e.g., Credit deduction, Paystack webhook, dark mode contrast]
```

---

## What Good Output Looks Like
- Catches real issues (leaked raw hex values, missing auth checks, stale docs, unverified states) instead of rubber-stamping.
- Reports exact command output and clearly flags what still needs manual browser/human verification.
