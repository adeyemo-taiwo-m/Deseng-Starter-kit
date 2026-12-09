# ARCHITECTURE.md — Application Layers, API Contracts & Security Boundaries

> **Applies to:** Tier 3 & Tier 4 projects (full-stack apps, accounts, APIs, external integrations).  
> **Single source of truth for:** Directory ownership, client/server rendering boundaries, API response shape, authentication/authorization rules, environment validation, error taxonomy, and external service contracts.

---

## 1. Directory Ownership & Layer Boundaries

| Directory | Layer | Owns | Must Never Do |
| :--- | :--- | :--- | :--- |
| `src/app/` | Routes & layouts | Thin App Router pages, route handlers, Server Actions | Embed complex business rules or raw DB queries directly |
| `src/components/ui/` | Design system | Accessible headless-wrapped UI primitives | Fetch domain data or contain business logic |
| `src/components/features/` | Feature UI | Product views composed strictly from `ui/` + semantic tokens | Import server-only secrets or act as sole authz gate |
| `src/lib/validators/` | Shared contracts | Shared Zod schemas used by both forms and server endpoints | Trust client validation as sufficient on its own |
| `src/server/services/` | Domain logic | Pure business logic reusable across routes, actions, and jobs | Leak raw stack traces or skip authorization checks |
| `src/server/auth/` | Security boundary | Session verification (`requireAuth()`), role/ownership guards | Trust client-supplied `userId`, `workspaceId`, or `role` |
| `src/db/` | Data access | Schema, versioned migrations, seed, typed query helpers | Interpolate untrusted input into raw SQL |

---

## 2. Rendering Boundaries (Next.js App Router)
- **Server Components by default:** Fetch initial data, read cookies/session, and keep secrets strictly server-side.
- **Client Components (`"use client"`) only when needed:** Interactive state, browser APIs, event handlers, or headless UI primitives.
- Never import server-only modules (`src/db/`, `src/server/`, secret env vars) into Client Components. Mark server-only modules with `import "server-only"`.

---

## 3. Standard API / Action Response Contract
Every API route and Server Action returns a consistent discriminated union:

```ts
export type ApiResult<T> =
  | { ok: true; data: T }
  | {
      ok: false;
      error: {
        code:
          | "VALIDATION_ERROR"
          | "UNAUTHENTICATED"
          | "FORBIDDEN"
          | "NOT_FOUND"
          | "CONFLICT"
          | "RATE_LIMITED"
          | "INTERNAL_ERROR";
        message: string; // Safe, plain-language message for the user
        fieldErrors?: Record<string, string[]>;
      };
    };
```

- **Error handling rules:** Distinguish validation (`400`/`422`), unauthenticated (`401`), forbidden (`403`), not-found (`404`), conflict (`409`), rate-limited (`429`), and unexpected (`500`). Log structured server context internally; never expose raw stack traces or secrets to clients; never silently swallow errors.

---

## 4. Authentication vs. Authorization Boundary
- **Authentication** (*who you are*): Every protected route handler or Server Action calls `const session = await requireAuth();` as its first operation.
- **Authorization** (*what you may do*): Every query and mutation scopes explicitly by `session.user.id` and/or verified `workspaceId` membership on the server.
- Hiding a UI button or route link is **UX only**—never a security boundary.
- Test **both** permitted and denied requests (e.g., User A attempting to read/modify User B's record must fail with `403`/`404`).

---

## 5. Environment Configuration (`src/lib/env.ts`)
Validate all environment variables at boot using Zod in `src/lib/env.ts` so missing or malformed secrets fail fast:
- Server secrets have **no** `NEXT_PUBLIC_` prefix.
- Document every required key in `.env.example` with placeholder values only (never commit real secrets).

---

## 6. External Services & Abuse-Sensitive Operations *(Tier 4)*
Document every external integration (email, S3/R2 uploads, AI SDK providers, Stripe/Paystack payments, webhooks):

| Integration | Owning Server Module | Failure / Retry & Idempotency Rules | Required Env Keys | Local Test Strategy |
| :--- | :--- | :--- | :--- | :--- |
| **[e.g., Payments]** | `src/server/services/billing.ts` | Verify webhook signatures server-side; deduplicate by provider event ID; never trust frontend "success" redirects | `PAYMENT_SECRET_KEY`, `PAYMENT_WEBHOOK_SECRET` | Provider test mode + signed fixture tests |
| **[e.g., AI Generation]** | `src/server/services/ai.ts` | Rate-limit per user/workspace; explicit timeout; atomic credit check/deduction & refund on failure | `AI_API_KEY` | Mocked provider adapter in unit/integration tests |
| **[e.g., Object Storage]** | `src/server/services/storage.ts` | Validate MIME type & max size server-side; short-lived signed URLs | `STORAGE_BUCKET`, `STORAGE_ACCESS_KEY` | Local mock or isolated dev bucket |

- **Rate limiting:** Apply server-side rate limiting on auth endpoints, AI generation, exports, invites, and webhook/payment initiation routes.
