# PRODUCT.md — Product Definition & Scope

> **Owner:** Product / Design Engineer  
> **Single source of truth for:** What we are building, who it is for, core journeys, MVP scope, and explicit Non-Goals.  
> **Status:** Draft | Confirmed

---

## 1. Problem & Target User
- **Target user:** [Describe the primary user role, environment, and constraints in 1–2 sentences.]
- **Core problem:** [Describe the specific painful problem today in 1–2 sentences.]
- **Product promise:** [Describe the concrete outcome this product delivers in 1 sentence.]

---

## 2. Core User Journeys (With Edge Cases)

### Journey 1: [Primary Workflow Name, e.g., Create and Publish First Item]
1. User [entry action].
2. System [expected response / validation].
3. User [completes core task] and sees [success confirmation].

**Required Edge Cases:**
- **Empty state (0 items):** [What the user sees + primary actionable CTA.]
- **Validation error:** [Field-level feedback and how the user recovers without losing input.]
- **Network / server failure:** [Safe error message + retry action.]
- **Unauthorized / unauthenticated access:** [Redirect or clear 403/401 state.]

### Journey 2: [Secondary Workflow Name]
1. [Step 1]
2. [Step 2]
3. [Step 3]

**Required Edge Cases:**
- [Edge case 1]
- [Edge case 2]

---

## 3. MVP Scope (v1 Must-Haves)
- [ ] [Feature 1 — concrete, observable capability]
- [ ] [Feature 2 — concrete, observable capability]
- [ ] [Feature 3 — concrete, observable capability]

---

## 4. Explicit Non-Goals (Out of Scope for v1)
> Listing Non-Goals prevents AI agents from over-engineering or inventing unwanted features.

- **No** [e.g., real-time multiplayer collaboration in v1]
- **No** [e.g., native mobile app in v1]
- **No** [e.g., custom role builder / enterprise SSO in v1]
- **No** [e.g., multi-currency billing in v1]

---

## 5. Constraints & Success Criteria
- **Timeline / milestone goal:** [e.g., Working v1 deployed in 2 weeks]
- **Browser / device targets:** [e.g., Modern desktop + mobile Safari/Chrome; responsive down to 360px]
- **Accessibility bar:** WCAG 2.2 AA (keyboard operable, visible focus, 4.5:1 / 3:1 contrast in light and dark themes)
- **Business / domain rules:** [e.g., credit deduction rules, audit log requirements, regulatory limits]

---

## 6. Open Product Questions
- [ ] [Unresolved question 1 — owner & decision needed before Milestone X]
- [ ] [Unresolved question 2]
