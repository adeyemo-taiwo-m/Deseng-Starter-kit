# Accessibility QA Checklist (WCAG 2.2 AA)

> Accessibility is an engineering gate from day one—not final polish. Automated tools (`eslint-plugin-jsx-a11y`, `@axe-core/playwright`) catch ~30–40% of issues; manual keyboard and contrast audits remain mandatory.

## 1. Hands-Off-Mouse Keyboard Audit
Reload the page, take your hands off the mouse, and verify:
- [ ] `Tab` / `Shift+Tab` moves in logical visual reading order with zero invisible focus detours.
- [ ] No keyboard traps anywhere **except** intentionally inside an open modal `Dialog`.
- [ ] `Enter` and `Space` activate buttons, links (`Enter`), checkboxes, and switches (`Space`).
- [ ] Arrow keys navigate inside composite widgets (`Tabs`, `DropdownMenu`, `Select`, radio groups) via roving tabindex.
- [ ] `Escape` closes open overlays (`Dialog`, `Popover`, `DropdownMenu`, `Select`) and **returns focus to the exact trigger element**.
- [ ] Forms can be completed, validated, corrected on error, and submitted using only the keyboard.

## 2. Visible Focus Rings
- [ ] Zero instances of `outline: none` without a visible replacement.
- [ ] Every interactive element shows a clear `:focus-visible` ring driven by `--border-focus` (`.focus-ring:focus-visible`).
- [ ] Focus rings are clearly visible (≥ 3:1 contrast) in **both light and dark themes** and never clipped by `overflow: hidden`.

## 3. Contrast Audit (Check BOTH Light & Dark Themes)
- [ ] Normal body text (< 18px bold / < 24px regular): **≥ 4.5:1** contrast ratio against its actual background surface.
- [ ] Large text (≥ 18px bold or ≥ 24px regular): **≥ 3:1** contrast ratio.
- [ ] UI boundaries (input borders, switches, checkboxes, icons, focus rings): **≥ 3:1** contrast ratio.
- [ ] Classic traps checked specifically:
  - [ ] `--text-muted` on `--bg-surface` and `--bg-canvas` in **dark mode** (often drops to ~3.2:1 if unchecked).
  - [ ] Input placeholders and disabled vs. enabled readability.
  - [ ] Status badges (success/warning/error) in both themes.

## 4. Semantics, Labels & Non-Color Cues
- [ ] No clickable `<div>` or `<span>`; semantic landmarks (`<main>`, `<nav>`, `<header>`) and heading hierarchy (`h1` → `h2` → `h3`) are intact.
- [ ] Every icon-only button has an accessible name (`aria-label`).
- [ ] Every form input has a programmatic `<label>`, and helper/error messages are wired with `aria-describedby` + `aria-invalid`.
- [ ] Status is never communicated by color alone (paired with text label or distinct icon).
- [ ] Open dialogs have a `DialogTitle` (`sr-only` if visually hidden); toasts use `aria-live`.

## 5. Reduced Motion, Zoom & Touch
- [ ] Tested with OS/browser `prefers-reduced-motion: reduce`: no jarring spatial motion or flashing; meaningful states remain understandable.
- [ ] No critical interaction relies on hover alone (tooltips also trigger on focus; touch users can access every action).
- [ ] Layout remains usable with text wrapping and at **200% browser zoom** without overlapping or cut-off controls.

## 6. Automated Verification
- [ ] `eslint-plugin-jsx-a11y` passes with zero errors.
- [ ] Playwright + `@axe-core/playwright` passes on `/playground` and primary product screens in both themes (note explicitly if not yet configured).
