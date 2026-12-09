# 03 — Design System Builder Prompt

## When to Use
Run this in Milestone 2 after project docs are drafted. It turns visual direction into concrete, machine-readable tokens (`src/styles/tokens.css`, Tailwind theme mapping, `docs/DESIGN.md`, `docs/TOKENS.md`) and aligns with Figma Variables if you have a Figma file.

## Inputs to Fill In
- Brand / product visual personality (e.g., crisp B2B tool, warm editorial, high-contrast dark studio)
- Primary accent direction (or Figma Variables export/URL)
- Tailwind version installed in `package.json` (v4 vs. v3)
- Theme requirement (Light + Dark default, or Light-only)

---

## Prompt

```markdown
Act as my senior AI-native design engineer. Build the design system foundations for this repository—both the clear human contract and the machine-readable CSS/Tailwind token implementation.

## 1. Inspect First
- Read `AGENTS.md`, `docs/PRODUCT.md`, `docs/PLAN.md`, and `package.json`.
- Check the installed Tailwind CSS version (`v4` vs `v3`) and existing CSS entry file (`globals.css` / `tokens.css`). Never mix Tailwind v3 and v4 syntax.
- Inspect any existing Figma token export (`tokens/figma-tokens.json`) or styling files.

## 2. Design & Implement Tokens (3-Tier Architecture)
Create or update:
1. **`src/styles/tokens.css`**
   - Tier 1 Primitives (neutral ramp, brand accent, status colors, 4px spacing scale, radii, motion durations & easing).
   - Tier 2 Semantics for **Light (`:root`)** and **Dark (`[data-theme="dark"]` or `.dark`—pick one consistent mechanism)**:
     - Surfaces: `--bg-canvas` (Level 0), `--bg-surface` (Level 1), `--bg-elevated` (Level 2), `--bg-subtle`.
     - Text: `--text-primary`, `--text-secondary`, `--text-muted`, `--text-on-action`.
     - Borders & Focus: `--border-subtle`, `--border-default`, `--border-focus`.
     - Actions & Status: `--action-primary`, `--action-primary-hover`, `--action-danger`, success/warning/error fg+bg pairs.
   - Shared `.focus-ring:focus-visible` utility driven by `--border-focus`.
   - Motion tokens (`120ms` fast, `200ms` standard, `cubic-bezier(0.2, 0, 0, 1)`) with safe `prefers-reduced-motion` guidance.
   - Tailwind v4 `@theme inline` bridge (or v3 config mapping if v3 is installed) so semantic utilities (`bg-surface`, `text-muted`, `border-subtle`, `rounded-control`) work and automatically switch themes.
2. **`docs/DESIGN.md`**
   - Concrete, verifiable rules for principles, typography (`-0.02em` display tracking, `tabular-nums`), 4px spacing, surface elevation, light hairline+shadow vs. dark luminance+border philosophy, mandatory UI states, responsive breakpoints, motion, WCAG 2.2 AA contrast, and Figma mapping status (explicitly state whether sync is manual or scripted).
   - Clearly separate **Confirmed Decisions** from **Proposed Defaults**.
3. **`docs/TOKENS.md`**
   - Compact semantic token lookup table matching `src/styles/tokens.css` 1:1.

## 3. Self-Review & Verify
- Check every foreground/background semantic pair for WCAG 2.2 AA contrast intent (≥ 4.5:1 normal text, ≥ 3:1 large text, borders, icons, focus rings) in **both** light and dark modes—especially `--text-muted` and `--border-default` in dark mode.
- Run `typecheck`, `lint`, and `build` to verify CSS/Tailwind compiles cleanly.
- Do not install extra UI libraries in this step.

## 4. Report Back
List:
- Files created/modified.
- Confirmed decisions vs. proposed defaults.
- Contrast pairs audited and any pairs that still need visual verification in browser.
- Exact commands run and results.
- Recommended next step (`04-component-playground-builder.md`).

---

## Visual Direction & Constraints
- **Product personality:** [e.g., High-clarity B2B logistics dashboard; calm neutral surfaces with deep indigo primary action.]
- **Typography:** [e.g., Inter / Geist Sans + JetBrains Mono]
- **Themes:** [Light + Dark (default)]
- **Figma mapping status:** [Manual mapping | Exporting DTCG JSON | Figma MCP | None yet]
```

---

## What Good Output Looks Like
- Semantic CSS variables and Tailwind utilities compile cleanly and flip automatically on theme toggle with zero scattered `dark:bg-zinc-900` classes.
- `docs/DESIGN.md` contains measurable rules, not vague adjectives.
- `docs/TOKENS.md` matches `src/styles/tokens.css` with zero mismatches.
