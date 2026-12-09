# 02 — Project Documentation Generator Prompt

## When to Use
Run this right after `01-project-discovery.md` once you have answered the discovery questions and chosen your complexity tier (Tier 1–4). This generates tailored, conflict-free project documentation from the starter templates.

## Inputs to Fill In
- Chosen complexity tier (Tier 1, 2, 3, or 4)
- Confirmed discovery decisions (scope, Non-Goals, stack, data/auth rules)
- Paths to starter templates (if copied into the repo or referenced from `deseng-starter`)

---

## Prompt

```markdown
Act as my senior AI-native design engineering partner. Generate the project-specific foundation documents for this repository based on our confirmed discovery decisions.

## 1. Scope & Rules
- Only generate documents required for the selected **Complexity Tier** below. Do not create unnecessary files.
- Inspect `package.json` and the existing repo first so stack names, exact versions, and scripts match reality.
- Enforce **single source of truth**:
  - `AGENTS.md` stays concise (under ~150 lines) and routes to `docs/*.md` instead of repeating their rules.
  - No two documents may define conflicting rules for the same concern.
- Clearly mark any **Proposed Defaults** vs. **Confirmed Decisions**, and list unresolved decisions in `docs/PLAN.md`.
- Do NOT write product features or modify unrelated files in this step.

## 2. Tier Selection
- **Selected Tier:** [Tier 1 | Tier 2 | Tier 3 | Tier 4]
- **Files to generate/update:**
  - Tier 1: `AGENTS.md`, `CLAUDE.md` (optional), `docs/DESIGN.md`, `docs/PLAN.md`
  - Tier 2: Tier 1 + `docs/PRODUCT.md`, `docs/TOKENS.md`, `docs/COMPONENTS.md`
  - Tier 3: Tier 2 + `docs/ARCHITECTURE.md`, `docs/DATABASE.md`, `docs/TESTING.md`, `.env.example`
  - Tier 4: Tier 3 + `docs/DECISIONS.md` (plus explicit integration, webhook, idempotency, and RLS rules in `ARCHITECTURE.md` and `DATABASE.md`)

## 3. Self-Review Before Finishing
After writing the files, review all generated docs and fix:
- Any vague visual adjectives ("clean, modern, premium") without concrete measurable rules.
- Any duplicated truth across `AGENTS.md` and `docs/*.md`.
- Any unverified stack versions or non-existent npm/pnpm scripts.
- Any missing Non-Goals in `PRODUCT.md` or missing exit criteria in `PLAN.md`.

## 4. Report Back
List:
1. Files created/updated and why.
2. `AGENTS.md` line count confirmation (must be ≤ 150 lines).
3. Confirmed decisions vs. proposed defaults that still need my review.
4. Recommended next milestone task in `docs/PLAN.md`.

---

## Confirmed Discovery Decisions
- **Product & users:** [Paste confirmed summary]
- **MVP features:** [List]
- **Explicit Non-Goals:** [List]
- **Design direction / Figma status:** [Notes]
- **Auth, data & external integrations (Tier 3–4):** [Notes]
```

---

## What Good Output Looks Like
- Every generated document is tailored to your specific product (no leftover generic boilerplate placeholders).
- `AGENTS.md` is short, scannable, and matches actual scripts/versions in `package.json`.
- `docs/PLAN.md` breaks work into concrete vertical slices with measurable exit criteria.
- Open business and security decisions are surfaced explicitly for your sign-off rather than silently assumed.
