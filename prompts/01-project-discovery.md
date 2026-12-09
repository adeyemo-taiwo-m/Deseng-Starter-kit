# 01 — Project Discovery Prompt

## When to Use
Run this at the very start of a new project (or when onboarding onto an existing repo) **before** generating docs or writing product code. Its job is to surface real requirements, constraints, Non-Goals, and unknowns without letting the agent invent assumptions.

## Inputs to Fill In
- Your product idea in plain language
- Target users and core problem
- Known constraints (stack, timeline, budget, Figma file, integrations, payments/AI)

---

## Prompt

```markdown
Act as my senior AI-native design engineering partner. We are starting project discovery. Do NOT write application code or scaffold features yet.

## 1. Assess Current Context First
Before asking questions or proposing anything:
- Inspect the current workspace files, `package.json` (if present), existing docs, and `git status`.
- Preserve any existing user work.
- Summarize:
  1. What already exists in the repo.
  2. What foundational context is missing.
  3. Any conflicts, version mismatches, or duplicate sources of truth.

## 2. Analyze My Product Idea
Use the product input below and identify:
- Core problem and target user.
- The 1–3 essential user journeys and their critical edge cases (empty, error, unauthorized).
- Recommended MVP scope.
- Recommended **explicit Non-Goals** for v1 so we avoid over-engineering.
- Recommended project complexity tier:
  - Tier 1: Landing page / portfolio (`AGENTS.md`, `DESIGN.md`, `PLAN.md`)
  - Tier 2: Interactive tool / design system (+ `PRODUCT.md`, `TOKENS.md`, `COMPONENTS.md`)
  - Tier 3: SaaS with accounts & persistent DB (+ `ARCHITECTURE.md`, `DATABASE.md`, `TESTING.md`)
  - Tier 4: Payments, AI APIs, or multi-tenant SaaS (+ `DECISIONS.md`, integration/webhook/RLS contracts)
- Key business, design, security, and data-ownership questions that must be decided by me before we build.

## 3. Output Format
Respond concisely with:
1. **Current Repo Assessment** (facts only)
2. **Proposed Scope & Complexity Tier** (clearly separating *Confirmed Facts* from *Proposed Defaults*)
3. **Recommended Non-Goals (v1)**
4. **Focused Questions for Me** (at most 5–8 high-leverage questions; do not invent answers to consequential business or security decisions)

---

## My Product Input
- **Product name & idea:** [Describe your idea here.]
- **Target users:** [Who is this for?]
- **Core workflow:** [What is the #1 thing a user must accomplish?]
- **Known constraints:** [Stack, deadline, design references, payments/credits/AI integrations, etc.]
```

---

## What Good Output Looks Like
- Accurately reflects the real repo state (does not hallucinate files or dependencies).
- Clearly separates what you confirmed from what the agent is proposing.
- Proposes concrete Non-Goals that keep v1 shippable.
- Asks sharp product, auth/ownership, and design-direction questions instead of jumping straight into generating code.
