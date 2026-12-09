# TESTING.md — Verification Layers & Release Gates

> **Applies to:** Tier 3 & Tier 4 projects (optional for Tier 2).  
> **Honesty rule:** Never claim a test suite passed unless it actually ran and passed in the current state of the repo.

---

## 1. Test Pyramid & Responsibilities

| Layer | Tooling (Verify Installed) | What It Proves | When to Run |
| :--- | :--- | :--- | :--- |
| **Static checks** | `tsc --noEmit`, ESLint (`jsx-a11y`) | Strict TypeScript contracts, zero suppressed errors, static a11y rules | Every task |
| **Unit tests** | Vitest | Pure business logic, Zod schemas, credit/pricing calculations, formatters | Every task touching logic |
| **Integration tests** | Vitest (+ test DB / mocked providers) | Server services, `ApiResult<T>` shapes, **both allowed and denied** authorization checks, webhook idempotency | Every API / DB slice |
| **E2E & A11y tests** | Playwright + `@axe-core/playwright` | Critical user journeys end-to-end, light/dark rendering, keyboard flows, automated WCAG 2.2 AA scan | Milestone completion & pre-release |
| **Manual QA** | Browser + Keyboard + Figma | Visual fidelity, intuitive focus order, contrast traps, reduced motion | Before shipping features & releases |

---

## 2. Required Test Cases for Every Protected Vertical Slice
1. **Happy path:** Valid input + authorized user persists and renders updated state.
2. **Validation failure:** Invalid payload returns `VALIDATION_ERROR` with `fieldErrors` and no partial DB writes.
3. **Unauthenticated access:** Missing session returns `UNAUTHENTICATED` (`401`).
4. **Forbidden access (cross-tenant / wrong role):** Authenticated User B attempting to read or mutate User A's resource fails (`403` / `404`).
5. **External failure / duplicate event *(Tier 4)*:** Upstream error fails safely (no silent corruption); duplicate webhook event is idempotent.

---

## 3. Release Verification Gate
Before any production release, run and record results for:
- `pnpm typecheck`
- `pnpm lint`
- `pnpm test`
- `pnpm test:e2e`
- `pnpm build`
- Manual keyboard-only pass + light/dark visual check on primary journeys.
