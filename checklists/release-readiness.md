# Release Readiness Checklist

Run this gate before deploying any milestone or production release.

## 1. Engineering Checks (Must Actually Run & Pass)
- [ ] `typecheck` passes with zero errors and zero new `@ts-ignore` / unjustified `any`.
- [ ] `lint` (including `eslint-plugin-jsx-a11y`) passes cleanly.
- [ ] Unit and integration test suites pass (including auth allow/deny and failure cases).
- [ ] E2E + `@axe-core/playwright` suite passes on critical journeys (or explicitly documented if deferred).
- [ ] Production `build` succeeds cleanly with zero broken imports or server/client boundary leaks.

## 2. Product, Data & Environment Integrity
- [ ] Zero mock/stub data remains in production user paths.
- [ ] All required environment variables are configured in the target hosting environment (e.g., Vercel) and match `.env.example`.
- [ ] Database migrations are tested and applied cleanly to the target environment *(Tier 3–4)*.
- [ ] Error tracking / server logs capture unexpected failures safely without leaking PII or secrets.

## 3. Design System, Visual & Accessibility Spot-Check
- [ ] Primary user journeys verified in **both light and dark themes** at mobile (`375px`) and desktop (`1280px+`).
- [ ] Keyboard-only pass completed on primary screens (`Tab`, `Enter`/`Space`, `Escape`, visible `:focus-visible` rings).
- [ ] Loading skeletons, empty states, error retries, and disabled controls verified in the running app.

## 4. Post-Deploy Production Verification & Documentation
- [ ] Live production URL smoke-tested end-to-end on the core workflow (not just localhost).
- [ ] `docs/PLAN.md` updated to reflect real shipped status; key architectural decisions logged in `docs/DECISIONS.md`.
- [ ] Honest release report recorded: what passed, what was manually verified, and any known follow-up items.
- [ ] Lessons learned that would prevent recurring AI mistakes fed back into `deseng-starter`.
