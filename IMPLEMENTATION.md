# Implementation Plan: `deseng-starter` (AI-Native Design Engineer Starter Kit)

> **Purpose:** Build a lean, reusable GitHub repository (`deseng-starter`) that encodes your AI-Native Design Engineering workflow—prompts, document templates, machine-readable design token foundations, and verification checklists—so every new project starts with strong context engineering instead of chat-level prompt hacking.

---

## 1. Core Philosophy & Non-Negotiables

Before creating any file in this repo, every artifact must follow these rules:

1. **Reusable process, project-specific decisions.** This starter kit stores *workflows, templates, naming conventions, and checklists*. Product requirements, brand colors, database schemas, auth/RLS rules, and payment logic are generated fresh per project—never blindly inherited.
2. **Single source of truth (zero duplication).** Never restate the same rule in two files. `AGENTS.md` routes to `DESIGN.md`, `ARCHITECTURE.md`, and `DATABASE.md`; it does not copy their contents.
3. **Progressive disclosure.** Keep the `AGENTS.md` template under **~150 lines** so LLMs don't suffer from "lost in the middle." Deeper specs live in `docs/` and are loaded only when relevant.
4. **Tiered adoption.** Not every project needs all docs. A landing page shouldn't carry a database spec; a multi-tenant SaaS must.
5. **Docs ≠ implementation.** Templates and checklists must emphasize that real, typed code, runtime checks, keyboard/visual QA, and honest reporting are the Definition of Done—never unverified AI claims.
6. **Honest automation boundaries.** Clearly separate manual workflows from automated pipelines (e.g., manual Figma variable mapping vs. DTCG JSON → build script → generated CSS).
7. **Default stack anchor (adaptable per project).** Templates default to Next.js (App Router), React, TypeScript (`strict`), Tailwind CSS v4 (`@theme inline`), one headless primitive library (Radix UI, Base UI, or React Aria), Zod, Postgres + Drizzle, Vitest + Playwright + `@axe-core/playwright`—with explicit notes to verify installed versions before writing code.

---

## 2. Target Repository Structure

```text
deseng-starter/
├── README.md                              # Complete usage guide, tier selector, daily workflow
├── IMPLEMENTATION.md                      # This build plan (keep or archive after v0.1.0)
├── LICENSE                                # MIT License
├── .gitignore                             # OS, editor, Node/temp ignores
│
├── prompts/                               # 7 core reusable agent prompts
│   ├── 01-project-discovery.md            # Idea, users, journeys, MVP, non-goals, unknowns
│   ├── 02-docs-generator.md               # Generate tier-matched project docs
│   ├── 03-design-system-builder.md        # Principles, 3-tier tokens, themes, Tailwind, Figma map
│   ├── 04-component-playground-builder.md # 8–12 accessible primitives, COMPONENTS.md, /playground
│   ├── 05-feature-builder.md              # Vertical-slice feature builder (primary daily prompt)
│   ├── 06-debug-and-explain.md            # Root-cause diagnosis, fact vs. inference, minimal fix
│   └── 07-review-and-release.md           # Diff, checks, security, a11y, visual QA, honest report
│
├── templates/                             # Copy-ready templates adapted per project
│   ├── AGENTS.md                          # Master agent manual + context router (<150 lines)
│   ├── CLAUDE.md                          # One-liner pointer ("Read AGENTS.md first.")
│   ├── .env.example                       # Key-only env template (never secrets)
│   └── docs/
│       ├── PRODUCT.md                     # Problem, users, journeys, edge cases, MVP, Non-Goals
│       ├── PLAN.md                        # Milestones 0–6, vertical slices, task queue, ADR log
│       ├── DESIGN.md                      # Principles, type, spacing, elevation, states, motion, a11y
│       ├── TOKENS.md                      # Compact semantic token lookup table
│       ├── COMPONENTS.md                  # Dense component contract cards (APIs, tokens, a11y)
│       ├── ARCHITECTURE.md                # Layers, RSC boundaries, ApiResult, authz, env, errors
│       ├── DATABASE.md                    # Business/access questions, entities, indexes, RLS, migrations
│       ├── TESTING.md                     # Unit, integration, E2E + axe a11y layers
│       └── DECISIONS.md                   # Architecture Decision Record (ADR) log
│
├── design-system/                         # Machine-readable foundations & Figma-to-code specs
│   ├── tokens.starter.css                 # 3-tier CSS vars (:root + dark), Tailwind v4 @theme inline, focus ring, motion
│   ├── tokens.dtcg.example.json           # W3C DTCG JSON reference example
│   ├── build-tokens.example.mjs           # Optional Node script: DTCG JSON → generated tokens.css
│   ├── figma-to-code-workflow.md          # Figma Variables, Auto Layout, sync options, visual diff loop
│   └── core-components-spec.md            # Reference spec for the 10–12 core primitives + /playground
│
├── checklists/                            # Concrete QA & safety gates
│   ├── feature-acceptance.md              # Vertical-slice DoD, UI states, doc sync
│   ├── accessibility-qa.md                # Keyboard audit, focus rings, WCAG 2.2 AA contrast, reduced motion
│   ├── visual-qa.md                       # Figma-to-code viewport comparison & precision feedback rubric
│   ├── security-and-git.md                # Authn vs. authz, Zod, RLS, secrets, webhooks, Git hygiene
│   └── release-readiness.md               # Pre-deploy & post-deploy verification checklist
│
└── scripts/                               # Optional ergonomics (zero external dependencies)
    └── copy-to-project.ps1                # Copies tier-matched files from deseng-starter into a new repo
```

---

## 3. Project Complexity Tiers (What Gets Copied Per Project)

The starter kit must explicitly guide which templates to copy so small projects stay fast and complex products stay safe:

| Tier | Project Type | Files to Copy |
| :--- | :--- | :--- |
| **Tier 1** | Landing page / portfolio | `AGENTS.md`, `DESIGN.md`, `PLAN.md` + `tokens.starter.css` |
| **Tier 2** | Small interactive tool / design system | Tier 1 + `PRODUCT.md`, `TOKENS.md`, `COMPONENTS.md` |
| **Tier 3** | Full-stack SaaS (accounts & persistent DB) | Tier 2 + `ARCHITECTURE.md`, `DATABASE.md`, `TESTING.md`, `.env.example` |
| **Tier 4** | Payments, AI APIs, or multi-tenant SaaS | Tier 3 + `DECISIONS.md` + integration/webhook/idempotency & RLS sections enabled |

---

## 4. Detailed File Specifications

### 4.1 `prompts/` — The 7 Reusable Workflows

Every prompt file follows a uniform structure: **When to use**, **Inputs to fill in**, **Prompt body** (copy-pasteable fenced block), and **What good output looks like**.

1. **`prompts/01-project-discovery.md`**
   - Instructs agent to inspect repo & Git status first, preserve existing work, list what exists vs. what is missing, and identify conflicts or duplicate sources of truth.
   - Extracts: problem statement, target users, core journeys & edge cases, MVP scope, **explicit Non-Goals**, constraints, and unresolved decisions.
   - Guardrail: *Ask focused questions before inventing requirements; do not write product code yet.*

2. **`prompts/02-docs-generator.md`**
   - Takes discovery answers + selected complexity tier (Tier 1–4).
   - Generates only the tier-appropriate files from `templates/`.
   - Separates **Confirmed Decisions** from **Proposed Defaults** and self-reviews for ambiguity, contradictions, duplicate sources of truth, and unverifiable rules.

3. **`prompts/03-design-system-builder.md`**
   - Acts as a senior design engineer to establish `DESIGN.md`, `TOKENS.md`, and machine-readable tokens (`tokens.css` / Tailwind v4 `@theme inline`).
   - Enforces 3-tier tokens (Primitive → Semantic → optional Component), light + dark themes, typography (`tabular-nums`, tight display tracking), 4px spacing scale, surface hierarchy (Level 0 canvas, Level 1 surface, Level 2 elevated), border vs. shadow philosophy, mandatory states (loading/empty/error/success/disabled), motion tokens + per-component reduced-motion handling, and Figma-to-code mapping (explicitly stating manual vs. automated).

4. **`prompts/04-component-playground-builder.md`**
   - Builds the 8–12 core UI primitives wrapping one chosen headless library (Radix UI / Base UI / React Aria) in `src/components/ui/`.
   - Enforces typed props, native attributes, ref forwarding, keyboard interaction, `:focus-visible` ring, and WCAG 2.2 AA contrast in both themes.
   - Updates `docs/COMPONENTS.md` to match the *real* exported APIs (no hallucinated props).
   - Builds `/playground` (variant matrix, interactive states, light/dark toggle, token inspector, responsive & reduced-motion demos, keyboard Tab focus hint).

5. **`prompts/05-feature-builder.md`** *(Centerpiece daily prompt)*
   - 6-step workflow:
     1. **Establish context:** read `AGENTS.md`, `docs/PLAN.md`, and routed docs; check Git status and installed package versions; reuse existing `ui/`, tokens, validators, and services.
     2. **Understand feature:** user outcome, acceptance criteria, edge cases, affected routes/components/services/models, mandatory UI states, a11y/responsive/security requirements.
     3. **Plan before implementation:** files to create/modify, reused components/tokens, client/server boundaries, verification steps, risks.
     4. **Implement:** small vertical slice (DB → validator → service/API → UI → tests), strict TS (no unjustified `any`), semantic tokens only, server-side Zod + authorization, explicit error handling, update docs in the same task if contracts change.
     5. **Verify:** run real typecheck/lint/test/build commands, inspect running UI, check keyboard/focus/contrast/both themes, test success and failure paths. *Never claim an unrun check passed.*
     6. **Explain & report:** changes, decisions, exact commands & results, remaining risks/unverified items, update `PLAN.md` only for criteria genuinely met, suggest next step. No commit/push/destructive ops unless asked.
   - Includes structured input slots: `Feature request`, `Acceptance criteria`, `Additional constraints`.

6. **`prompts/06-debug-and-explain.md`**
   - Reproduces/locates root cause, explains relevant code in plain language, clearly separates **Verified Facts** from **Inferences**, applies a minimal targeted fix without unrelated refactors, adds/runs a regression test, and reports exact verification results.

7. **`prompts/07-review-and-release.md`**
   - Reviews `git diff` against `AGENTS.md`, `DESIGN.md`, `ARCHITECTURE.md`, and `checklists/`.
   - Audits: strict TS/lint/tests/build, token compliance (zero raw hex/arbitrary colors), server-side authn/authz & validation, keyboard/focus/contrast/reduced motion, responsive & Figma viewport alignment, zero mock data in production paths, no leaked secrets.
   - Outputs an honest Go / No-Go release report listing what ran, what passed, what failed, and what remains manually unverified.

---

### 4.2 `templates/` — Project Document Templates

1. **`templates/AGENTS.md`** *(Target: ≤ 140 lines)*
   - **Project:** 1-sentence summary.
   - **Stack (Exact Versions):** Next.js / React / TS / Tailwind / Primitive lib / Zod / DB / Testing (explicit rule: verify `package.json` versions before coding).
   - **Commands:** `dev`, `typecheck`, `lint`, `test`, `build`, `tokens:build`, `db:generate`, `db:migrate`.
   - **Context Routing Table:**
     - Any task → `docs/PLAN.md`
     - UI / styling / components → `docs/DESIGN.md`, `docs/TOKENS.md`, `docs/COMPONENTS.md`
     - API / auth / integrations → `docs/ARCHITECTURE.md`
     - Schema / queries / RLS → `docs/DATABASE.md`
     - Test strategy / releases → `docs/TESTING.md`
   - **Hard Rules (Binary Never/Always):**
     1. Never use raw hex/rgb or default Tailwind palette classes (`bg-gray-100`); use semantic tokens only.
     2. Never attach `onClick` to `<div>` or `<span>`; use native `<button>`, `<a>`, or `src/components/ui/`.
     3. Always check `docs/COMPONENTS.md` and `src/components/ui/` before creating a new component.
     4. Always validate untrusted input with Zod on the server and enforce authorization server-side (never trust client-sent `userId` or `role`).
     5. Always update matching docs in the same task when changing tokens, component APIs, routes, or DB schema.
     6. Never suppress TypeScript/lint errors to force green checks, never leak server secrets to client components, never commit secrets.
   - **Working Process:** Inspect → Plan → Implement (small vertical slice) → Verify → Report.
   - **Git Safety:** Check `git status`, preserve unrelated changes, review diff, no force-push or destructive commands, do not commit/push unless explicitly asked.
   - **Definition of Done & Honesty Rule:** Typecheck + lint + tests clean; light & dark themes checked; keyboard-only & focus-ring pass; `docs/PLAN.md` updated; final report states exact commands run, results, and anything unverified.

2. **`templates/CLAUDE.md`**
   - One-line pointer: `Read AGENTS.md before starting any task and follow its instructions and context routing.`

3. **`templates/docs/PRODUCT.md`**
   - Problem & target user (3–5 concise lines).
   - Core user journeys with explicit edge cases (empty state, error recovery, unauthorized access).
   - MVP features (strictly scoped).
   - **Explicit Non-Goals** (prevents agent over-engineering).
   - Open product questions.

4. **`templates/docs/PLAN.md`**
   - **Current Status** header (active milestone, active slice, blockers).
   - **Milestones 0–6** with concrete exit conditions:
     - `0` Project definition
     - `1` Repo & architecture baseline
     - `2` Design system foundations (tokens + core primitives + playground)
     - `3` Core UI (primary workflow with realistic data)
     - `4` Data & backend (persisted vertical slice + authz)
     - `5` Integration & quality (E2E journeys, zero mock data)
     - `6` Deployment & production verification
   - **Current Task Queue** (`In Progress [/]`, `Next [ ]`, `Blocked`, `Done [x]`) structured as vertical slices (`DB → API → UI → Test`).
   - **Risks & Open Decisions** + pointer to `docs/DECISIONS.md` (or inline ADR table for Tier 1–2).

5. **`templates/docs/DESIGN.md`**
   - Visual direction & product principles (concrete behavior, not vague adjectives).
   - 3-tier token architecture & naming patterns (`bg-*`, `text-*`, `border-*`, `action-*`, `space-*`, `radius-*`, `motion-*`).
   - Typography scale, line-heights, `-0.02em` display tracking, `font-variant-numeric: tabular-nums` for metrics/timestamps.
   - Spacing & layout grid (4px base unit, 16/24px card padding, 32px section gaps, max content width).
   - Surface elevation hierarchy: Level 0 `--bg-canvas`, Level 1 `--bg-surface`, Level 2 `--bg-elevated`.
   - Light vs. dark elevation rule: light uses 1px hairlines + soft shadows; dark uses luminance steps + subtle borders (never heavy drop shadows).
   - Mandatory UI states: data views (**loading** skeleton, **empty** actionable CTA, **error** retryable, **success**); controls (**default**, **hover**, **active**, **focus-visible**, **disabled**).
   - Responsive rules, motion contract (with explicit per-component `prefers-reduced-motion` guidance), accessibility baseline, Figma-to-code mapping status (manual vs. scripted), and visual verification loop.
   - Fallback rule: when a design decision is unspecified, make the smallest consistent assumption and document it.

6. **`templates/docs/TOKENS.md`**
   - Compact lookup table of semantic tokens (`Token`, `Tailwind Utility`, `Light Role`, `Dark Role`, `When to Use`, `Never Use For`) so agents scan it in seconds.

7. **`templates/docs/COMPONENTS.md`**
   - Rules for adding/modifying components (single headless library, wrap in `src/components/ui/`, compose features in `src/components/features/`).
   - Standardized **Component Contract Card** template:
     - Purpose & when to use vs. alternatives (e.g., `Dialog` vs. `Popover`/`DropdownMenu`)
     - Exported Props / TypeScript API
     - Variants & sizes
     - Semantic tokens consumed
     - Loading / error / disabled / mobile behavior
     - Accessibility requirements (roles, ARIA wiring, keyboard navigation, focus restoration)
     - Verification checklist
   - Pre-filled example card for `Button` and `Dialog` so the format is unambiguous.

8. **`templates/docs/ARCHITECTURE.md`**
   - Directory ownership (`src/app/` thin routes, `src/server/services/` pure business logic, `src/lib/validators/` shared Zod schemas, `src/db/` schema/migrations/seed).
   - Layer boundaries (UI vs. Server vs. Data) & RSC-by-default rules.
   - Standard `ApiResult<T>` response envelope.
   - Authentication vs. Authorization boundary (`await requireAuth()`, server-side ownership/workspace scoping on every query).
   - Zod-validated `src/lib/env.ts` boot-time check.
   - Error taxonomy (validation, authn/authz, not-found, unexpected) & abuse/rate-limiting guidance.
   - External services contract table (email, storage, AI APIs, payments/webhooks: owning module, idempotency, retry safety, failure handling, secrets, local test strategy).

9. **`templates/docs/DATABASE.md`**
   - **Business & Access Questions First** (multi-org membership, edit/delete roles, audit trail, cascade/deletion behavior).
   - Entities, primary keys (`uuid`/`cuid2`), foreign keys, cascade rules, `createdAt`/`updatedAt`.
   - Indexes & unique constraints.
   - Authorization / RLS matrix (`Table × Role × Read/Insert/Update/Delete`).
   - Schema Change Protocol: edit schema → generate versioned migration (never mutate old migrations) → update `DATABASE.md` & seed → zero interpolated raw SQL.

10. **`templates/docs/TESTING.md`** & **`templates/docs/DECISIONS.md`** & **`templates/.env.example`**
    - `TESTING.md`: test pyramid (Vitest unit/integration, Playwright E2E + `@axe-core/playwright`), authz allow/deny tests, release checks.
    - `DECISIONS.md`: dated ADR table (`ID`, `Date`, `Decision`, `Context`, `Trade-off / Consequence`).
    - `.env.example`: documented placeholder keys with strict warning never to commit real values.

---

### 4.3 `design-system/` — Machine-Readable Foundations & Figma Specs

1. **`design-system/tokens.starter.css`**
   - Ready-to-customize `:root` primitive ramp + semantic tokens (`--bg-canvas`, `--bg-surface`, `--bg-elevated`, `--text-primary`, `--text-secondary`, `--text-muted`, `--border-subtle`, `--border-default`, `--border-focus`, `--action-primary`, `--action-primary-hover`, `--action-danger`, status tokens).
   - `[data-theme="dark"]` semantic overrides verified for WCAG 2.2 AA contrast intent.
   - Motion tokens (`--motion-duration-fast: 120ms`, `standard: 200ms`, `slow: 300ms`, `--motion-ease-standard: cubic-bezier(0.2, 0, 0, 1)`) + documented reduced-motion pattern (explicit per-component preference over blanket `*` override).
   - Shared `.focus-ring:focus-visible` utility.
   - Tailwind v4 `@theme inline` bridge (with explicit comment warning that Tailwind v3 uses `tailwind.config.*` instead).

2. **`design-system/tokens.dtcg.example.json`**
   - Minimal valid W3C Design Tokens Community Group JSON (`$type`, `$value`, alias references) demonstrating primitives + semantic light/dark values + radii/spacing.

3. **`design-system/build-tokens.example.mjs`**
   - Clean, dependency-free Node ESM script that reads `tokens.dtcg.example.json`, resolves token aliases, and outputs a generated `tokens.css` file prefixed with `/* GENERATED FILE — DO NOT HAND-EDIT */`.
   - Documented clearly as **optional** (start with manual CSS mapping first; adopt automated build script once token structure stabilizes).

4. **`design-system/figma-to-code-workflow.md`**
   - Figma Variables setup (Primitives collection, Semantic collection with Light/Dark modes, optional Component collection).
   - Auto Layout as flexbox intent (`Fill container` → `w-full`/`flex-1`, `Hug contents` → `w-fit`).
   - "Zero detached styles" rule (with documented exceptions allowed).
   - Sync options comparison table: Manual mapping, DTCG JSON + script / Style Dictionary v4, Automated CI sync, Agent-assisted Figma MCP (`get_variable_defs`, `get_design_context`).
   - Figma-to-code visual verification loop.

5. **`design-system/core-components-spec.md`**
   - Compact spec for the 10–12 foundational components (`Button`, `Input & Textarea`, `Select`, `Dialog`, `Dropdown Menu`, `Popover`, `Tabs`, `Switch & Checkbox`, `Tooltip`, `Toast`, `Badge & Card`, `Skeleton & Empty State`) + `/playground` checklist (token inspector, variant matrix, theme switch, keyboard Tab hint).

---

### 4.4 `checklists/` — Concrete Verification Gates

1. **`checklists/feature-acceptance.md`** — Vertical slice completeness, all 5 UI states, token compliance, docs updated in same PR/task, `PLAN.md` ticked only when criteria pass.
2. **`checklists/accessibility-qa.md`** — Hands-off-mouse keyboard audit (Tab/Shift+Tab, Enter/Space, Arrow keys roving tabindex, Escape + focus return), `:focus-visible` ring in both themes, WCAG 2.2 AA contrast (≥4.5:1 normal text, ≥3:1 large text/borders/icons/focus rings), non-color status cues, `aria-describedby` field errors, reduced motion, text wrap/200% zoom, `jsx-a11y` + `@axe-core/playwright` + manual review.
3. **`checklists/visual-qa.md`** — Matching viewport screenshot comparison against Figma, spacing/type/alignment/hierarchy audit, dark-mode elevation check, precision feedback template (weak vs. strong critique examples).
4. **`checklists/security-and-git.md`** — Server-side `requireAuth()`, ownership/workspace scoping, allow + deny authorization tests, Zod server validation, no client-side secrets, webhook signature & idempotency checks, `git status` & full diff review.
5. **`checklists/release-readiness.md`** — Typecheck, lint, unit/integration/E2E tests, production build, zero mock data in prod paths, env vars configured, production smoke test, honest verification report.

---

## 5. Phased Build Plan (Execution Order)

Build incrementally so the starter kit is usable immediately after Phase 1 and never stalls in over-engineering:

### Phase 0: Repository Initialization
- [x] Initialize Git in `C:\Dev\deseng-starter` (`git init -b main`).
- [x] Create `.gitignore`, `LICENSE` (MIT), and initial directory layout (`prompts/`, `templates/docs/`, `design-system/`, `checklists/`, `scripts/`).
- **Exit criterion:** Clean Git repo with folder skeleton and clear conventions.

### Phase 1: Minimum Viable Starter Kit (Immediate Value)
- [x] Write `templates/AGENTS.md` (verify ≤ 150 lines) and `templates/CLAUDE.md`.
- [x] Write `templates/docs/PRODUCT.md` and `templates/docs/PLAN.md`.
- [x] Write `prompts/01-project-discovery.md`, `prompts/02-docs-generator.md`, and `prompts/05-feature-builder.md`.
- [x] Write `checklists/feature-acceptance.md`.
- **Exit criterion:** You can copy Phase 1 files into a fresh repo and immediately run Discovery → Docs → Vertical-Slice Feature Builder.

### Phase 2: Design System & Accessibility Foundations
- [ ] Write `templates/docs/DESIGN.md`, `templates/docs/TOKENS.md`, and `templates/docs/COMPONENTS.md`.
- [ ] Write `prompts/03-design-system-builder.md` and `prompts/04-component-playground-builder.md`.
- [ ] Write `design-system/tokens.starter.css`, `design-system/tokens.dtcg.example.json`, `design-system/build-tokens.example.mjs`, `design-system/figma-to-code-workflow.md`, and `design-system/core-components-spec.md`.
- [ ] Write `checklists/accessibility-qa.md` and `checklists/visual-qa.md`.
- [ ] Run `node design-system/build-tokens.example.mjs` in dry-run/test mode to confirm the example token generator runs cleanly without errors.
- **Exit criterion:** Complete design-system workflow + runnable token generator verified with Node.

### Phase 3: Full-Stack, Debugging, Security & Release
- [ ] Write `templates/docs/ARCHITECTURE.md`, `templates/docs/DATABASE.md`, `templates/docs/TESTING.md`, `templates/docs/DECISIONS.md`, and `templates/.env.example`.
- [ ] Write `prompts/06-debug-and-explain.md` and `prompts/07-review-and-release.md`.
- [ ] Write `checklists/security-and-git.md` and `checklists/release-readiness.md`.
- **Exit criterion:** Tier 3 and Tier 4 full-stack SaaS projects have complete backend, authz, DB, debugging, and release guardrails.

### Phase 4: Ergonomics, Documentation & Cross-File Audit
- [ ] Write comprehensive `README.md` covering:
  - Philosophy & when to use which tier (Tier 1–4 table)
  - Quickstart: how to initialize a new project (GitHub Template, copy commands, or optional script)
  - End-to-end project lifecycle walkthrough (Discovery → Docs → Design System → Playground → Vertical Slices → Release)
  - Portfolio Piece 1 guide (5-part showcase + honest before/after AI proof)
  - How to evolve the starter kit from real-project evidence
- [ ] Create optional `scripts/copy-to-project.ps1` (supports `-Target <path> -Tier <1|2|3|4>` so initializing a new project on Windows takes one command).
- [ ] Run a consistency & quality audit across the entire repo:
  - Verify `templates/AGENTS.md` is ≤ 150 lines.
  - Verify zero broken internal file references across `README.md`, `prompts/`, `templates/`, and `checklists/`.
  - Verify zero duplicated or contradicting rules across files.
  - Verify `build-tokens.example.mjs` and `copy-to-project.ps1` execute cleanly on sample temp targets (then clean up temp output).
- **Exit criterion:** Every file is cohesive, accurate, linked properly, and verified.

### Phase 5: Commit & Push to GitHub
- [ ] Stage and review `git status` and `git diff`.
- [ ] Create initial commit: `feat: initialize AI-native design engineer starter kit (v0.1.0)`.
- [ ] Create GitHub repository (`deseng-starter`)—recommended as a **GitHub Template Repository** (Settings → *Template repository*) so new projects can also click **"Use this template"** or clone/copy directly.
- [ ] Push `main` and tag `v0.1.0`:
  ```powershell
  git remote add origin https://github.com/<your-username>/deseng-starter.git
  git push -u origin main
  git tag -a v0.1.0 -m "Initial AI-Native Design Engineer starter kit"
  git push origin v0.1.0
  ```
- **Exit criterion:** `deseng-starter` is live on GitHub, tagged `v0.1.0`, and ready to reference on every project.

---

## 6. How You Will Use & Evolve `deseng-starter`

### Starting Every New Project
1. Create your app repo (e.g., Next.js + TS + Tailwind v4).
2. Pick your complexity tier (Tier 1–4) and copy the matching templates into the new repo (via `scripts/copy-to-project.ps1` or manual copy).
3. Run **`prompts/01-project-discovery.md`** with your product idea, target users, and constraints.
4. Run **`prompts/02-docs-generator.md`** to tailor the templates to that specific product (review business, auth, and DB decisions yourself).
5. Run **`prompts/03-design-system-builder.md`** and **`prompts/04-component-playground-builder.md`** to build tokens, 8–12 primitives, and `/playground`.
6. Build one vertical slice per session with **`prompts/05-feature-builder.md`** ("Read `AGENTS.md` and `docs/PLAN.md`. Implement the next unchecked item.").
7. Debug with **`prompts/06-debug-and-explain.md`** and gate releases with **`prompts/07-review-and-release.md`** + `checklists/`.

### Evidence-Driven Evolution Rule
Do **not** keep polishing `deseng-starter` in isolation. Test `v0.1.0` immediately on one real product (for example, a signature mini design system + real vertical slice, or your next SaaS like iFlyerAI):
- Only add a new rule or checklist item when an agent actually makes a recurring mistake in a real project.
- Keep a changelog via Git tags (`v0.1.0` → `v0.2.0`) as you refine prompts and templates from real shipping experience.
- Capture a real **before/after** comparison (prompting without starter context vs. with your repo docs + `ui/` primitives) as concrete Portfolio Piece 1 evidence.
