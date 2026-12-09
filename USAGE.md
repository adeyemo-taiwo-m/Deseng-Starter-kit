# How to Use `deseng-starter` (Step-by-Step Playbook)

> **Bookmark this file.** Open it whenever you start a new project or onboard `deseng-starter` onto an existing repository.
> For the high-level overview and repo map, see [README.md](./README.md).

---

## Mental Model (Read Once, Remember Always)

You do **not** memorize every rule in `deseng-starter`. You use it as a repeatable 4-stage loop:

1. **Copy** only the tier-matched templates into your new project repo.
2. **Tailor** them to that specific product using `prompts/01` and `prompts/02`.
3. **Build** foundations (`03`, `04`) and then ship **one vertical slice per session** (`05`).
4. **Verify** with real commands, keyboard/visual QA, and `checklists/` before marking anything done.

---

## Scenario A: Starting a Brand-New Project

### Step 1: Create Your App Repository
Scaffold your product repo first (for example, Next.js + TypeScript strict + Tailwind CSS):

```powershell
# Example in your Dev folder
cd C:\Dev
pnpm create next-app@latest my-product --ts --tailwind --eslint --app --src-dir
cd my-product
```

### Step 2: Pick Your Complexity Tier & Copy Starter Files
Choose the **smallest** tier that fits your product:
- **Tier 1** — Landing page / portfolio (`AGENTS.md`, `DESIGN.md`, `PLAN.md`, `tokens.css`)
- **Tier 2** — Interactive tool / mini design system (+ `PRODUCT.md`, `TOKENS.md`, `COMPONENTS.md`)
- **Tier 3** — Full-stack SaaS with accounts & DB (+ `ARCHITECTURE.md`, `DATABASE.md`, `TESTING.md`, `.env.example`)
- **Tier 4** — Payments, AI APIs, or multi-tenant SaaS (+ `DECISIONS.md`)

Run the copy script from `C:\Dev\deseng-starter`:

```powershell
# Example: Tier 3 Full-Stack SaaS
C:\Dev\deseng-starter\scripts\copy-to-project.ps1 -Target "C:\Dev\my-product" -Tier 3

# Example: Tier 4 SaaS + CLAUDE.md + optional DTCG JSON token builder
C:\Dev\deseng-starter\scripts\copy-to-project.ps1 -Target "C:\Dev\my-product" -Tier 4 -IncludeClaude -IncludeTokenScript
```

*(Prefer manual copy? Copy `templates/AGENTS.md`, the matching files from `templates/docs/` into `docs/`, and `design-system/tokens.starter.css` into `src/styles/tokens.css`.)*

### Step 3: Run Project Discovery (`prompts/01-project-discovery.md`)
1. Open `C:\Dev\my-product` in your AI coding agent (Antigravity, Claude Code, Cursor, etc.).
2. Copy the prompt from [`prompts/01-project-discovery.md`](./prompts/01-project-discovery.md).
3. Fill in the **My Product Input** section at the bottom (product idea, target users, core workflow, constraints).
4. Send it. **Do not let the agent write app code yet.**
5. Answer the 5–8 focused questions the agent asks—especially **Non-Goals**, **auth/ownership**, and **business rules** (credits, payments, roles).

### Step 4: Generate Tailored Project Docs (`prompts/02-docs-generator.md`)
1. Copy the prompt from [`prompts/02-docs-generator.md`](./prompts/02-docs-generator.md).
2. Paste your confirmed discovery decisions and selected tier (Tier 1–4).
3. Review the generated `AGENTS.md` and `docs/*.md` yourself:
   - Confirm `AGENTS.md` is **under 150 lines** and matches real versions/scripts in `package.json`.
   - Confirm `docs/PRODUCT.md` has explicit **Non-Goals**.
   - Confirm `docs/PLAN.md` breaks work into small **vertical slices**.
4. **Commit Milestone 0/1:**
   ```powershell
   git add AGENTS.md docs/ .env.example
   git commit -m "docs: initialize project context and plan"
   ```

### Step 5: Build Design Foundations (`prompts/03-design-system-builder.md`)
1. Start a **fresh agent session**.
2. Paste [`prompts/03-design-system-builder.md`](./prompts/03-design-system-builder.md) with your visual direction, fonts, and Figma sync method (start with **Manual mapping** unless you already export DTCG JSON).
3. Verify `src/styles/tokens.css` compiles cleanly and `docs/TOKENS.md` matches it 1:1.
4. **Commit:** `feat(design-system): add semantic tokens and DESIGN.md contract`.

### Step 6: Build Core Primitives & `/playground` (`prompts/04-component-playground-builder.md`)
1. Start a **fresh agent session**.
2. Pick **one** headless primitive library (`Radix UI`, `Base UI`, or `React Aria`) and install only the primitives you need.
3. Run [`prompts/04-component-playground-builder.md`](./prompts/04-component-playground-builder.md) in **two small batches**:
   - **Batch 1:** `Button`, `Input`, `Textarea`, `Badge`, `Card`, `Dialog`
   - **Batch 2:** `Select`, `DropdownMenu`, `Popover`, `Tabs`, `Switch`, `Checkbox`, `Tooltip`, `Toast`, `Skeleton`, `EmptyState` + `/playground`
4. Open `/playground` in your browser and run a quick check with [`checklists/accessibility-qa.md`](./checklists/accessibility-qa.md):
   - Toggle **Light ↔ Dark** mode.
   - Hands off the mouse: press `Tab`, `Shift+Tab`, `Enter`/`Space`, arrow keys, and `Escape`.
5. **Commit** after each verified batch.

### Step 7: Ship Features One Vertical Slice at a Time (`prompts/05-feature-builder.md`)
This is your daily loop until v1 ships:
1. Open a **fresh session** (avoid mega-sessions with stale context).
2. Paste [`prompts/05-feature-builder.md`](./prompts/05-feature-builder.md) and point to **one** unchecked slice in `docs/PLAN.md` (e.g., *"Implement Task 4.2: Create Flyer Draft vertical slice"*).
3. Review the agent's short plan before letting it touch unrelated files.
4. Once implemented, verify against [`checklists/feature-acceptance.md`](./checklists/feature-acceptance.md) and [`checklists/visual-qa.md`](./checklists/visual-qa.md):
   - Check loading skeleton, empty state, error retry, success, and disabled states.
   - Check light + dark themes at `375px` and `1280px+`.
   - Confirm `typecheck`, `lint`, `test`, and `build` actually ran and passed.
5. **Commit** the completed vertical slice cleanly before starting the next one.

---

## Scenario B: Adding `deseng-starter` to an Existing Repo

Already have code in a repo? You can still adopt `deseng-starter` safely without breaking anything:

1. Run the copy script **without** `-Force` so existing files are never overwritten:
   ```powershell
   C:\Dev\deseng-starter\scripts\copy-to-project.ps1 -Target "C:\Dev\existing-app" -Tier 3
   ```
2. Run [`prompts/01-project-discovery.md`](./prompts/01-project-discovery.md) first. It instructs the agent to inspect your existing files, `package.json`, and `git status` and list what exists vs. what is missing.
3. Run [`prompts/02-docs-generator.md`](./prompts/02-docs-generator.md) to document your **actual** current stack, components, and architecture (do not invent ideal code that doesn't exist yet).
4. Start using `05-feature-builder.md` and `06-debug-and-explain.md` for all new work going forward.

---

## Daily Quick-Start Messages (Copy & Paste)

Once `AGENTS.md` and `docs/` are in your project, you can launch common sessions in seconds:

- **Build the next vertical slice:**
  > Read `AGENTS.md` and `docs/PLAN.md`. Follow the workflow in `prompts/05-feature-builder.md` to implement the next unchecked task in Milestone [X]. Run verification checks and report actual results before stopping.

- **Fix a bug cleanly:**
  > Read `AGENTS.md`. Follow `prompts/06-debug-and-explain.md` to diagnose `[paste error/behavior]`. Separate verified facts from inferences, explain the root cause, apply a minimal fix, and verify.

- **Fix a Figma / visual mismatch:**
  > Compare `[route]` at `1280px` and `375px` against `docs/DESIGN.md`. Specifically: `[e.g., card padding is 16px instead of --space-6 (24px), and muted text in dark mode is too faint]`. Fix using semantic tokens from `docs/TOKENS.md` only, without touching unrelated files.

- **Pre-release audit:**
  > Follow `prompts/07-review-and-release.md` and `checklists/release-readiness.md` across our current branch. Run real checks and give me an honest Go / No-Go report.

---

## Choosing Between Manual Tokens vs. Automated Token Script

| Situation | Recommended Approach |
| :--- | :--- |
| **Starting a new project or learning** | Keep `src/styles/tokens.css` (copied from `tokens.starter.css`) as your source of truth and document the Figma mapping manually in `docs/TOKENS.md`. |
| **Exporting Figma Variables JSON regularly** | Pass `-IncludeTokenScript` when running `copy-to-project.ps1`. Put your export in `tokens/figma-tokens.json`, add `"tokens:build": "node scripts/build-tokens.mjs --in tokens/figma-tokens.json --out src/styles/tokens.css"` to `package.json`, and treat `src/styles/tokens.css` as **read-only generated output**. |

See [`design-system/figma-to-code-workflow.md`](./design-system/figma-to-code-workflow.md) for the full Figma Variables + Auto Layout + Figma MCP breakdown.

---

## Troubleshooting Common AI Agent Failure Modes

| If the Agent Does This… | Do This Immediately |
| :--- | :--- |
| Writes `bg-gray-100`, `#3b82f6`, or `dark:bg-zinc-900` | Point it back to `AGENTS.md` Hard Rule #1 and `docs/TOKENS.md`; require replacing every raw color with semantic tokens. |
| Invents a prop like `<Button color="blue">` | Check `docs/COMPONENTS.md` vs. `src/components/ui/button.tsx`. Sync the doc if stale, then fix the JSX to match real exported types. |
| Builds a modal or dropdown out of `<div>` | Stop and enforce `AGENTS.md` Hard Rule #2—wrap your single headless primitive library in `src/components/ui/`. |
| Forgets loading, empty, or error states | Run [`checklists/feature-acceptance.md`](./checklists/feature-acceptance.md) before accepting the slice; do not tick `[x]` in `PLAN.md` until all states exist. |
| Claims "tests and build pass" without running them | Ask for exact command output; reject unverified claims per the Honesty Rule in `AGENTS.md`. |
| Starts refactoring unrelated files | Reject the detour; keep each session scoped to one vertical slice and review `git diff` before committing. |

---

## Keeping `deseng-starter` Sharp Over Time

After shipping a milestone in a real project:
1. Note any mistake an AI agent made **more than once**.
2. Tighten the single relevant rule in `deseng-starter` (`templates/AGENTS.md`, a prompt, or a checklist).
3. Commit and tag a new version (`v0.2.0`, `v0.3.0`) in `deseng-starter`—do **not** retroactively overwrite old projects unless they actually need the update.
