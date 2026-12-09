# TOKENS.md — Semantic Token Lookup Table

> **Single source of truth for token usage:** Agents scan this table before styling any component or screen.  
> **Source file:** `src/styles/tokens.css` *(mark whether hand-edited or generated from `tokens/figma-tokens.json`)*  
> **Rule:** Always consume **semantic** tokens below (or their mapped Tailwind utilities)—never raw hex values or primitive ramps in feature code.

---

## Surfaces & Backgrounds

| Semantic Token | Tailwind Utility | Light Role | Dark Role | Use For | Never Use For |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `--bg-canvas` | `bg-canvas` | Page backdrop (Level 0) | Deepest backdrop (Level 0) | App shell, page background | Cards, modals |
| `--bg-surface` | `bg-surface` | Card / panel surface (Level 1) | Raised dark surface (Level 1) | Cards, tables, sidebars, inputs | Page canvas |
| `--bg-elevated` | `bg-elevated` | Floating overlay (Level 2) | Highest luminance step (Level 2) | Dialogs, popovers, dropdowns, toasts | Nested inline blocks |
| `--bg-subtle` | `bg-subtle` | Soft tinted fill | Subtle raised fill | Hover rows, skeleton base, secondary badges | Primary CTA |

## Text & Icons

| Semantic Token | Tailwind Utility | Light Role | Dark Role | Use For | Never Use For |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `--text-primary` | `text-primary` | High-contrast ink (≥ 10:1) | High-contrast light ink (≥ 10:1) | Headings, primary body copy, active labels | Disabled states |
| `--text-secondary` | `text-secondary` | Secondary ink (≥ 7:1) | Secondary light ink (≥ 7:1) | Subheadings, table labels, descriptions | Primary page title |
| `--text-muted` | `text-muted` | Muted ink (verify ≥ 4.5:1) | Muted light ink (verify ≥ 4.5:1) | Helper text, timestamps, metadata | Low-contrast critical errors |
| `--text-on-action` | `text-on-action` | Contrast ink on primary CTA | Contrast ink on primary CTA | Primary / destructive button labels | Standard body copy |

## Borders & Focus

| Semantic Token | Tailwind Utility | Light Role | Dark Role | Use For | Never Use For |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `--border-subtle` | `border-subtle` | Hairline divider | Subtle dark hairline | Card borders, table dividers, separators | Focus rings |
| `--border-default` | `border-default` | Input / control stroke (≥ 3:1) | Visible control stroke (≥ 3:1) | Inputs, outline buttons, checkboxes | Heavy decorative frames |
| `--border-focus` | `outline-focus` / `.focus-ring` | High-visibility accent ring (≥ 3:1) | High-visibility dark-mode ring (≥ 3:1) | `:focus-visible` outlines only | Static card borders |

## Actions & Status

| Semantic Token | Tailwind Utility | Role | Use For | Never Use For |
| :--- | :--- | :--- | :--- | :--- |
| `--action-primary` | `bg-action-primary` | Brand primary action | At most one primary CTA per viewport/dialog | Decorative badges |
| `--action-primary-hover` | `hover:bg-action-primary-hover` | Primary hover state | Primary button hover | Default rest state |
| `--action-danger` | `bg-action-danger` | Destructive action | Delete / irreversible confirmations | Normal warnings |
| `--status-success-bg` / `-fg` | `bg-status-success` / `text-status-success` | Positive status pair | Success badges, inline confirmations | Color-only cues without label |
| `--status-warning-bg` / `-fg` | `bg-status-warning` / `text-status-warning` | Caution status pair | Pending/warning badges, alerts | Destructive errors |
| `--status-error-bg` / `-fg` | `bg-status-error` / `text-status-error` | Error status pair | Validation errors, failure banners | Neutral info |

## Spacing, Radii & Motion

| Token | Value | Use For |
| :--- | :--- | :--- |
| `--space-1` .. `--space-8` | `4px` .. `32px` (4px scale) | Internal padding, gaps, section spacing |
| `--radius-control` | `0.5rem` (`8px`) | Buttons, inputs, selects, menu items |
| `--radius-card` | `0.75rem` (`12px`) | Cards, panels, dialogs |
| `--radius-pill` | `9999px` | Badges, switches, avatars |
| `--motion-duration-fast` | `120ms` | Hover, press, micro-interactions |
| `--motion-duration-standard` | `200ms` | Dialogs, popovers, dropdown entrances |
| `--motion-ease-standard` | `cubic-bezier(0.2, 0, 0, 1)` | Standard UI transitions |
