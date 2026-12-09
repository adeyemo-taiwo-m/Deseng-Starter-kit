# Figma-to-Code Workflow & Sync Options

> **Core rule:** Be completely honest in your docs and portfolio about whether your Figma-to-code sync is **manual**, **scripted**, or **MCP-assisted**. Two independently editable files that silently drift are worse than one clear manual source of truth.

---

## 1. Structuring Figma Variables (3 Collections)
1. **Primitives** *(1 mode)*: Color ramps, 4px spacing values, border radii.
2. **Semantic** *(2 modes: Light & Dark)*: Every semantic variable aliases a Primitive—never a raw hex value.
3. **Component** *(optional early)*: Add only when a specific component needs scoped overrides.

### Recommended Figma Page Order
1. **Foundations:** Primitive & semantic swatches, typography styles, spacing/radii tokens.
2. **Components:** Real component sets with variants (`variant`, `size`, `state`) bound to variables.
3. **Playground:** Realistic combinations (cards, forms, dialogs, status tables) in Light & Dark modes.
4. **Screens:** Product views built from Components—never detached frames unless explicitly justified and documented.

---

## 2. Auto Layout Encodes Flexbox Intent
Every Figma frame should use Auto Layout so code translation is deterministic:
- **Horizontal / Vertical stack** → `flex flex-row` / `flex flex-col`
- **Gap & Padding** → bound to `space-*` variables (`gap-4`, `p-6`)
- **Fill container** → `w-full` or `flex-1`
- **Hug contents** → `w-fit`
- Avoid fixed pixel widths on buttons, badges, or wrapping text unless intentionally constrained.

### "Zero Detached Styles" (With Pragmatic Caveat)
Bind every fill, stroke, radius, padding, and gap to a variable and every text layer to a text style. A rare, justified local exception is acceptable **only** when documented—never silently detach core components.

---

## 3. Choosing Your Sync Workflow

| Workflow | How It Works | Best For | Honesty Note |
| :--- | :--- | :--- | :--- |
| **1. Manual mapping** *(Recommended start)* | Define Figma Variables; maintain matching semantic CSS in `src/styles/tokens.css` and document mapping in `docs/TOKENS.md`. | Learning, MVPs, solo projects | Describe as *"documented manual mapping."* |
| **2. DTCG JSON + Build Script** | Export JSON (Figma export / Tokens Studio / Variables API) → run `scripts/build-tokens.mjs` (or Style Dictionary v4) → generated `src/styles/tokens.css`. | Repeatable multi-theme systems | Generated CSS must be read-only. |
| **3. Automated CI Sync** | Tested pipeline pushes token PRs automatically on Figma publish. | Larger teams, frequent updates | Only claim if automated tests actually run on sync. |
| **4. Agent-Assisted (Figma MCP)** | Agent calls `get_variable_defs` and `get_design_context` to read exact variable names and frame layout instead of guessing from screenshots. | Translating real product screens accurately | Still requires visual diff verification in the running app. |

---

## 4. Visual Verification Loop (Figma → Running App)
1. Implement the screen using existing `src/components/ui/` primitives and semantic tokens.
2. Run the app and open it at the **exact matching Figma viewport** (e.g., `1440px` desktop, `375px` mobile).
3. Compare side-by-side: content max-width, typography line breaks, card padding, vertical gaps, light/dark surface contrast, and interactive states.
4. Give the agent **precise, token-referenced feedback**:
   - *Weak:* "Make this card look cleaner."
   - *Strong:* "The content column is wider than `1200px`, the heading wraps one line early, and the gap between the page header and first card is `16px` instead of `--space-6` (`24px`). Fix using design tokens and re-verify at `1280px`."
5. Re-inspect after fixes; confirm zero unrelated files changed.
