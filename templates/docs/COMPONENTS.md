# COMPONENTS.md — UI Component Contracts

> **Single source of truth for:** Exported component APIs in `src/components/ui/`.  
> **Rules:**
> 1. Always inspect this file and `src/components/ui/` before creating a new component.
> 2. Never hallucinate undocumented props (e.g., `color="blue"`).
> 3. Every contract card below must stay in sync with the real TypeScript code in the same task.
> 4. Wrap **one** headless primitive library (`[Radix UI | Base UI | React Aria]`) inside `src/components/ui/`. Compose product UI in `src/components/features/` using only `ui/` primitives.

---

## Component Contract Card Template

Copy this structure for every component added to `src/components/ui/`:

```markdown
### <ComponentName>
- **Source:** `src/components/ui/<file>.tsx`
- **Primitive:** `<Native element or headless primitive>`
- **Purpose & Boundaries:** When to use vs. when to use an alternative.
- **Props / API:**
  - `variant?: ...`
  - `size?: ...`
  - Inherits native attributes + `ref` forwarding (note `asChild` if supported).
- **Tokens Used:** `--bg-*`, `--text-*`, `--border-*`, `--radius-*`
- **States & Mobile Behavior:** loading, disabled, error, touch target min-height (`>= 36–44px`), responsive behavior.
- **Accessibility:** Semantic role, ARIA attributes, keyboard interaction, focus management.
- **Verification:** What must be checked in `/playground` and tests.
```

---

## Starter Reference Contracts (Update to Match Real Code)

### Button
- **Source:** `src/components/ui/button.tsx`
- **Primitive:** Native `<button>` (supports `asChild` for link composition when navigating)
- **Purpose & Boundaries:** Use native `<button>` for actions and `<a>`/`Link` for navigation. Never build a clickable `<div>`. Use at most **one** `primary` button per viewport or dialog.
- **Props / API:**
  - `variant?: "primary" | "secondary" | "outline" | "ghost" | "destructive"` (default: `"primary"`)
  - `size?: "sm" | "md" | "lg" | "icon"` (default: `"md"`)
  - `loading?: boolean` (shows spinner, preserves button width, sets `disabled` and `aria-busy="true"`)
  - `disabled?: boolean`
  - Forwards `ref` and native `React.ButtonHTMLAttributes<HTMLButtonElement>`
- **Tokens Used:** `--action-primary`, `--action-primary-hover`, `--action-danger`, `--bg-surface`, `--bg-subtle`, `--text-primary`, `--text-on-action`, `--border-default`, `--border-focus`, `--radius-control`
- **States & Mobile Behavior:** Prevents duplicate submits while `loading` or `disabled`; preserves label/width while loading; comfortable touch height (`>= 40px` for `md`/`lg`).
- **Accessibility:** Accessible name required (`aria-label` mandatory for `size="icon"`). Visible `.focus-ring:focus-visible` in both themes. `Enter` and `Space` activate.
- **Verification:** Render all variants × sizes in `/playground`; test keyboard activation, disabled non-firing, loading width stability, and light/dark contrast.

### Dialog
- **Source:** `src/components/ui/dialog.tsx`
- **Primitive:** Headless Dialog primitive (portaled, focus-trapped)
- **Purpose & Boundaries:** Use for focused decisions or forms requiring user attention. Use `Popover` or `DropdownMenu` for non-blocking contextual actions.
- **Props / API:**
  - Composable parts: `Dialog`, `DialogTrigger`, `DialogContent`, `DialogHeader`, `DialogTitle`, `DialogDescription`, `DialogFooter`, `DialogClose`
- **Tokens Used:** `--bg-elevated`, `--border-subtle`, `--text-primary`, `--text-secondary`, `--radius-card`, `--motion-duration-standard`
- **States & Mobile Behavior:** Centered modal with responsive max-width and internal scroll on short viewports; backdrop dims canvas; respects `prefers-reduced-motion` (fade/instant without jarring scale).
- **Accessibility:** Must always include `DialogTitle` (use `sr-only` if no visible heading). Traps Tab focus inside dialog, closes on `Escape`, and restores focus to the trigger on close.
- **Verification:** Open via keyboard, Tab cycle stays trapped, `Escape` closes and returns focus to trigger, passes `@axe-core/playwright`.

---

## Inventory Checklist (Check Off Once Real Code + Playground Exist)
- [ ] `Button` (`src/components/ui/button.tsx`)
- [ ] `Input` & `Textarea` (`src/components/ui/input.tsx`, `textarea.tsx`)
- [ ] `Select` (`src/components/ui/select.tsx`)
- [ ] `Dialog` (`src/components/ui/dialog.tsx`)
- [ ] `DropdownMenu` (`src/components/ui/dropdown-menu.tsx`)
- [ ] `Popover` (`src/components/ui/popover.tsx`)
- [ ] `Tabs` (`src/components/ui/tabs.tsx`)
- [ ] `Switch` & `Checkbox` (`src/components/ui/switch.tsx`, `checkbox.tsx`)
- [ ] `Tooltip` (`src/components/ui/tooltip.tsx`)
- [ ] `Toast` (`src/components/ui/toast.tsx`)
- [ ] `Badge` & `Card` (`src/components/ui/badge.tsx`, `card.tsx`)
- [ ] `Skeleton` & `EmptyState` (`src/components/ui/skeleton.tsx`, `empty-state.tsx`)
