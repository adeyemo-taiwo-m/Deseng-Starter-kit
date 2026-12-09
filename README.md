# `deseng-starter` — AI-Native Design Engineer Starter Kit

> **Stop prompting harder in chat; engineer the repository so AI coding agents build correctly by default.**
>
> **New here or starting a project?** Read the full step-by-step playbook in [**USAGE.md**](./USAGE.md).

`deseng-starter` is a reusable **context-engineering starter kit** containing workflow prompts, concise documentation templates, machine-readable design token foundations, and verification checklists. Copy the tier-matched files into any new web project, customize them through discovery, and build vertical slices reliably from Figma to production.

---

## Core Distinction: Reusable Process vs. Project-Specific Decisions

- **Reusable (lives in this repo):** Prompts, template structures, 3-tier token naming conventions, Figma-to-code guidelines, and verification checklists.
- **Project-specific (generated fresh per project):** Product requirements, brand palette, component APIs, database schema, authentication/RLS policies, and payment/AI business rules.

Never copy one product's database rules, credit model, or brand colors blindly into another project. Reuse the **system** that produces and verifies those decisions.

---

## Repository Map

| Folder / File | Purpose |
| :--- | :--- |
| [`USAGE.md`](./USAGE.md) | Complete step-by-step playbook for starting a new project, onboarding an existing repo, daily prompts, and troubleshooting |
| [`prompts/`](./prompts/) | 7 reusable workflow prompts (Discovery → Docs → Design System → Components/Playground → Feature Builder → Debug → Release Review) |
| [`templates/`](./templates/) | Copy-ready `AGENTS.md` (≤ 150 lines), `CLAUDE.md`, `.env.example`, and `docs/*.md` templates |
| [`design-system/`](./design-system/) | 3-tier CSS token starter (`tokens.starter.css`), W3C DTCG JSON example, optional Node token builder, Figma-to-code workflow, and 10–12 core primitive specs |
| [`checklists/`](./checklists/) | Concrete gates for Feature Acceptance, WCAG 2.2 AA Accessibility QA, Figma Visual QA, Security & Git Safety, and Release Readiness |
| [`scripts/copy-to-project.ps1`](./scripts/copy-to-project.ps1) | Zero-dependency Windows PowerShell script to copy tier-matched files into any new project repo |
| [`IMPLEMENTATION.md`](./IMPLEMENTATION.md) | Milestone-by-milestone blueprint and build log for this starter kit |

---

## Choose Your Complexity Tier

Do not force every document onto every project. Copy only what matches the product's real scope:

| Tier | Project Type | Files Copied |
| :---: | :--- | :--- |
| **1** | Landing page / portfolio | `AGENTS.md`, `docs/DESIGN.md`, `docs/PLAN.md`, `src/styles/tokens.css` |
| **2** | Interactive tool / design system | Tier 1 + `docs/PRODUCT.md`, `docs/TOKENS.md`, `docs/COMPONENTS.md` |
| **3** | Full-stack SaaS (accounts + DB) | Tier 2 + `docs/ARCHITECTURE.md`, `docs/DATABASE.md`, `docs/TESTING.md`, `.env.example` |
| **4** | Payments, AI APIs, or multi-tenant SaaS | Tier 3 + `docs/DECISIONS.md` (with integration, webhook, idempotency, and RLS rules) |

---

## Quickstart: Initializing a New Project

### Option A: One-Command Copy (Windows PowerShell)
Create your new app repository (e.g., Next.js + TypeScript strict + Tailwind CSS), then run from `deseng-starter`:

```powershell
# Example: Full-stack SaaS (Tier 3)
.\scripts\copy-to-project.ps1 -Target "C:\Dev\my-new-app" -Tier 3

# Example: Multi-tenant SaaS with payments/AI + CLAUDE.md + optional DTCG token script
.\scripts\copy-to-project.ps1 -Target "C:\Dev\my-saas" -Tier 4 -IncludeClaude -IncludeTokenScript
```

By default, the script **never overwrites** existing files in your target repo (pass `-Force` only if you intentionally want to replace them).

### Option B: Manual Copy or GitHub Template
1. Copy `templates/AGENTS.md` (and optionally `templates/CLAUDE.md`) to your new project's root.
2. Copy the tier-matched files from `templates/docs/` into your project's `docs/` folder.
3. Copy `design-system/tokens.starter.css` into `src/styles/tokens.css`.
4. *(Optional)* Enable **Template repository** in your GitHub settings to start from this kit with one click.

---

## End-to-End Project Lifecycle (The 7 Prompts)

Follow this sequence for every product—from an interactive portfolio piece to a full-stack SaaS (e.g., an AI design tool with credits, auth, exports, and webhooks):

| Step | Prompt to Use | Goal |
| :---: | :--- | :--- |
| **1** | [`prompts/01-project-discovery.md`](./prompts/01-project-discovery.md) | Inspect repo, define problem/users/journeys/MVP/**Non-Goals**, pick Tier 1–4, surface unknowns before coding |
| **2** | [`prompts/02-docs-generator.md`](./prompts/02-docs-generator.md) | Tailor `AGENTS.md` and tier-matched `docs/*.md` to the product; review business, auth, and DB rules yourself |
| **3** | [`prompts/03-design-system-builder.md`](./prompts/03-design-system-builder.md) | Build 3-tier tokens (`src/styles/tokens.css`), Tailwind `@theme inline` bridge, `DESIGN.md`, `TOKENS.md`, and Figma mapping |
| **4** | [`prompts/04-component-playground-builder.md`](./prompts/04-component-playground-builder.md) | Wrap 8–12 accessible primitives (Radix UI / Base UI / React Aria) in `src/components/ui/`, sync `COMPONENTS.md`, build `/playground` |
| **5** | [`prompts/05-feature-builder.md`](./prompts/05-feature-builder.md) | **Daily workhorse:** build one vertical slice per session (`DB → Validator → Service/API → UI → Test`) with all UI states |
| **6** | [`prompts/06-debug-and-explain.md`](./prompts/06-debug-and-explain.md) | Diagnose root causes cleanly, separate facts from inferences, apply minimal verified fixes |
| **7** | [`prompts/07-review-and-release.md`](./prompts/07-review-and-release.md) | Run full diff, engineering, a11y, visual, and security audit before shipping |

### Daily Session Habit
Open a **fresh agent session** for each vertical slice:
> *"Read `AGENTS.md` and `docs/PLAN.md`. Use `prompts/05-feature-builder.md` to implement the next unchecked item in Milestone 4."*

Keep sessions focused on one slice, verify checks honestly, update `docs/PLAN.md` only when acceptance criteria genuinely pass, and commit after every clean slice.

---

## Verification Checklists

Docs alone do not make an AI agent reliable—verification is your edge as a design engineer:
- [`checklists/feature-acceptance.md`](./checklists/feature-acceptance.md) — Vertical-slice DoD, 5 mandatory UI states, doc sync
- [`checklists/accessibility-qa.md`](./checklists/accessibility-qa.md) — Hands-off-mouse keyboard audit, `:focus-visible`, WCAG 2.2 AA contrast in light & dark modes, reduced motion
- [`checklists/visual-qa.md`](./checklists/visual-qa.md) — Matching viewport Figma comparison and precision feedback rubric
- [`checklists/security-and-git.md`](./checklists/security-and-git.md) — Server-side authn/authz, Zod, RLS, secrets, webhook idempotency, Git diff review
- [`checklists/release-readiness.md`](./checklists/release-readiness.md) — Engineering checks, zero mock data in production paths, live smoke test

---

## Turning Your First Project Into Portfolio Evidence

When building your signature design-engineering portfolio piece with this kit, present five concrete artifacts:
1. **Design foundations:** Figma Variables, 3-tier CSS/Tailwind tokens, typography (`tabular-nums`), light/dark themes.
2. **Live component system & `/playground`:** 8–12 accessible primitives with interactive states, token inspector, and keyboard Tab hint.
3. **A real product screen** composed strictly from `src/components/ui/` and semantic tokens.
4. **AI context workflow (Before / After proof):** Give an agent the same complex screen prompt *without* repo context vs. *with* `AGENTS.md` + `DESIGN.md` + `COMPONENTS.md` + `ui/` primitives. Show zero raw hex, automatic dark mode, and keyboard accessibility on the first pass.
5. **Verification & iteration:** Document a real visual or accessibility mismatch caught in QA, the precise fix, and the verification evidence. Always state honestly what is manual vs. automated.

---

## Evolving `deseng-starter`

Treat this repo as a living engineering tool improved through **evidence**, not theory:
- Ship real features with `v0.1.0` first.
- Add a new rule or checklist item **only** when an agent makes a recurring mistake in real work.
- Tag releases (`v0.1.0`, `v0.2.0`, …) as your workflow sharpens.
