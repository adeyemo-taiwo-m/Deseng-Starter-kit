# Feature Acceptance Checklist (Vertical Slice DoD)

Use this gate before marking any task `[x]` in `docs/PLAN.md`.

## 1. Scope & Contract Alignment
- [ ] Every acceptance criterion for this slice is met by real, running code (not stubs or docs-only promises).
- [ ] No unrelated files were modified and no unnecessary dependencies were added.
- [ ] Reused existing `src/components/ui/` primitives, semantic tokens, Zod schemas, and server services instead of duplicating them.
- [ ] Matching `docs/*.md` files (`COMPONENTS.md`, `TOKENS.md`, `ARCHITECTURE.md`, `DATABASE.md`) were updated in the same task if any contract changed.

## 2. Design System & Mandatory UI States
- [ ] Zero raw hex/rgb colors or default Tailwind palette classes (`bg-gray-100`, etc.) introduced.
- [ ] Verified in **both light and dark themes** (surface hierarchy, borders, text legibility).
- [ ] All applicable data-view states implemented and verified:
  - [ ] **Loading** (skeleton or stable loading indicator that prevents layout shift)
  - [ ] **Empty** (clear message + actionable CTA)
  - [ ] **Error** (safe message + retry/recovery path)
  - [ ] **Success** (clear feedback)
- [ ] All interactive controls handle `default`, `hover`, `active`, `focus-visible`, and `disabled` states (disabled controls cannot fire handlers; forms prevent duplicate submits).

## 3. Accessibility & Responsiveness
- [ ] No clickable `<div>` or `<span>`; native `<button>`/`<a>` or accessible `ui/` primitives used throughout.
- [ ] Keyboard-only pass completed (`Tab`/`Shift+Tab`, `Enter`/`Space`, `Escape` on overlays with focus return).
- [ ] Visible `:focus-visible` ring appears on every interactive control in light and dark modes.
- [ ] Tested at mobile and desktop viewports with no horizontal overflow or clipped menus.

## 4. Backend, Validation & Security *(Tier 3–4)*
- [ ] All untrusted inputs validated with Zod on the server.
- [ ] Authentication (`requireAuth()`) and resource ownership/role authorization enforced server-side.
- [ ] Client-sent `userId` or `role` is never trusted.
- [ ] Errors return the documented `ApiResult<T>` shape without leaking stack traces or secrets.

## 5. Automated Checks & Honest Reporting
- [ ] `typecheck` ran and passed with zero suppressed errors.
- [ ] `lint` ran and passed.
- [ ] Unit/integration/E2E tests covering both success and failure/denied paths ran and passed.
- [ ] Production `build` ran and passed (or explicitly noted if skipped).
- [ ] `docs/PLAN.md` updated accurately, and final report clearly states anything not yet verified.
