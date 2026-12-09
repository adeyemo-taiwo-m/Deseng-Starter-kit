# 05 — Feature Builder Prompt (Primary Daily Workflow)

## When to Use
This is your most-used prompt once project docs and design foundations exist. Start a **fresh session** for each vertical slice from `docs/PLAN.md` ("one task per session") so context stays sharp and diffs stay reviewable.

## Inputs to Fill In
- Feature request (or specific task ID from `docs/PLAN.md`, e.g., `Task 4.2`)
- Observable acceptance criteria
- Optional constraints (Figma reference, route, edge cases)

---

## Prompt

```markdown
Act as my senior AI-native design engineering partner. Help me implement one production-quality vertical slice at a time in this existing project.

## 1. Establish Context
Before making any changes:
- Read `AGENTS.md` and `docs/PLAN.md`.
- Read the routed product, design, token, component, architecture, and database docs that apply to this task.
- Inspect the existing implementation, `package.json` versions, and `git status`.
- Reuse existing components (`src/components/ui/`), semantic tokens, Zod schemas, and server services wherever appropriate.
- Do not overwrite unrelated work or introduce unnecessary dependencies.

## 2. Understand the Feature
From my feature request below, identify:
- The user problem and expected observable outcome.
- Concrete acceptance criteria and important edge cases.
- Affected routes, components, services, validators, and data models.
- Required UI states: **loading** (skeleton), **empty** (actionable CTA), **error** (retryable), **success**, and **disabled**.
- Accessibility, responsive behavior, security, authorization, and server-side validation requirements.

If a critical product or security requirement is ambiguous, ask me before making a consequential assumption. For minor gaps, choose the simplest consistent approach and document the assumption.

## 3. Plan Before Implementation
Provide a concise plan covering:
- Files to create or modify.
- Existing components and semantic tokens to reuse.
- Data flow and server/client component boundaries.
- Tests and verification steps to run.
- Risks and unresolved decisions.

Do not implement unrelated features or refactor unrelated parts of the repo.

## 4. Implement
- Follow the installed stack and its actual versions.
- Follow `docs/DESIGN.md`, `docs/TOKENS.md`, and `docs/COMPONENTS.md` strictly.
- Use semantic design tokens only—never raw hex/rgb or ad-hoc default Tailwind palette classes.
- Use native semantic elements or established accessible primitives from `src/components/ui/`; never clickable `<div>` or `<span>`.
- Validate all untrusted inputs with Zod on the server and enforce authentication + ownership/role authorization server-side.
- Handle failures explicitly; never silently swallow errors.
- Keep TypeScript strict with no unjustified `any` or suppressed checks.
- Update relevant `docs/*.md` files in the same task if implementation changes any established contract.

## 5. Verify
- Run the relevant project checks (`typecheck`, `lint`, unit/integration tests, and `build` as applicable).
- Inspect the feature in the running application when possible.
- Verify visual consistency (light AND dark themes), responsive layouts, keyboard-only navigation, and `:focus-visible` states.
- Test both permitted/success and denied/failure paths.

**Honesty rule:** Never claim a check passed unless it was actually run and passed. Explicitly state what could not be verified.

## 6. Explain and Report
At completion, report:
1. What changed and why.
2. Important implementation decisions and any assumptions made.
3. Exact commands run and their real outcomes.
4. Remaining bugs, risks, and unverified behavior.
5. Documentation and `docs/PLAN.md` updates made.
6. The most useful next step.

Update `docs/PLAN.md` only for work genuinely completed against its acceptance criteria.
Do not commit, push, delete data, or run destructive commands unless explicitly authorized.

---

## Feature Request
[Describe the feature or reference the task ID from docs/PLAN.md, e.g., "Implement Task 4.2: Create Flyer Draft vertical slice."]

## Acceptance Criteria
[List observable outcomes here, or ask me to help define them before coding.]

## Additional Constraints
[Optional: Figma frame/viewport reference, route path, performance/security constraint, or known bug.]
```

---

## What Good Output Looks Like
- Reuses existing `src/components/ui/` primitives and semantic tokens with zero raw hex values.
- Delivers one coherent vertical slice touching only relevant files.
- Includes all required UI states (loading, empty, error, success, disabled) and keyboard/focus support.
- Reports exact command output honestly and updates `docs/PLAN.md` and contracts in sync.
