# Core 10–12 UI Primitives & `/playground` Reference Spec

> **Rule:** Pick **one** headless primitive library (**Radix UI** as a sensible default, **Base UI** for modern Floating UI ergonomics, or **React Aria Components** for complex keyboard/touch/i18n widgets) and wrap it in `src/components/ui/`. Never build dialogs, selects, menus, or tabs out of raw clickable `<div>`s.

---

## The 10–12 Foundational Components

| # | Component | Key Variants / Features | Critical Accessibility & Behavior Checks |
| :---: | :--- | :--- | :--- |
| **1** | **Button** | `primary`, `secondary`, `outline`, `ghost`, `destructive`; `sm`/`md`/`lg`/`icon`; `loading` spinner preserving width | Native `<button>` (or `asChild` link); icon-only requires `aria-label`; disabled never fires; prevent double submit; max 1 primary CTA per viewport/dialog |
| **2** | **Input & Textarea** | Label, helper description, error state, optional prefix/suffix slots | `<label htmlFor>` wired; description and error linked via `aria-describedby` + `aria-invalid` |
| **3** | **Select** | Type-ahead search, selected check indicator, collision-aware portal | Full keyboard navigation (arrows, Enter, Escape); never clips inside `overflow: hidden` |
| **4** | **Dialog** | Backdrop, subtle scale/fade, header/body/footer slots | Focus trap inside open dialog; `Escape` closes & restores trigger focus; always has `DialogTitle` (`sr-only` if hidden); reduced-motion safe |
| **5** | **Dropdown Menu** | Arrow navigation, shortcut hints, separators, danger item | Roving tabindex; portaled; never used as a blocking form modal |
| **6** | **Popover** | Anchored filter/picker panels, collision-aware positioning | Focus moves cleanly into panel and returns on `Escape` |
| **7** | **Tabs** | Horizontal tablist with clear active indicator | Roving tabindex (Left/Right arrows); `role="tablist"`, `aria-selected`, `aria-controls` |
| **8** | **Switch & Checkbox** | Labelled toggles, indeterminate state for checkbox | `Space` toggles; clear checked/unchecked visual contrast (≥ 3:1 border/track) |
| **9** | **Tooltip** | Shared delay provider, concise helper copy | Appears on **keyboard focus** as well as hover; never holds critical interactive actions |
| **10** | **Toast** | Status variants (`info`, `success`, `error`), optional action button | Announces via `aria-live="polite"` (or `assertive` for critical errors); dismissible via keyboard |
| **11** | **Badge & Card** | Status pills, Level 1 surface card (`--bg-surface` + `--border-subtle`) | Status badges pair color with clear text label (never color alone) |
| **12** | **Skeleton & Empty State** | Content-shaped loading placeholders; centered empty state with primary CTA | Skeleton avoids layout shift; Empty State always guides the user to the next action |

*Optional bonus (when product requires it):* Command Palette (`⌘K`) or Accessible Data Table.

---

## Live `/playground` Route Checklist
A static screenshot is not a design system. Your `/playground` (or `/design-system`) route must render real imported components from `src/components/ui/` and showcase:
- [ ] **Theme toggle** (Light / Dark) switching every component via semantic CSS variables.
- [ ] **Token inspector** showing semantic tokens (`--bg-canvas`, `--bg-surface`, `--bg-elevated`, `--text-*`, `--border-*`, `--action-*`, `--status-*`) and their live computed values.
- [ ] **Typography & spacing scale** including a `tabular-nums` alignment demo and 4px spacing/radius swatches.
- [ ] **Interactive variant & state matrix** for every component: default, hover, active, focus-visible, disabled, loading, error, empty, skeleton.
- [ ] **Responsive & reduced-motion demo** showing overlays/tables adapting cleanly.
- [ ] **Keyboard focus hint** inviting reviewers (and recruiters) to press `Tab`, `Shift+Tab`, arrow keys, and `Escape`.
