# DESIGN.md — Visual & Interaction Design Contract

> **Single source of truth for:** Design principles, token strategy, typography, spacing, elevation, light/dark themes, mandatory UI states, motion, accessibility, Figma-to-code mapping, and visual verification.  
> **Rule:** Write concrete, verifiable rules—never vague adjectives like "clean, modern, premium."

---

## 1. Visual Direction & Principles
1. **Clarity over decoration:** Visual hierarchy and legibility take precedence over gradients, novelty effects, or oversized chrome.
2. **Hierarchy over density:** Group related controls with clear spacing and surface contrast rather than packing screens uniformly.
3. **Consistency over novelty:** Reuse semantic tokens and `src/components/ui/` primitives everywhere; justified exceptions must be documented.
4. **Accessible by default:** Keyboard operability, visible focus rings, and WCAG 2.2 AA contrast apply to every component in both themes.
5. **Fallback rule:** When a design decision is unspecified, make the smallest assumption consistent with existing tokens/components and document it—never invent conflicting conventions.

---

## 2. Token Architecture (3 Tiers)
Tokens live in `src/styles/tokens.css` (mapped via `docs/TOKENS.md`):

| Tier | Purpose | Naming Pattern | Example |
| :--- | :--- | :--- | :--- |
| **1. Primitive** | Raw available scale values | `--neutral-*`, `--accent-*`, `--space-*`, `--radius-*` | `--neutral-950`, `--space-4` |
| **2. Semantic** | Purpose/role (switches by theme) | `--bg-*`, `--text-*`, `--border-*`, `--action-*`, `--status-*` | `--bg-surface`, `--text-muted` |
| **3. Component** *(optional)* | Scoped override only when semantic tokens aren't enough | `--<component>-<part>-<prop>` | `--button-primary-bg` |

- **Never** use raw hex/rgb or Tailwind default palette classes (`bg-gray-100`, `text-zinc-500`) in component or feature code.
- **Never** name tokens after temporary appearance (`nice-blue`, `background-2`, `button-blue-final`).

---

## 3. Typography
- **Font stack:** `[Sans font, e.g., Inter / Geist]` for UI; `[Mono font, e.g., JetBrains Mono / Geist Mono]` for code/IDs.
- **Scale & line-heights:**
  - Display / Page title: `28px–32px` (`1.75rem–2rem`), line-height `1.2`, letter-spacing `-0.02em`, weight `600`.
  - Section heading: `20px` (`1.25rem`), line-height `1.3`, letter-spacing `-0.01em`, weight `600`.
  - Card title / Subheading: `16px` (`1rem`), line-height `1.4`, weight `600`.
  - Body default: `14px–16px` (`0.875rem–1rem`), line-height `1.5`, weight `400`.
  - Helper / Caption / Metadata: `12px–13px` (`0.75rem–0.8125rem`), line-height `1.4`, weight `400–500`.
- **Tabular figures:** Apply `font-variant-numeric: tabular-nums` to all metrics, currencies, counts, tables, and timestamps so numbers align and never jitter during updates.

---

## 4. Spacing & Layout Grid
- **Base unit:** `4px` (`0.25rem`). All spacing and gaps must sit on the 4px scale.
- **Card padding:** `16px` (`space-4`) compact / `24px` (`space-6`) default.
- **Section gaps:** `24px–32px` (`space-6` to `space-8`).
- **Max content width:** `1200px` (`75rem`) for primary workspace views (adjust explicitly for full-bleed canvases).
- **Responsive breakpoints:** Mobile-first; verify layouts at `375px`, `768px`, `1280px`, and `1440px`. Tables must scroll horizontally or switch to stacked cards on small screens—never overflow the viewport.

---

## 5. Color, Themes & Surface Elevation
Themes switch via `:root` (Light) and `[data-theme="dark"]` (or `.dark`, pick one per project and document it here).

### Surface Hierarchy
- **Level 0 (`--bg-canvas`):** Page / application backdrop.
- **Level 1 (`--bg-surface`):** Cards, panels, sidebars, table containers.
- **Level 2 (`--bg-elevated`):** Popovers, dropdown menus, dialogs, toasts.

### Border vs. Shadow Philosophy
- **Light mode:** Use crisp `1px` hairlines (`--border-subtle` / `--border-default`) combined with soft shadows for elevated overlays.
- **Dark mode:** Establish elevation through subtle luminance steps (`canvas → surface → elevated`) plus hairline borders—**never** heavy dark drop shadows.

---

## 6. Mandatory UI States
Every screen and component must explicitly design and implement:
- **Data views:**
  1. **Loading:** Skeleton matching content geometry (avoid layout shift).
  2. **Empty:** Clear explanation + primary actionable CTA.
  3. **Error:** Plain-language safe message + retry action.
  4. **Success:** Clear confirmation (inline status or `aria-live` toast).
- **Interactive controls:** `default`, `hover`, `active`, `focus-visible`, and `disabled`.
  - Disabled controls must be visually distinct and must never fire click/submit handlers.
  - Submitting actions must preserve button width and prevent duplicate submissions.

---

## 7. Motion & Reduced Motion
- **Durations:** Fast micro-interactions `120ms` (`--motion-duration-fast`), overlays/dialogs `180ms–200ms` (`--motion-duration-standard`), exit `120ms`.
- **Easing:** `--motion-ease-standard: cubic-bezier(0.2, 0, 0, 1)`.
- **Purpose:** Animate only to clarify state, hierarchy, or spatial origin—never decorate every element.
- **Reduced motion (`prefers-reduced-motion: reduce`):** Prefer explicit per-component fallbacks (instant transition or short opacity fade without spatial translation) over a blanket `*` override, which can break meaningful state indicators. Verify reduced-motion mode manually.

---

## 8. Accessibility Baseline
- WCAG 2.2 AA contrast in **both light and dark themes**: normal text ≥ `4.5:1`; large text (`≥18px bold` or `24px regular`), borders, icons, and focus rings ≥ `3:1`.
- Never remove focus outlines without replacing them. Use the shared `.focus-ring:focus-visible` style driven by `--border-focus`.
- Never convey status by color alone—pair status colors with visible text labels or icons.
- Label all icon-only controls (`aria-label`) and wire field descriptions/errors via `aria-describedby`.
- Never rely on hover alone for critical functionality; layouts must survive text wrapping and 200% zoom.

---

## 9. Figma-to-Code Mapping
- **Figma file URL:** `[Link or N/A]`
- **Sync method (be honest):** `[Manual mapping | DTCG JSON + build script | Style Dictionary v4 | Figma MCP]`
- **Single source of truth:** `[Figma Variables → tokens/figma-tokens.json → generated src/styles/tokens.css | CSS tokens authoritative with documented Figma mapping]`
- **Auto Layout intent:** `Fill container` → `w-full` / `flex-1`; `Hug contents` → `w-fit`.

---

## 10. Visual Verification Loop
1. Run the app and open `/playground` plus the target screen at matching desktop and mobile viewports.
2. Compare against Figma (spacing, type scale, alignment, surface contrast, states, light/dark).
3. Record specific, actionable mismatches (e.g., *"Gap between header and card grid is 16px instead of `--space-6` (24px)"*)—never vague critiques.
4. Fix using tokens and existing `ui/` primitives only, then re-verify at the same viewport.
