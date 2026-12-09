# PLAN.md — Roadmap, Vertical Slices & Current Status

> **Rule:** Keep milestones stable and update task status honestly. Do not rewrite the whole plan in a feature session. Mark `[x]` only when acceptance criteria and verification checks genuinely pass.

## Current Status
- **Active Milestone:** Milestone 0 — Project Definition
- **Current Slice:** None yet
- **Blockers:** None
- **Last Updated:** YYYY-MM-DD

---

## Milestones & Exit Conditions

| # | Milestone | Exit Condition | Status |
| :---: | :--- | :--- | :---: |
| **0** | Project definition | Someone new can read `PRODUCT.md` and explain what v1 does and excludes | `[ ]` |
| **1** | Repo & architecture baseline | Clean baseline passes `typecheck`, `lint`, and `build` | `[ ]` |
| **2** | Design system foundations | Tokens, core `ui/` primitives, and `/playground` exist and are used by real code | `[ ]` |
| **3** | Core UI | Primary workflow is navigable with realistic test data and all UI states | `[ ]` |
| **4** | Data & backend *(Tier 3–4)* | Primary workflow persists to real DB with server-side Zod + authz checks | `[ ]` |
| **5** | Integration & quality | End-to-end journeys pass with zero mock data in production paths + a11y QA | `[ ]` |
| **6** | Deployment & verification | Live production environment smoke-tested and verified | `[ ]` |

---

## Current Task Queue (Vertical Slices)

> Each slice should be small enough to complete in one focused session and touch `DB → Validator → Service/API → UI → Test` end-to-end where applicable.
> Legend: `[x]` Done · `[/]` In Progress · `[ ]` Pending · `[!]` Blocked

### Milestone 0 & 1: Setup & Baseline
- [ ] **1.1** Confirm `PRODUCT.md` scope, Non-Goals, and complexity tier (Tier 1–4)
- [ ] **1.2** Verify repo baseline (`typecheck`, `lint`, `build` green) and update exact versions in `AGENTS.md`

### Milestone 2: Design System Foundations
- [ ] **2.1** Define semantic tokens in `src/styles/tokens.css`, Tailwind theme mapping, `DESIGN.md`, and `TOKENS.md`
- [ ] **2.2** Build core primitives (`Button`, `Input`, `Badge`, `Card`, `Dialog`) in `src/components/ui/` and document real APIs in `COMPONENTS.md`
- [ ] **2.3** Expand remaining primitives + build live `/playground` (light/dark, states, token inspector, keyboard Tab check)

### Milestone 3 & 4: First End-to-End Vertical Slices
- [ ] **3.1** Build primary screen from existing `ui/` components and semantic tokens (loading, empty, error, success states)
- [ ] **4.1** *(Tier 3–4)* Lock `DATABASE.md` and `ARCHITECTURE.md`, generate initial migration, wire `requireAuth()`
- [ ] **4.2** *(Tier 3–4)* Implement first persisted vertical slice + unit/integration allow & deny tests

### Milestone 5 & 6: Verification & Release
- [ ] **5.1** Run keyboard-only, contrast, reduced-motion, and visual Figma comparison QA; fix mismatches
- [ ] **5.2** Replace remaining mock data, run E2E + `@axe-core/playwright` suite
- [ ] **6.1** Deploy to production, verify env vars and live user journeys, record release notes

---

## Risks & Open Decisions
- **Risk:** [Describe technical, UX, or security risk + mitigation]
- **Open Decision:** [Question that must be resolved before Milestone X]

---

## Quick Decision Log (ADR Summary)
> For Tier 3–4 projects, record detailed ADRs in `docs/DECISIONS.md` and summarize key entries here.

| Date | Decision | Rationale |
| :--- | :--- | :--- |
| YYYY-MM-DD | [e.g., Chose Radix UI over custom primitives] | [WAI-ARIA keyboard/focus compliance without imposing visual styling] |
