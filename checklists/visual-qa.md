# Visual QA & Figma Comparison Checklist

> A screenshot alone is never an acceptance test—combine visual comparison with engineering and accessibility checks.

## 1. Viewport & Theme Matrix
Inspect the running application across:
- [ ] Desktop wide (`1440px`) and laptop (`1280px`)
- [ ] Tablet (`768px`) and mobile (`375px`)
- [ ] **Light theme** and **Dark theme** (verify zero leftover light-only borders, white flashes, or unreadable dark shadows)

## 2. Layout, Typography & Token Fidelity
- [ ] Max content width and horizontal padding match `docs/DESIGN.md` / Figma frame.
- [ ] Vertical rhythm uses the 4px spacing scale consistently (header-to-content gap, card padding, form field spacing).
- [ ] Headings use correct scale, line-height, and tight display tracking (`-0.02em`); metrics, prices, and timestamps use `tabular-nums`.
- [ ] Surface hierarchy is immediately clear: Level 0 (`--bg-canvas`) → Level 1 (`--bg-surface`) → Level 2 (`--bg-elevated`).
- [ ] Light mode uses crisp hairlines + soft elevation shadows; dark mode uses luminance steps + subtle hairlines (no heavy drop shadows).
- [ ] Zero raw hex colors or off-system default Tailwind palette classes leaked into the UI.

## 3. Edge-Case Visual Resilience
- [ ] Long names, multi-line descriptions, and large numbers wrap or truncate gracefully without breaking flex/grid layouts.
- [ ] Empty states, loading skeletons, inline validation errors, and retryable error banners look intentional and aligned.
- [ ] Overlays (`Select`, `Popover`, `DropdownMenu`, `Dialog`, `Tooltip`) position cleanly without clipping near viewport edges.

## 4. Precision Feedback Rubric (When Asking an Agent to Fix Visual Issues)
Always write specific, measurable visual feedback tied to tokens and viewports:
- **Weak (avoid):** *"Make the spacing look cleaner and more modern."*
- **Strong (use):** *"At `1280px`, the main column exceeds the `1200px` max-width, the card header wraps onto two lines prematurely, and the gap between the filter bar and table is `12px` instead of `--space-6` (`24px`). Update using semantic spacing tokens only and re-check at `1280px` and `375px`."*
