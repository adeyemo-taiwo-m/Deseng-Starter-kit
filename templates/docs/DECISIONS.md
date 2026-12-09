# DECISIONS.md — Architecture Decision Records (ADR Log)

> Record important technical, design-system, product, and security decisions here so future sessions (and future you) understand *why* a choice was made instead of undoing it accidentally.

## ADR Format
Copy this block for each significant decision:

```markdown
### ADR-NNN: [Short Decision Title]
- **Date:** YYYY-MM-DD
- **Status:** Accepted | Superseded by ADR-XXX
- **Context:** What problem or constraint forced this decision?
- **Decision:** What did we choose?
- **Trade-offs / Consequences:** What gets easier, what gets harder, and what must we watch out for?
```

---

## Decision Index

| ID | Date | Decision | Status |
| :--- | :--- | :--- | :--- |
| ADR-001 | YYYY-MM-DD | Choose headless UI primitive library (`[Radix UI / Base UI / React Aria]`) | Proposed |
| ADR-002 | YYYY-MM-DD | Choose Figma-to-code token sync workflow (`[Manual / DTCG Script / MCP]`) | Proposed |

---

### ADR-001: Choose Headless UI Primitive Library
- **Date:** YYYY-MM-DD
- **Status:** Proposed
- **Context:** Building overlays (`Dialog`, `Select`, `DropdownMenu`, `Tabs`, `Tooltip`) from raw `<div>` elements breaks focus traps, roving tabindex, screen-reader semantics, and viewport collision handling.
- **Decision:** Wrap **[Radix UI | Base UI | React Aria]** inside `src/components/ui/` and style strictly with semantic tokens.
- **Trade-offs / Consequences:** Accessible primitives out of the box with full styling control; we still remain responsible for contrast, labels, error wiring, and verifying composed screens.
